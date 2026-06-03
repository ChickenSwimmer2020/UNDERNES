package undernes.backend;

import undernes.backend.game.HitBoxLong;
import flixel.math.FlxRect;
import undernes.backend.game.HitBoxSmall;
import undernes.backend.game.HitboxTall;
import flixel.util.FlxColor;
import openfl.geom.Point;
import openfl.geom.Rectangle;
import openfl.display.Bitmap;
import flixel.math.FlxPoint;
import sys.io.File;
import haxe.Json;
import sys.FileSystem;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;
import flixel.group.FlxGroup.FlxTypedGroup;
using StringTools;
class RoomLoader {
    public static function load(room:String):Room {
        if(FileSystem.exists('assets/rooms/$room.json')){
            var originalRoomData:Dynamic = Json.parse(File.getContent('assets/rooms/$room.json'));
            var lev:Room = new Room();
            lev.name = originalRoomData.name;
            lev.tilesWidth = originalRoomData.width;
            lev.tilesHeight = originalRoomData.height;
            lev.backgroundColor = originalRoomData.background_color;

            for(background in (Reflect.getProperty(originalRoomData, "backgrounds"):Array<Dynamic>)) { //loading of backgrounds
                if(Reflect.getProperty(background, "enabled") == true) {
                    if(Reflect.getProperty(background, "tiled_vertically")==true || Reflect.getProperty(background, "tiled_horizontally")==true) {
                        trace('making an instance of FlxBackdrop because the background is tiled');
                        //speed_x im assumimg these are for scrollfactor.
                        //speed_y
                    }else{
                        trace('no tiling, making FlxSprite.');
                        var bgSpr:FlxSprite = new FlxSprite(Reflect.getProperty(background, "x")??0, Reflect.getProperty(background, "y")??0);
                        if(Reflect.getProperty(background, "foreground")) trace('found a foreground bg object, no clue what to do with it');

                        if(FileSystem.exists('assets/img/game/tiles/${Reflect.getProperty(background, "background_definition")}.png')) {
                            bgSpr.loadGraphic('assets/img/game/tiles/${Reflect.getProperty(background, "background_definition")}.png');
                        }else trace('couldnt find asset at: assets/img/game/tiles/${Reflect.getProperty(background, "background_definition")}.png');

                        if(Reflect.getProperty(background, "stretch")) trace('background should stretch, but we dont know how.');
                        
                        lev.backgrounds.push(bgSpr);
                    }
                }else continue;
            }

            final registry:Map<String, Class<Dynamic>> = [
                "obj_mainchara"=>Player,
                "obj_solidtall"=>HitboxTall,
                "obj_solidsmall"=>HitBoxSmall,
                "obj_solidlong"=>HitBoxLong,
            ];
            final skippedClasses:Array<String>=[ //classes where there originaly function is useless.
                "obj_overworldcontroller"
            ];
            for(object in (Reflect.getProperty(originalRoomData, "game_objects"):Array<Dynamic>)) {
                if(skippedClasses.indexOf(Reflect.getProperty(object, "object_definition"))!=-1) {
                    trace('Skipping over cut class ${Reflect.getProperty(object, "object_definition")}...');
                    continue;
                }
                var c:Class<Dynamic> = registry.get(Reflect.getProperty(object, 'object_definition'));
                if(c==null) {
                    trace('Unable to locate class for ${Reflect.getProperty(object, "object_definition")} in registry, skipping...');
                    continue;
                }
                var obj = Type.createInstance(c, [Reflect.getProperty(object, "x")??0, Reflect.getProperty(object, "y")??0]);
                if(Reflect.getProperty(object, "creation_code")!=null) {
                    trace('uhh, this thing has creation_code. i dont know what that is or how to make use of it. ${Reflect.getProperty(object, "creation_code")}');
                }
                if(Reflect.getProperty(object, "pre_create_code")!=null) {
                    trace('uhh, this thing has pre_create_code. i dont know what that is or how to make use of it. ${Reflect.getProperty(object, "pre_create_code")}');
                }
                if(Reflect.hasField(obj, "scale")){
                    Reflect.setProperty(Reflect.getProperty(obj, "scale"), "x", Reflect.getProperty(object, 'scale_x')??1);
                    Reflect.setProperty(Reflect.getProperty(obj, "scale"), "y", Reflect.getProperty(object, 'scale_y')??1);
                }
                //if(Reflect.hasField(obj, "color")) Reflect.setProperty(obj, "color", Math.floor(Reflect.getProperty(object, "color")));
                if(Reflect.hasField(obj, "angle")) Reflect.setProperty(obj, "angle", Reflect.getProperty(object, "rotation"));
                if(Reflect.hasField(object, "image_speed")) {}
                if(Reflect.hasField(object, "image_index")) {}

                if(Std.string(Reflect.getProperty(object, "object_definition")).contains("solid")) {
                    lev.colliders.push(obj);
                }else lev.objects.push(obj);
            }

            //for(view in (Reflect.getProperty(originalRoomData, "views"):Array<Dynamic>)) {
            //    if(Reflect.getProperty(view, "enabled") == true) {
            //        for(object in lev.objects) {
            //            if(object!=null && Reflect.getProperty(view, "object_id") == registry.get(Type.getClassName(Type.getClass(object)))) {
            //                trace('found target follow id!');
//
            //                lev.views.push({
            //                    target: object,
            //                    speedX: Reflect.getProperty(view, "speed_x"),
            //                    speedY: Reflect.getProperty(view, "speed_y"),
            //                });
            //            }
            //        }
//
            //        if(Reflect.getProperty(view, "object_id")=="obj_mainchara") {
            //            trace('found player follow object!');
            //            //these are all quite useless.
            //        }else{
            //            trace('found an object_id in a view node that isnt the player, and instead targets ${Reflect.getProperty(view, "object_id")}?');
            //        }
            //    }else continue;
            //}

            for(tile in (Reflect.getProperty(originalRoomData, "tiles"):Array<Dynamic>)) {
                var t:FlxSprite = new FlxSprite(Reflect.getProperty(tile, "x")??0, Reflect.getProperty(tile, "y")??0);
                if(FileSystem.exists('assets/img/game/tiles/${Reflect.getProperty(tile, "background_definition")}.png')) {
                    var source:BitmapData = BitmapData.fromFile('assets/img/game/tiles/${Reflect.getProperty(tile, "background_definition")}.png');
                    var region:BitmapData = new BitmapData(Reflect.getProperty(tile, "width")??20, Reflect.getProperty(tile, 'height')??20, true, 0);
                    region.copyPixels(source, new Rectangle(Reflect.getProperty(tile, "source_x")??0, Reflect.getProperty(tile, "source_y")??0, Reflect.getProperty(tile, "width")??20, Reflect.getProperty(tile, 'height')??20), new Point(0, 0));
                    t.pixels = region;
                }else trace('couldnt find asset at: assets/img/game/tiles/${Reflect.getProperty(tile, "background_definition")}.png');

                if(Reflect.getProperty(tile, "sprite_mode")==true) {
                    trace("tile has sprite_mode?");
                }
                if(Reflect.getProperty(tile, "sprite_definition")==true) {
                    trace('tile has sprite_definition??');
                }

                t.scale.set(Reflect.getProperty(tile, "scale_x")??1, Reflect.getProperty(tile, "scale_y")??1);
                //t.color = Math.floor(Reflect.getProperty(tile, "color"));

                lev.tiles.push(t);
            }

            if((Reflect.getProperty(originalRoomData, "layers"):Array<Dynamic>).length > 0) {
                trace('room has layers?!');
            }
            FlxG.worldBounds.set(0, 0, originalRoomData.width, originalRoomData.height);
            return lev;
        }else{
            Application.current.window.alert('Couldnt find $room!', "Error!");
            Application.current.exec();
        }
        return null;
    }
}

