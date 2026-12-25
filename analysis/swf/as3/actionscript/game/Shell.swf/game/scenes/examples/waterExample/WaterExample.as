package game.scenes.examples.waterExample
{
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.components.SpatialAddition;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Sleep;
   import game.components.entity.collider.WaterCollider;
   import game.components.hit.Platform;
   import game.components.motion.Edge;
   import game.components.motion.SceneObjectMotion;
   import game.components.motion.WaveMotion;
   import game.data.WaveMotionData;
   import game.scene.template.PlatformerGameScene;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   
   public class WaterExample extends PlatformerGameScene
   {
      
      public function WaterExample()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/waterExample/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setupBarrels();
      }
      
      private function setupBarrels() : void
      {
         var parent:Entity = super.getEntityById("water");
         setupBarrel(1,3.141592653589793 / 4,parent);
         setupBarrel(2,0,parent);
         super.addSystem(new WaveMotionSystem());
         super.addSystem(new SceneObjectMotionSystem());
      }
      
      private function setupBarrel(id:int, angle:Number, parent:Entity) : void
      {
         var waveMotion:WaveMotion = null;
         var waveMotionData:WaveMotionData = null;
         var spatialAddition:SpatialAddition = new SpatialAddition();
         var entity:Entity = super.getEntityById("barrel" + id);
         if(PerformanceUtils.qualityLevel < 100)
         {
            BitmapUtils.createBitmapSprite(EntityUtils.getDisplayObject(entity));
         }
         entity.add(new Sleep(false,true));
         var hitEntity:Entity = super.getEntityById("barrelHit" + id);
         Platform(hitEntity.get(Platform)).top = true;
         var waterCollider:WaterCollider = new WaterCollider();
         waterCollider.density = 0.3;
         waterCollider.dampener = 0.12;
         hitEntity.add(waterCollider);
         if(PerformanceUtils.qualityLevel >= 100)
         {
            waveMotion = new WaveMotion();
            waveMotionData = new WaveMotionData();
            waveMotionData.property = "rotation";
            waveMotionData.magnitude = 2;
            waveMotionData.rate = 0.05;
            waveMotionData.radians = angle;
            waveMotion.data.push(waveMotionData);
            hitEntity.add(waveMotion);
            hitEntity.add(spatialAddition);
            entity.add(spatialAddition);
         }
         hitEntity.add(new Motion());
         var edge:Edge = new Edge();
         var displayObject:DisplayObject = EntityUtils.getDisplayObject(hitEntity);
         edge.unscaled = displayObject.getBounds(displayObject);
         hitEntity.add(edge);
         var sleep:Sleep = hitEntity.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         hitEntity.add(new SceneObjectMotion());
         EntityUtils.addParentChild(entity,hitEntity);
         EntityUtils.addParentChild(hitEntity,parent);
      }
   }
}

