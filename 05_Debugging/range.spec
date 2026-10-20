Name:           range
Version:        0.1
Release:        alt1
Summary:        Arithmetic progression generator
License:        MIT
Group:          Other
Source:         %{name}-%{version}.tar.gz

BuildRequires:  gcc make

%description
An arithmetic progression generator.
Run without arguments to show the usage guide.

%prep
%setup

%build
make

%install
make install DESTDIR="%buildroot" BINDIR="%_bindir"

%files
%_bindir/range