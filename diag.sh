# Where do the names of the client and the provider differ? Run in the Gerbil tree.
set +e
export PATH=$PWD/build/bin:$PATH GERBIL_HOME=$PWD/build
F=$PWD/src/gerbil/test/compiler-test-support; O=/tmp/out; mkdir -p $O
export GERBIL_LOADPATH=$O
for m in provider shared-a shared-b client; do gxc -O -S -d $O $F/hidden-name-$m.ss; gxc -O -d $O $F/hidden-name-$m.ss; echo "RESULT gxc $m $?"; done
cd $O/test
cat hidden-name-provider~*.scm | grep -o '(define [^ ()]*' | sed 's/(define //' | sort -u > /tmp/defined
grep -oh 'test/hidden-name-provider#[^] ()"]*' hidden-name-client~0.scm | sort -u > /tmp/used
echo "RESULT defined by the provider:"; cat /tmp/defined
echo "RESULT used by the client, not defined:"; comm -13 /tmp/defined /tmp/used
echo "RESULT client code:"; cat hidden-name-client~0.scm
echo "RESULT provider types:"; cat hidden-name-provider.ssxi | cut -c1-300
gxi -e "(import :test/hidden-name-client)" -e "(displayln 'loaded)" -e "(main)"; echo "RESULT main $?"
gxi -e "(display (gx#generated-name? 'x))"; echo " RESULT predicate $?"
