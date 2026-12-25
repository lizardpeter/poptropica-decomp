package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   
   public class ArmSegment extends Component
   {
      
      public static const DEG_PER_RAD:Number = 57.29577951308232;
      
      public static const RAD_PER_DEG:Number = 0.017453292519943295;
      
      public var x:Number;
      
      public var y:Number;
      
      public var clip:DisplayObjectContainer;
      
      public var radius:Number;
      
      public var theta:Number;
      
      public var maxTheta:Number = 0.5235987755982988;
      
      public var omega:Number = 0;
      
      public var baseTheta:Number;
      
      public var absTheta:Number;
      
      public var entity:Entity;
      
      public var spatial:Spatial;
      
      public function ArmSegment(mc:DisplayObjectContainer)
      {
         super();
         this.clip = mc;
         this.x = mc.x;
         this.y = mc.y;
         this.spatial = new Spatial(this.x,this.y);
         entity = new Entity().add(this.spatial,Spatial).add(new Id(mc.name),Id).add(this,ArmSegment).add(new Display(mc),Display);
         this.absTheta = mc.rotation * 0.017453292519943295;
      }
   }
}

