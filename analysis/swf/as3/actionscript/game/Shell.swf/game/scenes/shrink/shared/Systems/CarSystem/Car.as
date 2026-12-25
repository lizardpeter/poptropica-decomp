package game.scenes.shrink.shared.Systems.CarSystem
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.group.Group;
   import flash.display.MovieClip;
   import game.util.EntityUtils;
   
   public class Car extends Component
   {
      
      public var body:Entity;
      
      public var wheels:Vector.<Motion>;
      
      public var maxLean:Number;
      
      public var maxSpeed:Number;
      
      public var leanScale:Number;
      
      public var wheelRadius:Number;
      
      public function Car(car:MovieClip, group:Group, maxLean:Number = 5, maxSpeed:Number = 500, leanScale:Number = 0.02, numWheels:int = 2)
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var entity:Entity = null;
         super();
         this.maxLean = maxLean;
         this.maxSpeed = maxSpeed;
         leanScale = maxLean / maxSpeed;
         this.leanScale = leanScale;
         body = EntityUtils.createSpatialEntity(group,car.body,car);
         wheels = new Vector.<Motion>();
         for(i = 1; i <= numWheels; )
         {
            clip = car["wheel" + i];
            entity = EntityUtils.createMovingEntity(group,clip,car);
            wheels.push(entity.get(Motion));
            wheelRadius = clip.height / 2;
            i++;
         }
      }
   }
}

