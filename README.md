# Linda — repositório APT (Debian 13)

Pacotes `.deb` do leitor de tela Linda (`linda` e `linda-python`, com wxPython 4.3.2
privado), construídos em Debian 13 pelo workflow
`ohackercego/linda/.github/workflows/linda-packages.yml`.

## Instalar

```sh
curl -fsSL https://raw.githubusercontent.com/ohackercego/linda-apt/main/install.sh | sudo sh
```

O instalador detecta a sua distribuição (Debian, Kali, Ubuntu) e configura o
repositório APT, a chave e instala o Linda.

Para sessões Wayland, instale também o `linda-keyd` (veja a seção "linda-keyd on
other distributions" no readme do Linda).

## Arquivos

- `Packages`, `Packages.gz`, `Release` — índice do repositório (plano, `./`).
- `linda_amd64.deb`, `linda-python_amd64.deb` — os pacotes da última publicação.

Para atualizar: substituir os `.deb` e regerar `Packages`/`Release` com
`dpkg-scanpackages --multiversion . /dev/null > Packages`, `gzip -kf Packages` e
`apt-ftparchive release . > Release`.
