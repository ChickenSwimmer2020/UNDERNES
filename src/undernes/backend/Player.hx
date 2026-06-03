package undernes.backend;

import flixel.math.FlxRect;
import openfl.geom.Point;
import openfl.geom.Rectangle;

class Player extends FlxSprite {
    //THESE VALUES GO INTO THE SAVE FILE
    public static var name:String;
    public static var gold:Int;
    public static var XP:Int;
    public static var HP:Int;
    public static var HPM:Int;
    public static var LV:Int;
    
    public static var instance:Player;
    public var walkBox:FlxRect;

    public static var silouette:Bool = false; //colors the whole sprite black, removes at least 10 anims.
    public static final anims:Map<String, Array<Rectangle>> = [
        "down"=>[
            new Rectangle(1, 1, 20, 30) // 0
        ],
        "down_walk"=>[
            new Rectangle(22, 1, 20, 30), //1
            new Rectangle(1, 1, 20, 30), //0
            new Rectangle(43, 1, 20, 30),  //2
            new Rectangle(1, 1, 20, 30) //0
        ],
        "up"=>[
            new Rectangle(1, 32, 20, 30) // 0
        ],
        "up_walk"=>[
            new Rectangle(22, 32, 20, 30), //1
            new Rectangle(1, 32, 20, 30), //0
            new Rectangle(43, 32, 20, 30),  //2
            new Rectangle(1, 32, 20, 30) //0
        ],

        "left"=>[
            new Rectangle(1, 63, 20, 30) // 0
        ],
        "left_walk"=>[
            new Rectangle(22, 63, 20, 30), // 1
            new Rectangle(1, 63, 20, 30) // 0
        ],

        "right"=>[
            new Rectangle(1, 94, 20, 30) // 0
        ],
        "right_walk"=>[
            new Rectangle(22, 94, 20, 30), // 1
            new Rectangle(1, 94, 20, 30) // 0
        ],
    ];
    public static var source:BitmapData = BitmapData.fromFile('assets/img/char/frisk.png');
    public function new(x:Float, y:Float) {
        super(x, y);
        instance = this;
        playAnimation('down');
        
        
        new FlxTimer().start(0.2, (d)->{
            playerCollider = new FlxSprite(x, y+15).makeGraphic(20, 14, #if(debug)0x5900FFFF#else 0#end);
            PlayState.instance.room.objects.insert(PlayState.instance.room.objects.indexOf(Player.instance)+2, playerCollider);
            PlayState.instance.room.add(PlayState.instance.room.objects[PlayState.instance.room.objects.indexOf(playerCollider)]);
            trace('added PlayerCollider? $playerCollider');
            d.destroy();
        });
    }

    public var playerCollider:FlxSprite;
    final MOVE_SPEED:Int = 2;
    override public function update(elapsed:Float) {
        super.update(elapsed);
        if(playerCollider!=null) playerCollider.setPosition(x, y+15);
        if(Input.DOWN) {
            playAnimation('down_walk', true);
            y+=MOVE_SPEED;
        }else if(Input.DOWN_RELEASED) {
            playAnimation('down');
        }

        if(Input.UP) {
            playAnimation('up_walk', true);
            y-=MOVE_SPEED;
        }else if(Input.UP_RELEASED) {
            playAnimation('up');
        }
        if(Input.LEFT) {
            playAnimation('left_walk', true);
            x-=MOVE_SPEED;
        }else if(Input.LEFT_RELEASED) {
            playAnimation('left');
        }
        if(Input.RIGHT) {
            playAnimation('right_walk', true);
            x+=MOVE_SPEED;
        }else if(Input.RIGHT_RELEASED) {
            playAnimation('right');
        }
    }
    var playingAnim:Bool = false;
    var animIndex:Int = 0;
    var curAnim:String = "";
    final frameRate:Float = 1/6; // seconds per frame
    var _animTimers:Array<FlxTimer> = [];
    public function playAnimation(anim:String, loop:Bool = false) {
        if (anims.get(anim) == null) return;
        if (curAnim == anim && playingAnim) return;

        for (t in _animTimers) t.cancel();
        _animTimers = [];

        curAnim = anim;
        playingAnim = true;
        animIndex = 0;

        var frames = anims.get(anim);
        for (i in 0...frames.length) {
            var fi = i;
            _animTimers.push(new FlxTimer().start(frameRate * fi, (_) -> {
                _applyFrame(anim, fi);
            }));
        }

        // completion timer fires AFTER the last frame has displayed for a full duration
        _animTimers.push(new FlxTimer().start(frameRate * frames.length, (_) -> {
            playingAnim = false;
            animIndex = 0;
            if (loop) playAnimation(anim, true);
        }));
    }

    function _applyFrame(anim:String, index:Int) {
        var frames = anims.get(anim);
        if (frames == null || index >= frames.length) return;
        animIndex = index;
        var region = new BitmapData(20, 30, true, 0);
        region.copyPixels(source, frames[index], new Point(0, 0));
        pixels = region;
    }
}