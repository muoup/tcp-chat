package("tcp_chat")
stdlib("std")

local debug = debug_profile()
debug:backend("llvm")

local release = profile("release")
release:backend("llvm")
release:optimize("O3")

local client = target("client", "executable")
client:match("client.chl")

local client = target("server", "executable")
client:match("server.chl")
