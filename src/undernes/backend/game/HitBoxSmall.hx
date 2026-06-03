package undernes.backend.game;

class HitBoxSmall extends Collider {
    public function new(x:Float, y:Float) {
        super(x, y);

        makeGraphic(20, 20, #if(debug)0xFFB400B4#else 0#end);
    }
}