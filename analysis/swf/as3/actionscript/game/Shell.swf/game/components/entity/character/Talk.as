package game.components.entity.character
{
   import ash.core.Component;
   
   public class Talk extends Component
   {
      
      public var _active:Boolean;
      
      private var _isStart:Boolean;
      
      private var _isEnd:Boolean;
      
      public var adjustEyes:Boolean = true;
      
      public var instances:Vector.<String> = new Vector.<String>();
      
      public var talkPart:String = "talk";
      
      public var talkLabel:String = "talk";
      
      public var mouthDefaultLabel:String = "idle";
      
      public function Talk()
      {
         super();
      }
      
      public function get isStart() : Boolean
      {
         return _isStart;
      }
      
      public function set isStart(param1:Boolean) : void
      {
         _isStart = param1;
         if(_isStart)
         {
            _active = true;
            _isEnd = false;
         }
      }
      
      public function get isEnd() : Boolean
      {
         return _isEnd;
      }
      
      public function set isEnd(param1:Boolean) : void
      {
         _isEnd = param1;
         if(_isEnd)
         {
            _active = true;
            _isStart = false;
         }
      }
   }
}

