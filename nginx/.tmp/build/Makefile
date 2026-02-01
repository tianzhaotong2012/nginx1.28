
CC =	/usr/bin/gcc
CFLAGS =  -pipe  -O -W -Wall -Wpointer-arith -Wno-unused-parameter -Werror -g 
CPP =	/usr/bin/gcc -E
LINK =	$(CC)


ALL_INCS = -I src/core \
	-I src/event \
	-I src/event/modules \
	-I src/event/quic \
	-I src/os/unix \
	-I /home/work/nginx1.28/nginx/.tmp/pcre-8.38 \
	-I /home/work/nginx1.28/nginx/.tmp/openssl-3.5.5/.openssl/include \
	-I /home/work/nginx1.28/nginx/.tmp/zlib-1.2.11 \
	-I /home/work/nginx1.28/nginx/.tmp/build \
	-I src/http \
	-I src/http/modules \
	-I src/http/v2 \
	-I src/http/v3


CORE_DEPS = src/core/nginx.h \
	src/core/ngx_config.h \
	src/core/ngx_core.h \
	src/core/ngx_log.h \
	src/core/ngx_palloc.h \
	src/core/ngx_array.h \
	src/core/ngx_list.h \
	src/core/ngx_hash.h \
	src/core/ngx_buf.h \
	src/core/ngx_queue.h \
	src/core/ngx_string.h \
	src/core/ngx_parse.h \
	src/core/ngx_parse_time.h \
	src/core/ngx_inet.h \
	src/core/ngx_file.h \
	src/core/ngx_crc.h \
	src/core/ngx_crc32.h \
	src/core/ngx_murmurhash.h \
	src/core/ngx_md5.h \
	src/core/ngx_sha1.h \
	src/core/ngx_rbtree.h \
	src/core/ngx_radix_tree.h \
	src/core/ngx_rwlock.h \
	src/core/ngx_slab.h \
	src/core/ngx_times.h \
	src/core/ngx_shmtx.h \
	src/core/ngx_connection.h \
	src/core/ngx_cycle.h \
	src/core/ngx_conf_file.h \
	src/core/ngx_module.h \
	src/core/ngx_resolver.h \
	src/core/ngx_open_file_cache.h \
	src/core/ngx_crypt.h \
	src/core/ngx_proxy_protocol.h \
	src/core/ngx_syslog.h \
	src/event/ngx_event.h \
	src/event/ngx_event_timer.h \
	src/event/ngx_event_posted.h \
	src/event/ngx_event_connect.h \
	src/event/ngx_event_pipe.h \
	src/event/ngx_event_udp.h \
	src/os/unix/ngx_time.h \
	src/os/unix/ngx_errno.h \
	src/os/unix/ngx_alloc.h \
	src/os/unix/ngx_files.h \
	src/os/unix/ngx_channel.h \
	src/os/unix/ngx_shmem.h \
	src/os/unix/ngx_process.h \
	src/os/unix/ngx_setaffinity.h \
	src/os/unix/ngx_setproctitle.h \
	src/os/unix/ngx_atomic.h \
	src/os/unix/ngx_gcc_atomic_x86.h \
	src/os/unix/ngx_thread.h \
	src/os/unix/ngx_socket.h \
	src/os/unix/ngx_os.h \
	src/os/unix/ngx_user.h \
	src/os/unix/ngx_dlopen.h \
	src/os/unix/ngx_process_cycle.h \
	src/os/unix/ngx_linux_config.h \
	src/os/unix/ngx_linux.h \
	src/event/ngx_event_openssl.h \
	src/event/quic/ngx_event_quic.h \
	src/event/quic/ngx_event_quic_transport.h \
	src/event/quic/ngx_event_quic_protection.h \
	src/event/quic/ngx_event_quic_connection.h \
	src/event/quic/ngx_event_quic_frames.h \
	src/event/quic/ngx_event_quic_connid.h \
	src/event/quic/ngx_event_quic_migration.h \
	src/event/quic/ngx_event_quic_streams.h \
	src/event/quic/ngx_event_quic_ssl.h \
	src/event/quic/ngx_event_quic_tokens.h \
	src/event/quic/ngx_event_quic_ack.h \
	src/event/quic/ngx_event_quic_output.h \
	src/event/quic/ngx_event_quic_socket.h \
	src/event/quic/ngx_event_quic_openssl_compat.h \
	src/core/ngx_regex.h \
	/home/work/nginx1.28/nginx/.tmp/pcre-8.38/pcre.h \
	/home/work/nginx1.28/nginx/.tmp/openssl-3.5.5/.openssl/include/openssl/ssl.h \
	/home/work/nginx1.28/nginx/.tmp/build/ngx_auto_config.h


