cd /home/work/nginx1.28/nginx/.tmp/openssl-3.5.5
./config --prefix=/home/work/nginx1.28/nginx/.output/third/openssl-3.5.5 --openssldir=/home/work/nginx1.28/nginx/.output/third/openssl-3.5.5/ssl no-shared zlib -I/home/work/nginx1.28/nginx/.output/third/zlib-1.2.11/include -L/home/work/nginx1.28/nginx/.output/third/zlib-1.2.11/lib -Wl,-Bstatic -lz -Wl,-Bdynamic
make
make install
