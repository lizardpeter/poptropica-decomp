package game.components.multiplayer.chat
{
   import ash.core.Component;
   
   public class MenuBalloonRow extends Component
   {
      
      public var string:String;
      
      public var id:int;
      
      public var state:int;
      
      public var reply:Boolean;
      
      public var buttonHandler:String;
      
      public var buttonParam:String;
      
      public function MenuBalloonRow(param1:String, param2:int, param3:int)
      {
         super();
         string = param1;
         id = param2;
         state = param3;
      }
   }
}

