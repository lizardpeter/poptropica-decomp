package game.scenes.start.startScreen.components
{
   import ash.core.Component;
   import flash.text.TextField;
   
   public class AgeDial extends Component
   {
      
      public var offsetY:int = 130;
      
      public var centerY:Number = -55;
      
      public var prefix:String;
      
      public var up:Boolean = false;
      
      public var down:Boolean = false;
      
      public var locked:Boolean = false;
      
      public var current:TextField;
      
      public function AgeDial(prefix:String = "left")
      {
         super();
         this.prefix = prefix;
      }
   }
}

