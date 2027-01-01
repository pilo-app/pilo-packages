# HTTP check

Waits until an address answers with a 2xx or 3xx status. It runs on the Host, so it can reach addresses that listen
there only, such as `http://127.0.0.1:8000/up`. The built-in HTTP step asks once, from Pilo itself.

The Host needs `curl`.
