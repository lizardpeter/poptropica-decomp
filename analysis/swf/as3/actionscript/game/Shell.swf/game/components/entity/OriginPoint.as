package game.components.entity
{
   import ash.core.Component;
   import engine.components.Spatial;
   
   public class OriginPoint extends Component
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public var rotation:Number;
      
      public function OriginPoint(param1:Number = 0, param2:Number = 0, param3:Number = 0)
      {
         super();
         this.x = param1;
         this.y = param2;
         this.rotation = param3;
      }
      
      public function applyToSpatial(param1:Spatial, param2:Boolean = false) : void
      {
         param1.x = x;
         param1.y = y;
         if(param2)
         {
            param1.rotation = rotation;
         }
      }
   }
}