CORE_INCS = -I src/core \
	-I src/event \
	-I src/event/modules \
	-I src/event/quic \
	-I src/os/unix \
	-I /home/work/nginx1.28/nginx/.tmp/pcre-8.38 \
	-I /home/work/nginx1.28/nginx/.tmp/openssl-3.5.5/.openssl/include \
	-I /home/work/nginx1.28/nginx/.tmp/zlib-1.2.11 \
	-I /home/work/nginx1.28/nginx/.tmp/build


HTTP_DEPS = src/http/ngx_http.h \
	src/http/ngx_http_request.h \
	src/http/ngx_http_config.h \
	src/http/ngx_http_core_module.h \
	src/http/ngx_http_cache.h \
	src/http/ngx_http_variables.h \
	src/http/ngx_http_script.h \
	src/http/ngx_http_upstream.h \
	src/http/ngx_http_upstream_round_robin.h \
	src/http/modules/ngx_http_ssi_filter_module.h \
	src/http/v2/ngx_http_v2.h \
	src/http/v2/ngx_http_v2_module.h \
	src/http/v3/ngx_http_v3.h \
	src/http/v3/ngx_http_v3_encode.h \
	src/http/v3/ngx_http_v3_parse.h \
	src/http/v3/ngx_http_v3_table.h \
	src/http/v3/ngx_http_v3_uni.h \
	src/http/modules/ngx_http_ssl_module.h


HTTP_INCS = -I src/http \
	-I src/http/modules \
	-I src/http/v2 \
	-I src/http/v3


build:	binary modules manpage

binary:	/home/work/nginx1.28/nginx/.tmp/build/nginx

/home/work/nginx1.28/nginx/.tmp/build/nginx:	/home/work/nginx1.28/nginx/.tmp/build/src/core/nginx.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_log.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_palloc.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_array.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_list.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_hash.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_buf.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_queue.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_output_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_string.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_parse.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_parse_time.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_inet.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_file.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_crc32.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_murmurhash.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_md5.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_sha1.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_rbtree.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_radix_tree.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_slab.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_times.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_shmtx.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_connection.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_cycle.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_spinlock.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_rwlock.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_cpuinfo.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_conf_file.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_resolver.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_open_file_cache.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_crypt.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_proxy_protocol.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_syslog.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_timer.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_posted.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_accept.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_udp.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_connect.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_pipe.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_time.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_errno.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_alloc.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_files.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_socket.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_recv.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_readv_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_recv.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_send.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_writev_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_send.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_sendmsg_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_channel.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_shmem.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_process.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_daemon.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_setaffinity.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_setproctitle.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_posix_init.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_user.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_dlopen.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_process_cycle.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_linux_init.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/modules/ngx_epoll_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_linux_sendfile_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl_cache.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl_stapling.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_udp.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_transport.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_protection.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_frames.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_connid.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_migration.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_streams.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_ssl.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_tokens.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_ack.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_output.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_socket.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_openssl_compat.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_regex.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_core_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_special_response.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_request.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_parse.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_log_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_request_body.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_variables.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_script.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_upstream.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_upstream_round_robin.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_file_cache.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_huff_decode.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_huff_encode.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_write_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_header_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_chunked_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_range_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_gzip_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_postpone_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_ssi_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_charset_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_userid_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_headers_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_copy_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_not_modified_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_table.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_encode.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_encode.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_parse.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_table.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_uni.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_request.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_static_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_autoindex_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_index_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_mirror_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_try_files_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_auth_basic_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_access_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_limit_conn_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_limit_req_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_geo_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_map_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_split_clients_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_referer_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_rewrite_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_ssl_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_proxy_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_fastcgi_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_uwsgi_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_scgi_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_grpc_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_memcached_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_empty_gif_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_browser_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_flv_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_mp4_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_hash_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_ip_hash_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_least_conn_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_random_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_keepalive_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_zone_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/ngx_modules.o \
	/home/work/nginx1.28/nginx/.tmp/pcre-8.38/.libs/libpcre.a \
	/home/work/nginx1.28/nginx/.tmp/zlib-1.2.11/libz.a

	$(LINK) -o /home/work/nginx1.28/nginx/.tmp/build/nginx \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/nginx.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_log.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_palloc.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_array.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_list.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_hash.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_buf.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_queue.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_output_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_string.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_parse.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_parse_time.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_inet.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_file.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_crc32.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_murmurhash.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_md5.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_sha1.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_rbtree.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_radix_tree.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_slab.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_times.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_shmtx.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_connection.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_cycle.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_spinlock.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_rwlock.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_cpuinfo.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_conf_file.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_resolver.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_open_file_cache.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_crypt.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_proxy_protocol.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_syslog.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_timer.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_posted.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_accept.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_udp.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_connect.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_pipe.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_time.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_errno.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_alloc.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_files.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_socket.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_recv.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_readv_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_recv.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_send.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_writev_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_send.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_sendmsg_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_channel.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_shmem.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_process.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_daemon.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_setaffinity.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_setproctitle.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_posix_init.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_user.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_dlopen.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_process_cycle.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_linux_init.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/modules/ngx_epoll_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_linux_sendfile_chain.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl_cache.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl_stapling.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_udp.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_transport.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_protection.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_frames.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_connid.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_migration.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_streams.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_ssl.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_tokens.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_ack.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_output.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_socket.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_openssl_compat.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_regex.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_core_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_special_response.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_request.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_parse.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_log_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_request_body.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_variables.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_script.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_upstream.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_upstream_round_robin.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_file_cache.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_huff_decode.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_huff_encode.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_write_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_header_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_chunked_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_range_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_gzip_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_postpone_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_ssi_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_charset_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_userid_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_headers_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_copy_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_not_modified_filter_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_table.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_encode.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_encode.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_parse.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_table.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_uni.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_request.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_static_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_autoindex_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_index_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_mirror_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_try_files_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_auth_basic_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_access_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_limit_conn_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_limit_req_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_geo_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_map_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_split_clients_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_referer_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_rewrite_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_ssl_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_proxy_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_fastcgi_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_uwsgi_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_scgi_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_grpc_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_memcached_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_empty_gif_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_browser_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_flv_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_mp4_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_hash_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_ip_hash_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_least_conn_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_random_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_keepalive_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_zone_module.o \
	/home/work/nginx1.28/nginx/.tmp/build/ngx_modules.o \
	-ldl -lpthread -lcrypt /home/work/nginx1.28/nginx/.tmp/pcre-8.38/.libs/libpcre.a /home/work/nginx1.28/nginx/.tmp/openssl-3.5.5/.openssl/lib/libssl.a /home/work/nginx1.28/nginx/.tmp/openssl-3.5.5/.openssl/lib/libcrypto.a -ldl -lpthread /home/work/nginx1.28/nginx/.tmp/zlib-1.2.11/libz.a \
	-Wl,-E
	


