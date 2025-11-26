// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function normalise_angle(_angle){
	return ((_angle mod 360) + 360) mod 360;
}