all: $(OUT)/build-config.done $(OUT)/interactive/doc.done $(OUT)/interactive.done $(OUT)/dynamic.done $(OUT)/error.done $(OUT)/js.done $(OUT)/interface.done $(OUT)/instance.done $(OUT)/deprecation.done $(OUT)/debug/DBG.done $(OUT)/debug/heap.done $(OUT)/debug/memleak.done $(OUT)/debug/threads.done $(OUT)/list/list-builder.done $(OUT)/list/list.done $(OUT)/list/alist.done $(OUT)/list/plist.done $(OUT)/list/walist.done $(OUT)/list/random.done $(OUT)/iter/interface.done $(OUT)/iter/iterators.done $(OUT)/iter/macros.done $(OUT)/iter/api.done $(OUT)/iter.done $(OUT)/string/misc.done $(OUT)/string/path.done $(OUT)/string/utf8.done $(OUT)/string/stringer.done $(OUT)/string/uuid.done $(OUT)/string/symbol.done $(OUT)/cache.done $(OUT)/sync/rwlock.done $(OUT)/sync/spinlock.done $(OUT)/sync/threads.done $(OUT)/net/address/types.done $(OUT)/net/address/parser.done $(OUT)/net/address/stringer.done $(OUT)/net/address/resolver.done $(OUT)/net/address/serde.done $(OUT)/net/address/api.done $(OUT)/net/address.done $(OUT)/net/netip.done $(OUT)/ffi.done $(OUT)/ffi-test-support.done $(OUT)/os/error.done $(OUT)/os/device.done $(OUT)/os/file.done $(OUT)/os/fcntl.done $(OUT)/os/flock.done $(OUT)/os/shared-memory.done $(OUT)/os/pipe.done $(OUT)/os/time.done $(OUT)/os/sockaddr.done $(OUT)/os/socket.done $(OUT)/os/sockopt.done $(OUT)/os/hostname.done $(OUT)/os/memory-native.done $(OUT)/os/memory.done $(OUT)/os/pid.done $(OUT)/os/pty.done $(OUT)/os/process-native.done $(OUT)/os/process.done $(OUT)/os/exec.done $(OUT)/os/signal.done $(OUT)/os/signal-test-support.done $(OUT)/os/signal-handler.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/io/interface/msg.done $(OUT)/io/interface/socket.done $(OUT)/io/interface.done $(OUT)/io/bio/types.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/input.done $(OUT)/io/bio/output.done $(OUT)/io/bio/reader.done $(OUT)/io/bio/writer.done $(OUT)/io/bio/delimited.done $(OUT)/io/bio/memory.done $(OUT)/io/bio/srcsnk.done $(OUT)/io/bio/port.done $(OUT)/io/bio/api.done $(OUT)/io/msg/util.done $(OUT)/io/msg/writer.done $(OUT)/io/msg/reader.done $(OUT)/io/msg/api.done $(OUT)/io/file.done $(OUT)/io/tempfile.done $(OUT)/io/util.done $(OUT)/io/counter.done $(OUT)/io/delimited.done $(OUT)/io/detachable.done $(OUT)/io/dummy.done $(OUT)/io/socket/types.done $(OUT)/io/socket/sockaddr.done $(OUT)/io/socket/socket.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/client.done $(OUT)/io/socket/stream.done $(OUT)/io/socket/server.done $(OUT)/io/socket/datagram.done $(OUT)/io/socket/api.done $(OUT)/io/api.done $(OUT)/io.done $(OUT)/vector/hvector.done $(OUT)/serde/interface.done $(OUT)/serde/util.done $(OUT)/serde/scan.done $(OUT)/serde/scanner.done $(OUT)/serde/serialize.done $(OUT)/serde/deserialize.done $(OUT)/serde/interned.done $(OUT)/serde/binary.done $(OUT)/serde/marshal.done $(OUT)/serde/unmarshal.done $(OUT)/serde/serde-test-support.done $(OUT)/format/ascii.done $(OUT)/format/format-string.done $(OUT)/format/env.done $(OUT)/format/ioutil.done $(OUT)/format/float.done $(OUT)/format/writer.done $(OUT)/format/reader.done $(OUT)/format/io.done $(OUT)/format/format.done $(OUT)/format/pretty.done $(OUT)/format/api.done $(OUT)/format.done $(OUT)/assert.done $(OUT)/time/time.done $(OUT)/time/timeout.done $(OUT)/time/serde.done $(OUT)/time/precise.done $(OUT)/time/calendar.done $(OUT)/time/date.done $(OUT)/time/duration.done $(OUT)/sync/atom.done $(OUT)/sync/channel.done $(OUT)/sync/completion.done $(OUT)/sync/barrier.done $(OUT)/sync/wg.done $(OUT)/make.done $(OUT)/build-script.done $(OUT)/test/base.done $(OUT)/test/unit.done $(OUT)/test.done $(OUT)/values.done $(OUT)/func.done $(OUT)/shuffle.done $(OUT)/stxparam.done $(OUT)/six.done $(OUT)/hash/types.done $(OUT)/hash/misc.done $(OUT)/struct/deque.done $(OUT)/struct/lru.done $(OUT)/struct/option.done $(OUT)/struct/queue.done $(OUT)/struct/pqueue.done $(OUT)/struct/rbtree.done $(OUT)/struct/dag.done $(OUT)/cli/getopt.done $(OUT)/cli/multicall.done $(OUT)/cli/print-exit.done $(OUT)/cli/shell.done $(OUT)/text/rx.done $(OUT)/text/glob.done $(OUT)/text/diff.done $(OUT)/text/parser/char-set.done $(OUT)/text/parser/base.done $(OUT)/text/parser/ll1.done $(OUT)/text/template.done $(OUT)/text/include.done $(OUT)/text/parser/ebnf/stream.done $(OUT)/text/parser/ebnf/rlang.done $(OUT)/text/parser/ebnf/lexer.done $(OUT)/text/parser/ebnf/defparser.done $(OUT)/text/parser/ebnf/rx-parser.done $(OUT)/text/parser/ebnf/deflexer.done $(OUT)/text/parser/ebnf/lang-reader.done $(OUT)/text/parser/ebnf/lang.done $(OUT)/text/parser/ebnf.done $(OUT)/monad/interface.done $(OUT)/monad/identity.done $(OUT)/monad/syntax.done $(OUT)/monad/list.done $(OUT)/monad/transformer.done $(OUT)/monad/state.done $(OUT)/monad/error.done $(OUT)/monad/maybe.done $(OUT)/monad/reader.done $(OUT)/monad/writer.done $(OUT)/monad/cont.done $(OUT)/monad/util.done $(OUT)/monad.done $(OUT)/text/parsec/interface.done $(OUT)/text/parsec/stream.done $(OUT)/text/parsec/transformer.done $(OUT)/text/parsec/combinators.done $(OUT)/text/parsec/char.done $(OUT)/text/parsec/run.done $(OUT)/text/parsec/syntax.done $(OUT)/text/parsec.done $(OUT)/encoding/protobuf/io.done $(OUT)/encoding/protobuf/macros.done $(OUT)/encoding/protobuf/grammar.done $(OUT)/encoding/protobuf/lang.done $(OUT)/crypto/libcrypto.done $(OUT)/crypto/evp.done $(OUT)/crypto/error.done $(OUT)/crypto/random.done $(OUT)/crypto/digest.done $(OUT)/crypto/cipher.done $(OUT)/crypto/pkey.done $(OUT)/crypto/kdf.done $(OUT)/crypto/hmac.done $(OUT)/net/waf/seclang.done $(OUT)/net/waf/tables.done $(OUT)/net/waf/transform.done $(OUT)/net/waf/libinjection-data.done $(OUT)/net/waf/libinjection.done $(OUT)/net/waf/collection.done $(OUT)/net/waf/transaction.done $(OUT)/net/waf/body.done $(OUT)/net/waf/operator.done $(OUT)/net/waf/rule.done $(OUT)/net/waf/url.done $(OUT)/net/waf.done $(OUT)/net/ssl/libssl.done $(OUT)/net/ssl/error.done $(OUT)/net/ssl/error-test-support.done $(OUT)/net/ssl/authority.done $(OUT)/net/ssl/interface.done $(OUT)/net/ssl/socket.done $(OUT)/net/ssl/client.done $(OUT)/net/ssl/server.done $(OUT)/net/ssl/api.done $(OUT)/net/ssl.done $(OUT)/net/smtp/interface.done $(OUT)/net/smtp/data.done $(OUT)/net/smtp/session.done $(OUT)/net/smtp/client.done $(OUT)/net/smtp/connection.done $(OUT)/net/smtp/auth.done $(OUT)/net/smtp/headers.done $(OUT)/net/smtp/api.done $(OUT)/net/smtp.done $(OUT)/net/socks/interface.done $(OUT)/net/socks/client.done $(OUT)/net/socks/server.done $(OUT)/net/socks/api.done $(OUT)/net/socks.done $(OUT)/encoding/base64.done $(OUT)/encoding/base32.done $(OUT)/encoding/base58.done $(OUT)/encoding/hex.done $(OUT)/encoding/json/env.done $(OUT)/encoding/json/writer.done $(OUT)/encoding/json/reader.done $(OUT)/encoding/json/io.done $(OUT)/encoding/json/util.done $(OUT)/encoding/json/api.done $(OUT)/encoding/json.done $(OUT)/encoding/csv.done $(OUT)/vector/u8vector.done $(OUT)/encoding/utf16.done $(OUT)/encoding/utf32.done $(OUT)/encoding/utf8.done $(OUT)/vector/extensible.done $(OUT)/vector/vector.done $(OUT)/number/flonum.done $(OUT)/number/misc.done $(OUT)/number/prime.done $(OUT)/number/decimal.done $(OUT)/number/writer.done $(OUT)/misc/process.done $(OUT)/misc/ports.done $(OUT)/shell.done $(OUT)/source.done $(OUT)/encoding/zlib.done $(OUT)/net/uri.done $(OUT)/net/url.done $(OUT)/net/http/common/ioutil.done $(OUT)/net/http/common/chunked.done $(OUT)/net/http/client/request.done $(OUT)/net/http/client/methods.done $(OUT)/net/http/client/util.done $(OUT)/net/http/client/api.done $(OUT)/net/http/client.done $(OUT)/net/request.done $(OUT)/log/interface.done $(OUT)/log/level.done $(OUT)/log/proto.done $(OUT)/log/macros.done $(OUT)/log/console.done $(OUT)/log/system.done $(OUT)/log/user.done $(OUT)/log/format.done $(OUT)/log/default.done $(OUT)/log/rotate.done $(OUT)/log/compress.done $(OUT)/log/api.done $(OUT)/log.done $(OUT)/net/repl.done $(OUT)/net/mime/struct.done $(OUT)/net/mime/types.done $(OUT)/net/mime/file.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/status.done $(OUT)/net/http/server/handlers/empty.done $(OUT)/net/http/server/handlers/file.done $(OUT)/net/http/server/handlers/directory.done $(OUT)/net/http/server/handlers/closure.done $(OUT)/net/http/server/handlers/proxy.done $(OUT)/net/http/server/handlers/rate-limit.done $(OUT)/net/http/server/handlers/ban.done $(OUT)/net/http/server/handlers/waf.done $(OUT)/net/http/server/mux/static.done $(OUT)/net/http/server/request.done $(OUT)/net/http/server/server.done $(OUT)/net/http/server/api.done $(OUT)/net/http/server.done $(OUT)/net/http/server/mux/dynamic.done $(OUT)/net/http/server/log.done $(OUT)/net/websocket/interface.done $(OUT)/net/websocket/socket.done $(OUT)/net/websocket/client.done $(OUT)/net/websocket/server.done $(OUT)/net/websocket/api.done $(OUT)/net/websocket.done $(OUT)/net/json-rpc.done $(OUT)/net/sasl.done $(OUT)/db/interface.done $(OUT)/db/cache.done $(OUT)/db/db.done $(OUT)/db/schema.done $(OUT)/db/connpool.done $(OUT)/db/query.done $(OUT)/db/postgresql-driver.done $(OUT)/db/postgresql.done $(OUT)/actor/message.done $(OUT)/actor/host.done $(OUT)/actor/state.done $(OUT)/actor/interaction.done $(OUT)/actor/proto.done $(OUT)/actor/serde.done $(OUT)/actor/api.done $(OUT)/actor.done $(OUT)/ensemble/ucan/interface.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/util.done $(OUT)/ensemble/ucan/signing.done $(OUT)/ensemble/ucan/cap.done $(OUT)/ensemble/ucan/ext.done $(OUT)/ensemble/auth.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/host/thread.done $(OUT)/ensemble/address.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/addrbook/codec.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/resolver/util.done $(OUT)/ensemble/host/resolver/proto.done $(OUT)/ensemble/host/resolver/test-support.done $(OUT)/ensemble/host/publisher/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/supervisor/proto.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/util.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/proto/transfer.done $(OUT)/ensemble/host/components.done $(OUT)/ensemble/host/network.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/host/codec.done $(OUT)/ensemble/host/output.done $(OUT)/ensemble/host/input.done $(OUT)/ensemble/host/auth.done $(OUT)/ensemble/host/proto.done $(OUT)/ensemble/host/base.done $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/capacity.done $(OUT)/ensemble/network/log.done $(OUT)/ensemble/network/thread.done $(OUT)/ensemble/network/listener.done $(OUT)/ensemble/network/wire.done $(OUT)/ensemble/network/auth.done $(OUT)/ensemble/network/handshake.done $(OUT)/ensemble/network/connector.done $(OUT)/ensemble/network/network.done $(OUT)/ensemble/network/stream.done $(OUT)/ensemble/network/connection.done $(OUT)/ensemble/network/renewal.done $(OUT)/ensemble/network/interface.done $(OUT)/ensemble/network/snapshot.done $(OUT)/ensemble/network/tls.done $(OUT)/ensemble/network.done $(OUT)/ensemble/keystore/interface.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/keystore/store.done $(OUT)/ensemble/keystore/memory.done $(OUT)/ensemble/keystore/persistent.done $(OUT)/ensemble/keystore/api.done $(OUT)/ensemble/keystore.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/server/capabilities.done $(OUT)/ensemble/config.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/client/config.done $(OUT)/ensemble/client/util.done $(OUT)/ensemble/agent/proto.done $(OUT)/ensemble/agent.done $(OUT)/ensemble/agent/stores.done $(OUT)/ensemble/agent/server.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/client.done $(OUT)/ensemble/svc/sys/cap/proto.done $(OUT)/ensemble/svc/sys/cap/client.done $(OUT)/ensemble/svc/sys/cap/service.done $(OUT)/ensemble/svc/sys/cap.done $(OUT)/ensemble/svc/sys/control/interface.done $(OUT)/ensemble/svc/sys/control/proto.done $(OUT)/ensemble/svc/sys/control/client.done $(OUT)/ensemble/svc/sys/control/service.done $(OUT)/ensemble/svc/sys/control.done $(OUT)/ensemble/svc/sys/fs/interface.done $(OUT)/ensemble/svc/sys/fs/proto.done $(OUT)/ensemble/svc/sys/fs/files.done $(OUT)/ensemble/svc/sys/fs/client.done $(OUT)/ensemble/svc/sys/fs/service.done $(OUT)/ensemble/svc/sys/fs.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/ensemble/svc/sys/loader/proto.done $(OUT)/ensemble/svc/sys/loader/files.done $(OUT)/ensemble/svc/sys/loader/runtime.done $(OUT)/ensemble/svc/sys/loader/client.done $(OUT)/ensemble/svc/sys/loader/service.done $(OUT)/ensemble/svc/sys/loader.done $(OUT)/ensemble/svc/sys/resolver/interface.done $(OUT)/ensemble/svc/sys/resolver/proto.done $(OUT)/ensemble/svc/sys/resolver/client.done $(OUT)/ensemble/svc/sys/resolver/service.done $(OUT)/ensemble/svc/sys/resolver.done $(OUT)/ensemble/svc/sys/inspect/interface.done $(OUT)/ensemble/svc/sys/inspect/proto.done $(OUT)/ensemble/svc/sys/inspect/client.done $(OUT)/ensemble/svc/sys/inspect/snapshot.done $(OUT)/ensemble/svc/sys/inspect/service.done $(OUT)/ensemble/svc/sys/inspect.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/exec/proto.done $(OUT)/ensemble/svc/sys/exec/output.done $(OUT)/ensemble/svc/sys/exec/attachment.done $(OUT)/ensemble/svc/sys/exec/bootstrap.done $(OUT)/ensemble/svc/sys/exec/podman.done $(OUT)/ensemble/svc/sys/exec/owner.done $(OUT)/ensemble/svc/sys/exec/group.done $(OUT)/ensemble/svc/sys/exec/service.done $(OUT)/ensemble/svc/sys/exec/client.done $(OUT)/ensemble/svc/sys/exec.done $(OUT)/ensemble/client/shell.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/ensemble/svc/sys/repl/proto.done $(OUT)/ensemble/svc/sys/repl/code.done $(OUT)/ensemble/svc/sys/repl/console.done $(OUT)/ensemble/svc/sys/repl/inspect.done $(OUT)/ensemble/svc/sys/repl/eval.done $(OUT)/ensemble/svc/sys/repl/session.done $(OUT)/ensemble/svc/sys/repl/service.done $(OUT)/ensemble/svc/sys/repl/client.done $(OUT)/ensemble/client/modules.done $(OUT)/ensemble/server/definition.done $(OUT)/ensemble/server/lang.done $(OUT)/ensemble/server/release.done $(OUT)/ensemble/server/bundle.done $(OUT)/ensemble/client/repl/modules.done $(OUT)/ensemble/client/repl/logs.done $(OUT)/ensemble/client/repl/memory.done $(OUT)/ensemble/client/repl.done $(OUT)/ensemble/svc/sys/repl.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/ensemble/svc/sys/logger/files.done $(OUT)/ensemble/svc/sys/logger/proto.done $(OUT)/ensemble/svc/sys/logger/search.done $(OUT)/ensemble/svc/sys/logger/stream.done $(OUT)/ensemble/svc/sys/logger/client.done $(OUT)/ensemble/svc/sys/logger/service.done $(OUT)/ensemble/svc/sys/logger.done $(OUT)/ensemble/svc/app/httpd.done $(OUT)/ensemble/client/console.done $(OUT)/db/sqlite-driver.done $(OUT)/db/sqlite.done $(OUT)/ensemble/host/addrbook/db.done $(OUT)/ensemble/host/addrbook/api.done $(OUT)/ensemble/host/addrbook.done $(OUT)/ensemble/host/resolver/resolver.done $(OUT)/ensemble/host/resolver/api.done $(OUT)/ensemble/host/resolver.done $(OUT)/ensemble/host/sender.done $(OUT)/ensemble/host/publisher/publisher.done $(OUT)/ensemble/host/supervisor/supervisor.done $(OUT)/ensemble/host/host.done $(OUT)/ensemble/host/api.done $(OUT)/ensemble/host.done $(OUT)/ensemble/ucan/db.done $(OUT)/ensemble/ucan/context.done $(OUT)/ensemble/server/util.done $(OUT)/ensemble/server/server.done $(OUT)/ensemble/server/runner.done $(OUT)/ensemble/server/subserver.done $(OUT)/ensemble/server/local-runner.done $(OUT)/ensemble/server/deploy.done $(OUT)/ensemble/server.done $(OUT)/db.done $(OUT)/encoding/multibase.done $(OUT)/text/markup/sxml/print.done $(OUT)/text/markup/sxml/ssax.done $(OUT)/text/markup/sxml/sxpath.done $(OUT)/text/markup/sxml/xml.done $(OUT)/text/markup/sxml/sxml-inf.done $(OUT)/text/markup/sxml/html/parser.done $(OUT)/text/markup/sxml.done $(OUT)/text/markup/scan-input.done $(OUT)/text/markup/input.done $(OUT)/text/markup/output.done $(OUT)/text/markup/sink.done $(OUT)/text/markup/xml/node.done $(OUT)/text/markup/xml/scanner.done $(OUT)/text/markup/xml/types.done $(OUT)/text/markup/xml/reader.done $(OUT)/text/markup/xml/emitter.done $(OUT)/text/markup/xml/writer.done $(OUT)/text/markup/xml.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/html/atoms.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/html/types.done $(OUT)/text/markup/html/entities.done $(OUT)/text/markup/html/scanner.done $(OUT)/text/markup/html/tokenizer.done $(OUT)/text/markup/html/builder.done $(OUT)/text/markup/html/reader.done $(OUT)/text/markup/html/emitter.done $(OUT)/text/markup/html/writer.done $(OUT)/text/markup/html.done $(OUT)/text/markup/base/ast.done $(OUT)/text/markup/base/text.done $(OUT)/text/markup/base/document.done $(OUT)/text/markup/djot/ast.done $(OUT)/text/markup/djot/attributes.done $(OUT)/text/markup/djot/inline.done $(OUT)/text/markup/djot/block.done $(OUT)/text/markup/djot/parse.done $(OUT)/text/markup/base/render.done $(OUT)/text/markup/djot/api.done $(OUT)/text/markup/djot.done $(OUT)/text/markup/md/ast.done $(OUT)/text/markup/md/dialect.done $(OUT)/text/markup/md/inline.done $(OUT)/text/markup/md/block.done $(OUT)/text/markup/md.done $(OUT)/text/markup/txi/ast.done $(OUT)/text/markup/txi/parse.done $(OUT)/text/markup/txi.done $(OUT)/net/s3/interface.done $(OUT)/net/s3/sigv4.done $(OUT)/net/s3/response.done $(OUT)/net/s3/client.done $(OUT)/net/s3.done $(OUT)/text/markup/tal/reader.done $(OUT)/text/markup/tal/compiler.done $(OUT)/text/markup/tal/runtime.done $(OUT)/text/markup/tal.done
$(OUT)/build-config.done: 
	@./gxc1.sh build-config
