Name:           puzzle-solver
Version:        0.1
Release:        alt1
Summary:        Number puzzle solver
License:        CC-BY-SA-4.0
Group:          Other
Source:         2025_kurdyukov.tar.bz2
Packager:       A D <82101056+andolg@users.noreply.github.com>

BuildRequires:  gcc make

%description
The program finds the shortest mathematical expression that uses numbers
from the first list and +-*/ operators along with parentheses to represent
numbers in the second list. Lists are separated by a zero.

%prep
%setup -c

%build
make -C 2025/kurdyukov

%install
install -D -m 755 2025/kurdyukov/prog %buildroot%_bindir/puzzle-solver

%files
%_bindir/puzzle-solver
%doc 2025/kurdyukov/README.md

%changelog
* Sat Dec 26 2026 A D <82101056+andolg@users.noreply.github.com> 0.1-alt1
- Initial build