package game.scene.template.topDown.boatScene
{
   import ash.core.Component;
   import flash.display.DisplayObjectContainer;
   
   public class BoatWake extends Component
   {
      
      public var container:DisplayObjectContainer;
      
      public var url:String;
      
      public var baseWaitTime:Number = 0.1;
      
      public var motionBasedWaitTime:Number = 0.9;
      
      public var velocityMultiplier:Number = 0.5;
      
      public var waitTime:Number = 0;
      
      public var rippleScaleX:Number = 1;
      
      public var rippleScaleY:Number = 1;
      
      public function BoatWake(param1:DisplayObjectContainer = null, param2:String = "")
      {
         super();
         this.container = param1;
         this.url = param2;
      }
   }
}

