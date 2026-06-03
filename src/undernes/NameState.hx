package undernes;

import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

using StringTools;

class NameState extends FlxState {
    var curName:String="";
    public var index:Int=0;
    public var steppers:Array<LetterStepper>=[];
    var doingName:Bool=false;

    var yes:FlxText;
    var no:FlxText;
    var n:FlxText;
    var nameText:FlxText;
    public function new() {
        super();

        add(n = new FlxText(0, 0, FlxG.width, "Name the fallen human.", 8, true).setFormat(null, 8, 0xFFFFFF, CENTER));

        for(i in 0...6) {
            var stepper:LetterStepper = new LetterStepper((FlxG.width/2-60)+(i*20), 20, i);
            add(stepper);
            steppers.push(stepper);
        }

        add(yes = new FlxText(FlxG.width - 40, FlxG.height - 20, 0, "Yes", 8, true));
        add(no = new FlxText(20, FlxG.height-20, 0, "No", 8, true));
        add(nameText = new FlxText(0, 0, 0, curName, 8, true));
    }

    var anim:Bool=true;
    var zoomInc:Float = 0.001;
    override public function update(elapsed:Float) {
        super.update(elapsed);
        for(stepper in steppers) stepper.globalIndex = index;


        if(undernes.backend.Input.RIGHT_PRESSED) {
            index++;
            if(index>(doingName?1:5)) index=0;
        }
        if(undernes.backend.Input.LEFT_PRESSED) {
            index--;
            if(index<0) index=doingName?1:5;
        }
        if(undernes.backend.Input.ENTER) {
            if(doingName) {
                if(index==0) {
                    trace('aw, name incorrect :/');
                    doingName=false;
                    anim=true;
                    index=5;
                    for(stepper in steppers){
                        stepper.disabled=false;
                        stepper.visible=true;
                    }
                }
                if(index==1) {
                    zoomInc = 0.001;
                    var white:FlxSprite = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xFFFFFFFF);
                    white.alpha=0;
                    add(white);
                    white.scrollFactor.set();

                    for(i in 0...25) {
                        new FlxTimer().start(0+(0.04*i), (t)->{
                            white.alpha+=0.04;
                            FlxG.camera.zoom+=zoomInc;

                            if(i==24) {
                                FlxG.camera.zoom = 1.0;
                                undernes.backend.Save.generatePermaSave();
                                FlxG.switchState(()->new PlayState('room_area1'));
                            }
                            zoomInc+=(zoomInc/2);
                            t.destroy();
                        });
      
                    }
                }
            }else{
                curName="";
                for(stepper in steppers) curName+=stepper.curLetter;
                if(index==5) {
                    for(stepper in steppers){
                        stepper.disabled=true;
                        stepper.visible=false;
                    }
                    doingName=true;
                    index = 0;
                    anim=false;
                }else index++;
                trace('We called it: "${curName.trim()}".');
                if(easterEggNames.get(curName.toUpperCase())!=null) {
                    trace('easter egg name!');
                }
                //FlxG.switchState(()->new StoryState(curName));
            }
        }
        if(doingName) {
            no.color = (index==0)?0xFFFF00:0xFFFFFF;
            yes.color = (index==1)?0xFFFF00:0xFFFFFF;
        }

        if(!anim) {
            anim=true;
            new FlxTimer().start(0, (_)->{
                nameText.scale.set(nameText.scale.x+0.25, nameText.scale.y+0.25);

                new FlxTimer().start(0.123, (b)->{
                    nameText.scale.set(nameText.scale.x-0.3, nameText.scale.y-0.3);
                    new FlxTimer().start(0.103, (g)->{
                        nameText.scale.set(nameText.scale.x+0.1, nameText.scale.y+0.1);
                        g.destroy();
                    });
                    new FlxTimer().start(0.133, (t)->{
                        nameText.scale.set(1, 1);
                        t.destroy();
                    });
                    b.destroy();
                });
                _.destroy();
            });
        }

        canusename=(easterEggNames[curName.toUpperCase().trim()]==null||allowedeasterEggNames.indexOf(curName.toUpperCase().trim())!=-1);
        
        if(doingName) {
            if(easterEggNames.get(curName.toUpperCase().trim())!=null) {
                n.text = easterEggNames.get(curName.toUpperCase().trim());
            }else n.text="Is this name correct?";
        }else n.text="Name the fallen human.";
        
