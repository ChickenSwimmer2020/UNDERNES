package undernes.backend;

import haxe.Json;
import sys.io.File;
import sys.FileSystem;

typedef UnderSave = {
    var name:String; //save name
    var LOVE:Int; //level
    var maxHP:Int; //max health
    var attac:Int; //attack power i assume
    var wstrength:Int; //armor defence bonus
    var def:Int; //base defence
    var adef:Int; //bonus defence
    var speed:Int; //combat movement speed
    var exp:Int; //execution points
    var gold:Int; //money
    var kills:Int; //how many monsters you've killed.
    var inventory:Array<String>; //! maximum of 8 !
    var phone_options:Array<String>; //! maximum of 8 !
    var flags:Map<String, Dynamic>; //fuck it.
}

class Save { //saves are a json, fuck it.
    public static var saveFile:Null<UnderSave>;
    public static var saveExists(get, never):Bool;
    public static inline function get_saveExists():Bool return FileSystem.exists('save.json');

    public static function save() {
        File.saveContent('file0.json', Json.stringify(saveFile, null, "    "));
    }
    public static function generateSave() {
        saveFile = {
            name: "DEFAULT",
            LOVE: 0,
            maxHP: 0,
            attac: 0,
            wstrength: 0,
            def: 0, 
            adef: 0, 
            speed: 0,
            exp: 0,
            gold: 0,
            kills: 0,
            inventory: [],
            phone_options: [],
            flags: []
        };
        File.saveContent('file0.json', Json.stringify(saveFile, null, "    "));
    }


    //okay there are three files
    //file0 (actual game, per-save point stuff.)
    //file9 autosave, automatically done by game.
    //FILE9 is reloaded on death.
    //files 2, 3, 8, and 6 are used during photoshop flowey.
    //


    public static function generatePermaSave() {
        trace('generating perma save...');
        generateFUN();
    }
    public static inline function generateFUN() {
        File.saveContent('undernes.ini', '[General]
fun="${FlxG.random.int(0, 100)}.000000"'); 
    }
}