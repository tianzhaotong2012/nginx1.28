
default:	build

clean:
	rm -rf Makefile /home/work/nginx1.28/nginx/.tmp/build

.PHONY:	default clean

build:
	$(MAKE) -f /home/work/nginx1.28/nginx/.tmp/build/Makefile

install:
	$(MAKE) -f /home/work/nginx1.28/nginx/.tmp/build/Makefile install

modules:
	$(MAKE) -f /home/work/nginx1.28/nginx/.tmp/build/Makefile modules

upgrade:
	../sbin/nginx -t

	kill -USR2 `cat ../logs/nginx.pid`
	sleep 1
	test -f ../logs/nginx.pid.oldbin

	kill -QUIT `cat ../logs/nginx.pid.oldbin`

.PHONY:	build install modules upgrade
