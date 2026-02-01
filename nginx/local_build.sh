#!/bin/sh

set -e

base_dir=$(cd `dirname $0` && pwd)
output_dir=$base_dir/output
tmp_dir=$base_dir/.tmp
third_dir=$base_dir/third
output_third_dir=$base_dir/.output/third

nginx_prefix=".."
versions=(
    '1.28.1'
)
depends_libs=(
    pcre-8.38
    zlib-1.2.11
    openssl-3.5.5
)
with_modules=(
    http_ssl_module
    http_flv_module
    http_mp4_module
    http_v2_module
    http_v3_module
)

rm -rf $output_dir
mkdir $output_dir

compile_zlib() {
    echo "Compiling zlib..."
    cat > $tmp_dir/build_zlib.sh <<SCRIPT
cd ${tmp_dir}/zlib-1.2.11
./configure --prefix=${output_third_dir}/zlib-1.2.11
make
make install
SCRIPT
    sh $tmp_dir/build_zlib.sh > $tmp_dir/build_zlib.log
}

compile_openssl() {
    echo "Compiling openssl..."
    cat > $tmp_dir/build_openssl.sh <<SCRIPT
cd ${tmp_dir}/openssl-3.5.5
./config --prefix=${output_third_dir}/openssl-3.5.5 --openssldir=${output_third_dir}/openssl-3.5.5/ssl no-shared zlib -I${output_third_dir}/zlib-1.2.11/include -L${output_third_dir}/zlib-1.2.11/lib -Wl,-Bstatic -lz -Wl,-Bdynamic
make
make install
SCRIPT
    sh $tmp_dir/build_openssl.sh > $tmp_dir/build_openssl.log
}

for ver in ${versions[*]}; do
	rm -rf $tmp_dir
    	mkdir $tmp_dir
	for dep_lib in ${depends_libs[*]}; do
		tar zxf ${third_dir}/$dep_lib.tar.gz -C ${tmp_dir}
	done
	compile_zlib
	compile_openssl
	tar zxf ${base_dir}/$ver/nginx-$ver.tar.gz -C ${tmp_dir}
	build_dir=$tmp_dir/build
	mkdir $build_dir
	cd ${tmp_dir}/nginx-$ver
	compile_log="$tmp_dir/compile.log"
	if [[ -f $compile_log ]]; then
   		 rm $compile_log
	fi
	echo "Comiling nginx....."
	cat > $tmp_dir/build_nginx.sh <<SCRIPT
		./configure \
		 --prefix=$nginx_prefix \
		 --builddir=$build_dir \
		 --user=work \
		 --group=work \
		 --with-pcre=${tmp_dir}/pcre-8.38 \
		 --with-zlib=${tmp_dir}/zlib-1.2.11 \
		 --with-http_ssl_module \
		 --with-openssl=${tmp_dir}/openssl-3.5.5 \
		 --with-http_flv_module \
		 --with-http_mp4_module \
		 --with-http_v2_module \
		 --with-http_v3_module \
		 --with-cc=/usr/bin/gcc
	make
	make install
SCRIPT
	sh ${tmp_dir}/build_nginx.sh > $compile_log

	cp -r ${tmp_dir}/sbin $output_dir/
	mkdir $output_dir/conf
	cp ${base_dir}/conf/* $output_dir/conf/
	mkdir $output_dir/logs
	touch $output_dir/logs/error.log
	touch $output_dir/logs/access.log
	mkdir $output_dir/var
	touch $output_dir/var/nginx.pid
done

echo "compile success"