$(OUT)/interactive/doc.done: 
	@./gxc1.sh interactive/doc
$(OUT)/interactive.done: $(OUT)/interactive/doc.done
	@./gxc1.sh interactive
$(OUT)/dynamic.done: 
	@./gxc1.sh dynamic
$(OUT)/error.done: 
	@./gxc1.sh error
$(OUT)/js.done: 
	@./gxc1.sh js
$(OUT)/interface.done: 
	@./gxc1.sh interface
$(OUT)/instance.done: 
	@./gxc1.sh instance
$(OUT)/deprecation.done: 
	@./gxc1.sh deprecation
$(OUT)/debug/DBG.done: 
	@./gxc1.sh debug/DBG
$(OUT)/debug/heap.done: $(OUT)/sync/threads.done
	@./gxc1.sh debug/heap -include-gambit-sharp
$(OUT)/debug/memleak.done: $(OUT)/debug/heap.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/time/time.done
	@./gxc1.sh debug/memleak
$(OUT)/debug/threads.done: $(OUT)/sync/threads.done
	@./gxc1.sh debug/threads -include-gambit-sharp
$(OUT)/list/list-builder.done: 
	@./gxc1.sh list/list-builder
$(OUT)/list/list.done: $(OUT)/error.done $(OUT)/list/list-builder.done
	@./gxc1.sh list/list
$(OUT)/list/alist.done: $(OUT)/error.done
	@./gxc1.sh list/alist
$(OUT)/list/plist.done: $(OUT)/error.done
	@./gxc1.sh list/plist
$(OUT)/list/walist.done: $(OUT)/error.done $(OUT)/interface.done
	@./gxc1.sh list/walist
$(OUT)/list/random.done: 
	@./gxc1.sh list/random
$(OUT)/iter/interface.done: 
	@./gxc1.sh iter/interface
$(OUT)/iter/iterators.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/iter/interface.done
	@./gxc1.sh iter/iterators
$(OUT)/iter/macros.done: $(OUT)/interface.done $(OUT)/iter/interface.done $(OUT)/iter/iterators.done $(OUT)/list/list-builder.done
	@./gxc1.sh iter/macros
$(OUT)/iter/api.done: $(OUT)/iter/interface.done $(OUT)/iter/iterators.done $(OUT)/iter/macros.done
	@./gxc1.sh iter/api
$(OUT)/iter.done: $(OUT)/iter/api.done
	@./gxc1.sh iter
$(OUT)/string/misc.done: $(OUT)/iter.done
	@./gxc1.sh string/misc
$(OUT)/string/path.done: $(OUT)/list/list.done $(OUT)/string/misc.done
	@./gxc1.sh string/path
$(OUT)/string/utf8.done: 
	@./gxc1.sh string/utf8
$(OUT)/string/stringer.done: $(OUT)/format.done $(OUT)/interface.done
	@./gxc1.sh string/stringer
$(OUT)/string/uuid.done: $(OUT)/crypto/digest.done $(OUT)/crypto/random.done $(OUT)/encoding/hex.done $(OUT)/error.done $(OUT)/number/misc.done $(OUT)/text/rx.done
	@./gxc1.sh string/uuid
$(OUT)/string/symbol.done: 
	@./gxc1.sh string/symbol
$(OUT)/cache.done: $(OUT)/interface.done $(OUT)/iter.done $(OUT)/sync/spinlock.done
	@./gxc1.sh cache
$(OUT)/sync/rwlock.done: $(OUT)/error.done $(OUT)/interface.done
	@./gxc1.sh sync/rwlock
$(OUT)/sync/spinlock.done: 
	@./gxc1.sh sync/spinlock
$(OUT)/sync/threads.done: $(OUT)/error.done
	@./gxc1.sh sync/threads
$(OUT)/net/address/types.done: $(OUT)/os/sockaddr.done $(OUT)/string/utf8.done
	@./gxc1.sh net/address/types
$(OUT)/net/address/parser.done: $(OUT)/error.done $(OUT)/net/address/types.done $(OUT)/text/rx.done
	@./gxc1.sh net/address/parser
$(OUT)/net/address/stringer.done: $(OUT)/encoding/hex.done $(OUT)/format/ascii.done $(OUT)/interface.done $(OUT)/net/address/types.done $(OUT)/string/stringer.done
	@./gxc1.sh net/address/stringer
$(OUT)/net/address/resolver.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/list/random.done $(OUT)/net/address/stringer.done $(OUT)/net/address/types.done $(OUT)/string/stringer.done
	@./gxc1.sh net/address/resolver
$(OUT)/net/address/serde.done: $(OUT)/net/address/types.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh net/address/serde
$(OUT)/net/address/api.done: $(OUT)/net/address/parser.done $(OUT)/net/address/resolver.done $(OUT)/net/address/serde.done $(OUT)/net/address/stringer.done $(OUT)/net/address/types.done
	@./gxc1.sh net/address/api
$(OUT)/net/address.done: $(OUT)/net/address/api.done
	@./gxc1.sh net/address
$(OUT)/net/netip.done: $(OUT)/error.done $(OUT)/net/address/parser.done $(OUT)/net/address/stringer.done $(OUT)/net/address/types.done $(OUT)/string/stringer.done $(OUT)/text/rx.done
	@./gxc1.sh net/netip
$(OUT)/ffi.done: $(OUT)/error.done
	@./gxc1.sh ffi
$(OUT)/ffi-test-support.done: $(OUT)/ffi.done
	@./gxc1.sh ffi-test-support
$(OUT)/os/error.done: $(OUT)/error.done $(OUT)/ffi.done
	@./gxc1.sh os/error
$(OUT)/os/device.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/error.done $(OUT)/time/timeout.done
	@./gxc1.sh os/device -include-gambit-sharp
$(OUT)/os/file.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/fcntl.done
	@./gxc1.sh os/file -cc-options '-D_LARGEFILE64_SOURCE'
$(OUT)/os/fcntl.done: $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/error.done
	@./gxc1.sh os/fcntl
$(OUT)/os/flock.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/fcntl.done $(OUT)/os/file.done $(OUT)/time/timeout.done
	@./gxc1.sh os/flock
$(OUT)/os/shared-memory.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/error.done
	@./gxc1.sh os/shared-memory
$(OUT)/os/pipe.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/fcntl.done $(OUT)/os/file.done
	@./gxc1.sh os/pipe -cc-options '-D _GNU_SOURCE'
$(OUT)/os/time.done: $(OUT)/ffi.done $(OUT)/os/error.done
	@./gxc1.sh os/time
$(OUT)/os/sockaddr.done: $(OUT)/ffi.done $(OUT)/os/error.done
	@./gxc1.sh os/sockaddr
$(OUT)/os/socket.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/fcntl.done $(OUT)/os/sockaddr.done
	@./gxc1.sh os/socket -cc-options '-D _GNU_SOURCE'
$(OUT)/os/sockopt.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/socket.done $(OUT)/os/time.done
	@./gxc1.sh os/sockopt
$(OUT)/os/hostname.done: $(OUT)/ffi.done
	@./gxc1.sh os/hostname
$(OUT)/os/memory-native.done: $(OUT)/ffi.done $(OUT)/os/error.done
	@./gxc1.sh os/memory-native
$(OUT)/os/memory.done: $(OUT)/error.done $(OUT)/string/misc.done
	@./gxc1.sh os/memory
$(OUT)/os/pid.done: $(OUT)/ffi.done
	@./gxc1.sh os/pid
$(OUT)/os/pty.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/fcntl.done $(OUT)/os/file.done
	@./gxc1.sh os/pty -cc-options '-D_GNU_SOURCE'
$(OUT)/os/process-native.done: $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/file.done
	@./gxc1.sh os/process-native -cc-options '-D_GNU_SOURCE'
$(OUT)/os/process.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/file.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/file.done $(OUT)/os/process-native.done $(OUT)/os/pty.done $(OUT)/os/signal.done $(OUT)/sync/threads.done $(OUT)/vector/u8vector.done
	@./gxc1.sh os/process
$(OUT)/os/exec.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/error.done
	@./gxc1.sh os/exec -cc-options '-D_GNU_SOURCE'
$(OUT)/os/signal.done: $(OUT)/ffi.done $(OUT)/os/error.done
	@./gxc1.sh os/signal
$(OUT)/os/signal-test-support.done: $(OUT)/ffi.done $(OUT)/os/error.done
	@./gxc1.sh os/signal-test-support
$(OUT)/os/signal-handler.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/signal.done $(OUT)/time/timeout.done
	@./gxc1.sh os/signal-handler
$(OUT)/io/interface/base.done: 
	@./gxc1.sh io/interface/base
$(OUT)/io/interface/bio.done: $(OUT)/io/interface/base.done
	@./gxc1.sh io/interface/bio
$(OUT)/io/interface/msg.done: $(OUT)/error.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/interface/msg
$(OUT)/io/interface/socket.done: $(OUT)/io/interface/base.done $(OUT)/net/address/types.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh io/interface/socket
$(OUT)/io/interface.done: $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/io/interface/msg.done $(OUT)/io/interface/socket.done
	@./gxc1.sh io/interface
$(OUT)/io/bio/types.done: $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/types
$(OUT)/io/bio/buffer.done: $(OUT)/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/buffer
$(OUT)/io/bio/macros.done: $(OUT)/error.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/macros
$(OUT)/io/bio/cache.done: $(OUT)/cache.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/iter.done $(OUT)/sync/spinlock.done
	@./gxc1.sh io/bio/cache
$(OUT)/io/bio/input.done: $(OUT)/error.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/input
$(OUT)/io/bio/output.done: $(OUT)/error.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/output
$(OUT)/io/bio/reader.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/delimited.done $(OUT)/io/bio/input.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/reader
$(OUT)/io/bio/writer.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/output.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/writer
$(OUT)/io/bio/delimited.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/input.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/delimited
$(OUT)/io/bio/memory.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/delimited.done $(OUT)/io/bio/input.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/output.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/memory
$(OUT)/io/bio/srcsnk.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/delimited.done $(OUT)/io/bio/input.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/output.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/srcsnk
$(OUT)/io/bio/port.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/delimited.done $(OUT)/io/bio/input.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/output.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/iter.done
	@./gxc1.sh io/bio/port
$(OUT)/io/bio/api.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/delimited.done $(OUT)/io/bio/input.done $(OUT)/io/bio/macros.done $(OUT)/io/bio/memory.done $(OUT)/io/bio/output.done $(OUT)/io/bio/port.done $(OUT)/io/bio/reader.done $(OUT)/io/bio/srcsnk.done $(OUT)/io/bio/types.done $(OUT)/io/bio/writer.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh io/bio/api
$(OUT)/io/msg/util.done: $(OUT)/error.done
	@./gxc1.sh io/msg/util
$(OUT)/io/msg/writer.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/cache.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/io/interface/msg.done $(OUT)/io/msg/util.done $(OUT)/vector/u8vector.done
	@./gxc1.sh io/msg/writer
$(OUT)/io/msg/reader.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/cache.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/io/interface/msg.done $(OUT)/io/msg/util.done $(OUT)/vector/u8vector.done
	@./gxc1.sh io/msg/reader
$(OUT)/io/msg/api.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/msg/reader.done $(OUT)/io/msg/util.done $(OUT)/io/msg/writer.done
	@./gxc1.sh io/msg/api
$(OUT)/io/file.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/os/device.done $(OUT)/os/fcntl.done $(OUT)/os/file.done $(OUT)/os/flock.done $(OUT)/time/timeout.done
	@./gxc1.sh io/file
$(OUT)/io/tempfile.done: $(OUT)/crypto/random.done $(OUT)/encoding/base64.done $(OUT)/io/file.done $(OUT)/os/device.done $(OUT)/os/fcntl.done $(OUT)/os/file.done
	@./gxc1.sh io/tempfile
$(OUT)/io/util.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/port.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/iter.done
	@./gxc1.sh io/util
$(OUT)/io/counter.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/dummy.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done
	@./gxc1.sh io/counter
$(OUT)/io/delimited.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/delimited.done $(OUT)/io/bio/types.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done
	@./gxc1.sh io/delimited
$(OUT)/io/detachable.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/buffer.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done
	@./gxc1.sh io/detachable
$(OUT)/io/dummy.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done
	@./gxc1.sh io/dummy
$(OUT)/io/socket/types.done: $(OUT)/net/address.done $(OUT)/os/socket.done $(OUT)/sync/rwlock.done $(OUT)/time/timeout.done
	@./gxc1.sh io/socket/types
$(OUT)/io/socket/sockaddr.done: $(OUT)/error.done $(OUT)/net/address/types.done $(OUT)/os/sockaddr.done $(OUT)/os/socket.done
	@./gxc1.sh io/socket/sockaddr
$(OUT)/io/socket/socket.done: $(OUT)/error.done $(OUT)/io/socket/sockaddr.done $(OUT)/io/socket/types.done $(OUT)/net/address/types.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/sockaddr.done $(OUT)/os/socket.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh io/socket/socket
$(OUT)/io/socket/basic.done: $(OUT)/error.done $(OUT)/io/socket/sockaddr.done $(OUT)/io/socket/types.done $(OUT)/net/address/types.done $(OUT)/os/device.done $(OUT)/os/sockaddr.done $(OUT)/os/socket.done $(OUT)/os/sockopt.done $(OUT)/sync/rwlock.done $(OUT)/time/timeout.done
	@./gxc1.sh io/socket/basic
$(OUT)/io/socket/client.done: $(OUT)/error.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/types.done $(OUT)/os/error.done $(OUT)/os/socket.done $(OUT)/sync/rwlock.done
	@./gxc1.sh io/socket/client
$(OUT)/io/socket/stream.done: $(OUT)/error.done $(OUT)/io/interface.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/client.done $(OUT)/io/socket/types.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/socket.done $(OUT)/sync/rwlock.done
	@./gxc1.sh io/socket/stream
$(OUT)/io/socket/server.done: $(OUT)/error.done $(OUT)/io/interface.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/types.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/socket.done $(OUT)/os/sockopt.done $(OUT)/sync/rwlock.done
	@./gxc1.sh io/socket/server
$(OUT)/io/socket/datagram.done: $(OUT)/error.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/sockaddr.done $(OUT)/io/socket/types.done $(OUT)/net/address.done $(OUT)/os/error.done $(OUT)/os/sockaddr.done $(OUT)/os/socket.done $(OUT)/sync/rwlock.done
	@./gxc1.sh io/socket/datagram
$(OUT)/io/socket/api.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/client.done $(OUT)/io/socket/datagram.done $(OUT)/io/socket/server.done $(OUT)/io/socket/sockaddr.done $(OUT)/io/socket/socket.done $(OUT)/io/socket/stream.done $(OUT)/io/socket/types.done $(OUT)/net/address.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/socket.done $(OUT)/os/sockopt.done $(OUT)/sync/rwlock.done $(OUT)/time/timeout.done
	@./gxc1.sh io/socket/api
$(OUT)/io/api.done: $(OUT)/io/bio/api.done $(OUT)/io/counter.done $(OUT)/io/delimited.done $(OUT)/io/detachable.done $(OUT)/io/dummy.done $(OUT)/io/file.done $(OUT)/io/interface.done $(OUT)/io/msg/api.done $(OUT)/io/socket/api.done $(OUT)/io/tempfile.done $(OUT)/io/util.done
	@./gxc1.sh io/api
$(OUT)/io.done: $(OUT)/io/api.done
	@./gxc1.sh io
$(OUT)/vector/hvector.done: 
	@./gxc1.sh vector/hvector
