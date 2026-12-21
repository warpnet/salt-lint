# Contributing

When contributing to this repository, please first discuss the change you wish to make via issue,
email, or any other method with the owners of this repository before making a change.

## Pull Request Process

Please note we have a code of conduct, please follow it in all your interactions with the project. The workflow advice below mirrors [SaltStack's own guide](https://docs.saltstack.com/en/latest/topics/development/contributing.html#sending-a-github-pull-request) and is well worth reading.

1. [Fork warpnet/salt-lint](https://github.com/warpnet/salt-lint/fork>) on GitHub.

2. Make a local clone of your fork:

```
git clone git@github.com:my-account/salt-lint.git
cd salt-lint
```

3. Add [warpnet/salt-lint](https://github.com/warpnet/salt-lint) as a git remote:

```
git remote add upstream https://github.com/warpnet/salt-lint.git
```

4. Create a new branch in your clone. Create your branch from the main branch:

```
git fetch upstream
git checkout -b add-cool-feature upstream/main
```

5. Edit and commit changes to your branch:

```
vim path/to/file1 path/to/file2
git diff
git add path/to/file1 path/to/file2
git commit
```

Write a short, descriptive commit title and a longer commit message if necessary::

```
Add cool feature

Fixes #1

# Please enter the commit message for your changes. Lines starting
# with '#' will be ignored, and an empty message aborts the commit.
# On branch fix-broken-thing
# Changes to be committed:
#       modified:   path/to/file1
#       modified:   path/to/file2
```

6. Push your locally-committed changes to your GitHub fork::

```
git push -u origin add-cool-feature
```

7. Find the branch on your GitHub salt fork.

8. Open a new pull request. Click on `Pull Request` on the right near the top of you fork. Choose `main` as the base branch. Review that the proposed changes are what you expect. Write a descriptive comment. Include links to related issues (e.g. 'Fixes #1.') in the comment field. Click `Create pull request`.

9. Salt-lint project members will review your pull request and automated tests will run on it.

Feel free to raise issues in the repo if you don't feel able to contribute a code fix.

## Releasing and dependency updates

Releases are fully automated. Every push to `main` runs the tests and then
[semantic-release](https://semantic-release.gitbook.io/), which picks the next
version from the commit messages since the last tag:

| Commit type | Release |
|---|---|
| `feat:` | minor (`0.10.0` → `0.11.0`) |
| `fix:` | patch (`0.10.0` → `0.10.1`) |
| `feat!:`, `fix!:` or a `BREAKING CHANGE:` footer | major |
| anything else (`chore:`, `docs:`, `ci:`, ...) | no release |

Pull requests are squash merged, so **the pull request title becomes the commit
message** and must follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/).

A release creates a `vX.Y.Z` tag and GitHub Release, publishes to PyPI and
pushes the `vX.Y.Z` and `latest` Docker images. Every push to `main` also
pushes the `edge` image. The version is derived from git tags by
`setuptools-scm`; never edit it by hand.

[Renovate](https://docs.renovatebot.com/) (the hosted Mend Renovate app, configured
in `renovate.json`) automatically merges every update once the required checks pass. Updates wait
until they are 3 days old. Base image updates are committed as `fix(docker)`
and so produce a release; other updates are `chore(deps)` and do not.

### GitHub settings

These are one-time settings for repository admins:

1. **Renovate**: in the organization settings, open **Installed GitHub Apps →
   Renovate → Configure** and add `salt-lint` under **Repository access**.
2. **Settings → Secrets and variables → Actions**: keep the existing
   `DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN` secrets.
3. **Settings → General → Pull Requests**: enable **Allow auto-merge** and
   **Allow squash merging** with the default commit message set to
   **Pull request title**.
4. **Settings → Rules → Rulesets**: add a ruleset for `main` that requires
   these status checks to pass: `build (3.8)`, `build (3.9)`, `build (3.10)`,
   `build (3.11)`, `build (3.12)`, `build (3.13)`, `build (3.14)` and
   `docker-build`. Without required checks, auto-merge merges immediately.
5. **Settings → Environments → `pypi`**: if it has deployment branch or tag
   rules, allow the `main` branch. Publishing now runs from `main`, not from a
   tag.
6. **PyPI → salt-lint → Publishing**: the trusted publisher must still be
   workflow `release.yml` with environment `pypi`.
7. **Settings → Actions → General → Workflow permissions** can stay read-only;
   the workflows request the permissions they need.