class Room extends FlxTypedSpriteGroup<FlxSprite>{
    public var name:String = "";
    public var backgroundColor:Int = 0;
    public var drawBackground:Bool=false;
    public var tilesWidth:Int = 1;
    public var tilesHeight:Int = 1;

    public var tiles:Array<FlxSprite>=[];
    public var backgrounds:Array<FlxSprite>=[];
    public var views:Array<Dynamic>=[]; //idk. //views is based on objects actually lol.
    public var objects:Array<Dynamic>=[];
    public var colliders:Array<FlxSprite>=[];
    public function new() {
        super(0, 0);
    }
    @:isVar public var READY(get, set):Bool = false;
    public function get_READY():Bool return READY;
    public function set_READY(a:Bool):Bool {
        READY = a;
        for(bg in backgrounds){
            add(bg);
        }
        for(tile in tiles){
            add(tile);
            tile.scrollFactor.set(1, 1);
        }
        for(object in objects){
            add(object);
            if(Reflect.hasField(object, "scrollfactor")) object.scrollfactor.set(1, 1);

            if(Type.getClassName(Type.getClass(object)) == "undernes.backend.Player") {
                playerFollow = object;
            }
        }
        for(coll in colliders) add(coll);


        return a;
    }

    var playerFollow:Null<Dynamic>;
    var playerCollider:FlxSprite = Player.instance?.playerCollider;
    
    var oldX:Float = 0;
    var oldY:Float = 0;
    override public function update(elapsed:Float) {
        super.update(elapsed);
        if(playerCollider!=null) playerCollider.setPosition(Player.instance.x, Player.instance.y+16);
        else playerCollider = Player.instance?.playerCollider;
        if(playerFollow!=null){
            FlxG.camera.follow(playerFollow, NO_DEAD_ZONE, 1);
        }

        for(collider in colliders) {
            oldX = playerCollider?.x;
            oldY = playerCollider?.y;

            // Run collision resolution
            FlxG.collide(playerCollider, collider);

            // If collider was pushed back horizontally
            if (playerCollider?.x != oldX) {
                Player.instance.x += (playerCollider?.x - oldX);
                Player.instance.velocity.x = 0;
            }

            // If collider was pushed back vertically
            if (playerCollider?.y != oldY) {
                Player.instance.y += (playerCollider?.y - oldY);
                Player.instance.velocity.y = 0;
            }
        }
        
    }
}