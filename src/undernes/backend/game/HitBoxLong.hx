package undernes.backend.game;

class HitBoxLong extends Collider {
    public function new(x:Float, y:Float) {
        super(x, y);
        makeGraphic(60, 20, #if(debug)0xFFFF0000#else 0#end);
    }    
}