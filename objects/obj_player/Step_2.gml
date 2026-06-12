var _hspd = sign(hspd);
var _vspd = sign(vspd);

// Colisão horizontal
repeat(abs(hspd)) {
    if (place_meeting(x + _hspd, y, obj_wall)) {
        // Ajustar a posição horizontal antes de parar
        while (!place_meeting(x + sign(_hspd), y, obj_wall)) {
            x += sign(_hspd);
        }
        hspd = 0; // Parar o movimento horizontal
        break;
    }
    x += _hspd;
}

// Colisão vertical
repeat(abs(vspd)) {
    if (place_meeting(x, y + _vspd, obj_wall)) {
        // Ajustar a posição vertical antes de parar
        while (!place_meeting(x, y + sign(_vspd), obj_wall)) {
            y += sign(_vspd);
        }
        vspd = 0; // Parar o movimento vertical
        break;
    }
    y += _vspd;
}
