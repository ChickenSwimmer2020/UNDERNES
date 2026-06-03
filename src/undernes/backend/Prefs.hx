package undernes.backend;

import sys.io.File;

class Prefs {
    public static var prefs:Map<String, Dynamic>=[];

    public static function init() {
        if(sys.FileSystem.exists('Config.ini')) {
            var file = File.getContent('Config.ini');
            var lines = file.split('\n');
            for(line in lines) {
                var parts = line.split('=');
                if(parts.length==2) {
                    prefs[parts[0]] = parts[1];
                }
            }
            trace(prefs);
        }else makeDefaults();
    }

    public static function writePrefs() {
        var content = "[CONTROLS]\n";
        content += 'up=${prefs['up']}\n';
        content += 'down=${prefs['down']}\n';
        content += 'left=${prefs['left']}\n';
        content += 'right=${prefs['right']}\n';
        content += 'confirm=${prefs['confirm']}\n';
        content += 'cancel=${prefs['cancel']}\n';
        content += 'menu=${prefs['menu']}\n\n';
        content += '[PREFS]\n';
        content += 'crtm=${prefs['crtm']}\n';
        content += 'ml=${prefs['ml']}\n';
        content += 'cl=${prefs['cl']}';
        File.saveContent('Config.ini', content);
        trace('wrote $content to prefs');
        init();
    }

    private static function makeDefaults() {
        prefs['up'] = 'W';
        prefs['down'] = 'S';
        prefs['left'] = 'A';
        prefs['right'] = 'D';
        prefs['confirm'] = 'Z';
        prefs['cancel'] = 'X';
        prefs['menu'] = 'C';

        prefs['crtm'] = false;
        prefs['cl'] = true;
        prefs['ml'] = false;
        //gamepad will be hardcoded.
        File.saveContent('Config.ini', "[CONTROLS]
up=W
down=S
left=A
right=D
confirm=Z
cancel=X
menu=C

[PREFS]
crtm=false #crt mode, make the game look good if played on a crt. madlads.
ml=false #music limitations (play music like a nes.)
cl=true #color limitations (limit color palettes.)");
    }
}