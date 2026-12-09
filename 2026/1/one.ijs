NB. Execute/Unbox/cutLF/stdin Execute could be useful for transforms!
input =: ". &> cutLF stdin ''

NB. Nub for distinct, then stitch with tally over nub
NB. This is a fork, we can take a function that is (f g h) y into (f y) g (h y). Because our original was "input ~. ,. #/.~ input" (input being y), techinically this could have been phrased as
NB. 
freq =: ~. ,. #/.~


NB. 0 {" 1 takes the first col, _3 {. takes the last 3 /:1&{"1 sorts over the first column
res =: */ (0&{"1) _3 {. (/:1&{"1) freq input

echo res
