# HAProxy Playground

A local sandbox for experimenting with HAProxy. The stack is two containers: HAProxy acting as a load balancer / reverse proxy and [httpbin](https://httpbin.org/) as a dumb backend that echoes whatever you throw at it. Everything is configured through a single `haproxy/conf/haproxy.cfg` — no rebuilds needed, just reload.

## Stack

```
curl → HAProxy :8080 → httpbin :9000
             ↓
         stats :8404
```

| Container      | Image                | Port       |
|----------------|----------------------|------------|
| haproxy        | haproxy:3.0          | 8080, 8404 |
| haproxy-httpbin| kennethreitz/httpbin | 9000       |

HAProxy is capped at **0.5 CPU / 128 MB RAM** so you can observe what happens under load without melting your machine.

## Getting started

```bash
# Start everything
make up

# Check it's alive
curl http://localhost:8080/api/get

# Open the stats dashboard
open http://localhost:8404/stats
```

## Make targets

| Target    | What it does                                     |
|-----------|--------------------------------------------------|
| `up`      | Start the stack                                  |
| `down`    | Stop and remove containers                       |
| `restart` | Force-recreate containers                        |
| `logs`    | Follow HAProxy logs                              |
| `reload`  | Graceful reload — no dropped connections (SIGHUP)|
| `shell`   | Shell inside the HAProxy container               |
| `test`    | Validate config syntax (`haproxy -c`)            |
| `stats`   | Live CPU/memory usage for both containers        |

## Config file

```
haproxy/conf/
  haproxy.cfg   — global, defaults, frontend, backend and stats sections
```

Edit `haproxy/conf/haproxy.cfg` then run `make reload` — no restart needed.

## Stats page

HAProxy has a built-in dashboard at [http://localhost:8404/stats](http://localhost:8404/stats). It shows:

- Real-time request rates and error counts
- Backend server health status
- Session and queue metrics

## Watching requests

Run this in a terminal to see live responses every 2 seconds:

```bash
watch -n 2 'curl -s http://localhost:8080/api/get'
```

Install `watch` if needed:

```bash
brew install watch
```
