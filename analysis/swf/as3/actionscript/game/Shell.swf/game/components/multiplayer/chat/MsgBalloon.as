package game.components.multiplayer.chat
{
   import ash.core.Component;
   import game.components.smartFox.SFScenePlayer;
   import org.osflash.signals.Signal;
   
   public class MsgBalloon extends Component
   {
      
      public var updated:Signal = new Signal(MsgBalloon);
      
      public var sfPlayer:SFScenePlayer;
      
      private var _msg:String;
      
      public function MsgBalloon()
      {
         super();
      }
      
      public function set msg(param1:String) : void
      {
         _msg = param1;
         updated.dispatch(this);
      }
      
      public function get msg() : String
      {
         return _msg;
      }
   }
}

