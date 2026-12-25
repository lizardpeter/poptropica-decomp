package game.data.animation
{
   public class LabelHandler
   {
      
      public var label:String;
      
      public var handler:Function;
      
      public var listenOnce:Boolean;
      
      public function LabelHandler(param1:String, param2:Function, param3:Boolean = true)
      {
         super();
         this.label = param1;
         this.handler = param2;
         this.listenOnce = param3;
      }
   }
}