$(OUT)/serde/interface.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/interface.done $(OUT)/serde/scan.done
	@./gxc1.sh serde/interface
$(OUT)/serde/util.done: $(OUT)/error.done
	@./gxc1.sh serde/util
$(OUT)/serde/scan.done: $(OUT)/error.done $(OUT)/interface.done
	@./gxc1.sh serde/scan
$(OUT)/serde/scanner.done: $(OUT)/interface.done $(OUT)/serde/scan.done
	@./gxc1.sh serde/scanner
$(OUT)/serde/serialize.done: $(OUT)/io/bio/api.done $(OUT)/io/bio/macros.done $(OUT)/io/interface.done $(OUT)/serde/interface.done $(OUT)/serde/scan.done $(OUT)/serde/scanner.done
	@./gxc1.sh serde/serialize
$(OUT)/serde/deserialize.done: $(OUT)/error.done $(OUT)/hash/types.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/interface.done $(OUT)/serde/interface.done $(OUT)/serde/util.done
	@./gxc1.sh serde/deserialize
$(OUT)/serde/interned.done: $(OUT)/cache.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/interface.done $(OUT)/sync/spinlock.done
	@./gxc1.sh serde/interned
$(OUT)/serde/binary.done: $(OUT)/io/bio/api.done $(OUT)/io/interface.done $(OUT)/vector/hvector.done
	@./gxc1.sh serde/binary
$(OUT)/serde/marshal.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/interface.done $(OUT)/serde/binary.done $(OUT)/serde/interface.done $(OUT)/serde/scan.done $(OUT)/serde/scanner.done $(OUT)/serde/serialize.done $(OUT)/string/utf8.done
	@./gxc1.sh serde/marshal
$(OUT)/serde/unmarshal.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/bio/macros.done $(OUT)/io/interface.done $(OUT)/serde/binary.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/serde/util.done
	@./gxc1.sh serde/unmarshal -include-gambit-sharp
$(OUT)/serde/serde-test-support.done: $(OUT)/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/serde/scan.done $(OUT)/serde/scanner.done $(OUT)/serde/serialize.done
	@./gxc1.sh serde/serde-test-support
$(OUT)/format/ascii.done: 
	@./gxc1.sh format/ascii
$(OUT)/format/format-string.done: $(OUT)/format/ascii.done
	@./gxc1.sh format/format-string
$(OUT)/format/env.done: $(OUT)/error.done $(OUT)/format/ascii.done $(OUT)/serde/interface.done $(OUT)/serde/scan.done
	@./gxc1.sh format/env
$(OUT)/format/ioutil.done: $(OUT)/format/ascii.done $(OUT)/format/env.done $(OUT)/io/bio/api.done $(OUT)/io/bio/macros.done $(OUT)/io/interface.done $(OUT)/iter.done $(OUT)/number/writer.done $(OUT)/serde/interned.done $(OUT)/serde/serialize.done
	@./gxc1.sh format/ioutil
$(OUT)/format/float.done: 
	@./gxc1.sh format/float
$(OUT)/format/writer.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/format/ascii.done $(OUT)/format/env.done $(OUT)/format/ioutil.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/macros.done $(OUT)/io/interface.done $(OUT)/iter.done $(OUT)/serde/interface.done $(OUT)/serde/serialize.done $(OUT)/vector/hvector.done
	@./gxc1.sh format/writer
$(OUT)/format/reader.done: $(OUT)/error.done $(OUT)/format/ascii.done $(OUT)/format/env.done $(OUT)/format/ioutil.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/bio/cache.done $(OUT)/io/interface.done $(OUT)/iter.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh format/reader -include-gambit-sharp
$(OUT)/format/io.done: $(OUT)/format/env.done $(OUT)/format/ioutil.done $(OUT)/format/reader.done $(OUT)/format/writer.done $(OUT)/io/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/serde/serialize.done
	@./gxc1.sh format/io
$(OUT)/format/format.done: $(OUT)/error.done $(OUT)/format/env.done $(OUT)/format/format-string.done $(OUT)/format/io.done $(OUT)/format/ioutil.done $(OUT)/format/writer.done $(OUT)/io/bio/api.done $(OUT)/io/bio/buffer.done $(OUT)/io/interface.done $(OUT)/serde/interface.done $(OUT)/serde/serialize.done
	@./gxc1.sh format/format
$(OUT)/format/pretty.done: $(OUT)/format/env.done $(OUT)/format/ioutil.done $(OUT)/format/writer.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/interface.done $(OUT)/io/util.done $(OUT)/serde/interface.done $(OUT)/serde/serialize.done
	@./gxc1.sh format/pretty
$(OUT)/format/api.done: $(OUT)/format/env.done $(OUT)/format/format.done $(OUT)/format/format-string.done $(OUT)/format/io.done $(OUT)/format/ioutil.done $(OUT)/format/pretty.done $(OUT)/format/reader.done $(OUT)/format/writer.done $(OUT)/io/bio/api.done $(OUT)/io/bio/buffer.done $(OUT)/io/interface.done $(OUT)/io/interface/bio.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/serde/serialize.done
	@./gxc1.sh format/api
$(OUT)/format.done: $(OUT)/format/api.done
	@./gxc1.sh format
$(OUT)/assert.done: $(OUT)/error.done $(OUT)/format.done
	@./gxc1.sh assert
$(OUT)/time/time.done: 
	@./gxc1.sh time/time
$(OUT)/time/timeout.done: $(OUT)/interface.done $(OUT)/time/time.done
	@./gxc1.sh time/timeout
$(OUT)/time/serde.done: $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/time/time.done $(OUT)/time/timeout.done
	@./gxc1.sh time/serde
$(OUT)/time/precise.done: $(OUT)/interface.done $(OUT)/os/time.done $(OUT)/time/time.done $(OUT)/time/timeout.done
	@./gxc1.sh time/precise
$(OUT)/time/calendar.done: 
	@./gxc1.sh time/calendar
$(OUT)/time/date.done: $(OUT)/error.done $(OUT)/ffi.done
	@./gxc1.sh time/date -cc-options '-D _GNU_SOURCE'
$(OUT)/time/duration.done: $(OUT)/error.done $(OUT)/string/misc.done $(OUT)/text/rx.done $(OUT)/time/date.done $(OUT)/time/time.done
	@./gxc1.sh time/duration
$(OUT)/sync/atom.done: $(OUT)/error.done
	@./gxc1.sh sync/atom
$(OUT)/sync/channel.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/iter/interface.done $(OUT)/struct/queue.done $(OUT)/time/timeout.done
	@./gxc1.sh sync/channel
$(OUT)/sync/completion.done: $(OUT)/error.done
	@./gxc1.sh sync/completion
$(OUT)/sync/barrier.done: $(OUT)/error.done
	@./gxc1.sh sync/barrier
$(OUT)/sync/wg.done: $(OUT)/error.done $(OUT)/iter.done $(OUT)/sync/channel.done
	@./gxc1.sh sync/wg
$(OUT)/make.done: $(OUT)/iter.done $(OUT)/list/list.done $(OUT)/list/list-builder.done $(OUT)/list/plist.done $(OUT)/string/path.done $(OUT)/sync/completion.done
	@./gxc1.sh make
$(OUT)/build-script.done: $(OUT)/make.done $(OUT)/source.done
	@./gxc1.sh build-script
$(OUT)/test/base.done: $(OUT)/error.done $(OUT)/iter.done
	@./gxc1.sh test/base
$(OUT)/test/unit.done: $(OUT)/test/base.done
	@./gxc1.sh test/unit
$(OUT)/test.done: $(OUT)/test/unit.done
	@./gxc1.sh test
$(OUT)/values.done: 
	@./gxc1.sh values
$(OUT)/func.done: $(OUT)/error.done
	@./gxc1.sh func
$(OUT)/shuffle.done: 
	@./gxc1.sh shuffle
$(OUT)/stxparam.done: 
	@./gxc1.sh stxparam
$(OUT)/six.done: 
	@./gxc1.sh six
$(OUT)/hash/types.done: 
	@./gxc1.sh hash/types
$(OUT)/hash/misc.done: $(OUT)/iter.done
	@./gxc1.sh hash/misc
$(OUT)/struct/deque.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/iter/interface.done $(OUT)/iter/iterators.done
	@./gxc1.sh struct/deque
$(OUT)/struct/lru.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/iter/interface.done $(OUT)/iter/iterators.done
	@./gxc1.sh struct/lru
$(OUT)/struct/option.done: $(OUT)/error.done
	@./gxc1.sh struct/option
$(OUT)/struct/queue.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/iter/interface.done $(OUT)/iter/iterators.done
	@./gxc1.sh struct/queue
$(OUT)/struct/pqueue.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/iter/interface.done $(OUT)/iter/iterators.done
	@./gxc1.sh struct/pqueue
$(OUT)/struct/rbtree.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/iter/interface.done $(OUT)/iter/iterators.done
	@./gxc1.sh struct/rbtree
$(OUT)/struct/dag.done: $(OUT)/error.done $(OUT)/hash/misc.done $(OUT)/list/list.done
	@./gxc1.sh struct/dag
$(OUT)/cli/getopt.done: $(OUT)/error.done $(OUT)/format.done $(OUT)/hash/misc.done $(OUT)/iter.done $(OUT)/list/list.done $(OUT)/list/list-builder.done $(OUT)/string/misc.done $(OUT)/struct/option.done
	@./gxc1.sh cli/getopt
$(OUT)/cli/multicall.done: $(OUT)/cli/getopt.done $(OUT)/cli/print-exit.done $(OUT)/cli/shell.done $(OUT)/error.done $(OUT)/format.done $(OUT)/hash/misc.done $(OUT)/iter.done $(OUT)/list/list.done $(OUT)/string/misc.done
	@./gxc1.sh cli/multicall
$(OUT)/cli/print-exit.done: $(OUT)/error.done $(OUT)/list/list.done
	@./gxc1.sh cli/print-exit
$(OUT)/cli/shell.done: $(OUT)/io.done $(OUT)/string/misc.done $(OUT)/text/parser/char-set.done
	@./gxc1.sh cli/shell
$(OUT)/text/rx.done: $(OUT)/error.done
	@./gxc1.sh text/rx
$(OUT)/text/glob.done: 
	@./gxc1.sh text/glob
$(OUT)/text/diff.done: $(OUT)/list/list.done $(OUT)/string/misc.done
	@./gxc1.sh text/diff
$(OUT)/text/parser/char-set.done: $(OUT)/error.done
	@./gxc1.sh text/parser/char-set
$(OUT)/text/parser/base.done: $(OUT)/error.done
	@./gxc1.sh text/parser/base
$(OUT)/text/parser/ll1.done: $(OUT)/error.done $(OUT)/io.done $(OUT)/iter.done $(OUT)/list/list.done $(OUT)/list/list-builder.done $(OUT)/number/misc.done $(OUT)/text/parser/base.done $(OUT)/text/parser/char-set.done $(OUT)/vector/u8vector.done
	@./gxc1.sh text/parser/ll1
$(OUT)/text/template.done: $(OUT)/error.done $(OUT)/io.done
	@./gxc1.sh text/template
$(OUT)/text/include.done: $(OUT)/misc/ports.done
	@./gxc1.sh text/include
$(OUT)/text/parser/ebnf/stream.done: $(OUT)/error.done $(OUT)/text/parser/base.done
	@./gxc1.sh text/parser/ebnf/stream
$(OUT)/text/parser/ebnf/rlang.done: 
	@./gxc1.sh text/parser/ebnf/rlang
$(OUT)/text/parser/ebnf/lexer.done: $(OUT)/error.done $(OUT)/text/parser/base.done $(OUT)/text/parser/ebnf/rlang.done $(OUT)/text/parser/ebnf/stream.done
	@./gxc1.sh text/parser/ebnf/lexer
$(OUT)/text/parser/ebnf/defparser.done: $(OUT)/text/parser/base.done $(OUT)/text/parser/ebnf/lexer.done $(OUT)/text/parser/ebnf/rlang.done
	@./gxc1.sh text/parser/ebnf/defparser
$(OUT)/text/parser/ebnf/rx-parser.done: $(OUT)/text/parser/base.done $(OUT)/text/parser/ebnf/defparser.done $(OUT)/text/parser/ebnf/lexer.done $(OUT)/text/parser/ebnf/rlang.done
	@./gxc1.sh text/parser/ebnf/rx-parser
$(OUT)/text/parser/ebnf/deflexer.done: $(OUT)/text/parser/base.done $(OUT)/text/parser/ebnf/lexer.done $(OUT)/text/parser/ebnf/rlang.done $(OUT)/text/parser/ebnf/rx-parser.done
	@./gxc1.sh text/parser/ebnf/deflexer
$(OUT)/text/parser/ebnf/lang-reader.done: $(OUT)/text/parser/base.done $(OUT)/text/parser/ebnf/deflexer.done $(OUT)/text/parser/ebnf/defparser.done $(OUT)/text/parser/ebnf/lexer.done $(OUT)/text/parser/ebnf/rlang.done $(OUT)/text/parser/ebnf/stream.done
	@./gxc1.sh text/parser/ebnf/lang-reader
$(OUT)/text/parser/ebnf/lang.done: $(OUT)/text/parser/base.done $(OUT)/text/parser/ebnf/deflexer.done $(OUT)/text/parser/ebnf/defparser.done $(OUT)/text/parser/ebnf/lang-reader.done $(OUT)/text/parser/ebnf/lexer.done $(OUT)/text/parser/ebnf/rlang.done
	@./gxc1.sh text/parser/ebnf/lang
$(OUT)/text/parser/ebnf.done: $(OUT)/text/parser/base.done $(OUT)/text/parser/ebnf/deflexer.done $(OUT)/text/parser/ebnf/defparser.done $(OUT)/text/parser/ebnf/lexer.done $(OUT)/text/parser/ebnf/rlang.done $(OUT)/text/parser/ebnf/stream.done
	@./gxc1.sh text/parser/ebnf
$(OUT)/monad/interface.done: 
	@./gxc1.sh monad/interface
$(OUT)/monad/identity.done: $(OUT)/instance.done $(OUT)/monad/interface.done
	@./gxc1.sh monad/identity
$(OUT)/monad/syntax.done: 
	@./gxc1.sh monad/syntax
$(OUT)/monad/list.done: $(OUT)/instance.done $(OUT)/list/list.done $(OUT)/monad/interface.done
	@./gxc1.sh monad/list
$(OUT)/monad/transformer.done: $(OUT)/instance.done $(OUT)/monad/identity.done $(OUT)/monad/interface.done $(OUT)/monad/syntax.done
	@./gxc1.sh monad/transformer
$(OUT)/monad/state.done: $(OUT)/instance.done $(OUT)/monad/identity.done $(OUT)/monad/interface.done $(OUT)/monad/syntax.done $(OUT)/monad/transformer.done
	@./gxc1.sh monad/state
$(OUT)/monad/error.done: $(OUT)/error.done $(OUT)/instance.done $(OUT)/monad/interface.done $(OUT)/monad/syntax.done $(OUT)/monad/transformer.done
	@./gxc1.sh monad/error
$(OUT)/monad/maybe.done: $(OUT)/instance.done $(OUT)/monad/identity.done $(OUT)/monad/interface.done $(OUT)/monad/syntax.done $(OUT)/monad/transformer.done $(OUT)/struct/option.done
	@./gxc1.sh monad/maybe
$(OUT)/monad/reader.done: $(OUT)/instance.done $(OUT)/monad/identity.done $(OUT)/monad/interface.done $(OUT)/monad/syntax.done $(OUT)/monad/transformer.done
	@./gxc1.sh monad/reader
$(OUT)/monad/writer.done: $(OUT)/instance.done $(OUT)/monad/identity.done $(OUT)/monad/interface.done $(OUT)/monad/syntax.done $(OUT)/monad/transformer.done
	@./gxc1.sh monad/writer
$(OUT)/monad/cont.done: $(OUT)/instance.done $(OUT)/monad/identity.done $(OUT)/monad/interface.done $(OUT)/monad/syntax.done $(OUT)/monad/transformer.done
	@./gxc1.sh monad/cont
$(OUT)/monad/util.done: $(OUT)/monad/interface.done $(OUT)/monad/syntax.done
	@./gxc1.sh monad/util
$(OUT)/monad.done: $(OUT)/monad/cont.done $(OUT)/monad/error.done $(OUT)/monad/identity.done $(OUT)/monad/interface.done $(OUT)/monad/list.done $(OUT)/monad/maybe.done $(OUT)/monad/reader.done $(OUT)/monad/state.done $(OUT)/monad/syntax.done $(OUT)/monad/transformer.done $(OUT)/monad/util.done $(OUT)/monad/writer.done
	@./gxc1.sh monad
$(OUT)/text/parsec/interface.done: $(OUT)/monad/interface.done $(OUT)/text/parser/base.done
	@./gxc1.sh text/parsec/interface
$(OUT)/text/parsec/stream.done: $(OUT)/error.done $(OUT)/instance.done $(OUT)/text/parser/base.done
	@./gxc1.sh text/parsec/stream
$(OUT)/text/parsec/transformer.done: $(OUT)/error.done $(OUT)/instance.done $(OUT)/monad.done $(OUT)/monad/interface.done $(OUT)/text/parsec/interface.done $(OUT)/text/parsec/stream.done $(OUT)/text/parser/base.done
	@./gxc1.sh text/parsec/transformer
$(OUT)/text/parsec/combinators.done: $(OUT)/instance.done $(OUT)/monad.done $(OUT)/text/parsec/interface.done $(OUT)/text/parsec/transformer.done
	@./gxc1.sh text/parsec/combinators
$(OUT)/text/parsec/char.done: $(OUT)/instance.done $(OUT)/monad.done $(OUT)/text/parsec/interface.done $(OUT)/text/parsec/stream.done $(OUT)/text/parsec/transformer.done
	@./gxc1.sh text/parsec/char
$(OUT)/text/parsec/run.done: $(OUT)/monad.done $(OUT)/text/parsec/char.done $(OUT)/text/parsec/combinators.done $(OUT)/text/parsec/interface.done $(OUT)/text/parsec/transformer.done
	@./gxc1.sh text/parsec/run
$(OUT)/text/parsec/syntax.done: $(OUT)/monad/syntax.done $(OUT)/text/parsec/interface.done $(OUT)/text/parsec/run.done
	@./gxc1.sh text/parsec/syntax
$(OUT)/text/parsec.done: $(OUT)/monad/syntax.done $(OUT)/text/parsec/interface.done $(OUT)/text/parsec/run.done $(OUT)/text/parsec/stream.done $(OUT)/text/parsec/syntax.done $(OUT)/text/parsec/transformer.done
	@./gxc1.sh text/parsec