modules:

/home/work/nginx1.28/nginx/.tmp/build/ngx_modules.o:	$(CORE_DEPS) \
	/home/work/nginx1.28/nginx/.tmp/build/ngx_modules.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/ngx_modules.o \
		/home/work/nginx1.28/nginx/.tmp/build/ngx_modules.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/nginx.o:	$(CORE_DEPS) \
	src/core/nginx.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/nginx.o \
		src/core/nginx.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_log.o:	$(CORE_DEPS) \
	src/core/ngx_log.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_log.o \
		src/core/ngx_log.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_palloc.o:	$(CORE_DEPS) \
	src/core/ngx_palloc.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_palloc.o \
		src/core/ngx_palloc.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_array.o:	$(CORE_DEPS) \
	src/core/ngx_array.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_array.o \
		src/core/ngx_array.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_list.o:	$(CORE_DEPS) \
	src/core/ngx_list.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_list.o \
		src/core/ngx_list.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_hash.o:	$(CORE_DEPS) \
	src/core/ngx_hash.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_hash.o \
		src/core/ngx_hash.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_buf.o:	$(CORE_DEPS) \
	src/core/ngx_buf.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_buf.o \
		src/core/ngx_buf.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_queue.o:	$(CORE_DEPS) \
	src/core/ngx_queue.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_queue.o \
		src/core/ngx_queue.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_output_chain.o:	$(CORE_DEPS) \
	src/core/ngx_output_chain.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_output_chain.o \
		src/core/ngx_output_chain.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_string.o:	$(CORE_DEPS) \
	src/core/ngx_string.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_string.o \
		src/core/ngx_string.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_parse.o:	$(CORE_DEPS) \
	src/core/ngx_parse.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_parse.o \
		src/core/ngx_parse.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_parse_time.o:	$(CORE_DEPS) \
	src/core/ngx_parse_time.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_parse_time.o \
		src/core/ngx_parse_time.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_inet.o:	$(CORE_DEPS) \
	src/core/ngx_inet.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_inet.o \
		src/core/ngx_inet.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_file.o:	$(CORE_DEPS) \
	src/core/ngx_file.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_file.o \
		src/core/ngx_file.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_crc32.o:	$(CORE_DEPS) \
	src/core/ngx_crc32.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_crc32.o \
		src/core/ngx_crc32.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_murmurhash.o:	$(CORE_DEPS) \
	src/core/ngx_murmurhash.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_murmurhash.o \
		src/core/ngx_murmurhash.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_md5.o:	$(CORE_DEPS) \
	src/core/ngx_md5.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_md5.o \
		src/core/ngx_md5.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_sha1.o:	$(CORE_DEPS) \
	src/core/ngx_sha1.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_sha1.o \
		src/core/ngx_sha1.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_rbtree.o:	$(CORE_DEPS) \
	src/core/ngx_rbtree.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_rbtree.o \
		src/core/ngx_rbtree.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_radix_tree.o:	$(CORE_DEPS) \
	src/core/ngx_radix_tree.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_radix_tree.o \
		src/core/ngx_radix_tree.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_slab.o:	$(CORE_DEPS) \
	src/core/ngx_slab.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_slab.o \
		src/core/ngx_slab.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_times.o:	$(CORE_DEPS) \
	src/core/ngx_times.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_times.o \
		src/core/ngx_times.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_shmtx.o:	$(CORE_DEPS) \
	src/core/ngx_shmtx.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_shmtx.o \
		src/core/ngx_shmtx.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_connection.o:	$(CORE_DEPS) \
	src/core/ngx_connection.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_connection.o \
		src/core/ngx_connection.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_cycle.o:	$(CORE_DEPS) \
	src/core/ngx_cycle.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_cycle.o \
		src/core/ngx_cycle.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_spinlock.o:	$(CORE_DEPS) \
	src/core/ngx_spinlock.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_spinlock.o \
		src/core/ngx_spinlock.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_rwlock.o:	$(CORE_DEPS) \
	src/core/ngx_rwlock.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_rwlock.o \
		src/core/ngx_rwlock.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_cpuinfo.o:	$(CORE_DEPS) \
	src/core/ngx_cpuinfo.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_cpuinfo.o \
		src/core/ngx_cpuinfo.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_conf_file.o:	$(CORE_DEPS) \
	src/core/ngx_conf_file.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_conf_file.o \
		src/core/ngx_conf_file.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_module.o:	$(CORE_DEPS) \
	src/core/ngx_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_module.o \
		src/core/ngx_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_resolver.o:	$(CORE_DEPS) \
	src/core/ngx_resolver.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_resolver.o \
		src/core/ngx_resolver.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_open_file_cache.o:	$(CORE_DEPS) \
	src/core/ngx_open_file_cache.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_open_file_cache.o \
		src/core/ngx_open_file_cache.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_crypt.o:	$(CORE_DEPS) \
	src/core/ngx_crypt.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_crypt.o \
		src/core/ngx_crypt.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_proxy_protocol.o:	$(CORE_DEPS) \
	src/core/ngx_proxy_protocol.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_proxy_protocol.o \
		src/core/ngx_proxy_protocol.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_syslog.o:	$(CORE_DEPS) \
	src/core/ngx_syslog.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_syslog.o \
		src/core/ngx_syslog.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event.o:	$(CORE_DEPS) \
	src/event/ngx_event.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event.o \
		src/event/ngx_event.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_timer.o:	$(CORE_DEPS) \
	src/event/ngx_event_timer.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_timer.o \
		src/event/ngx_event_timer.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_posted.o:	$(CORE_DEPS) \
	src/event/ngx_event_posted.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_posted.o \
		src/event/ngx_event_posted.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_accept.o:	$(CORE_DEPS) \
	src/event/ngx_event_accept.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_accept.o \
		src/event/ngx_event_accept.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_udp.o:	$(CORE_DEPS) \
	src/event/ngx_event_udp.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_udp.o \
		src/event/ngx_event_udp.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_connect.o:	$(CORE_DEPS) \
	src/event/ngx_event_connect.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_connect.o \
		src/event/ngx_event_connect.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_pipe.o:	$(CORE_DEPS) \
	src/event/ngx_event_pipe.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_pipe.o \
		src/event/ngx_event_pipe.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_time.o:	$(CORE_DEPS) \
	src/os/unix/ngx_time.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_time.o \
		src/os/unix/ngx_time.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_errno.o:	$(CORE_DEPS) \
	src/os/unix/ngx_errno.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_errno.o \
		src/os/unix/ngx_errno.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_alloc.o:	$(CORE_DEPS) \
	src/os/unix/ngx_alloc.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_alloc.o \
		src/os/unix/ngx_alloc.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_files.o:	$(CORE_DEPS) \
	src/os/unix/ngx_files.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_files.o \
		src/os/unix/ngx_files.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_socket.o:	$(CORE_DEPS) \
	src/os/unix/ngx_socket.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_socket.o \
		src/os/unix/ngx_socket.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_recv.o:	$(CORE_DEPS) \
	src/os/unix/ngx_recv.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_recv.o \
		src/os/unix/ngx_recv.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_readv_chain.o:	$(CORE_DEPS) \
	src/os/unix/ngx_readv_chain.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_readv_chain.o \
		src/os/unix/ngx_readv_chain.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_recv.o:	$(CORE_DEPS) \
	src/os/unix/ngx_udp_recv.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_recv.o \
		src/os/unix/ngx_udp_recv.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_send.o:	$(CORE_DEPS) \
	src/os/unix/ngx_send.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_send.o \
		src/os/unix/ngx_send.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_writev_chain.o:	$(CORE_DEPS) \
	src/os/unix/ngx_writev_chain.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_writev_chain.o \
		src/os/unix/ngx_writev_chain.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_send.o:	$(CORE_DEPS) \
	src/os/unix/ngx_udp_send.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_send.o \
		src/os/unix/ngx_udp_send.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_sendmsg_chain.o:	$(CORE_DEPS) \
	src/os/unix/ngx_udp_sendmsg_chain.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_udp_sendmsg_chain.o \
		src/os/unix/ngx_udp_sendmsg_chain.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_channel.o:	$(CORE_DEPS) \
	src/os/unix/ngx_channel.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_channel.o \
		src/os/unix/ngx_channel.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_shmem.o:	$(CORE_DEPS) \
	src/os/unix/ngx_shmem.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_shmem.o \
		src/os/unix/ngx_shmem.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_process.o:	$(CORE_DEPS) \
	src/os/unix/ngx_process.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_process.o \
		src/os/unix/ngx_process.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_daemon.o:	$(CORE_DEPS) \
	src/os/unix/ngx_daemon.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_daemon.o \
		src/os/unix/ngx_daemon.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_setaffinity.o:	$(CORE_DEPS) \
	src/os/unix/ngx_setaffinity.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_setaffinity.o \
		src/os/unix/ngx_setaffinity.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_setproctitle.o:	$(CORE_DEPS) \
	src/os/unix/ngx_setproctitle.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_setproctitle.o \
		src/os/unix/ngx_setproctitle.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_posix_init.o:	$(CORE_DEPS) \
	src/os/unix/ngx_posix_init.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_posix_init.o \
		src/os/unix/ngx_posix_init.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_user.o:	$(CORE_DEPS) \
	src/os/unix/ngx_user.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_user.o \
		src/os/unix/ngx_user.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_dlopen.o:	$(CORE_DEPS) \
	src/os/unix/ngx_dlopen.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_dlopen.o \
		src/os/unix/ngx_dlopen.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_process_cycle.o:	$(CORE_DEPS) \
	src/os/unix/ngx_process_cycle.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_process_cycle.o \
		src/os/unix/ngx_process_cycle.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_linux_init.o:	$(CORE_DEPS) \
	src/os/unix/ngx_linux_init.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_linux_init.o \
		src/os/unix/ngx_linux_init.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/modules/ngx_epoll_module.o:	$(CORE_DEPS) \
	src/event/modules/ngx_epoll_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/modules/ngx_epoll_module.o \
		src/event/modules/ngx_epoll_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_linux_sendfile_chain.o:	$(CORE_DEPS) \
	src/os/unix/ngx_linux_sendfile_chain.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/os/unix/ngx_linux_sendfile_chain.o \
		src/os/unix/ngx_linux_sendfile_chain.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl.o:	$(CORE_DEPS) \
	src/event/ngx_event_openssl.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl.o \
		src/event/ngx_event_openssl.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl_cache.o:	$(CORE_DEPS) \
	src/event/ngx_event_openssl_cache.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl_cache.o \
		src/event/ngx_event_openssl_cache.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl_stapling.o:	$(CORE_DEPS) \
	src/event/ngx_event_openssl_stapling.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/ngx_event_openssl_stapling.o \
		src/event/ngx_event_openssl_stapling.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic.o \
		src/event/quic/ngx_event_quic.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_udp.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_udp.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_udp.o \
		src/event/quic/ngx_event_quic_udp.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_transport.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_transport.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_transport.o \
		src/event/quic/ngx_event_quic_transport.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_protection.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_protection.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_protection.o \
		src/event/quic/ngx_event_quic_protection.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_frames.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_frames.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_frames.o \
		src/event/quic/ngx_event_quic_frames.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_connid.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_connid.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_connid.o \
		src/event/quic/ngx_event_quic_connid.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_migration.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_migration.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_migration.o \
		src/event/quic/ngx_event_quic_migration.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_streams.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_streams.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_streams.o \
		src/event/quic/ngx_event_quic_streams.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_ssl.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_ssl.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_ssl.o \
		src/event/quic/ngx_event_quic_ssl.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_tokens.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_tokens.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_tokens.o \
		src/event/quic/ngx_event_quic_tokens.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_ack.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_ack.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_ack.o \
		src/event/quic/ngx_event_quic_ack.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_output.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_output.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_output.o \
		src/event/quic/ngx_event_quic_output.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_socket.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_socket.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_socket.o \
		src/event/quic/ngx_event_quic_socket.c


