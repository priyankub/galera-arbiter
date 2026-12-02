# Same base image and digest as the Galera nodes in the author's private
# DNS cluster config, so garbd and the nodes' libgalera_smm always come
# from the same galera-4 release. Renovate bumps both Dockerfiles' digests
# independently; if they drift, garbd and the nodes can still speak to each
# other (the wire protocol is versioned, not tied to the packaging), but
# keeping them matched is the point.
FROM mariadb:11.8.10@sha256:f9c8e1499321d4fef75cd16828bfa6e64a108710ab50c27a27e27812f22afc24
RUN apt-get update && apt-get install -y --no-install-recommends galera-arbitrator-4 && rm -rf /var/lib/apt/lists/*
ENTRYPOINT ["garbd"]