$(OUT)/encoding/protobuf/io.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/io.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/macros.done $(OUT)/string/utf8.done
	@./gxc1.sh encoding/protobuf/io
$(OUT)/encoding/protobuf/macros.done: $(OUT)/encoding/protobuf/io.done $(OUT)/error.done $(OUT)/io.done
	@./gxc1.sh encoding/protobuf/macros
$(OUT)/encoding/protobuf/grammar.done: $(OUT)/text/parser/ebnf/lang.done
	@./gxc1.sh encoding/protobuf/grammar
$(OUT)/encoding/protobuf/lang.done: $(OUT)/encoding/protobuf/grammar.done $(OUT)/encoding/protobuf/macros.done $(OUT)/text/parser/base.done
	@./gxc1.sh encoding/protobuf/lang
$(OUT)/crypto/libcrypto.done: $(OUT)/ffi.done
	@./gxc1.sh crypto/libcrypto -cc-options "$$(pkg-config --cflags libcrypto) " -ld-options "$$(pkg-config --libs libcrypto)"
$(OUT)/crypto/evp.done: 
	@./gxc1.sh crypto/evp
$(OUT)/crypto/error.done: $(OUT)/crypto/libcrypto.done $(OUT)/error.done
	@./gxc1.sh crypto/error
$(OUT)/crypto/random.done: $(OUT)/crypto/error.done $(OUT)/crypto/libcrypto.done
	@./gxc1.sh crypto/random
$(OUT)/crypto/digest.done: $(OUT)/crypto/error.done $(OUT)/crypto/libcrypto.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/io.done $(OUT)/io/bio/cache.done
	@./gxc1.sh crypto/digest
$(OUT)/crypto/cipher.done: $(OUT)/crypto/error.done $(OUT)/crypto/libcrypto.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/io.done $(OUT)/io/bio/cache.done
	@./gxc1.sh crypto/cipher
$(OUT)/crypto/pkey.done: $(OUT)/crypto/error.done $(OUT)/crypto/libcrypto.done $(OUT)/error.done $(OUT)/ffi.done
	@./gxc1.sh crypto/pkey
$(OUT)/crypto/kdf.done: $(OUT)/crypto/error.done $(OUT)/crypto/libcrypto.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/os/device.done $(OUT)/os/pipe.done $(OUT)/time/timeout.done
	@./gxc1.sh crypto/kdf
$(OUT)/crypto/hmac.done: $(OUT)/crypto/error.done $(OUT)/crypto/libcrypto.done $(OUT)/ffi.done
	@./gxc1.sh crypto/hmac
$(OUT)/net/waf/seclang.done: $(OUT)/error.done $(OUT)/misc/ports.done $(OUT)/text/glob.done
	@./gxc1.sh net/waf/seclang
$(OUT)/net/waf/tables.done: 
	@./gxc1.sh net/waf/tables
$(OUT)/net/waf/transform.done: $(OUT)/crypto/digest.done $(OUT)/error.done $(OUT)/net/waf/tables.done
	@./gxc1.sh net/waf/transform
$(OUT)/net/waf/libinjection-data.done: 
	@./gxc1.sh net/waf/libinjection-data
$(OUT)/net/waf/libinjection.done: $(OUT)/error.done $(OUT)/net/waf/libinjection-data.done
	@./gxc1.sh net/waf/libinjection
$(OUT)/net/waf/collection.done: $(OUT)/net/waf/transform.done $(OUT)/text/rx.done
	@./gxc1.sh net/waf/collection
$(OUT)/net/waf/transaction.done: $(OUT)/error.done $(OUT)/net/waf/collection.done
	@./gxc1.sh net/waf/transaction
$(OUT)/net/waf/body.done: $(OUT)/net/waf/collection.done $(OUT)/net/waf/transaction.done
	@./gxc1.sh net/waf/body
$(OUT)/net/waf/operator.done: $(OUT)/error.done $(OUT)/misc/ports.done $(OUT)/net/address/parser.done $(OUT)/net/waf/collection.done $(OUT)/net/waf/libinjection.done $(OUT)/net/waf/transaction.done $(OUT)/text/rx.done
	@./gxc1.sh net/waf/operator
$(OUT)/net/waf/rule.done: $(OUT)/error.done $(OUT)/net/waf/collection.done $(OUT)/net/waf/operator.done $(OUT)/net/waf/seclang.done $(OUT)/net/waf/transaction.done $(OUT)/net/waf/transform.done $(OUT)/text/rx.done
	@./gxc1.sh net/waf/rule
$(OUT)/net/waf/url.done: $(OUT)/net/address/parser.done
	@./gxc1.sh net/waf/url
$(OUT)/net/waf.done: $(OUT)/error.done $(OUT)/net/waf/body.done $(OUT)/net/waf/collection.done $(OUT)/net/waf/rule.done $(OUT)/net/waf/seclang.done $(OUT)/net/waf/transaction.done $(OUT)/net/waf/url.done
	@./gxc1.sh net/waf
$(OUT)/net/ssl/libssl.done: $(OUT)/crypto/libcrypto.done $(OUT)/error.done $(OUT)/ffi.done
	@./gxc1.sh net/ssl/libssl
$(OUT)/net/ssl/error.done: $(OUT)/crypto/libcrypto.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/net/ssl/libssl.done $(OUT)/os/error.done
	@./gxc1.sh net/ssl/error
$(OUT)/net/ssl/error-test-support.done: $(OUT)/ffi.done
	@./gxc1.sh net/ssl/error-test-support -cc-options "$$(pkg-config --cflags libssl) " -ld-options "$$(pkg-config --libs libssl)"
$(OUT)/net/ssl/authority.done: $(OUT)/encoding/utf8.done $(OUT)/error.done $(OUT)/ffi.done
	@./gxc1.sh net/ssl/authority -cc-options "$$(pkg-config --cflags libssl) " -ld-options "$$(pkg-config --libs libssl)"
$(OUT)/net/ssl/interface.done: $(OUT)/io.done $(OUT)/net/address.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh net/ssl/interface
$(OUT)/net/ssl/socket.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/types.done $(OUT)/iter.done $(OUT)/net/address.done $(OUT)/net/ssl/error.done $(OUT)/net/ssl/interface.done $(OUT)/net/ssl/libssl.done $(OUT)/os/device.done $(OUT)/sync/rwlock.done
	@./gxc1.sh net/ssl/socket
$(OUT)/net/ssl/client.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/io/interface.done $(OUT)/io/socket/api.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/types.done $(OUT)/net/address.done $(OUT)/net/ssl/error.done $(OUT)/net/ssl/interface.done $(OUT)/net/ssl/libssl.done $(OUT)/net/ssl/socket.done $(OUT)/os/device.done $(OUT)/sync/rwlock.done $(OUT)/time/timeout.done
	@./gxc1.sh net/ssl/client
$(OUT)/net/ssl/server.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/socket.done $(OUT)/io/socket/api.done $(OUT)/io/socket/basic.done $(OUT)/io/socket/server.done $(OUT)/io/socket/types.done $(OUT)/net/address/types.done $(OUT)/net/ssl/error.done $(OUT)/net/ssl/interface.done $(OUT)/net/ssl/libssl.done $(OUT)/net/ssl/socket.done $(OUT)/os/device.done $(OUT)/os/sockopt.done $(OUT)/sync/rwlock.done $(OUT)/time/timeout.done
	@./gxc1.sh net/ssl/server
$(OUT)/net/ssl/api.done: $(OUT)/net/ssl/client.done $(OUT)/net/ssl/error.done $(OUT)/net/ssl/interface.done $(OUT)/net/ssl/libssl.done $(OUT)/net/ssl/server.done $(OUT)/net/ssl/socket.done
	@./gxc1.sh net/ssl/api
$(OUT)/net/ssl.done: $(OUT)/net/ssl/api.done
	@./gxc1.sh net/ssl
$(OUT)/net/smtp/interface.done: $(OUT)/io.done $(OUT)/net/address.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh net/smtp/interface
$(OUT)/net/smtp/data.done: $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done
	@./gxc1.sh net/smtp/data
$(OUT)/net/smtp/session.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/net/address.done $(OUT)/net/smtp/data.done $(OUT)/net/smtp/interface.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh net/smtp/session
$(OUT)/net/smtp/client.done: $(OUT)/io.done $(OUT)/net/smtp/interface.done $(OUT)/net/smtp/session.done
	@./gxc1.sh net/smtp/client
$(OUT)/net/smtp/connection.done: $(OUT)/error.done $(OUT)/io.done $(OUT)/net/address.done $(OUT)/net/address/parser.done $(OUT)/net/smtp/client.done $(OUT)/net/smtp/data.done $(OUT)/net/smtp/interface.done $(OUT)/net/smtp/session.done $(OUT)/net/ssl.done $(OUT)/time/timeout.done
	@./gxc1.sh net/smtp/connection
$(OUT)/net/smtp/auth.done: $(OUT)/crypto/hmac.done $(OUT)/encoding/base64.done $(OUT)/encoding/hex.done $(OUT)/error.done $(OUT)/io.done $(OUT)/net/smtp/interface.done $(OUT)/net/smtp/session.done $(OUT)/net/ssl.done
	@./gxc1.sh net/smtp/auth
$(OUT)/net/smtp/headers.done: $(OUT)/error.done
	@./gxc1.sh net/smtp/headers
$(OUT)/net/smtp/api.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/net/smtp/auth.done $(OUT)/net/smtp/connection.done $(OUT)/net/smtp/data.done $(OUT)/net/smtp/headers.done $(OUT)/net/smtp/interface.done $(OUT)/net/smtp/session.done
	@./gxc1.sh net/smtp/api
$(OUT)/net/smtp.done: $(OUT)/net/smtp/api.done
	@./gxc1.sh net/smtp
$(OUT)/net/socks/interface.done: $(OUT)/io/interface.done $(OUT)/net/address.done
	@./gxc1.sh net/socks/interface
$(OUT)/net/socks/client.done: $(OUT)/error.done $(OUT)/io.done $(OUT)/io/bio/buffer.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/io/socket/types.done $(OUT)/net/address.done $(OUT)/net/address/types.done $(OUT)/net/socks/interface.done $(OUT)/os/socket.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh net/socks/client
$(OUT)/net/socks/server.done: $(OUT)/error.done $(OUT)/io.done $(OUT)/io/bio/buffer.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/net/address.done $(OUT)/net/address/types.done $(OUT)/time/timeout.done
	@./gxc1.sh net/socks/server
$(OUT)/net/socks/api.done: $(OUT)/error.done $(OUT)/net/socks/client.done $(OUT)/net/socks/interface.done $(OUT)/net/socks/server.done
	@./gxc1.sh net/socks/api
$(OUT)/net/socks.done: $(OUT)/net/socks/api.done
	@./gxc1.sh net/socks
$(OUT)/encoding/base64.done: $(OUT)/error.done
	@./gxc1.sh encoding/base64
$(OUT)/encoding/base32.done: $(OUT)/error.done
	@./gxc1.sh encoding/base32
$(OUT)/encoding/base58.done: $(OUT)/error.done
	@./gxc1.sh encoding/base58
$(OUT)/encoding/hex.done: $(OUT)/error.done
	@./gxc1.sh encoding/hex
$(OUT)/encoding/json/env.done: $(OUT)/error.done $(OUT)/serde/scan.done
	@./gxc1.sh encoding/json/env
$(OUT)/encoding/json/writer.done: $(OUT)/encoding/json/env.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/format.done $(OUT)/format/ioutil.done $(OUT)/io.done $(OUT)/io/bio/api.done $(OUT)/io/bio/macros.done $(OUT)/list/walist.done $(OUT)/serde/serialize.done
	@./gxc1.sh encoding/json/writer
$(OUT)/encoding/json/reader.done: $(OUT)/encoding/hex.done $(OUT)/encoding/json/env.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/io.done $(OUT)/io/bio/api.done $(OUT)/io/bio/macros.done $(OUT)/list/walist.done $(OUT)/text/parser/char-set.done
	@./gxc1.sh encoding/json/reader
$(OUT)/encoding/json/io.done: $(OUT)/encoding/json/env.done $(OUT)/encoding/json/reader.done $(OUT)/encoding/json/writer.done $(OUT)/io.done $(OUT)/io/bio/api.done $(OUT)/io/bio/macros.done
	@./gxc1.sh encoding/json/io
$(OUT)/encoding/json/util.done: $(OUT)/encoding/json/env.done $(OUT)/encoding/json/io.done $(OUT)/encoding/json/reader.done $(OUT)/encoding/json/writer.done $(OUT)/error.done $(OUT)/format/ioutil.done $(OUT)/io.done $(OUT)/io/bio/api.done $(OUT)/iter.done $(OUT)/list/alist.done $(OUT)/list/list.done $(OUT)/list/list-builder.done $(OUT)/list/plist.done $(OUT)/list/walist.done $(OUT)/misc/ports.done
	@./gxc1.sh encoding/json/util
$(OUT)/encoding/json/api.done: $(OUT)/encoding/json/env.done $(OUT)/encoding/json/io.done $(OUT)/encoding/json/reader.done $(OUT)/encoding/json/util.done $(OUT)/encoding/json/writer.done
	@./gxc1.sh encoding/json/api
$(OUT)/encoding/json.done: $(OUT)/encoding/json/api.done
	@./gxc1.sh encoding/json
$(OUT)/encoding/csv.done: $(OUT)/assert.done $(OUT)/error.done $(OUT)/io.done $(OUT)/list/list.done $(OUT)/list/list-builder.done $(OUT)/string/misc.done
	@./gxc1.sh encoding/csv
$(OUT)/vector/u8vector.done: $(OUT)/encoding/hex.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/number/misc.done
	@./gxc1.sh vector/u8vector
$(OUT)/encoding/utf16.done: $(OUT)/error.done $(OUT)/text/parser/char-set.done $(OUT)/vector/u8vector.done
	@./gxc1.sh encoding/utf16
$(OUT)/encoding/utf32.done: $(OUT)/error.done $(OUT)/vector/u8vector.done
	@./gxc1.sh encoding/utf32
$(OUT)/encoding/utf8.done: $(OUT)/error.done $(OUT)/string/utf8.done
	@./gxc1.sh encoding/utf8
$(OUT)/vector/extensible.done: $(OUT)/error.done $(OUT)/number/misc.done $(OUT)/vector/u8vector.done
	@./gxc1.sh vector/extensible
$(OUT)/vector/vector.done: $(OUT)/iter.done $(OUT)/list/list-builder.done $(OUT)/number/misc.done
	@./gxc1.sh vector/vector
$(OUT)/number/flonum.done: 
	@./gxc1.sh number/flonum
$(OUT)/number/misc.done: $(OUT)/list/list.done
	@./gxc1.sh number/misc
$(OUT)/number/prime.done: $(OUT)/error.done $(OUT)/iter.done $(OUT)/list/list.done $(OUT)/list/list-builder.done $(OUT)/number/misc.done $(OUT)/vector/extensible.done
	@./gxc1.sh number/prime
$(OUT)/number/decimal.done: $(OUT)/error.done $(OUT)/io.done $(OUT)/iter.done $(OUT)/number/misc.done $(OUT)/text/parser/base.done $(OUT)/text/parser/char-set.done $(OUT)/text/parser/ll1.done $(OUT)/values.done
	@./gxc1.sh number/decimal
$(OUT)/number/writer.done: $(OUT)/error.done $(OUT)/io/bio/writer.done $(OUT)/io/interface.done $(OUT)/iter.done $(OUT)/number/misc.done $(OUT)/text/parser/char-set.done
	@./gxc1.sh number/writer
$(OUT)/misc/process.done: $(OUT)/error.done $(OUT)/misc/ports.done
	@./gxc1.sh misc/process
$(OUT)/misc/ports.done: $(OUT)/error.done $(OUT)/list/list-builder.done
	@./gxc1.sh misc/ports
$(OUT)/shell.done: $(OUT)/error.done $(OUT)/io.done $(OUT)/list/list.done $(OUT)/misc/process.done $(OUT)/os/error.done $(OUT)/os/process.done $(OUT)/os/signal.done $(OUT)/string/stringer.done $(OUT)/sync/atom.done $(OUT)/sync/threads.done
	@./gxc1.sh shell
$(OUT)/source.done: $(OUT)/misc/ports.done $(OUT)/string/path.done
	@./gxc1.sh source
$(OUT)/encoding/zlib.done: $(OUT)/error.done $(OUT)/ffi.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/io/util.done
	@./gxc1.sh encoding/zlib -cc-options "$$(pkg-config --cflags zlib) " -ld-options "$$(pkg-config --libs zlib)"
$(OUT)/net/uri.done: $(OUT)/encoding/hex.done $(OUT)/error.done $(OUT)/iter.done
	@./gxc1.sh net/uri
$(OUT)/net/url.done: $(OUT)/error.done $(OUT)/net/address.done $(OUT)/net/address/parser.done $(OUT)/net/uri.done $(OUT)/text/rx.done
	@./gxc1.sh net/url
$(OUT)/net/http/common/ioutil.done: $(OUT)/cache.done $(OUT)/error.done $(OUT)/io.done $(OUT)/iter.done $(OUT)/net/url.done $(OUT)/sync/spinlock.done
	@./gxc1.sh net/http/common/ioutil
$(OUT)/net/http/common/chunked.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/bio/buffer.done $(OUT)/io/interface/base.done $(OUT)/iter.done $(OUT)/net/http/common/ioutil.done
	@./gxc1.sh net/http/common/chunked
$(OUT)/net/http/client/request.done: $(OUT)/build-config.done $(OUT)/encoding/zlib.done $(OUT)/error.done $(OUT)/io.done $(OUT)/net/address.done $(OUT)/net/http/common/chunked.done $(OUT)/net/http/common/ioutil.done $(OUT)/net/ssl.done $(OUT)/net/uri.done $(OUT)/net/url.done
	@./gxc1.sh net/http/client/request
$(OUT)/net/http/client/methods.done: $(OUT)/error.done $(OUT)/net/http/client/request.done $(OUT)/net/ssl.done $(OUT)/net/url.done
	@./gxc1.sh net/http/client/methods
$(OUT)/net/http/client/util.done: $(OUT)/encoding/base64.done $(OUT)/error.done $(OUT)/string/stringer.done
	@./gxc1.sh net/http/client/util
$(OUT)/net/http/client/api.done: $(OUT)/net/http/client/methods.done $(OUT)/net/http/client/request.done $(OUT)/net/http/client/util.done
	@./gxc1.sh net/http/client/api
$(OUT)/net/http/client.done: $(OUT)/net/http/client/api.done
	@./gxc1.sh net/http/client
