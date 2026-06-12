var _hspd = sign(hspd);
var _vspd = sign(vspd);

//Colisao horizontal 
repeat(abs(hspd))
{
	if (place_meeting(x + _hspd, y, obj_wall))
	{
		hspd = 0;
		break;
	}
	x += _hspd;
}

//Colisao Vertical
repeat(abs(vspd))
{
	if(place_meeting(x,y + _vspd, obj_wall))
	{
		vspd = 0;
		break;
	}
	y += _vspd;
}