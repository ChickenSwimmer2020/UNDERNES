package undernes;

import undernes.backend.Level.Room;
import undernes.backend.Level.RoomLoader;

class PlayState extends FlxState {
    public static var instance:PlayState;
    public var room:Room;
    public function new(rm:String) {
        super();
        instance = this;

        room = RoomLoader.load(rm);
        add(room);
        room.READY=true; //load everything in.
    }
}