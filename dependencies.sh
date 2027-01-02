# Shell script to report versions of all agda-pages software depedencies

print_and_exec(){
  printf "\n%s: %s %s\n\n" "$1" "$2" "($3)"
  $2
  printf "\n"
}

printf "Agda-Pages websites are currently generated using the versions listed below.\n"
printf "Use of different versions may affect the generated websites or lead to errors.\n"

print_and_exec "Agda" "agda --version" ">= 2.8.0"
# Not yet tested with agda v2.9

print_and_exec "Awesome-nav" "pip show mkdocs-awesome-nav" ">= 3.3.0"
# https://lukasgeiter.github.io/mkdocs-awesome-nav/#installation

print_and_exec "GNU Make" "make --version" ">= 3.81"
# https://www.gnu.org/software/make/manual/make.html

print_and_exec "MaterialX" "pip show mkdocs-materialx" ">= 10.2.0"
# https://jaywhj.github.io/mkdocs-materialx/changelog/upgrade.html?h=upgrade#how-to-upgrade

print_and_exec "mike" "mike --version" ">= 2.2.0"
# https://github.com/jimporter/mike/

print_and_exec "minify-html" "pip show mkdocs-minify-html-plugin" ">= 0.3.23"
# https://github.com/monosans/mkdocs-minify-html-plugin

print_and_exec "pip" "pip --version" ">= 26.3"
# https://pip.pypa.io/en/stable/installation/

print_and_exec "ProperDocs" "properdocs --version" "1.6.7"
# https://github.com/ProperDocs/properdocs

print_and_exec "Python" "python3 --version" ">= 3.15"
# https://www.python.org/downloads/

print_and_exec "sd" "sd --version" "1.0.0"
# https://github.com/chmln/sd/
# sd v1.1.0 requires adding `SD := sd -A` to the Makefile
