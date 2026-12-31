# vimrc

My Vim configuration. Any one of the commands below is enough to install it.

**curl**

```sh
curl -fsSL https://raw.githubusercontent.com/shahverd/vimrc/HEAD/vimrc -o ~/.vimrc && vim +q
```

**git**

```sh
git clone https://github.com/shahverd/vimrc ~/.vim && vim
```

**vim**

```sh
vim -c 'e https://raw.githubusercontent.com/shahverd/vimrc/HEAD/vimrc' -c 'w! ~/.vimrc' -c 'qa' && vim
```
