package game.scenes.lands.shared.components
{
   import ash.core.Component;
   
   public class Disintegrate extends Component
   {
      
      public var radius:Number;
      
      public var timer:int = 0;
      
      public var waitFrames:int = 12;
      
      public function Disintegrate(r:Number = 64)
      {
         super();
         this.radius = r;
      }
   }
}

