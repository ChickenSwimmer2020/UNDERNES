package undernes.backend.game;

class Collider extends FlxSprite{
    public function new(x:Float, y:Float) {
        super(x, y);
        immovable=true;
        moves=false;
    }
}