$(OUT)/net/request.done: $(OUT)/deprecation.done $(OUT)/error.done $(OUT)/io.done $(OUT)/net/http/client.done $(OUT)/net/http/client/request.done
	@./gxc1.sh net/request
$(OUT)/log/interface.done: $(OUT)/list/walist.done $(OUT)/time/precise.done
	@./gxc1.sh log/interface
$(OUT)/log/level.done: $(OUT)/iter.done $(OUT)/list/walist.done
	@./gxc1.sh log/level
$(OUT)/log/proto.done: $(OUT)/log/interface.done
	@./gxc1.sh log/proto
$(OUT)/log/macros.done: $(OUT)/error.done $(OUT)/format.done $(OUT)/list/walist.done $(OUT)/log/interface.done $(OUT)/log/level.done $(OUT)/time/precise.done
	@./gxc1.sh log/macros
$(OUT)/log/console.done: $(OUT)/interface.done $(OUT)/io.done $(OUT)/log/format.done $(OUT)/log/interface.done $(OUT)/log/level.done
	@./gxc1.sh log/console
$(OUT)/log/system.done: $(OUT)/error.done $(OUT)/log/console.done $(OUT)/log/interface.done $(OUT)/log/level.done $(OUT)/log/macros.done $(OUT)/log/proto.done
	@./gxc1.sh log/system
$(OUT)/log/user.done: $(OUT)/interface.done $(OUT)/log/interface.done $(OUT)/log/level.done $(OUT)/log/macros.done $(OUT)/log/system.done
	@./gxc1.sh log/user
$(OUT)/log/format.done: $(OUT)/format.done $(OUT)/io.done $(OUT)/log/interface.done $(OUT)/log/level.done $(OUT)/serde/serialize.done $(OUT)/time/precise.done
	@./gxc1.sh log/format
$(OUT)/log/default.done: $(OUT)/format.done $(OUT)/log/interface.done $(OUT)/log/level.done $(OUT)/log/macros.done $(OUT)/log/user.done
	@./gxc1.sh log/default
$(OUT)/log/rotate.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/log/compress.done $(OUT)/log/console.done $(OUT)/log/format.done $(OUT)/log/interface.done $(OUT)/log/level.done $(OUT)/log/macros.done $(OUT)/log/proto.done $(OUT)/os/fcntl.done $(OUT)/struct/queue.done $(OUT)/sync/channel.done $(OUT)/time/time.done
	@./gxc1.sh log/rotate
$(OUT)/log/compress.done: $(OUT)/misc/process.done
	@./gxc1.sh log/compress
$(OUT)/log/api.done: $(OUT)/log/console.done $(OUT)/log/default.done $(OUT)/log/interface.done $(OUT)/log/level.done $(OUT)/log/macros.done $(OUT)/log/rotate.done $(OUT)/log/system.done $(OUT)/log/user.done
	@./gxc1.sh log/api
$(OUT)/log.done: $(OUT)/log/api.done
	@./gxc1.sh log
$(OUT)/net/repl.done: $(OUT)/error.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/threads.done
	@./gxc1.sh net/repl -include-gambit-sharp
$(OUT)/net/mime/struct.done: $(OUT)/string/misc.done $(OUT)/text/rx.done
	@./gxc1.sh net/mime/struct
$(OUT)/net/mime/types.done: $(OUT)/net/mime/struct.done
	@./gxc1.sh net/mime/types
$(OUT)/net/mime/file.done: $(OUT)/net/mime/types.done
	@./gxc1.sh net/mime/file
$(OUT)/net/http/server/interface.done: $(OUT)/io.done $(OUT)/log.done $(OUT)/net/address.done $(OUT)/net/url.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh net/http/server/interface
$(OUT)/net/http/server/status.done: $(OUT)/error.done $(OUT)/net/http/server/interface.done $(OUT)/string/misc.done
	@./gxc1.sh net/http/server/status
$(OUT)/net/http/server/handlers/empty.done: $(OUT)/interface.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/status.done $(OUT)/string/misc.done
	@./gxc1.sh net/http/server/handlers/empty
$(OUT)/net/http/server/handlers/file.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/bio/cache.done $(OUT)/net/http/server/handlers/empty.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/status.done $(OUT)/net/mime/file.done $(OUT)/string/misc.done
	@./gxc1.sh net/http/server/handlers/file
$(OUT)/net/http/server/handlers/directory.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/net/http/server/handlers/empty.done $(OUT)/net/http/server/handlers/file.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/status.done
	@./gxc1.sh net/http/server/handlers/directory
$(OUT)/net/http/server/handlers/closure.done: $(OUT)/interface.done $(OUT)/net/http/server/interface.done
	@./gxc1.sh net/http/server/handlers/closure
$(OUT)/net/http/server/handlers/proxy.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/net/address.done $(OUT)/net/http/common/chunked.done $(OUT)/net/http/common/ioutil.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/request.done $(OUT)/net/http/server/status.done $(OUT)/net/ssl/error.done $(OUT)/net/url.done $(OUT)/os/error.done $(OUT)/string/misc.done $(OUT)/string/stringer.done $(OUT)/time/timeout.done
	@./gxc1.sh net/http/server/handlers/proxy
$(OUT)/net/http/server/handlers/rate-limit.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/net/address.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/status.done $(OUT)/os/shared-memory.done $(OUT)/string/stringer.done
	@./gxc1.sh net/http/server/handlers/rate-limit
$(OUT)/net/http/server/handlers/ban.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/net/http/server/handlers/rate-limit.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/status.done $(OUT)/os/shared-memory.done
	@./gxc1.sh net/http/server/handlers/ban
$(OUT)/net/http/server/handlers/waf.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/net/address.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/status.done $(OUT)/net/waf.done $(OUT)/net/waf/transaction.done $(OUT)/net/waf/url.done $(OUT)/string/stringer.done
	@./gxc1.sh net/http/server/handlers/waf
$(OUT)/net/http/server/mux/static.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/net/http/server/handlers/directory.done $(OUT)/net/http/server/handlers/empty.done $(OUT)/net/http/server/handlers/file.done $(OUT)/net/http/server/interface.done
	@./gxc1.sh net/http/server/mux/static
$(OUT)/net/http/server/request.done: $(OUT)/encoding/zlib.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/bio/buffer.done $(OUT)/io/interface/base.done $(OUT)/log.done $(OUT)/net/address.done $(OUT)/net/http/common/chunked.done $(OUT)/net/http/common/ioutil.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/status.done $(OUT)/net/ssl.done $(OUT)/net/url.done $(OUT)/string/misc.done $(OUT)/string/stringer.done $(OUT)/time/timeout.done
	@./gxc1.sh net/http/server/request
$(OUT)/net/http/server/server.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/bio/buffer.done $(OUT)/io/interface/socket.done $(OUT)/iter.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/net/address.done $(OUT)/net/http/common/ioutil.done $(OUT)/net/http/server/handlers/empty.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/request.done $(OUT)/net/http/server/status.done $(OUT)/net/ssl.done $(OUT)/net/ssl/error.done $(OUT)/os/error.done $(OUT)/string/stringer.done $(OUT)/time/timeout.done
	@./gxc1.sh net/http/server/server
$(OUT)/net/http/server/api.done: $(OUT)/net/http/server/handlers/ban.done $(OUT)/net/http/server/handlers/closure.done $(OUT)/net/http/server/handlers/directory.done $(OUT)/net/http/server/handlers/empty.done $(OUT)/net/http/server/handlers/file.done $(OUT)/net/http/server/handlers/proxy.done $(OUT)/net/http/server/handlers/rate-limit.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/mux/static.done $(OUT)/net/http/server/server.done $(OUT)/net/http/server/status.done
	@./gxc1.sh net/http/server/api
$(OUT)/net/http/server.done: $(OUT)/net/http/server/api.done
	@./gxc1.sh net/http/server
$(OUT)/net/http/server/mux/dynamic.done: $(OUT)/dynamic.done $(OUT)/error.done $(OUT)/iter.done $(OUT)/net/http/server.done $(OUT)/net/http/server/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh net/http/server/mux/dynamic
$(OUT)/net/http/server/log.done: $(OUT)/format/ioutil.done $(OUT)/io.done $(OUT)/log/format.done $(OUT)/log/interface.done $(OUT)/serde/serialize.done
	@./gxc1.sh net/http/server/log
$(OUT)/net/websocket/interface.done: $(OUT)/error.done $(OUT)/io/interface.done $(OUT)/net/address/types.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh net/websocket/interface
$(OUT)/net/websocket/socket.done: $(OUT)/crypto/random.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/net/address/types.done $(OUT)/net/websocket/interface.done $(OUT)/os/sockopt.done $(OUT)/time/timeout.done
	@./gxc1.sh net/websocket/socket
$(OUT)/net/websocket/client.done: $(OUT)/crypto/digest.done $(OUT)/crypto/random.done $(OUT)/encoding/base64.done $(OUT)/error.done $(OUT)/io.done $(OUT)/net/http/client.done $(OUT)/net/ssl.done $(OUT)/net/url.done $(OUT)/net/websocket/interface.done $(OUT)/net/websocket/socket.done
	@./gxc1.sh net/websocket/client
$(OUT)/net/websocket/server.done: $(OUT)/crypto/digest.done $(OUT)/encoding/base64.done $(OUT)/io.done $(OUT)/net/http/server.done $(OUT)/net/websocket/interface.done $(OUT)/net/websocket/socket.done
	@./gxc1.sh net/websocket/server
$(OUT)/net/websocket/api.done: $(OUT)/error.done $(OUT)/net/websocket/client.done $(OUT)/net/websocket/interface.done $(OUT)/net/websocket/server.done $(OUT)/net/websocket/socket.done
	@./gxc1.sh net/websocket/api
$(OUT)/net/websocket.done: $(OUT)/net/websocket/api.done
	@./gxc1.sh net/websocket
$(OUT)/net/json-rpc.done: $(OUT)/encoding/base64.done $(OUT)/encoding/json.done $(OUT)/encoding/json/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/list/walist.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/net/http/client.done $(OUT)/net/http/server/handlers/closure.done $(OUT)/net/http/server/interface.done $(OUT)/net/http/server/request.done $(OUT)/net/http/server/status.done $(OUT)/net/ssl.done $(OUT)/net/uri.done $(OUT)/net/url.done $(OUT)/sync/atom.done
	@./gxc1.sh net/json-rpc
$(OUT)/net/sasl.done: $(OUT)/crypto/digest.done $(OUT)/crypto/hmac.done $(OUT)/crypto/random.done $(OUT)/encoding/base64.done $(OUT)/error.done
	@./gxc1.sh net/sasl
$(OUT)/db/interface.done: $(OUT)/error.done $(OUT)/io/interface.done $(OUT)/iter.done
	@./gxc1.sh db/interface
$(OUT)/db/cache.done: $(OUT)/db/interface.done
	@./gxc1.sh db/cache
$(OUT)/db/db.done: $(OUT)/db/cache.done $(OUT)/db/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/iter.done
	@./gxc1.sh db/db
$(OUT)/db/schema.done: $(OUT)/db/interface.done $(OUT)/string/misc.done
	@./gxc1.sh db/schema
$(OUT)/db/connpool.done: $(OUT)/db/interface.done $(OUT)/error.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/time/timeout.done
	@./gxc1.sh db/connpool
$(OUT)/db/query.done: $(OUT)/db/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/iter.done $(OUT)/iter/interface.done
	@./gxc1.sh db/query
$(OUT)/db/postgresql-driver.done: $(OUT)/actor.done $(OUT)/crypto/digest.done $(OUT)/db/interface.done $(OUT)/encoding/hex.done $(OUT)/error.done $(OUT)/io.done $(OUT)/list/list.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/net/address.done $(OUT)/net/address/types.done $(OUT)/net/sasl.done $(OUT)/net/ssl.done $(OUT)/os/sockopt.done $(OUT)/string/utf8.done $(OUT)/sync/channel.done $(OUT)/time/timeout.done $(OUT)/vector/u8vector.done
	@./gxc1.sh db/postgresql-driver
$(OUT)/db/postgresql.done: $(OUT)/actor.done $(OUT)/db/interface.done $(OUT)/db/postgresql-driver.done $(OUT)/db/query.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/iter.done $(OUT)/iter/interface.done $(OUT)/net/address.done $(OUT)/net/address/types.done $(OUT)/net/ssl.done $(OUT)/sync/channel.done $(OUT)/text/rx.done $(OUT)/time/date.done $(OUT)/time/timeout.done
	@./gxc1.sh db/postgresql
$(OUT)/actor/message.done: $(OUT)/time/precise.done $(OUT)/time/time.done
	@./gxc1.sh actor/message
$(OUT)/actor/host.done: $(OUT)/actor/message.done
	@./gxc1.sh actor/host
$(OUT)/actor/state.done: $(OUT)/actor/host.done $(OUT)/actor/message.done $(OUT)/error.done $(OUT)/string/uuid.done
	@./gxc1.sh actor/state
$(OUT)/actor/interaction.done: $(OUT)/actor/host.done $(OUT)/actor/message.done $(OUT)/actor/state.done $(OUT)/error.done $(OUT)/stxparam.done $(OUT)/time/precise.done $(OUT)/time/time.done
	@./gxc1.sh actor/interaction -include-gambit-sharp
$(OUT)/actor/proto.done: $(OUT)/actor/interaction.done $(OUT)/actor/message.done $(OUT)/error.done
	@./gxc1.sh actor/proto
$(OUT)/actor/serde.done: $(OUT)/actor/message.done $(OUT)/actor/proto.done $(OUT)/io.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/serde/marshal.done $(OUT)/serde/unmarshal.done
	@./gxc1.sh actor/serde
$(OUT)/actor/api.done: $(OUT)/actor/host.done $(OUT)/actor/interaction.done $(OUT)/actor/message.done $(OUT)/actor/proto.done $(OUT)/actor/state.done
	@./gxc1.sh actor/api
$(OUT)/actor.done: $(OUT)/actor/api.done
	@./gxc1.sh actor
$(OUT)/ensemble/ucan/interface.done: $(OUT)/crypto/pkey.done $(OUT)/io/interface/base.done $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/ucan/interface
$(OUT)/ensemble/ucan/did.done: $(OUT)/crypto/libcrypto.done $(OUT)/crypto/pkey.done $(OUT)/encoding/base64.done $(OUT)/encoding/multibase.done $(OUT)/error.done
	@./gxc1.sh ensemble/ucan/did
$(OUT)/ensemble/ucan/util.done: $(OUT)/encoding/base64.done $(OUT)/ensemble/ucan/interface.done $(OUT)/serde/marshal.done $(OUT)/serde/unmarshal.done
	@./gxc1.sh ensemble/ucan/util
$(OUT)/ensemble/ucan/signing.done: $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/io.done $(OUT)/number/misc.done $(OUT)/string/utf8.done
	@./gxc1.sh ensemble/ucan/signing
$(OUT)/ensemble/ucan/cap.done: $(OUT)/crypto/pkey.done $(OUT)/crypto/random.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/ensemble/ucan/signing.done $(OUT)/error.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/ucan/cap
$(OUT)/ensemble/ucan/ext.done: $(OUT)/ensemble/ucan/cap.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done
	@./gxc1.sh ensemble/ucan/ext
$(OUT)/ensemble/auth.done: $(OUT)/ensemble/ucan/cap.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/log.done
	@./gxc1.sh ensemble/auth
$(OUT)/ensemble/host/util.done: $(OUT)/error.done $(OUT)/string/utf8.done
	@./gxc1.sh ensemble/host/util
$(OUT)/ensemble/host/thread.done: 
	@./gxc1.sh ensemble/host/thread
$(OUT)/ensemble/address.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/list/list.done $(OUT)/net/address.done $(OUT)/net/address/parser.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/string/stringer.done $(OUT)/text/rx.done
	@./gxc1.sh ensemble/address
$(OUT)/ensemble/host/addrbook/interface.done: $(OUT)/io/interface/base.done $(OUT)/net/address/types.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/host/addrbook/interface
$(OUT)/ensemble/host/addrbook/codec.done: $(OUT)/ensemble/address.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/ucan/did.done $(OUT)/error.done $(OUT)/list/list.done $(OUT)/net/address/types.done $(OUT)/string/utf8.done $(OUT)/vector/u8vector.done
	@./gxc1.sh ensemble/host/addrbook/codec
$(OUT)/ensemble/host/resolver/interface.done: $(OUT)/actor/message.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/error.done $(OUT)/io/interface/base.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/host/resolver/interface
$(OUT)/ensemble/host/resolver/util.done: $(OUT)/actor/message.done $(OUT)/ensemble/host/addrbook/codec.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/util.done $(OUT)/error.done
	@./gxc1.sh ensemble/host/resolver/util
$(OUT)/ensemble/host/resolver/proto.done: $(OUT)/actor/message.done $(OUT)/ensemble/host/addrbook/codec.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/resolver/util.done $(OUT)/ensemble/host/util.done $(OUT)/error.done $(OUT)/net/address/types.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/string/utf8.done
	@./gxc1.sh ensemble/host/resolver/proto
$(OUT)/ensemble/host/resolver/test-support.done: $(OUT)/actor/host.done $(OUT)/actor/message.done $(OUT)/actor/serde.done $(OUT)/actor/state.done $(OUT)/ensemble/host/addrbook/codec.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/error.done $(OUT)/interface.done
	@./gxc1.sh ensemble/host/resolver/test-support
