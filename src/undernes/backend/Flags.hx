package undernes.backend;

class Flags {
    public static function setFlag(flag:String, value:Dynamic) {
        Save.saveFile?.flags.set(flag, value);
        trace('set $flag to $value');
    }
}