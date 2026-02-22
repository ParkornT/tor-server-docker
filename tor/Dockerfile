FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y tor curl --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

COPY torrc /etc/tor/torrc

RUN mkdir -p /var/lib/tor/my_website \
    && chown -R debian-tor:debian-tor /var/lib/tor/my_website \
    && chmod 700 /var/lib/tor/my_website

# Start Tor and print onion address when ready
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER debian-tor
ENTRYPOINT ["/entrypoint.sh"]
