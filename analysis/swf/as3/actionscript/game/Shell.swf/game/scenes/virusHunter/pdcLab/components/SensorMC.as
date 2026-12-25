package game.scenes.virusHunter.pdcLab.components
{
   import ash.core.Component;
   import flash.display.MovieClip;
   
   public class SensorMC extends Component
   {
      
      public var tripped:Boolean = false;
      
      public var mc:MovieClip;
      
      public var locked:Boolean;
      
      public function SensorMC($mc:MovieClip, $locked:Boolean = false)
      {
         super();
         mc = $mc;
         locked = $locked;
      }
   }
}

