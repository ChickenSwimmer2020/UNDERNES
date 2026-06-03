package undernes.backend;

import openfl.events.Event;

class Input {
    public static var foundController:Bool=false;
    public static var gamepad:FlxGamepad;
    public static var onInput:(String)->Void;

    public static var ANY(get, never):Bool;
    public static function get_ANY():Bool {
        if(foundController && gamepad!=null) return gamepad.pressed.ANY;
        else return (FlxG.keys.pressed.ANY);
        return false;
    }
    public static var ANY_PRESSED(get, never):Bool;
    public static function get_ANY_PRESSED():Bool {
        if(foundController && gamepad!=null) return gamepad.justPressed.ANY;
        else return (FlxG.keys.justPressed.ANY);
        //default if it couldnt find any pressed controller inputs/keys.
        return false;
    }
    public static var ANY_RELEASED(get, never):Bool;
    public static function get_ANY_RELEASED():Bool {
        if(foundController && gamepad!=null) return gamepad.justReleased.ANY;
        else return (FlxG.keys.justReleased.ANY);
        return false;
    }
    public static var UP(get, never):Bool;
    public static function get_UP():Bool {
        if(foundController && gamepad!=null) return gamepad.pressed.DPAD_UP;
        else return (FlxG.keys.anyPressed([FlxKey.fromString(Prefs.prefs['up'])]));
        return false;
    }
    public static var UP_PRESSED(get, never):Bool;
    public static function get_UP_PRESSED():Bool {
        if(foundController && gamepad!=null) return gamepad.justPressed.DPAD_UP;
        else return (FlxG.keys.anyJustPressed([FlxKey.fromString(Prefs.prefs['up'])]));
        return false;
    }
    public static var UP_RELEASED(get, never):Bool;
    public static function get_UP_RELEASED():Bool {
        if(foundController && gamepad!=null) return gamepad.justReleased.DPAD_UP;
        else return (FlxG.keys.anyJustReleased([FlxKey.fromString(Prefs.prefs['up'])]));
        return false;
    }
    public static var DOWN(get, never):Bool;
    public static function get_DOWN():Bool {
        if(foundController && gamepad!=null) return gamepad.pressed.DPAD_DOWN;
        else return (FlxG.keys.anyPressed([FlxKey.fromString(Prefs.prefs['down'])]));
        return false;
    }
    public static var DOWN_PRESSED(get, never):Bool;
    public static function get_DOWN_PRESSED():Bool {
        if(foundController && gamepad!=null) return gamepad.justPressed.DPAD_DOWN;
        else return (FlxG.keys.anyJustPressed([FlxKey.fromString(Prefs.prefs['down'])]));
        return false;
    }
    public static var DOWN_RELEASED(get, never):Bool;
    public static function get_DOWN_RELEASED():Bool {
        if(foundController && gamepad!=null) return gamepad.justReleased.DPAD_DOWN;
        else return (FlxG.keys.anyJustReleased([FlxKey.fromString(Prefs.prefs['down'])]));
        return false;
    }
    public static var LEFT(get, never):Bool;
    public static function get_LEFT():Bool {
        if(foundController && gamepad!=null) return gamepad.pressed.DPAD_LEFT;
        else return (FlxG.keys.anyPressed([FlxKey.fromString(Prefs.prefs['left'])]));
        return false;
    }
    public static var LEFT_PRESSED(get, never):Bool;
    public static function get_LEFT_PRESSED():Bool {
        if(foundController && gamepad!=null) return gamepad.justPressed.DPAD_LEFT;
        else return (FlxG.keys.anyJustPressed([FlxKey.fromString(Prefs.prefs['left'])]));
        return false;
    }
    public static var LEFT_RELEASED(get, never):Bool;
    public static function get_LEFT_RELEASED():Bool {
        if(foundController && gamepad!=null) return gamepad.justReleased.DPAD_LEFT;
        else return (FlxG.keys.anyJustReleased([FlxKey.fromString(Prefs.prefs['left'])]));
        return false;
    }
    public static var RIGHT(get, never):Bool;
    public static function get_RIGHT():Bool {
        if(foundController && gamepad!=null) return gamepad.pressed.DPAD_RIGHT;
        else return (FlxG.keys.anyPressed([FlxKey.fromString(Prefs.prefs['right'])]));
        return false;
    }
    public static var RIGHT_PRESSED(get, never):Bool;
    public static function get_RIGHT_PRESSED():Bool {
        if(foundController && gamepad!=null) return gamepad.justPressed.DPAD_RIGHT;
        else return (FlxG.keys.anyJustPressed([FlxKey.fromString(Prefs.prefs['right'])]));
        return false;
    }
    public static var RIGHT_RELEASED(get, never):Bool;
    public static function get_RIGHT_RELEASED():Bool {
        if(foundController && gamepad!=null) return gamepad.justReleased.DPAD_RIGHT;
        else return (FlxG.keys.anyJustReleased([FlxKey.fromString(Prefs.prefs['right'])]));
        return false;
    }


    public static var ENTER(get, never):Bool;
    public static function get_ENTER():Bool {
        if(foundController && gamepad!=null) return gamepad.justPressed.A;
        else return (FlxG.keys.anyJustPressed([FlxKey.fromString(Prefs.prefs['confirm'])]));
        return false;
    }
    public static var FULLSCREEN(get, never):Bool;
    public static inline function get_FULLSCREEN():Bool return FlxG.keys.justPressed.F4;


    public static function init() {
        gamepad = flixel.FlxG.gamepads.getByID(0);

        if(gamepad==null) {
            Application.current.window.alert("A controller wasnt found, or isnt connected, running with keyboard controls\nTo change controls, check Config.ini in the Root directory of the game.", "Warning!");
            foundController=false;
        }else foundController=true;

        FlxG.stage.addEventListener(Event.ENTER_FRAME, update);
    }

    public static function update(_) {
        if(FULLSCREEN) FlxG.fullscreen=!FlxG.fullscreen;

        
        if(foundController && gamepad==null) {
            Application.current.window.alert("A previously connected controller dissconnected without proper shutdown!", "Error!");
            foundController=false;
        }
    }
}