/home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_openssl_compat.o:	$(CORE_DEPS) \
	src/event/quic/ngx_event_quic_openssl_compat.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/event/quic/ngx_event_quic_openssl_compat.o \
		src/event/quic/ngx_event_quic_openssl_compat.c


/home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_regex.o:	$(CORE_DEPS) \
	src/core/ngx_regex.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/core/ngx_regex.o \
		src/core/ngx_regex.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http.o \
		src/http/ngx_http.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_core_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_core_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_core_module.o \
		src/http/ngx_http_core_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_special_response.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_special_response.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_special_response.o \
		src/http/ngx_http_special_response.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_request.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_request.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_request.o \
		src/http/ngx_http_request.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_parse.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_parse.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_parse.o \
		src/http/ngx_http_parse.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_log_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_log_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_log_module.o \
		src/http/modules/ngx_http_log_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_request_body.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_request_body.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_request_body.o \
		src/http/ngx_http_request_body.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_variables.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_variables.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_variables.o \
		src/http/ngx_http_variables.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_script.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_script.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_script.o \
		src/http/ngx_http_script.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_upstream.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_upstream.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_upstream.o \
		src/http/ngx_http_upstream.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_upstream_round_robin.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_upstream_round_robin.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_upstream_round_robin.o \
		src/http/ngx_http_upstream_round_robin.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_file_cache.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_file_cache.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_file_cache.o \
		src/http/ngx_http_file_cache.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_huff_decode.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_huff_decode.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_huff_decode.o \
		src/http/ngx_http_huff_decode.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_huff_encode.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_huff_encode.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_huff_encode.o \
		src/http/ngx_http_huff_encode.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_write_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_write_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_write_filter_module.o \
		src/http/ngx_http_write_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_header_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_header_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_header_filter_module.o \
		src/http/ngx_http_header_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_chunked_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_chunked_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_chunked_filter_module.o \
		src/http/modules/ngx_http_chunked_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v2/ngx_http_v2_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_filter_module.o \
		src/http/v2/ngx_http_v2_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v3/ngx_http_v3_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_filter_module.o \
		src/http/v3/ngx_http_v3_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_range_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_range_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_range_filter_module.o \
		src/http/modules/ngx_http_range_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_gzip_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_gzip_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_gzip_filter_module.o \
		src/http/modules/ngx_http_gzip_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_postpone_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_postpone_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_postpone_filter_module.o \
		src/http/ngx_http_postpone_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_ssi_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_ssi_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_ssi_filter_module.o \
		src/http/modules/ngx_http_ssi_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_charset_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_charset_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_charset_filter_module.o \
		src/http/modules/ngx_http_charset_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_userid_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_userid_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_userid_filter_module.o \
		src/http/modules/ngx_http_userid_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_headers_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_headers_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_headers_filter_module.o \
		src/http/modules/ngx_http_headers_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_copy_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/ngx_http_copy_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/ngx_http_copy_filter_module.o \
		src/http/ngx_http_copy_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_not_modified_filter_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_not_modified_filter_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_not_modified_filter_module.o \
		src/http/modules/ngx_http_not_modified_filter_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v2/ngx_http_v2.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2.o \
		src/http/v2/ngx_http_v2.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_table.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v2/ngx_http_v2_table.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_table.o \
		src/http/v2/ngx_http_v2_table.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_encode.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v2/ngx_http_v2_encode.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_encode.o \
		src/http/v2/ngx_http_v2_encode.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v2/ngx_http_v2_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v2/ngx_http_v2_module.o \
		src/http/v2/ngx_http_v2_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v3/ngx_http_v3.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3.o \
		src/http/v3/ngx_http_v3.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_encode.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v3/ngx_http_v3_encode.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_encode.o \
		src/http/v3/ngx_http_v3_encode.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_parse.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v3/ngx_http_v3_parse.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_parse.o \
		src/http/v3/ngx_http_v3_parse.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_table.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v3/ngx_http_v3_table.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_table.o \
		src/http/v3/ngx_http_v3_table.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_uni.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v3/ngx_http_v3_uni.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_uni.o \
		src/http/v3/ngx_http_v3_uni.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_request.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v3/ngx_http_v3_request.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_request.o \
		src/http/v3/ngx_http_v3_request.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/v3/ngx_http_v3_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/v3/ngx_http_v3_module.o \
		src/http/v3/ngx_http_v3_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_static_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_static_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_static_module.o \
		src/http/modules/ngx_http_static_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_autoindex_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_autoindex_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_autoindex_module.o \
		src/http/modules/ngx_http_autoindex_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_index_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_index_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_index_module.o \
		src/http/modules/ngx_http_index_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_mirror_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_mirror_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_mirror_module.o \
		src/http/modules/ngx_http_mirror_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_try_files_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_try_files_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_try_files_module.o \
		src/http/modules/ngx_http_try_files_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_auth_basic_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_auth_basic_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_auth_basic_module.o \
		src/http/modules/ngx_http_auth_basic_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_access_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_access_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_access_module.o \
		src/http/modules/ngx_http_access_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_limit_conn_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_limit_conn_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_limit_conn_module.o \
		src/http/modules/ngx_http_limit_conn_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_limit_req_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_limit_req_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_limit_req_module.o \
		src/http/modules/ngx_http_limit_req_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_geo_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_geo_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_geo_module.o \
		src/http/modules/ngx_http_geo_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_map_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_map_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_map_module.o \
		src/http/modules/ngx_http_map_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_split_clients_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_split_clients_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_split_clients_module.o \
		src/http/modules/ngx_http_split_clients_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_referer_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_referer_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_referer_module.o \
		src/http/modules/ngx_http_referer_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_rewrite_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_rewrite_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_rewrite_module.o \
		src/http/modules/ngx_http_rewrite_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_ssl_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_ssl_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_ssl_module.o \
		src/http/modules/ngx_http_ssl_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_proxy_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_proxy_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_proxy_module.o \
		src/http/modules/ngx_http_proxy_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_fastcgi_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_fastcgi_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_fastcgi_module.o \
		src/http/modules/ngx_http_fastcgi_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_uwsgi_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_uwsgi_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_uwsgi_module.o \
		src/http/modules/ngx_http_uwsgi_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_scgi_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_scgi_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_scgi_module.o \
		src/http/modules/ngx_http_scgi_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_grpc_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_grpc_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_grpc_module.o \
		src/http/modules/ngx_http_grpc_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_memcached_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_memcached_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_memcached_module.o \
		src/http/modules/ngx_http_memcached_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_empty_gif_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_empty_gif_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_empty_gif_module.o \
		src/http/modules/ngx_http_empty_gif_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_browser_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_browser_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_browser_module.o \
		src/http/modules/ngx_http_browser_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_flv_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_flv_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_flv_module.o \
		src/http/modules/ngx_http_flv_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_mp4_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_mp4_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_mp4_module.o \
		src/http/modules/ngx_http_mp4_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_hash_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_upstream_hash_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_hash_module.o \
		src/http/modules/ngx_http_upstream_hash_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_ip_hash_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_upstream_ip_hash_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_ip_hash_module.o \
		src/http/modules/ngx_http_upstream_ip_hash_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_least_conn_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_upstream_least_conn_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_least_conn_module.o \
		src/http/modules/ngx_http_upstream_least_conn_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_random_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_upstream_random_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_random_module.o \
		src/http/modules/ngx_http_upstream_random_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_keepalive_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_upstream_keepalive_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_keepalive_module.o \
		src/http/modules/ngx_http_upstream_keepalive_module.c


