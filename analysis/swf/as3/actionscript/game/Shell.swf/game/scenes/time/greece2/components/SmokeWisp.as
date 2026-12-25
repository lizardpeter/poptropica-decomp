package game.scenes.time.greece2.components
{
   import ash.core.Component;
   import flash.display.MovieClip;
   
   public class SmokeWisp extends Component
   {
      
      public var lineMc:MovieClip;
      
      public var drawPoints:Vector.<smokePoint>;
      
      public var shiftRange:Number = 100;
      
      public function SmokeWisp()
      {
         super();
      }
   }
}