$(OUT)/ensemble/host/publisher/interface.done: $(OUT)/actor/message.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/util.done $(OUT)/error.done $(OUT)/io/interface/base.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/host/publisher/interface
$(OUT)/ensemble/host/supervisor/interface.done: $(OUT)/actor/message.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/host/supervisor/interface
$(OUT)/ensemble/host/supervisor/proto.done: $(OUT)/actor/message.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/host/supervisor/proto
$(OUT)/ensemble/host/interface.done: $(OUT)/actor/host.done $(OUT)/actor/message.done $(OUT)/actor/serde.done $(OUT)/crypto/pkey.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/network/snapshot.done $(OUT)/ensemble/ucan/interface.done $(OUT)/io/interface.done $(OUT)/net/address/types.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/host/interface
$(OUT)/ensemble/svc/util.done: $(OUT)/actor.done $(OUT)/error.done $(OUT)/sync/completion.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/svc/util
$(OUT)/ensemble/svc/proto/data.done: $(OUT)/crypto/random.done $(OUT)/encoding/base64.done $(OUT)/encoding/zlib.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/proto/data
$(OUT)/ensemble/svc/proto/transfer.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/svc/proto/transfer
$(OUT)/ensemble/host/components.done: $(OUT)/actor/message.done $(OUT)/crypto/pkey.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/resolver/util.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/ucan/ext.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/list/list.done $(OUT)/net/address/types.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/host/components
$(OUT)/ensemble/host/network.done: $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/network/interface.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/net/address/types.done $(OUT)/serde/interface.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/host/network
$(OUT)/ensemble/host/config.done: $(OUT)/ensemble/host/publisher/interface.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/wire.done $(OUT)/error.done $(OUT)/io/bio/cache.done $(OUT)/io/msg/util.done $(OUT)/os/memory.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/host/config
$(OUT)/ensemble/host/codec.done: $(OUT)/actor/message.done $(OUT)/actor/serde.done $(OUT)/crypto/libcrypto.done $(OUT)/crypto/pkey.done $(OUT)/crypto/random.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/io.done $(OUT)/io/bio/cache.done $(OUT)/serde/marshal.done $(OUT)/serde/serialize.done $(OUT)/string/utf8.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/codec
$(OUT)/ensemble/host/output.done: $(OUT)/actor/message.done $(OUT)/crypto/pkey.done $(OUT)/encoding/zlib.done $(OUT)/ensemble/host/codec.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/network/interface.done $(OUT)/error.done $(OUT)/io.done $(OUT)/time/time.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/host/output
$(OUT)/ensemble/host/input.done: $(OUT)/actor/message.done $(OUT)/crypto/pkey.done $(OUT)/encoding/zlib.done $(OUT)/ensemble/host/auth.done $(OUT)/ensemble/host/base.done $(OUT)/ensemble/host/codec.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/interface.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/io.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/input
$(OUT)/ensemble/host/auth.done: $(OUT)/actor/message.done $(OUT)/ensemble/auth.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/ucan/cap.done $(OUT)/ensemble/ucan/ext.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/auth
$(OUT)/ensemble/host/proto.done: $(OUT)/actor/proto.done $(OUT)/ensemble/auth.done
	@./gxc1.sh ensemble/host/proto
$(OUT)/ensemble/host/base.done: $(OUT)/actor.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/output.done $(OUT)/ensemble/host/proto.done $(OUT)/ensemble/host/publisher/interface.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/supervisor/proto.done $(OUT)/ensemble/host/thread.done $(OUT)/ensemble/network/interface.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/list/list-builder.done $(OUT)/log.done $(OUT)/serde/interface.done $(OUT)/sync/channel.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/host/base
$(OUT)/ensemble/network/config.done: $(OUT)/ensemble/address.done $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/time/serde.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/network/config
$(OUT)/ensemble/network/error.done: $(OUT)/ensemble/auth.done $(OUT)/ensemble/network/wire.done $(OUT)/error.done
	@./gxc1.sh ensemble/network/error
$(OUT)/ensemble/network/capacity.done: $(OUT)/ensemble/network/interface.done
	@./gxc1.sh ensemble/network/capacity
$(OUT)/ensemble/network/log.done: $(OUT)/log.done
	@./gxc1.sh ensemble/network/log
$(OUT)/ensemble/network/thread.done: $(OUT)/ensemble/network/log.done $(OUT)/error.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/network/thread
$(OUT)/ensemble/network/listener.done: $(OUT)/ensemble/network/log.done $(OUT)/ensemble/network/thread.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/file.done $(OUT)/net/address.done $(OUT)/os/fcntl.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/network/listener
$(OUT)/ensemble/network/wire.done: $(OUT)/ensemble/network/config.done $(OUT)/error.done $(OUT)/number/misc.done $(OUT)/string/utf8.done $(OUT)/vector/u8vector.done
	@./gxc1.sh ensemble/network/wire
$(OUT)/ensemble/network/auth.done: $(OUT)/crypto/libcrypto.done $(OUT)/crypto/pkey.done $(OUT)/ensemble/network/wire.done $(OUT)/ensemble/ucan/cap.done $(OUT)/ensemble/ucan/ext.done $(OUT)/ensemble/ucan/interface.done $(OUT)/ensemble/ucan/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/api.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/number/misc.done $(OUT)/serde/marshal.done $(OUT)/serde/serialize.done $(OUT)/vector/u8vector.done
	@./gxc1.sh ensemble/network/auth
$(OUT)/ensemble/network/handshake.done: $(OUT)/crypto/random.done $(OUT)/ensemble/network/auth.done $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/thread.done $(OUT)/ensemble/network/tls.done $(OUT)/ensemble/network/wire.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/ensemble/ucan/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/net/ssl.done $(OUT)/number/misc.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/socket.done $(OUT)/sync/threads.done $(OUT)/time/time.done $(OUT)/time/timeout.done $(OUT)/vector/u8vector.done
	@./gxc1.sh ensemble/network/handshake
$(OUT)/ensemble/network/connector.done: $(OUT)/ensemble/address.done $(OUT)/ensemble/network/auth.done $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/handshake.done $(OUT)/ensemble/network/tls.done $(OUT)/ensemble/network/wire.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/list/list.done $(OUT)/net/address.done $(OUT)/net/ssl.done $(OUT)/number/misc.done $(OUT)/os/device.done $(OUT)/os/error.done $(OUT)/os/socket.done $(OUT)/time/time.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/network/connector
$(OUT)/ensemble/network/network.done: $(OUT)/ensemble/network/auth.done $(OUT)/ensemble/network/capacity.done $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/connection.done $(OUT)/ensemble/network/connector.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/handshake.done $(OUT)/ensemble/network/interface.done $(OUT)/ensemble/network/listener.done $(OUT)/ensemble/network/log.done $(OUT)/ensemble/network/renewal.done $(OUT)/ensemble/network/thread.done $(OUT)/ensemble/network/tls.done $(OUT)/ensemble/network/wire.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/list/list.done $(OUT)/net/address.done $(OUT)/net/ssl.done $(OUT)/number/misc.done $(OUT)/os/socket.done $(OUT)/sync/threads.done $(OUT)/time/time.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/network/network
$(OUT)/ensemble/network/stream.done: $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/bio/cache.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/time/time.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/network/stream
$(OUT)/ensemble/network/connection.done: $(OUT)/ensemble/network/auth.done $(OUT)/ensemble/network/capacity.done $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/handshake.done $(OUT)/ensemble/network/interface.done $(OUT)/ensemble/network/log.done $(OUT)/ensemble/network/renewal.done $(OUT)/ensemble/network/snapshot.done $(OUT)/ensemble/network/stream.done $(OUT)/ensemble/network/thread.done $(OUT)/ensemble/network/wire.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/iter.done $(OUT)/net/address.done $(OUT)/number/misc.done $(OUT)/struct/queue.done $(OUT)/time/time.done $(OUT)/time/timeout.done $(OUT)/vector/u8vector.done
	@./gxc1.sh ensemble/network/connection
$(OUT)/ensemble/network/renewal.done: $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/wire.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/number/misc.done
	@./gxc1.sh ensemble/network/renewal
$(OUT)/ensemble/network/interface.done: $(OUT)/ensemble/ucan/interface.done $(OUT)/io/interface/base.done $(OUT)/io/interface/socket.done $(OUT)/net/address/types.done $(OUT)/number/misc.done $(OUT)/os/device.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/network/interface
$(OUT)/ensemble/network/snapshot.done: $(OUT)/net/address/serde.done $(OUT)/net/address/types.done $(OUT)/os/device.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/network/snapshot
$(OUT)/ensemble/network/tls.done: $(OUT)/crypto/libcrypto.done $(OUT)/crypto/pkey.done $(OUT)/encoding/base32.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/ucan/did.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/net/ssl/libssl.done
	@./gxc1.sh ensemble/network/tls
$(OUT)/ensemble/network.done: $(OUT)/ensemble/network/auth.done $(OUT)/ensemble/network/config.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/interface.done $(OUT)/ensemble/network/network.done $(OUT)/ensemble/network/snapshot.done
	@./gxc1.sh ensemble/network
$(OUT)/ensemble/keystore/interface.done: $(OUT)/crypto/pkey.done $(OUT)/io/interface/base.done
	@./gxc1.sh ensemble/keystore/interface
$(OUT)/ensemble/keystore/crypto.done: $(OUT)/crypto/cipher.done $(OUT)/crypto/hmac.done $(OUT)/crypto/kdf.done $(OUT)/crypto/libcrypto.done $(OUT)/crypto/random.done $(OUT)/error.done $(OUT)/vector/u8vector.done
	@./gxc1.sh ensemble/keystore/crypto
$(OUT)/ensemble/keystore/store.done: $(OUT)/crypto/hmac.done $(OUT)/crypto/pkey.done $(OUT)/crypto/random.done $(OUT)/encoding/hex.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/keystore/interface.done $(OUT)/ensemble/ucan/did.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done
	@./gxc1.sh ensemble/keystore/store
$(OUT)/ensemble/keystore/memory.done: $(OUT)/crypto/random.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/keystore/interface.done $(OUT)/ensemble/keystore/store.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done
	@./gxc1.sh ensemble/keystore/memory
$(OUT)/ensemble/keystore/persistent.done: $(OUT)/crypto/random.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/keystore/interface.done $(OUT)/ensemble/keystore/store.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/file.done $(OUT)/io/interface.done $(OUT)/io/tempfile.done $(OUT)/os/device.done $(OUT)/os/fcntl.done $(OUT)/os/file.done $(OUT)/os/flock.done
	@./gxc1.sh ensemble/keystore/persistent
$(OUT)/ensemble/keystore/api.done: $(OUT)/ensemble/keystore/interface.done $(OUT)/ensemble/keystore/memory.done $(OUT)/ensemble/keystore/persistent.done
	@./gxc1.sh ensemble/keystore/api
$(OUT)/ensemble/keystore.done: $(OUT)/ensemble/keystore/api.done
	@./gxc1.sh ensemble/keystore
$(OUT)/ensemble/svc/sys/cap/interface.done: $(OUT)/ensemble/ucan/interface.done $(OUT)/interface.done $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/cap/interface
$(OUT)/ensemble/server/interface.done: $(OUT)/actor/message.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/interface.done $(OUT)/io/interface/base.done $(OUT)/net/address/types.done
	@./gxc1.sh ensemble/server/interface
$(OUT)/ensemble/server/capabilities.done: $(OUT)/ensemble/host/util.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/ensemble/ucan/ext.done $(OUT)/ensemble/ucan/interface.done $(OUT)/interface.done
	@./gxc1.sh ensemble/server/capabilities
$(OUT)/ensemble/config.done: $(OUT)/format.done $(OUT)/io/file.done $(OUT)/io/tempfile.done $(OUT)/net/address/parser.done $(OUT)/os/device.done $(OUT)/os/file.done $(OUT)/os/flock.done $(OUT)/string/path.done $(OUT)/text/rx.done
	@./gxc1.sh ensemble/config
$(OUT)/ensemble/server/config.done: $(OUT)/actor/message.done $(OUT)/actor/serde.done $(OUT)/ensemble/config.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/ucan/did.done $(OUT)/error.done $(OUT)/net/address/serde.done $(OUT)/net/address/types.done $(OUT)/os/flock.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/server/config
$(OUT)/ensemble/client/config.done: $(OUT)/actor/message.done $(OUT)/actor/serde.done $(OUT)/ensemble/config.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/ucan/did.done $(OUT)/os/flock.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/client/config
$(OUT)/ensemble/client/util.done: $(OUT)/crypto/pkey.done $(OUT)/ensemble/client/config.done $(OUT)/ensemble/host/addrbook.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/components.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/keystore.done $(OUT)/ensemble/ucan/context.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done
	@./gxc1.sh ensemble/client/util
$(OUT)/ensemble/agent/proto.done: $(OUT)/encoding/json.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/error.done $(OUT)/io.done $(OUT)/vector/u8vector.done
	@./gxc1.sh ensemble/agent/proto
$(OUT)/ensemble/agent.done: $(OUT)/ensemble/agent/proto.done $(OUT)/ensemble/auth.done $(OUT)/ensemble/config.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/ucan/cap.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/ensemble/ucan/util.done $(OUT)/error.done $(OUT)/format.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/net/address/types.done $(OUT)/time/duration.done
	@./gxc1.sh ensemble/agent
$(OUT)/ensemble/agent/stores.done: $(OUT)/ensemble/agent.done $(OUT)/ensemble/config.done $(OUT)/ensemble/keystore.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/keystore/interface.done $(OUT)/ensemble/ucan/cap.done $(OUT)/error.done $(OUT)/io/tempfile.done $(OUT)/string/path.done
	@./gxc1.sh ensemble/agent/stores
$(OUT)/ensemble/agent/server.done: $(OUT)/crypto/pkey.done $(OUT)/ensemble/agent.done $(OUT)/ensemble/agent/proto.done $(OUT)/ensemble/agent/stores.done $(OUT)/ensemble/client/util.done $(OUT)/ensemble/keystore.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/ucan/cap.done $(OUT)/ensemble/ucan/context.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/ext.done $(OUT)/ensemble/ucan/interface.done $(OUT)/ensemble/ucan/util.done $(OUT)/error.done $(OUT)/io.done $(OUT)/list/list.done $(OUT)/net/address.done $(OUT)/number/misc.done $(OUT)/os/fcntl.done $(OUT)/time/time.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/agent/server
$(OUT)/ensemble/client/interface.done: $(OUT)/actor.done $(OUT)/ensemble/auth.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/proto.done $(OUT)/ensemble/ucan/did.done $(OUT)/interface.done $(OUT)/io/interface/base.done
	@./gxc1.sh ensemble/client/interface
$(OUT)/ensemble/client.done: $(OUT)/actor.done $(OUT)/crypto/random.done $(OUT)/ensemble/auth.done $(OUT)/ensemble/client/config.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/host/api.done $(OUT)/ensemble/keystore.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/ucan/context.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/log.done $(OUT)/os/device.done $(OUT)/os/file.done $(OUT)/os/flock.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/client
$(OUT)/ensemble/svc/sys/cap/proto.done: $(OUT)/ensemble/ucan/interface.done $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/cap/proto
$(OUT)/ensemble/svc/sys/cap/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/ensemble/svc/sys/cap/proto.done $(OUT)/ensemble/ucan/interface.done $(OUT)/interface.done
	@./gxc1.sh ensemble/svc/sys/cap/client
$(OUT)/ensemble/svc/sys/cap/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/ensemble/svc/sys/cap/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/cap/service
$(OUT)/ensemble/svc/sys/cap.done: $(OUT)/ensemble/svc/sys/cap/client.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/ensemble/svc/sys/cap/service.done
	@./gxc1.sh ensemble/svc/sys/cap
$(OUT)/ensemble/svc/sys/control/interface.done: $(OUT)/actor/message.done $(OUT)/ensemble/server/config.done $(OUT)/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/control/interface
$(OUT)/ensemble/svc/sys/control/proto.done: $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/sys/control/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/control/proto
$(OUT)/ensemble/svc/sys/control/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/sys/control/interface.done $(OUT)/ensemble/svc/sys/control/proto.done $(OUT)/interface.done
	@./gxc1.sh ensemble/svc/sys/control/client
$(OUT)/ensemble/svc/sys/control/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/svc/sys/control/interface.done $(OUT)/ensemble/svc/sys/control/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/control/service
$(OUT)/ensemble/svc/sys/control.done: $(OUT)/ensemble/svc/sys/control/client.done $(OUT)/ensemble/svc/sys/control/interface.done $(OUT)/ensemble/svc/sys/control/service.done
	@./gxc1.sh ensemble/svc/sys/control
$(OUT)/ensemble/svc/sys/fs/interface.done: $(OUT)/actor/message.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/fs/interface
$(OUT)/ensemble/svc/sys/fs/proto.done: $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/fs/proto
$(OUT)/ensemble/svc/sys/fs/files.done: $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/fs/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/os/fcntl.done
	@./gxc1.sh ensemble/svc/sys/fs/files
$(OUT)/ensemble/svc/sys/fs/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/fs/interface.done $(OUT)/ensemble/svc/sys/fs/proto.done $(OUT)/interface.done
	@./gxc1.sh ensemble/svc/sys/fs/client
$(OUT)/ensemble/svc/sys/fs/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/proto/transfer.done $(OUT)/ensemble/svc/sys/fs/files.done $(OUT)/ensemble/svc/sys/fs/interface.done $(OUT)/ensemble/svc/sys/fs/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/os/fcntl.done $(OUT)/sync/completion.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/fs/service
$(OUT)/ensemble/svc/sys/fs.done: $(OUT)/ensemble/svc/sys/fs/client.done $(OUT)/ensemble/svc/sys/fs/interface.done $(OUT)/ensemble/svc/sys/fs/service.done
	@./gxc1.sh ensemble/svc/sys/fs
$(OUT)/ensemble/svc/sys/loader/interface.done: $(OUT)/ensemble/svc/proto/data.done $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/loader/interface
$(OUT)/ensemble/svc/sys/loader/proto.done: $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/loader/proto
$(OUT)/ensemble/svc/sys/loader/files.done: $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/error.done $(OUT)/format.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/os/fcntl.done
	@./gxc1.sh ensemble/svc/sys/loader/files
$(OUT)/ensemble/svc/sys/loader/runtime.done: $(OUT)/crypto/digest.done $(OUT)/ensemble/svc/sys/loader/files.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/error.done $(OUT)/io/file.done $(OUT)/log.done $(OUT)/log/interface.done
	@./gxc1.sh ensemble/svc/sys/loader/runtime
$(OUT)/ensemble/svc/sys/loader/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/ensemble/svc/sys/loader/proto.done $(OUT)/interface.done
	@./gxc1.sh ensemble/svc/sys/loader/client
$(OUT)/ensemble/svc/sys/loader/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/proto/transfer.done $(OUT)/ensemble/svc/sys/loader/files.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/ensemble/svc/sys/loader/proto.done $(OUT)/ensemble/svc/sys/loader/runtime.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/sync/completion.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/loader/service
$(OUT)/ensemble/svc/sys/loader.done: $(OUT)/ensemble/svc/sys/loader/client.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/ensemble/svc/sys/loader/service.done
	@./gxc1.sh ensemble/svc/sys/loader
$(OUT)/ensemble/svc/sys/resolver/interface.done: $(OUT)/actor/message.done $(OUT)/ensemble/host/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/resolver/interface
$(OUT)/ensemble/svc/sys/resolver/proto.done: $(OUT)/actor/message.done $(OUT)/net/address/types.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/resolver/proto
$(OUT)/ensemble/svc/sys/resolver/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/sys/resolver/interface.done $(OUT)/ensemble/svc/sys/resolver/proto.done $(OUT)/interface.done
	@./gxc1.sh ensemble/svc/sys/resolver/client
$(OUT)/ensemble/svc/sys/resolver/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/sys/resolver/interface.done $(OUT)/ensemble/svc/sys/resolver/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/resolver/service
$(OUT)/ensemble/svc/sys/resolver.done: $(OUT)/ensemble/svc/sys/resolver/client.done $(OUT)/ensemble/svc/sys/resolver/interface.done $(OUT)/ensemble/svc/sys/resolver/service.done
	@./gxc1.sh ensemble/svc/sys/resolver