/home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_zone_module.o:	$(CORE_DEPS) $(HTTP_DEPS) \
	src/http/modules/ngx_http_upstream_zone_module.c
	$(CC) -c $(CFLAGS) $(CORE_INCS) $(HTTP_INCS) \
		-o /home/work/nginx1.28/nginx/.tmp/build/src/http/modules/ngx_http_upstream_zone_module.o \
		src/http/modules/ngx_http_upstream_zone_module.c


/home/work/nginx1.28/nginx/.tmp/pcre-8.38/pcre.h:	/home/work/nginx1.28/nginx/.tmp/pcre-8.38/Makefile

/home/work/nginx1.28/nginx/.tmp/pcre-8.38/Makefile:	/home/work/nginx1.28/nginx/.tmp/build/Makefile
	cd /home/work/nginx1.28/nginx/.tmp/pcre-8.38 \
	&& if [ -f Makefile ]; then $(MAKE) distclean; fi \
	&& CC="$(CC)" CFLAGS="-O2 -fomit-frame-pointer -pipe " \
	./configure --disable-shared 

/home/work/nginx1.28/nginx/.tmp/pcre-8.38/.libs/libpcre.a:	/home/work/nginx1.28/nginx/.tmp/pcre-8.38/Makefile
	cd /home/work/nginx1.28/nginx/.tmp/pcre-8.38 \
	&& $(MAKE) libpcre.la


