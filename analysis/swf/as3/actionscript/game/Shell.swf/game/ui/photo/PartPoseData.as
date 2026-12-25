package game.ui.photo
{
   import flash.display.DisplayObjectContainer;
   
   public class PartPoseData
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public var rotation:Number;
      
      public var limb:Boolean;
      
      public function PartPoseData(param1:DisplayObjectContainer = null, param2:Boolean = false)
      {
         super();
         if(param1 != null)
         {
            x = param1.x;
            y = param1.y;
            rotation = param1.rotation;
         }
         this.limb = param2;
      }
   }
}

