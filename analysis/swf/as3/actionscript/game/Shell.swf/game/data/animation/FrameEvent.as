package game.data.animation
{
   public class FrameEvent
   {
      
      public var type:String;
      
      public var args:Array;
      
      public function FrameEvent(param1:String = null, ... rest)
      {
         super();
         if(param1 != null)
         {
            this.type = param1;
            if(rest.length > 0)
            {
               this.args = rest;
            }
         }
      }
      
      public function addArg(param1:*) : void
      {
         if(!args)
         {
            args = [];
         }
         args.push(param1);
      }
   }
}

