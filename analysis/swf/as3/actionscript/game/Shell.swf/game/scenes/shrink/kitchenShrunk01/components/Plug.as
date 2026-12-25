package game.scenes.shrink.kitchenShrunk01.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   
   public class Plug extends Component
   {
      
      public var cord:MovieClip;
      
      public var holdingPlug:Boolean;
      
      public var socket:Entity;
      
      public var follow:Entity;
      
      public var goodZone:Rectangle;
      
      public var shockEntity:Entity;
      
      public function Plug()
      {
         super();
      }
   }
}