$(OUT)/ensemble/svc/sys/inspect/interface.done: $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/network/snapshot.done $(OUT)/net/address/types.done $(OUT)/os/device.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/inspect/interface
$(OUT)/ensemble/svc/sys/inspect/proto.done: $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/inspect/proto
$(OUT)/ensemble/svc/sys/inspect/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/svc/sys/inspect/interface.done $(OUT)/ensemble/svc/sys/inspect/proto.done $(OUT)/interface.done
	@./gxc1.sh ensemble/svc/sys/inspect/client
$(OUT)/ensemble/svc/sys/inspect/snapshot.done: $(OUT)/actor/host.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/svc/sys/inspect/interface.done $(OUT)/error.done $(OUT)/iter.done $(OUT)/sync/wg.done
	@./gxc1.sh ensemble/svc/sys/inspect/snapshot
$(OUT)/ensemble/svc/sys/inspect/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/svc/sys/inspect/interface.done $(OUT)/ensemble/svc/sys/inspect/proto.done $(OUT)/ensemble/svc/sys/inspect/snapshot.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/inspect/service
$(OUT)/ensemble/svc/sys/inspect.done: $(OUT)/ensemble/svc/sys/inspect/client.done $(OUT)/ensemble/svc/sys/inspect/interface.done $(OUT)/ensemble/svc/sys/inspect/service.done
	@./gxc1.sh ensemble/svc/sys/inspect
$(OUT)/ensemble/svc/sys/exec/interface.done: $(OUT)/ensemble/address.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/config.done $(OUT)/io/interface/base.done $(OUT)/net/address/types.done $(OUT)/os/signal.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/exec/interface
$(OUT)/ensemble/svc/sys/exec/proto.done: $(OUT)/actor/message.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/ucan/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/exec/proto
$(OUT)/ensemble/svc/sys/exec/output.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface/base.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/exec/output
$(OUT)/ensemble/svc/sys/exec/attachment.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/exec/output.done $(OUT)/ensemble/svc/sys/exec/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/list/list.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/os/error.done $(OUT)/sync/completion.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/exec/attachment
$(OUT)/ensemble/svc/sys/exec/bootstrap.done: $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/error.done $(OUT)/format.done $(OUT)/io.done $(OUT)/net/address.done $(OUT)/net/address/serde.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/string/path.done $(OUT)/time/timeout.done $(OUT)/vector/u8vector.done
	@./gxc1.sh ensemble/svc/sys/exec/bootstrap
$(OUT)/ensemble/svc/sys/exec/podman.done: $(OUT)/encoding/json.done $(OUT)/ensemble/address.done $(OUT)/ensemble/svc/sys/exec/bootstrap.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/error.done $(OUT)/iter.done $(OUT)/list/list.done $(OUT)/list/list-builder.done $(OUT)/misc/process.done $(OUT)/net/address/parser.done $(OUT)/net/address/resolver.done $(OUT)/net/address/types.done $(OUT)/net/netip.done $(OUT)/os/process.done $(OUT)/string/path.done
	@./gxc1.sh ensemble/svc/sys/exec/podman
$(OUT)/ensemble/svc/sys/exec/owner.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/svc/sys/exec/attachment.done $(OUT)/ensemble/svc/sys/exec/bootstrap.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/exec/output.done $(OUT)/ensemble/svc/sys/exec/podman.done $(OUT)/ensemble/svc/sys/exec/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/list/list.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/os/process.done $(OUT)/sync/completion.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/exec/owner
$(OUT)/ensemble/svc/sys/exec/group.done: $(OUT)/actor.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/svc/sys/exec/attachment.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/exec/owner.done $(OUT)/ensemble/svc/sys/exec/podman.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/list/list.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/exec/group
$(OUT)/ensemble/svc/sys/exec/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/sys/exec/group.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/exec/owner.done $(OUT)/ensemble/svc/sys/exec/podman.done $(OUT)/ensemble/svc/sys/exec/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/exec/service
$(OUT)/ensemble/svc/sys/exec/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/exec/proto.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/exec/client
$(OUT)/ensemble/svc/sys/exec.done: $(OUT)/ensemble/svc/sys/exec/client.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/exec/service.done
	@./gxc1.sh ensemble/svc/sys/exec
$(OUT)/ensemble/client/shell.done: $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/error.done $(OUT)/io.done $(OUT)/io/bio/cache.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/os/device.done $(OUT)/os/fcntl.done $(OUT)/os/file.done $(OUT)/os/pty.done $(OUT)/sync/channel.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/client/shell
$(OUT)/ensemble/svc/sys/repl/interface.done: $(OUT)/actor/message.done $(OUT)/ensemble/ucan/interface.done $(OUT)/io/interface/base.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/repl/interface
$(OUT)/ensemble/svc/sys/repl/proto.done: $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/repl/proto
$(OUT)/ensemble/svc/sys/repl/code.done: $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/error.done $(OUT)/format.done $(OUT)/io/util.done $(OUT)/serde/marshal.done $(OUT)/serde/unmarshal.done
	@./gxc1.sh ensemble/svc/sys/repl/code
$(OUT)/ensemble/svc/sys/repl/console.done: $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/io.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/repl/console
$(OUT)/ensemble/svc/sys/repl/inspect.done: $(OUT)/ensemble/svc/sys/repl/code.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/error.done $(OUT)/list/list.done
	@./gxc1.sh ensemble/svc/sys/repl/inspect
$(OUT)/ensemble/svc/sys/repl/eval.done: $(OUT)/actor.done $(OUT)/ensemble/svc/sys/repl/code.done $(OUT)/ensemble/svc/sys/repl/console.done $(OUT)/ensemble/svc/sys/repl/inspect.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/ensemble/svc/sys/repl/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/repl/eval
$(OUT)/ensemble/svc/sys/repl/session.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/sys/repl/console.done $(OUT)/ensemble/svc/sys/repl/eval.done $(OUT)/ensemble/svc/sys/repl/inspect.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/ensemble/svc/sys/repl/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/repl/session
$(OUT)/ensemble/svc/sys/repl/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/ensemble/svc/sys/repl/proto.done $(OUT)/ensemble/svc/sys/repl/session.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/svc/sys/repl/service
$(OUT)/ensemble/svc/sys/repl/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/sys/repl/code.done $(OUT)/ensemble/svc/sys/repl/console.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/ensemble/svc/sys/repl/proto.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/repl/client
$(OUT)/ensemble/client/modules.done: $(OUT)/crypto/digest.done $(OUT)/crypto/random.done $(OUT)/encoding/hex.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/fs/interface.done $(OUT)/ensemble/svc/sys/loader/files.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/error.done $(OUT)/io.done
	@./gxc1.sh ensemble/client/modules
$(OUT)/ensemble/server/definition.done: $(OUT)/actor/message.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/server/config.done $(OUT)/net/address/types.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/server/definition
$(OUT)/ensemble/server/lang.done: $(OUT)/ensemble/address.done $(OUT)/ensemble/server/definition.done $(OUT)/net/address.done
	@./gxc1.sh ensemble/server/lang
$(OUT)/ensemble/server/release.done: $(OUT)/crypto/digest.done $(OUT)/encoding/hex.done $(OUT)/ensemble/config.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/definition.done $(OUT)/ensemble/svc/sys/loader/files.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/error.done $(OUT)/format.done $(OUT)/io.done $(OUT)/iter.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/string/misc.done $(OUT)/string/path.done
	@./gxc1.sh ensemble/server/release
$(OUT)/ensemble/server/bundle.done: $(OUT)/ensemble/client/modules.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/definition.done $(OUT)/ensemble/server/release.done $(OUT)/error.done $(OUT)/iter.done $(OUT)/string/path.done
	@./gxc1.sh ensemble/server/bundle
$(OUT)/ensemble/client/repl/modules.done: $(OUT)/crypto/random.done $(OUT)/encoding/base64.done $(OUT)/ensemble/client/modules.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/error.done $(OUT)/io.done
	@./gxc1.sh ensemble/client/repl/modules
$(OUT)/ensemble/client/repl/logs.done: $(OUT)/encoding/zlib.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/error.done $(OUT)/io.done $(OUT)/io/bio/cache.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/client/repl/logs
$(OUT)/ensemble/client/repl/memory.done: $(OUT)/actor.done $(OUT)/debug/memleak.done $(OUT)/ensemble/svc/sys/repl/code.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/error.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/client/repl/memory
$(OUT)/ensemble/client/repl.done: $(OUT)/actor.done $(OUT)/debug/memleak.done $(OUT)/ensemble/client/repl/logs.done $(OUT)/ensemble/client/repl/memory.done $(OUT)/ensemble/client/repl/modules.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/sys/inspect/interface.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/ensemble/svc/sys/repl/code.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/error.done $(OUT)/format.done $(OUT)/format/env.done $(OUT)/io.done $(OUT)/io/bio/buffer.done $(OUT)/log/level.done $(OUT)/sync/threads.done $(OUT)/text/parser/base.done $(OUT)/text/parser/ebnf/stream.done
	@./gxc1.sh ensemble/client/repl
$(OUT)/ensemble/svc/sys/repl.done: $(OUT)/ensemble/svc/sys/repl/client.done $(OUT)/ensemble/svc/sys/repl/code.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/ensemble/svc/sys/repl/service.done
	@./gxc1.sh ensemble/svc/sys/repl
$(OUT)/ensemble/svc/sys/logger/interface.done: $(OUT)/actor/message.done $(OUT)/actor/serde.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/ucan/interface.done $(OUT)/log/level.done $(OUT)/number/misc.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/logger/interface
$(OUT)/ensemble/svc/sys/logger/files.done: $(OUT)/ensemble/host/util.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/bio/cache.done $(OUT)/log/compress.done $(OUT)/log/interface.done $(OUT)/log/rotate.done $(OUT)/os/error.done $(OUT)/os/fcntl.done $(OUT)/os/file.done $(OUT)/sync/channel.done
	@./gxc1.sh ensemble/svc/sys/logger/files
$(OUT)/ensemble/svc/sys/logger/proto.done: $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done
	@./gxc1.sh ensemble/svc/sys/logger/proto
$(OUT)/ensemble/svc/sys/logger/search.done: $(OUT)/actor.done $(OUT)/encoding/zlib.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/svc/sys/logger/files.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/ensemble/svc/sys/logger/proto.done $(OUT)/ensemble/svc/util.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/log.done $(OUT)/text/rx.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/logger/search
$(OUT)/ensemble/svc/sys/logger/stream.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/svc/sys/logger/files.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/log.done $(OUT)/log/format.done $(OUT)/log/interface.done $(OUT)/sync/channel.done $(OUT)/sync/completion.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/svc/sys/logger/stream
$(OUT)/ensemble/svc/sys/logger/client.done: $(OUT)/actor.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/ensemble/svc/sys/logger/proto.done $(OUT)/interface.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/logger/client
$(OUT)/ensemble/svc/sys/logger/service.done: $(OUT)/actor.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/svc/proto/data.done $(OUT)/ensemble/svc/sys/logger/files.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/ensemble/svc/sys/logger/proto.done $(OUT)/ensemble/svc/sys/logger/search.done $(OUT)/ensemble/svc/sys/logger/stream.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/hash/types.done $(OUT)/interface.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/log/system.done $(OUT)/serde/interface.done $(OUT)/sync/channel.done $(OUT)/sync/completion.done $(OUT)/sync/threads.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/svc/sys/logger/service
$(OUT)/ensemble/svc/sys/logger.done: $(OUT)/ensemble/svc/sys/logger/client.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/ensemble/svc/sys/logger/service.done
	@./gxc1.sh ensemble/svc/sys/logger
$(OUT)/ensemble/svc/app/httpd.done: $(OUT)/actor.done $(OUT)/ensemble/config.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/release.done $(OUT)/ensemble/svc/sys/exec/client.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/logger/files.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/ensemble/svc/sys/logger/service.done $(OUT)/ensemble/svc/util.done $(OUT)/error.done $(OUT)/io.done $(OUT)/log.done $(OUT)/log/interface.done $(OUT)/net/http/server.done $(OUT)/net/http/server/log.done $(OUT)/os/pid.done $(OUT)/os/sockopt.done $(OUT)/sync/channel.done $(OUT)/sync/completion.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/svc/app/httpd
$(OUT)/ensemble/client/console.done: $(OUT)/actor.done $(OUT)/ensemble/agent.done $(OUT)/ensemble/auth.done $(OUT)/ensemble/client/interface.done $(OUT)/ensemble/client/repl.done $(OUT)/ensemble/client/repl/logs.done $(OUT)/ensemble/client/shell.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/server/definition.done $(OUT)/ensemble/svc/sys/exec/client.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/inspect/client.done $(OUT)/ensemble/svc/sys/inspect/interface.done $(OUT)/ensemble/svc/sys/loader/client.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/ensemble/svc/sys/logger/client.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/ensemble/svc/sys/repl/client.done $(OUT)/ensemble/svc/sys/repl/code.done $(OUT)/ensemble/svc/sys/repl/interface.done $(OUT)/ensemble/svc/sys/resolver/client.done $(OUT)/ensemble/svc/sys/resolver/interface.done $(OUT)/ensemble/ucan/did.done $(OUT)/error.done $(OUT)/format.done $(OUT)/format/env.done $(OUT)/interface.done $(OUT)/io.done $(OUT)/io/interface/base.done $(OUT)/sync/channel.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/client/console
$(OUT)/db/sqlite-driver.done: $(OUT)/ffi.done
	@./gxc1.sh db/sqlite-driver -cc-options "$$(pkg-config --cflags sqlite3) " -ld-options "$$(pkg-config --libs sqlite3)"
$(OUT)/db/sqlite.done: $(OUT)/db/interface.done $(OUT)/db/query.done $(OUT)/db/sqlite-driver.done $(OUT)/error.done $(OUT)/ffi.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/iter.done $(OUT)/iter/interface.done
	@./gxc1.sh db/sqlite
$(OUT)/ensemble/host/addrbook/db.done: $(OUT)/db/cache.done $(OUT)/db/db.done $(OUT)/db/interface.done $(OUT)/db/schema.done $(OUT)/db/sqlite.done $(OUT)/db/sqlite-driver.done $(OUT)/ensemble/host/addrbook/codec.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/iter.done $(OUT)/log.done $(OUT)/net/address/types.done $(OUT)/text/include.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/addrbook/db
$(OUT)/ensemble/host/addrbook/api.done: $(OUT)/ensemble/host/addrbook/codec.done $(OUT)/ensemble/host/addrbook/db.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done
	@./gxc1.sh ensemble/host/addrbook/api
$(OUT)/ensemble/host/addrbook.done: $(OUT)/ensemble/host/addrbook/api.done
	@./gxc1.sh ensemble/host/addrbook
$(OUT)/ensemble/host/resolver/resolver.done: $(OUT)/actor.done $(OUT)/ensemble/host/addrbook/codec.done $(OUT)/ensemble/host/addrbook/db.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/resolver/proto.done $(OUT)/ensemble/host/resolver/util.done $(OUT)/ensemble/host/thread.done $(OUT)/ensemble/host/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/list/alist.done $(OUT)/list/list.done $(OUT)/log.done $(OUT)/sync/completion.done $(OUT)/sync/threads.done $(OUT)/time/precise.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/resolver/resolver
$(OUT)/ensemble/host/resolver/api.done: $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/resolver/proto.done $(OUT)/ensemble/host/resolver/resolver.done $(OUT)/ensemble/host/resolver/util.done
	@./gxc1.sh ensemble/host/resolver/api
$(OUT)/ensemble/host/resolver.done: $(OUT)/ensemble/host/resolver/api.done
	@./gxc1.sh ensemble/host/resolver
$(OUT)/ensemble/host/sender.done: $(OUT)/actor.done $(OUT)/ensemble/auth.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/auth.done $(OUT)/ensemble/host/base.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/host/output.done $(OUT)/ensemble/host/proto.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/resolver/resolver.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/interface.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/list/list-builder.done $(OUT)/os/error.done $(OUT)/os/socket.done $(OUT)/sync/channel.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/sender
$(OUT)/ensemble/host/publisher/publisher.done: $(OUT)/actor.done $(OUT)/ensemble/host/addrbook/codec.done $(OUT)/ensemble/host/addrbook/db.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/base.done $(OUT)/ensemble/host/publisher/interface.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/resolver/proto.done $(OUT)/ensemble/host/resolver/util.done $(OUT)/ensemble/host/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/list/list.done $(OUT)/log.done $(OUT)/net/address/types.done $(OUT)/sync/completion.done $(OUT)/sync/threads.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/publisher/publisher
$(OUT)/ensemble/host/supervisor/supervisor.done: $(OUT)/actor.done $(OUT)/ensemble/host/base.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/supervisor/proto.done $(OUT)/ensemble/host/util.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/log.done $(OUT)/struct/dag.done $(OUT)/sync/completion.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/supervisor/supervisor
$(OUT)/ensemble/host/host.done: $(OUT)/actor.done $(OUT)/actor/host.done $(OUT)/ensemble/address.done $(OUT)/ensemble/auth.done $(OUT)/ensemble/host/addrbook.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/base.done $(OUT)/ensemble/host/components.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/host/input.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/network.done $(OUT)/ensemble/host/proto.done $(OUT)/ensemble/host/publisher/interface.done $(OUT)/ensemble/host/publisher/publisher.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/host/resolver/resolver.done $(OUT)/ensemble/host/resolver/util.done $(OUT)/ensemble/host/sender.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/supervisor/proto.done $(OUT)/ensemble/host/supervisor/supervisor.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/network.done $(OUT)/ensemble/network/error.done $(OUT)/ensemble/network/interface.done $(OUT)/ensemble/network/thread.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/log.done $(OUT)/net/address/types.done $(OUT)/serde/interface.done $(OUT)/string/uuid.done $(OUT)/sync/channel.done $(OUT)/sync/completion.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/host/host
$(OUT)/ensemble/host/api.done: $(OUT)/ensemble/host/config.done $(OUT)/ensemble/host/host.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/proto.done $(OUT)/ensemble/host/publisher/interface.done $(OUT)/ensemble/host/supervisor/interface.done
	@./gxc1.sh ensemble/host/api
$(OUT)/ensemble/host.done: $(OUT)/ensemble/host/api.done
	@./gxc1.sh ensemble/host
