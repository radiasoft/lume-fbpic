#!/bin/bash
#
# :copyright: Copyright (c) 2026 RadiaSoft LLC.  All Rights Reserved.
# :copyright: Copyright (c) 2026 Inversion Semiconductor Inc.  All Rights Reserved.
# :license: http://www.apache.org/licenses/LICENSE-2.0.html
#
# Run by `radia.run python-ci` (.github/workflows/python-ci.yml) in place of `pykern ci run`,
# after it has done `pip install -e .`. The tests are pytest's, not pykern's.
#
set -euo pipefail

_pip() {
    pip --disable-pip-version-check --no-color --quiet "$@"
}

# fbpic needs pyFFTW (or MKL) for its CPU FFTs, and mpi4py needs an MPI library; neither is a
# dependency of fbpic, and the CI image has no system FFTW or MPI. Both come as wheels.
_pip install --no-cache-dir pyfftw mpich
_pip install --no-cache-dir -e '.[dev]' -e docs/htu-twin
# The formatting check of `pykern ci run` (black), which this script replaces
pykern fmt diff lume_fbpic tests docs
pytest
