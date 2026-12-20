### cifra-cesar-rot13

Script em Bash para cifrar e decifrar textos com a cifra de César e com ROT13.

### Uso

O script lê o texto da entrada padrão (stdin) e escreve o resultado na saída padrão.

```bash
echo "THE QUICK BROWN FOX" | caesar 3     # QEB NRFZH YOLTK CLU
echo "QEB NRFZH YOLTK CLU" | caesar -3    # THE QUICK BROWN FOX
echo "THE QUICK BROWN FOX" | rot13        # GUR DHVPX OEBJA SBK
echo "GUR DHVPX OEBJA SBK" | rot13        # THE QUICK BROWN FOX
