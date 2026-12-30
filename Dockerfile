FROM ubuntu:24.04

RUN apt update && apt install -y curl sudo

RUN useradd --create-home --groups sudo docker \
  && echo "docker ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

USER docker
WORKDIR /home/docker

COPY --chown=docker:docker . ./ghq/github.com/mkizka/dotfiles
RUN curl -fsSL https://mise.run | sh
RUN mkdir -p ~/.config \
  && ln -s ~/ghq/github.com/mkizka/dotfiles/home/.config/mise ~/.config/mise \
  && ~/.local/bin/mise bootstrap --yes --update

CMD ["/home/linuxbrew/.linuxbrew/bin/zsh"]
