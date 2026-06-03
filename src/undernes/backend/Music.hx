package undernes.backend;

class Music {
    public static function playMusic(id:String) {
        if(((Prefs.prefs['ml']=="true")??true)==true) { //default to true if the value is null.
            trace('TODO: music limitations, eg: play from 6502 assembly directly lol');
            trace('looking for assets/mus/$id.s...');
        }else{
            FlxG.sound.playMusic("assets/mus/" + id + ".ogg", 1, true);
        }
    }
}