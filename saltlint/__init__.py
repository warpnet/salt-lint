# -*- coding: utf-8 -*-
# Copyright (c) 2020-2024 Warpnet B.V.

try:
    from saltlint._version import __version__
except ImportError:  # source checkout that was never built or installed
    __version__ = '0.0.0'
