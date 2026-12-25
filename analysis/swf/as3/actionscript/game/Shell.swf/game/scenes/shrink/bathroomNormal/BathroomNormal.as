package game.scenes.shrink.bathroomNormal
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import game.components.motion.Threshold;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.shrink.ShrinkEvents;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   
   public class BathroomNormal extends PlatformerGameScene
   {
      
      private var shrinkRay:ShrinkEvents;
      
      public function BathroomNormal()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/shrink/bathroomNormal/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addBaseSystems() : void
      {
         addSystem(new ThresholdSystem());
         super.addBaseSystems();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         shrinkRay = events as ShrinkEvents;
         setUpCat();
      }
      
      private function setUpCat() : void
      {
         if(shellApi.checkEvent("cat_in_bath") && !shellApi.checkEvent("chased_cat"))
         {
            setUpCatTrigger();
         }
         else
         {
            removeEntity(getEntityById("cat"));
         }
      }
      
      private function setUpCatTrigger() : void
      {
         var catSpatial:Spatial = getEntityById("cat").get(Spatial);
         var threshold:Threshold = new Threshold("x","<=");
         threshold.threshold = 250;
         threshold.entered.addOnce(runOutBath);
         player.add(threshold);
      }
      
      private function runOutBath(... args) : void
      {
         var cat:Entity = getEntityById("cat");
         SceneUtil.lockInput(this);
         var catTarget:Spatial = getEntityById("doorApartmentNormal").get(Spatial);
         CharUtils.moveToTarget(cat,catTarget.x,catTarget.y,false,getCat);
      }
      
      private function getCat(entity:Entity) : void
      {
         SceneUtil.lockInput(this,false);
         shellApi.completeEvent("chased_cat");
         removeEntity(entity);
      }
   }
}

