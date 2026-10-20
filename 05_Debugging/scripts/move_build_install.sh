#!/bin/bash

package_name=range
package_ver=0.1

mkdir -p ~/RPM/{SOURCES,SPECS}

cp $package_name-$package_ver.tar.gz ~/RPM/SOURCES/
cp $package_name.spec ~/RPM/SPECS/

rpmbuild --define '_allow_root_build 1' -ba ~/RPM/SPECS/$package_name.spec

apt-get install ~/RPM/RPMS/x86_64/$package_name-$package_ver-alt1.x86_64.rpm