/home/work/nginx1.28/nginx/.tmp/openssl-3.5.5/.openssl/include/openssl/ssl.h:	/home/work/nginx1.28/nginx/.tmp/build/Makefile
	cd /home/work/nginx1.28/nginx/.tmp/openssl-3.5.5 \
	&& if [ -f Makefile ]; then $(MAKE) clean; fi \
	&& ./config --prefix=/home/work/nginx1.28/nginx/.tmp/openssl-3.5.5/.openssl no-shared no-threads  \
	&& $(MAKE) \
	&& $(MAKE) install_sw LIBDIR=lib


/home/work/nginx1.28/nginx/.tmp/zlib-1.2.11/libz.a:	/home/work/nginx1.28/nginx/.tmp/build/Makefile
	cd /home/work/nginx1.28/nginx/.tmp/zlib-1.2.11 \
	&& $(MAKE) distclean \
	&& CFLAGS="-O2 -fomit-frame-pointer -pipe " CC="$(CC)" \
		./configure \
	&& $(MAKE) libz.a


manpage:	/home/work/nginx1.28/nginx/.tmp/build/nginx.8

/home/work/nginx1.28/nginx/.tmp/build/nginx.8:	man/nginx.8 /home/work/nginx1.28/nginx/.tmp/build/ngx_auto_config.h
	sed -e "s|%%PREFIX%%|..|" \
		-e "s|%%PID_PATH%%|../logs/nginx.pid|" \
		-e "s|%%CONF_PATH%%|../conf/nginx.conf|" \
		-e "s|%%ERROR_LOG_PATH%%|../logs/error.log|" \
		< man/nginx.8 > $@

