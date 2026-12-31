# Records docs/demo/demo.gif in a throwaway container: tools get installed
# there, never on your machine, and no real host name or IP is shown.
#
# From the repository root:
#   docker build -t bash3lper-demo -f docs/demo/Dockerfile .
#   docker run --name b3demo --hostname demo bash3lper-demo
#   docker cp b3demo:/out/demo.gif docs/demo/demo.gif
#   docker rm b3demo
FROM ghcr.io/charmbracelet/vhs:v2.0.1
RUN apt-get update && apt-get install -y --no-install-recommends sudo less \
    && echo 'debconf debconf/frontend select Noninteractive' | debconf-set-selections
ENV LANG=C.UTF-8
WORKDIR /root/Bash3lper
COPY bash3lper VERSION ./
COPY lib lib
COPY tools.d tools.d
COPY figlet-fonts figlet-fonts
COPY docs/demo/demo.tape /demo.tape
RUN mkdir /out
ENTRYPOINT ["vhs", "/demo.tape"]