$(OUT)/ensemble/ucan/db.done: $(OUT)/db/cache.done $(OUT)/db/db.done $(OUT)/db/interface.done $(OUT)/db/schema.done $(OUT)/db/sqlite.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/ensemble/ucan/util.done $(OUT)/error.done $(OUT)/iter.done $(OUT)/text/include.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/ucan/db
$(OUT)/ensemble/ucan/context.done: $(OUT)/crypto/pkey.done $(OUT)/ensemble/keystore/interface.done $(OUT)/ensemble/ucan/cap.done $(OUT)/ensemble/ucan/db.done $(OUT)/ensemble/ucan/did.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/list/list.done $(OUT)/struct/lru.done $(OUT)/time/time.done
	@./gxc1.sh ensemble/ucan/context
$(OUT)/ensemble/server/util.done: $(OUT)/crypto/pkey.done $(OUT)/ensemble/host/addrbook/db.done $(OUT)/ensemble/host/addrbook/interface.done $(OUT)/ensemble/host/components.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/keystore.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/ucan/context.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done
	@./gxc1.sh ensemble/server/util
$(OUT)/ensemble/server/server.done: $(OUT)/actor.done $(OUT)/ensemble/address.done $(OUT)/ensemble/host/api.done $(OUT)/ensemble/host/proto.done $(OUT)/ensemble/host/supervisor/interface.done $(OUT)/ensemble/host/supervisor/supervisor.done $(OUT)/ensemble/host/util.done $(OUT)/ensemble/keystore.done $(OUT)/ensemble/network/auth.done $(OUT)/ensemble/server/capabilities.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/server/release.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/ensemble/svc/sys/loader/interface.done $(OUT)/ensemble/svc/sys/loader/proto.done $(OUT)/ensemble/svc/sys/logger.done $(OUT)/ensemble/ucan/context.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/list/list.done $(OUT)/log.done $(OUT)/os/device.done $(OUT)/os/file.done $(OUT)/os/flock.done
	@./gxc1.sh ensemble/server/server
$(OUT)/ensemble/server/runner.done: $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/server/server.done $(OUT)/ensemble/svc/sys/control.done $(OUT)/ensemble/svc/sys/logger/interface.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/io/interface.done $(OUT)/io/interface/base.done $(OUT)/log.done $(OUT)/os/device.done $(OUT)/os/exec.done $(OUT)/os/file.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/sync/completion.done
	@./gxc1.sh ensemble/server/runner
$(OUT)/ensemble/server/subserver.done: $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/server/runner.done $(OUT)/ensemble/server/util.done $(OUT)/ensemble/svc/sys/cap.done $(OUT)/ensemble/svc/sys/exec.done $(OUT)/ensemble/svc/sys/exec/bootstrap.done $(OUT)/ensemble/svc/sys/exec/interface.done $(OUT)/ensemble/svc/sys/fs.done $(OUT)/ensemble/svc/sys/inspect.done $(OUT)/ensemble/svc/sys/loader.done $(OUT)/ensemble/svc/sys/repl.done $(OUT)/ensemble/svc/sys/resolver.done $(OUT)/error.done $(OUT)/io.done $(OUT)/net/address.done $(OUT)/net/netip.done
	@./gxc1.sh ensemble/server/subserver
$(OUT)/ensemble/server/local-runner.done: $(OUT)/encoding/base64.done $(OUT)/ensemble/agent/proto.done $(OUT)/ensemble/keystore/crypto.done $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/server/runner.done $(OUT)/ensemble/server/server.done $(OUT)/ensemble/server/util.done $(OUT)/ensemble/svc/sys/cap.done $(OUT)/ensemble/svc/sys/cap/interface.done $(OUT)/ensemble/svc/sys/control.done $(OUT)/ensemble/svc/sys/exec.done $(OUT)/ensemble/svc/sys/fs.done $(OUT)/ensemble/svc/sys/inspect.done $(OUT)/ensemble/svc/sys/loader.done $(OUT)/ensemble/svc/sys/repl.done $(OUT)/ensemble/svc/sys/resolver.done $(OUT)/ensemble/ucan/interface.done $(OUT)/ensemble/ucan/util.done $(OUT)/error.done $(OUT)/io.done $(OUT)/misc/ports.done $(OUT)/net/address.done $(OUT)/os/exec.done $(OUT)/sync/threads.done
	@./gxc1.sh ensemble/server/local-runner
$(OUT)/ensemble/server/deploy.done: $(OUT)/actor/message.done $(OUT)/crypto/digest.done $(OUT)/encoding/hex.done $(OUT)/ensemble/agent/proto.done $(OUT)/ensemble/config.done $(OUT)/ensemble/host/config.done $(OUT)/ensemble/host/interface.done $(OUT)/ensemble/host/resolver/interface.done $(OUT)/ensemble/server/definition.done $(OUT)/ensemble/server/release.done $(OUT)/ensemble/server/util.done $(OUT)/ensemble/ucan/interface.done $(OUT)/error.done $(OUT)/io.done $(OUT)/iter.done $(OUT)/list/list.done $(OUT)/net/address.done $(OUT)/os/device.done $(OUT)/os/file.done $(OUT)/os/flock.done $(OUT)/serde/deserialize.done $(OUT)/serde/interface.done $(OUT)/string/path.done $(OUT)/time/timeout.done
	@./gxc1.sh ensemble/server/deploy
$(OUT)/ensemble/server.done: $(OUT)/ensemble/server/config.done $(OUT)/ensemble/server/interface.done $(OUT)/ensemble/server/runner.done $(OUT)/ensemble/server/server.done
	@./gxc1.sh ensemble/server
$(OUT)/db.done: $(OUT)/db/cache.done $(OUT)/db/connpool.done $(OUT)/db/db.done $(OUT)/db/interface.done $(OUT)/db/schema.done
	@./gxc1.sh db
$(OUT)/encoding/multibase.done: $(OUT)/encoding/base58.done $(OUT)/encoding/base64.done $(OUT)/error.done
	@./gxc1.sh encoding/multibase
$(OUT)/text/markup/sxml/print.done: $(OUT)/string/misc.done
	@./gxc1.sh text/markup/sxml/print
$(OUT)/text/markup/sxml/ssax.done: $(OUT)/error.done $(OUT)/string/misc.done
	@./gxc1.sh text/markup/sxml/ssax
$(OUT)/text/markup/sxml/sxpath.done: $(OUT)/error.done
	@./gxc1.sh text/markup/sxml/sxpath
$(OUT)/text/markup/sxml/xml.done: $(OUT)/build-config.done $(OUT)/text/markup/sxml/print.done $(OUT)/text/markup/sxml/ssax.done
	@./gxc1.sh text/markup/sxml/xml
$(OUT)/text/markup/sxml/sxml-inf.done: 
	@./gxc1.sh text/markup/sxml/sxml-inf
$(OUT)/text/markup/sxml/html/parser.done: $(OUT)/error.done $(OUT)/list/list.done $(OUT)/string/misc.done $(OUT)/text/markup/sxml/print.done
	@./gxc1.sh text/markup/sxml/html/parser
$(OUT)/text/markup/sxml.done: $(OUT)/deprecation.done $(OUT)/text/markup/sxml/html/parser.done $(OUT)/text/markup/sxml/print.done $(OUT)/text/markup/sxml/sxml-inf.done $(OUT)/text/markup/sxml/sxpath.done $(OUT)/text/markup/sxml/xml.done
	@./gxc1.sh text/markup/sxml
$(OUT)/text/markup/scan-input.done: $(OUT)/encoding/utf8.done $(OUT)/text/parser/char-set.done
	@./gxc1.sh text/markup/scan-input
$(OUT)/text/markup/input.done: $(OUT)/io/bio/api.done $(OUT)/io/interface/base.done $(OUT)/io/util.done $(OUT)/misc/ports.done $(OUT)/text/markup/scan-input.done
	@./gxc1.sh text/markup/input
$(OUT)/text/markup/output.done: $(OUT)/encoding/utf8.done $(OUT)/error.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/output.done $(OUT)/io/bio/types.done
	@./gxc1.sh text/markup/output
$(OUT)/text/markup/sink.done: $(OUT)/error.done $(OUT)/io/bio/api.done $(OUT)/io/bio/buffer.done $(OUT)/io/bio/cache.done $(OUT)/io/bio/types.done $(OUT)/io/interface/base.done $(OUT)/io/interface/bio.done $(OUT)/text/markup/output.done
	@./gxc1.sh text/markup/sink
$(OUT)/text/markup/xml/node.done: $(OUT)/error.done $(OUT)/text/markup/scan-input.done
	@./gxc1.sh text/markup/xml/node
$(OUT)/text/markup/xml/scanner.done: $(OUT)/encoding/utf8.done $(OUT)/error.done $(OUT)/io/bio/types.done $(OUT)/struct/rbtree.done $(OUT)/text/markup/output.done $(OUT)/text/markup/scan-input.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/xml/scanner
$(OUT)/text/markup/xml/types.done: $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/xml/types
$(OUT)/text/markup/xml/reader.done: $(OUT)/error.done $(OUT)/text/markup/input.done $(OUT)/text/markup/xml/node.done $(OUT)/text/markup/xml/scanner.done
	@./gxc1.sh text/markup/xml/reader
$(OUT)/text/markup/xml/emitter.done: $(OUT)/encoding/utf8.done $(OUT)/error.done $(OUT)/io/bio/types.done $(OUT)/struct/rbtree.done $(OUT)/text/markup/output.done $(OUT)/text/markup/scan-input.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/xml/emitter
$(OUT)/text/markup/xml/writer.done: $(OUT)/error.done $(OUT)/io/bio/types.done $(OUT)/text/markup/output.done $(OUT)/text/markup/sink.done $(OUT)/text/markup/xml/emitter.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/xml/writer
$(OUT)/text/markup/xml.done: $(OUT)/text/markup/xml/reader.done $(OUT)/text/markup/xml/types.done $(OUT)/text/markup/xml/writer.done
	@./gxc1.sh text/markup/xml
$(OUT)/text/markup/html/node.done: $(OUT)/error.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/html/node
$(OUT)/text/markup/html/atoms.done: 
	@./gxc1.sh text/markup/html/atoms
$(OUT)/text/markup/html/rules.done: $(OUT)/text/markup/html/atoms.done $(OUT)/text/markup/scan-input.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/html/rules
$(OUT)/text/markup/html/types.done: $(OUT)/error.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/html/types
$(OUT)/text/markup/html/entities.done: 
	@./gxc1.sh text/markup/html/entities
$(OUT)/text/markup/html/scanner.done: $(OUT)/encoding/utf8.done $(OUT)/error.done $(OUT)/io/bio/types.done $(OUT)/struct/rbtree.done $(OUT)/text/markup/html/atoms.done $(OUT)/text/markup/html/entities.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/output.done $(OUT)/text/markup/scan-input.done
	@./gxc1.sh text/markup/html/scanner
$(OUT)/text/markup/html/tokenizer.done: $(OUT)/error.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/html/scanner.done $(OUT)/text/markup/input.done $(OUT)/text/markup/scan-input.done
	@./gxc1.sh text/markup/html/tokenizer
$(OUT)/text/markup/html/builder.done: $(OUT)/text/markup/html/atoms.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/html/scanner.done $(OUT)/text/markup/scan-input.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/html/builder
$(OUT)/text/markup/html/reader.done: $(OUT)/error.done $(OUT)/text/markup/html/builder.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/html/scanner.done $(OUT)/text/markup/html/tokenizer.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/html/reader
$(OUT)/text/markup/html/emitter.done: $(OUT)/encoding/utf8.done $(OUT)/error.done $(OUT)/io/bio/types.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/output.done $(OUT)/text/markup/scan-input.done $(OUT)/text/markup/xml/node.done $(OUT)/text/parser/char-set.done
	@./gxc1.sh text/markup/html/emitter
$(OUT)/text/markup/html/writer.done: $(OUT)/error.done $(OUT)/io/bio/types.done $(OUT)/text/markup/html/emitter.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/output.done $(OUT)/text/markup/sink.done
	@./gxc1.sh text/markup/html/writer
$(OUT)/text/markup/html.done: $(OUT)/text/markup/html/reader.done $(OUT)/text/markup/html/types.done $(OUT)/text/markup/html/writer.done
	@./gxc1.sh text/markup/html
$(OUT)/text/markup/base/ast.done: $(OUT)/error.done
	@./gxc1.sh text/markup/base/ast
$(OUT)/text/markup/base/text.done: $(OUT)/string/misc.done $(OUT)/text/markup/base/ast.done
	@./gxc1.sh text/markup/base/text
$(OUT)/text/markup/base/document.done: $(OUT)/error.done $(OUT)/text/markup/base/ast.done $(OUT)/text/markup/base/text.done
	@./gxc1.sh text/markup/base/document
$(OUT)/text/markup/djot/ast.done: $(OUT)/error.done $(OUT)/text/markup/base/ast.done
	@./gxc1.sh text/markup/djot/ast
$(OUT)/text/markup/djot/attributes.done: $(OUT)/string/misc.done $(OUT)/text/markup/djot/ast.done
	@./gxc1.sh text/markup/djot/attributes
$(OUT)/text/markup/djot/inline.done: $(OUT)/error.done $(OUT)/string/misc.done $(OUT)/text/markup/base/text.done $(OUT)/text/markup/djot/ast.done $(OUT)/text/markup/djot/attributes.done
	@./gxc1.sh text/markup/djot/inline
$(OUT)/text/markup/djot/block.done: $(OUT)/error.done $(OUT)/string/misc.done $(OUT)/text/markup/djot/ast.done $(OUT)/text/markup/djot/attributes.done $(OUT)/text/markup/djot/inline.done
	@./gxc1.sh text/markup/djot/block
$(OUT)/text/markup/djot/parse.done: $(OUT)/text/markup/base/document.done $(OUT)/text/markup/djot/ast.done $(OUT)/text/markup/djot/block.done
	@./gxc1.sh text/markup/djot/parse
$(OUT)/text/markup/base/render.done: $(OUT)/error.done $(OUT)/interface.done $(OUT)/text/markup/base/ast.done $(OUT)/text/markup/base/text.done $(OUT)/text/markup/html/atoms.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/html/types.done $(OUT)/text/markup/html/writer.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/base/render
$(OUT)/text/markup/djot/api.done: $(OUT)/io/interface/base.done $(OUT)/io/util.done $(OUT)/text/markup/base/render.done $(OUT)/text/markup/djot/ast.done $(OUT)/text/markup/djot/parse.done $(OUT)/text/markup/html/writer.done
	@./gxc1.sh text/markup/djot/api
$(OUT)/text/markup/djot.done: $(OUT)/text/markup/djot/api.done
	@./gxc1.sh text/markup/djot
$(OUT)/text/markup/md/ast.done: $(OUT)/text/markup/base/ast.done
	@./gxc1.sh text/markup/md/ast
$(OUT)/text/markup/md/dialect.done: 
	@./gxc1.sh text/markup/md/dialect
$(OUT)/text/markup/md/inline.done: $(OUT)/string/misc.done $(OUT)/text/markup/base/text.done $(OUT)/text/markup/md/ast.done $(OUT)/text/markup/md/dialect.done $(OUT)/text/parsec.done $(OUT)/text/parsec/stream.done
	@./gxc1.sh text/markup/md/inline
$(OUT)/text/markup/md/block.done: $(OUT)/string/misc.done $(OUT)/text/markup/base/text.done $(OUT)/text/markup/md/ast.done $(OUT)/text/markup/md/dialect.done $(OUT)/text/markup/md/inline.done
	@./gxc1.sh text/markup/md/block
$(OUT)/text/markup/md.done: $(OUT)/io/interface/base.done $(OUT)/io/util.done $(OUT)/text/markup/base/document.done $(OUT)/text/markup/base/render.done $(OUT)/text/markup/md/ast.done $(OUT)/text/markup/md/block.done $(OUT)/text/markup/md/dialect.done
	@./gxc1.sh text/markup/md
$(OUT)/text/markup/txi/ast.done: $(OUT)/text/markup/base/ast.done
	@./gxc1.sh text/markup/txi/ast
$(OUT)/text/markup/txi/parse.done: $(OUT)/string/misc.done $(OUT)/text/markup/base/text.done $(OUT)/text/markup/txi/ast.done $(OUT)/text/parsec.done
	@./gxc1.sh text/markup/txi/parse
$(OUT)/text/markup/txi.done: $(OUT)/io/interface/base.done $(OUT)/io/util.done $(OUT)/text/markup/base/document.done $(OUT)/text/markup/base/render.done $(OUT)/text/markup/txi/ast.done $(OUT)/text/markup/txi/parse.done
	@./gxc1.sh text/markup/txi
$(OUT)/net/s3/interface.done: 
	@./gxc1.sh net/s3/interface
$(OUT)/net/s3/sigv4.done: $(OUT)/crypto/digest.done $(OUT)/crypto/hmac.done $(OUT)/encoding/hex.done $(OUT)/net/uri.done
	@./gxc1.sh net/s3/sigv4
$(OUT)/net/s3/response.done: $(OUT)/error.done $(OUT)/text/markup/xml/reader.done $(OUT)/text/markup/xml/types.done
	@./gxc1.sh net/s3/response
$(OUT)/net/s3/client.done: $(OUT)/crypto/digest.done $(OUT)/encoding/hex.done $(OUT)/error.done $(OUT)/interface.done $(OUT)/net/http/client.done $(OUT)/net/s3/interface.done $(OUT)/net/s3/response.done $(OUT)/net/s3/sigv4.done $(OUT)/net/url.done $(OUT)/string/misc.done $(OUT)/time/date.done
	@./gxc1.sh net/s3/client
$(OUT)/net/s3.done: $(OUT)/net/s3/client.done $(OUT)/net/s3/interface.done
	@./gxc1.sh net/s3
$(OUT)/text/markup/tal/reader.done: $(OUT)/string/utf8.done $(OUT)/text/markup/html/atoms.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/html/scanner.done $(OUT)/text/markup/scan-input.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/tal/reader
$(OUT)/text/markup/tal/compiler.done: $(OUT)/io/bio/types.done $(OUT)/text/markup/html/emitter.done $(OUT)/text/markup/html/node.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/output.done $(OUT)/text/markup/tal/reader.done $(OUT)/text/markup/xml/node.done
	@./gxc1.sh text/markup/tal/compiler
$(OUT)/text/markup/tal/runtime.done: $(OUT)/error.done $(OUT)/io/bio/types.done $(OUT)/iter.done $(OUT)/iter/interface.done $(OUT)/text/markup/html/emitter.done $(OUT)/text/markup/html/rules.done $(OUT)/text/markup/output.done
	@./gxc1.sh text/markup/tal/runtime
$(OUT)/text/markup/tal.done: $(OUT)/text/markup/tal/compiler.done $(OUT)/text/markup/tal/reader.done $(OUT)/text/markup/tal/runtime.done
	@./gxc1.sh text/markup/tal