        no.visible=nameText.visible=doingName;
        yes.visible=(canusename&&no.visible);
        nameText.text = curName;
        nameText.screenCenter();

        if(curName.toUpperCase().trim()=="GASTER") Application.current.exec();
    }
    var canusename:Bool=true;
    final easterEggNames:Map<String, String>=[
        ""=>"You must choose a name.", //somewhat hard to get i think.
        "ALPHYS"=>"D-don't do that.",
        "ASGORE"=>"You cannot.",
        "ASRIEL"=>"...",
        "FLOWEY"=>"I already CHOSE that name.",
        "SANS"=>"nope.",
        "TORIEL"=>"I think you should think of your own name, my child.",
        "UNDYNE"=>"Get your OWN name!",
        //these below are allowed, but have custom messages
        "AAAAAA"=>"Not very creative...?",
        "FRISK"=>"WARNING: This name will make your life hell. Proceed anyway?",
        "MURDER"=>"That's a little on-the-nose, isn't it...?",
        "MERCY"=>"That's a little on-the-nose, isn't it...?",
        "AARON"=>"Is this name correct? ;)",
        "ALPHY"=>"Uh.... OK?",
        "CATTY"=>"Bratty! Bratty! That's MY name!",
        "BRATTY"=>"Like, OK I guess.",
        "BPANTS"=>"You are really scraping the bottom of the barrel.",
        "CHARA"=>"The true name.",
        "GERSON"=>"Wah ha ha! Why not?",
        "JERRY"=>"Jerry.",
        "METTA"=>"OOOOH!!! ARE YOU PROMOTING MY BRAND?",
        "METT"=>"OOOOH!!! ARE YOU PROMOTING MY BRAND?",
        "MTT"=>"OOOOH!!! ARE YOU PROMOTING MY BRAND?",
        "NAPSTA"=>"............ (They are powerless to stop you.)",
        "BLOOKY"=>"............ (They are powerless to stop you.)",
        "PAPYRU"=>"I'LL ALLOW IT!!!!",
        "SHYREN"=>"...?",
        "TEMMIE"=>"hOI!",
        "WOSHUA"=>"Clean name."
    ];
    final allowedeasterEggNames:Array<String>=[
        "FRISK", "AARON", "ALPHY", "CATTY", "BRATTY",
        "BPANTS", "CHARA", "GERSON", "JERRY", "METTA",
        "METT", "MTT", "NAPSTA", "BLOOKY", "PAPYRU",
        "SHYREN", "TEMMIE", "WOSHUA", "AAAAAA"
    ];
}

class LetterStepper extends FlxTypedSpriteGroup<FlxSprite> {
    public var curLetter:String="A";
    public var myIndex:Int=0;
    public var globalIndex:Int=0;

    private var text:FlxText;
    public var disabled:Bool=false;
    public function new(x:Float, y:Float, myIndex:Int) {
        super(x, y);
        this.myIndex = myIndex;

        text = new FlxText(0, 0, 20, '/\\\n$curLetter\n\\/', 8, true).setFormat(null, 8, 0xFFFFFF, CENTER);
        add(text);
    }

    override public function update(elapsed:Float) {
        super.update(elapsed);
        text.alpha=(curLetter==" ")?0.23:1.0;
        text.color=((globalIndex==myIndex)?0xFFFF00:0xFFFFFF);
        if(globalIndex==myIndex && !disabled) {
            if(undernes.backend.Input.UP_PRESSED) {
                if (curLetter == " ") curLetter = "A";
                else if (curLetter == "Z") curLetter = "a";
                else if (curLetter == "z") curLetter = " ";
                else curLetter = String.fromCharCode(curLetter.charCodeAt(0) + 1);
                text.text = '/\\\n$curLetter\n\\/';
            } else if(undernes.backend.Input.DOWN_PRESSED) {
                if (curLetter == "A") curLetter = " ";
                else if (curLetter == " ") curLetter = "z";
                else if (curLetter == "a") curLetter = "Z";
                else curLetter = String.fromCharCode(curLetter.charCodeAt(0) - 1);
                text.text = '/\\\n$curLetter\n\\/';
            }
        }
    }
}