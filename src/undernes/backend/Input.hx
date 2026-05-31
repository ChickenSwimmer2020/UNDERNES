package undernes.backend;

import lime.app.Application;

class Input {
    public static var foundController:Bool=false;
    public static var gamepad:FlxGamepad;
    public static var onInput:(String)->Void;


    public static function init() {
        gamepad = flixel.FlxG.gamepads.getByID(0);

        if(gamepad==null) {
            Application.current.window.alert("A controller wasnt found, or isnt connected, running with keyboard controls\nTo change controls, check Config.ini in the Root directory of the game.", "Warning!");
            foundController=true;
        } //TODO: this.
    }
}