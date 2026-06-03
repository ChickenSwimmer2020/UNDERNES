package undernes.backend.game;

class HitboxTall extends Collider {
    public function new(x:Float, y:Float) {
        super(x, y);

        makeGraphic(20, 120, #if(debug)0xFFFF00FF#else 0#end);
    }
}