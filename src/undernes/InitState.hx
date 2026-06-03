package undernes;

import undernes.flixel.addons.ui.FlxUICheckBox;

class InitState extends FlxState {
    var check:Bool=false;
    public function new() {
        super();
        Prefs.init(); //we want to do this now actually.

        //LOGO

        final thingies:Array<String> = ["CRT Mode", "Music Limitations", "Color Limitations"];
        for(i in 0...thingies.length) {
            var checkBox:FlxUICheckBox = new FlxUICheckBox(10, 10+(i*20), null, null, thingies[i], 100, null, [
                (cb:FlxUICheckBox)->{
                    undernes.backend.Prefs.prefs['crtm'] = cb.checked;
                    undernes.backend.Prefs.writePrefs();
                },
                (cb:FlxUICheckBox)->{
                    undernes.backend.Prefs.prefs['ml'] = cb.checked;
                    undernes.backend.Prefs.writePrefs();
                },
                (cb:FlxUICheckBox)->{
                    undernes.backend.Prefs.prefs['cl'] = cb.checked;
                    undernes.backend.Prefs.writePrefs();
                }
            ][i]);
            checkBox.checked = ((Prefs.prefs[["crtm", "ml", "cl"][i]]=="true")??true) == true; //default to true if the value is null. also, this is a mess, but it works.
            add(checkBox);
        }
        var startbutton:FlxButton = new FlxButton(10, 10+(thingies.length*20), "Start Game", ()->{
            if(!check) {
                Application.current.window.alert("If you have an controller, connect it now, then press this button again!", "Info");
                check=true;
            }else FlxG.switchState(()->new StoryState());
        });
        add(startbutton);
    }
}