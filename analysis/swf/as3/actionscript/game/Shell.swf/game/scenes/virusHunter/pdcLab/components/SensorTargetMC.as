package game.scenes.virusHunter.pdcLab.components
{
   import ash.core.Component;
   import flash.display.MovieClip;
   
   public class SensorTargetMC extends Component
   {
      
      public var mc:MovieClip;
      
      public var tripFuncName:String;
      
      public var outFuncName:String;
      
      public function SensorTargetMC($mc:MovieClip, $tripFuncName:String = null, $outFuncName:String = null)
      {
         super();
         mc = $mc;
         tripFuncName = $tripFuncName;
         outFuncName = $outFuncName;
      }
   }
}

