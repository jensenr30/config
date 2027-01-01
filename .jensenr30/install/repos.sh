set -e

mkdir -p ~/repos

cdrepos="cd $HOME/repos"
$cdrepos

base='git@github.com:jensenr30'
homebase='git@server:/home/git/repos/'

function gc() {
    if test -d "$2"; then
        echo "skipping this directory (already exists): $2"
    else
        git clone "$1" "$2"
    fi
}


$cdrepos
gc $base/c-header-add-ifndef-macros.git c-header-add-ifndef-macros
cd ~/repos/c-header-add-ifndef-macros
make && make install

$cdrepos
gc $base/cad.git cad

$cdrepos
gc $base/fractile.git fractile

$cdrepos
gc $base/GravityChaos.git gravity-chaos

$cdrepos
gc $base/lab.git lab

$cdrepos
gc $base/microcontrollers.git microcontrollers

$cdrepos
gc $homebase/triangulite.git triangulite
cd triangulite && gsui

echo repos.sh done.
