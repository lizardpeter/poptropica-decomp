package game.scenes.mocktropica.megaFightingBots.components
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   
   public class ArenaControl extends Component
   {
      
      public var clickIndexPoint:Point;
      
      public var gridTarg:DisplayObject;
      
      public function ArenaControl($gridTarg:DisplayObject)
      {
         super();
         gridTarg = $gridTarg;
      }
   }
}

