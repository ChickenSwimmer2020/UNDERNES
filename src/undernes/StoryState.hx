package undernes;


class StoryState extends flixel.FlxState {
    final introText:Array<String>=[
        "Long ago, two races\nruled over Earth:\nHUMANS and MONSTERS.",
        "One day, war broke\nout between the two\nraces.",
        "After a long battle,\nthe humans were\nvictorious.",
        "They sealed the monsters\nungerground with a magic\nspell.",
        "Many years later...",
        "MT. EBOTT\n198X",
        "Legends say that those\nwho climb the mountain\nnever return.",
    ];
    final NEEDED_SPRITES:Int = 9;
    var sprites:Array<FlxSprite> = [];

    private var typingText:FlxText;
    private var curIndex:Int = 0;

    private var finishedIntro:Bool=false;
    public function new(){
        super();
        undernes.backend.Game.init();

        for(i in 0...NEEDED_SPRITES+1) {
            if(sys.FileSystem.exists('assets/img/intro/img$i.png')) {
                sprites.push(new FlxSprite(Math.floor(flixel.FlxG.width/2-100), i==9?(-354+133):20).loadGraphic('assets/img/intro/img$i.png'));
                trace('loaded assets/img/intro/img$i.png');
            }else{
                trace('couldnt find img$i!');
            }
        }
        for(sprite in sprites) {
            add(sprite);
            sprite.visible=false;
        }
        sprites[0].visible=true;

        //black borders for the scrolling image at the end
        for(cube in [new FlxSprite(Math.floor(flixel.FlxG.width/2-100), 0).makeGraphic(200, 20, 0xFF000000), new FlxSprite(Math.floor(flixel.FlxG.width/2-100), 130).makeGraphic(200, 94, 0xFF000000)]) {
            add(cube);
        }

        //that was inital setup, lets do this stuff!
        typingText = new FlxText(0, 0, 0, "", 8, false); //TODO: sprite font.
        add(typingText);

        for(i in 0...sprites.length+1) { //so if we use this, we can do it a little differently.
            new FlxTimer().start(0+(i*4), (_)->{
                typingText.text = "";
                if(introText[i]!=null) {
                    for(l in 0...introText[i].length) {
                        new FlxTimer().start((l/32), (t)->{
                            var character:String = introText[i].charAt(l);
                            
                            typingText.text+=character;
                            t.destroy();
                        });
                    }
                }

                for(s=>spr in sprites){
                    if(introText[i]!="Many years later...") { //hide everything on the "Many years later"
                        if(s == curIndex) {
                            //TODO: fade in/out.
                            spr.visible=true;

                            if(curIndex == 9) {
                                new FlxTimer().start(3, (d)->{
                                    for(a in 0...24) {
                                        new FlxTimer().start((0.11*a), (k)->{
                                            spr.y+=10;
                                            k.destroy();
                                        });
                                    }

                                    new FlxTimer().start((0.11*24), (o)->{
                                        introFin();
                                        o.destroy();
                                    });
                                    d.destroy();
                                });
                            }
                        }else spr.visible=false;
                    }else spr.visible = false;
                }
                if(introText[i]!="Many years later...") curIndex++;
                _.destroy();
            });
        }
    }

    private function introFin() {
        finishedIntro=true;

        for(object in this.members) if(Reflect.hasField(object, "visible")) Reflect.setProperty(object, "visible", false);
        FlxTimer.globalManager.clear(); //stupid? yes. does it work? probably.
        //TODO: play sound here
        var logo:FlxSprite = new FlxSprite(0, 0).loadGraphic('assets/img/intro/title.png');
        var text:FlxText = new FlxText(0, 0, 0, "[Press A or B]", 8, true);
        add(logo);
        add(text);
        logo.screenCenter(X);
        logo.y = 50;
        text.screenCenter(X);
        text.y=(flixel.FlxG.height/2-text.height); 
    }

    override public function update(elapsed:Float) {
        super.update(elapsed);
        if(undernes.backend.Input.ANY_PRESSED) {
            if(!finishedIntro) introFin();
            else {  
                FlxG.switchState(()->new MenuState());
            }
        }
    }
}