# Railway NGINX-RTMP Origin

This service is a dedicated RTMP origin for Railway using NGINX with the RTMP module.

## Why this version

Railway TCP Proxy forwards raw TCP traffic to an internal port you choose, so RTMP ingest should be exposed through TCP Proxy rather than normal public HTTP domains.

## Variables

Set these in Railway:
- `HTTP_PORT=8080`
- `RTMP_PORT=1935`
- `STREAM_APP=live`
- `STREAM_KEY=mystream`

## Railway networking

- Keep normal Public Networking for the HTTP page and `/health` on port `8080`.
- Add **TCP Proxy** for internal port `1935`.
- Railway will generate a public TCP proxy host and port for OBS.

## OBS settings

After TCP Proxy is created:
- Server: `rtmp://<tcp-proxy-host>:<tcp-proxy-port>/live`
- Stream Key: `mystream`

If you changed `STREAM_APP` or `STREAM_KEY`, use those values instead.

## Private URL for your HLS/player service

From another service in the same Railway environment:

`INPUT_URL=rtmp://rtmp-origin.railway.internal:1935/live/mystream`

Replace `rtmp-origin` with your actual Railway service name.

## Verification

- Open `/health` on the HTTP domain.
- Start streaming from OBS.
- Your HLS/player service should be able to pull from the private RTMP URL.
