package undernes;

import undernes.backend.Save;

class MenuState extends FlxState {
    var selectedIndex:Int=0; //max 1, min 0.
    var beginText:FlxText;
    var settingsText:FlxText;

    var allowInput:Bool=false;
    public function new() {
        super();
        if(Save.saveExists) {

        }else{ //default inital startup stuff i suppose
            var instructionsText:FlxText = new FlxText(0, 0, 0, '--- Instruction ---
[${Prefs.prefs['confirm']} or A] - Confirm
[${Prefs.prefs['cancel']} or B] - Cancel
[${Prefs.prefs['menu']} or START] - Menu (In-game)
[F4 or Press SELECT and START] - FullScreen
[Hold ESC or Hold SELECT] - Quit
When HP is 0, you lose.
            ', 8, true);
            add(instructionsText);
            new FlxTimer().start(0.01, (t)->{
                allowInput = true;
                t.destroy();
            });

            beginText = new FlxText(0, instructionsText.height+20, 0, 'Begin Game', 8, true);
            add(beginText);
            settingsText = new FlxText(0, beginText.y+10, 0, 'Settings', 8, true);
            add(settingsText);

            var t = add(new FlxText(0, FlxG.height-16, 0, 'UNDERNES V0.01 ChickenSwimmer2020 | UNDERTALE (c)Toby Fox 2015-2017', 5, true));
            Reflect.setProperty(t, "alignment", CENTER);
        }
    }

    override public function update(elapsed:Float) {
        super.update(elapsed);
        for(i=>text in [beginText, settingsText]) {
            if(i==selectedIndex) text.color = 0xFFFF00;
            else text.color = 0xFFFFFF;
        }

        if(allowInput){
            if(undernes.backend.Input.DOWN_PRESSED) {
                selectedIndex++;
                if(selectedIndex>1) selectedIndex=1;
            }else if(undernes.backend.Input.UP_PRESSED) {
                selectedIndex--;
                if(selectedIndex<0) selectedIndex=0;
            }else if(undernes.backend.Input.ENTER) {
                if(selectedIndex==0) FlxG.switchState(()->new NameState());
                else FlxG.switchState(()->new InitState());
            }
        }
    }
}