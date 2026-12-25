package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   
   public class MaintainRotation extends Component
   {
      
      public var lockRotation:Boolean;
      
      public var limitRotation:Boolean;
      
      public var flipX:Boolean;
      
      public var flipY:Boolean;
      
      public var maxAngle:Number;
      
      public var minAngle:Number;
      
      public var startingRotation:Number;
      
      public var parentSpatial:Spatial = null;
      
      public var startingScaleX:Number;
      
      public var startingScaleY:Number;
      
      public var flippedX:Boolean;
      
      public function MaintainRotation(param1:Number = 90, param2:Number = -90, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:Boolean = true, param7:Boolean = false, param8:Boolean = false, param9:Boolean = false, param10:Spatial = null)
      {
         this.lockRotation = param6;
         this.limitRotation = param7;
         this.flipX = param8;
         this.flipY = param9;
         this.maxAngle = param1;
         this.minAngle = param2;
         this.startingRotation = param3;
         this.parentSpatial = param10;
         this.startingScaleX = param4;
         this.startingScaleY = param5;
         super();
      }
   }
}

