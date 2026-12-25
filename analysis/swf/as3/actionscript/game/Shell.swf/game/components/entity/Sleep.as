package game.components.entity
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   
   public class Sleep extends Component
   {
      
      public var sleeping:Boolean;
      
      public var ignoreOffscreenSleep:Boolean;
      
      public var zone:Rectangle;
      
      public var useEdgeForBounds:Boolean;
      
      public function Sleep(param1:Boolean = false, param2:Boolean = false)
      {
         super();
         this.sleeping = param1;
         this.ignoreOffscreenSleep = param2;
      }
   }
}

