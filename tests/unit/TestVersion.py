# -*- coding: utf-8 -*-
# Copyright (c) 2020-2024 Warpnet B.V.

from importlib.metadata import version

import saltlint


def test_version_matches_installed_metadata():
    assert saltlint.__version__ == version("salt-lint")


def test_version_module_exists():
    from saltlint import _version
    assert _version.__version__ == saltlint.__version__
