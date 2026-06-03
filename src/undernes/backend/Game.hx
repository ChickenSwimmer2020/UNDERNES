package undernes.backend;

class Game {
    public static final defaultPalette:Array<Float> = [
        0.0000, 0.0000, 0.0000, //0x000000
        0.9882, 0.9882, 0.9882, //0xfcfcfc
        0.9725, 0.9725, 0.9725, //0xf8f8f8
        0.7373, 0.7373, 0.7373, //0xbcbcbc
        0.4863, 0.4863, 0.4863, //0x7c7c7c
        0.6431, 0.8941, 0.9882, //0xa4e4fc
        0.2353, 0.7373, 0.9882, //0x3cbcfc
        0.0000, 0.4706, 0.9725, //0x0078f8
        0.0000, 0.0000, 0.9882, //0x0000fc
        0.7216, 0.7216, 0.9725, //0xb8b8f8
        0.4078, 0.5333, 0.9882, //0x6888fc
        0.0000, 0.3451, 0.9725, //0x0058f8
        0.0000, 0.0000, 0.7373, //0x0000bc
        0.8471, 0.7216, 0.9725, //0xd8b8f8
        0.5961, 0.4706, 0.9725, //0x9878f8
        0.4078, 0.2667, 0.9882, //0x6844fc
        0.2667, 0.1569, 0.7373, //0x4428bc
        0.9725, 0.7216, 0.9725, //0xf8b8f8
        0.9725, 0.4706, 0.9725, //0xf878f8
        0.8471, 0.0000, 0.8000, //0xd800cc
        0.5804, 0.0000, 0.5176, //0x940084
        0.9725, 0.6431, 0.7529, //0xf8a4c0
        0.9725, 0.3451, 0.5961, //0xf85898
        0.8941, 0.0000, 0.3451, //0xe40058
        0.6588, 0.0000, 0.1255, //0xa80020
        0.9412, 0.8157, 0.6902, //0xf0d0b0
        0.9725, 0.4706, 0.3451, //0xf87858
        0.9725, 0.2196, 0.0000, //0xf83800
        0.6588, 0.0627, 0.0000, //0xa81000
        0.9882, 0.8784, 0.6588, //0xfce0a8
        0.9882, 0.6275, 0.2667, //0xfca044
        0.8941, 0.3608, 0.0627, //0xe45c10
        0.5333, 0.0784, 0.0000, //0x881400
        0.9725, 0.8471, 0.4706, //0xf8d878
        0.9725, 0.7216, 0.0000, //0xf8b800
        0.6745, 0.4863, 0.0000, //0xac7c00
        0.3137, 0.1882, 0.0000, //0x503000
        0.8471, 0.9725, 0.4706, //0xd8f878
        0.7216, 0.9725, 0.0941, //0xb8f818
        0.0000, 0.7216, 0.0000, //0x00b800
        0.0000, 0.4706, 0.0000, //0x007800
        0.7216, 0.9725, 0.7216, //0xb8f8b8
        0.3451, 0.8471, 0.3294, //0x58d854
        0.0000, 0.6588, 0.0000, //0x00a800
        0.0000, 0.4078, 0.0000, //0x006800
        0.7216, 0.9725, 0.8471, //0xb8f8d8
        0.3451, 0.9725, 0.5961, //0x58f898
        0.0000, 0.6588, 0.2667, //0x00a844
        0.0000, 0.3451, 0.0000, //0x005800
        0.0000, 0.9882, 0.9882, //0x00fcfc
        0.0000, 0.9098, 0.8471, //0x00e8d8
        0.0000, 0.5333, 0.5333, //0x008888
        0.0000, 0.2510, 0.3451, //0x004058
        0.9725, 0.8471, 0.9725, //0xf8d8f8
        0.4706, 0.4706, 0.4706 //0x787878
    ];
    public static var curPalette:Array<Float>=defaultPalette; //THESE ARE ARRAYS OF VEC3
    public static var paletteEmulatorShader:undernes.graphics.ColorPaletteEmulator;
    public static function init() {
        Input.init();
        FlxG.mouse.cursor.visible=false;// no.
        FlxG.camera.bgColor = 0; //no more camera bg color.
        paletteEmulatorShader = new undernes.graphics.ColorPaletteEmulator(defaultPalette); //init palette emulation.
        if(FlxG.camera.filters == null) FlxG.camera.filters = []; //prevent null-access
        if(((Prefs.prefs['cl']=="true")??true)==true) FlxG.camera.filters.push(new ShaderFilter(paletteEmulatorShader)); //default to true if the value is null.
    }

    public static function titleDrop() {
        
    }
}