install:	build 
	test -d '$(DESTDIR)..' || mkdir -p '$(DESTDIR)..'

	test -d '$(DESTDIR)../sbin' \
		|| mkdir -p '$(DESTDIR)../sbin'
	test ! -f '$(DESTDIR)../sbin/nginx' \
		|| mv '$(DESTDIR)../sbin/nginx' \
			'$(DESTDIR)../sbin/nginx.old'
	cp /home/work/nginx1.28/nginx/.tmp/build/nginx '$(DESTDIR)../sbin/nginx'

	test -d '$(DESTDIR)../conf' \
		|| mkdir -p '$(DESTDIR)../conf'

	cp conf/koi-win '$(DESTDIR)../conf'
	cp conf/koi-utf '$(DESTDIR)../conf'
	cp conf/win-utf '$(DESTDIR)../conf'

	test -f '$(DESTDIR)../conf/mime.types' \
		|| cp conf/mime.types '$(DESTDIR)../conf'
	cp conf/mime.types '$(DESTDIR)../conf/mime.types.default'

	test -f '$(DESTDIR)../conf/fastcgi_params' \
		|| cp conf/fastcgi_params '$(DESTDIR)../conf'
	cp conf/fastcgi_params \
		'$(DESTDIR)../conf/fastcgi_params.default'

	test -f '$(DESTDIR)../conf/fastcgi.conf' \
		|| cp conf/fastcgi.conf '$(DESTDIR)../conf'
	cp conf/fastcgi.conf '$(DESTDIR)../conf/fastcgi.conf.default'

	test -f '$(DESTDIR)../conf/uwsgi_params' \
		|| cp conf/uwsgi_params '$(DESTDIR)../conf'
	cp conf/uwsgi_params \
		'$(DESTDIR)../conf/uwsgi_params.default'

	test -f '$(DESTDIR)../conf/scgi_params' \
		|| cp conf/scgi_params '$(DESTDIR)../conf'
	cp conf/scgi_params \
		'$(DESTDIR)../conf/scgi_params.default'

	test -f '$(DESTDIR)../conf/nginx.conf' \
		|| cp conf/nginx.conf '$(DESTDIR)../conf/nginx.conf'
	cp conf/nginx.conf '$(DESTDIR)../conf/nginx.conf.default'

	test -d '$(DESTDIR)../logs' \
		|| mkdir -p '$(DESTDIR)../logs'

	test -d '$(DESTDIR)../logs' \
		|| mkdir -p '$(DESTDIR)../logs'

	test -d '$(DESTDIR)../html' \
		|| cp -R html '$(DESTDIR)..'

	test -d '$(DESTDIR)../logs' \
		|| mkdir -p '$(DESTDIR)../logs'
