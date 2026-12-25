package game.scenes.hub.home
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.motion.WaveMotion;
   import game.data.WaveMotionData;
   import game.scene.template.PlatformerGameScene;
   import game.systems.motion.WaveMotionSystem;
   import game.util.Utils;
   
   public class Home extends PlatformerGameScene
   {
      
      public function Home()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/home/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         var portal:Entity = super.getEntityById("portal");
         if(super.shellApi.sceneManager.previousScene != null)
         {
            if(super.shellApi.sceneManager.previousScene.indexOf("home") > -1)
            {
               super.removeEntity(portal);
               return;
            }
            super._hitContainer["portalArt"].doors.visible = false;
            addSwirls(super._hitContainer["portalArt"].swirls);
            var portalDoorInt:Interaction = portal.get(Interaction);
            portalDoorInt.click.addOnce(handlePortalClick);
            return;
         }
         super.removeEntity(portal);
      }
      
      private function handlePortalClick(... args) : void
      {
         super.shellApi.track("PortalEntered");
      }
      
      private function addSwirls(clip:MovieClip) : void
      {
         var n:Number = NaN;
         var total:Number = clip.numChildren;
         for(n = total - 1; n >= 0; )
         {
            addSwirl(clip.getChildAt(n) as MovieClip);
            n--;
         }
         super.addSystem(new WaveMotionSystem(),10);
      }
      
      private function addSwirl(clip:MovieClip) : void
      {
         var entity:Entity = new Entity();
         entity.add(new Display(clip));
         entity.add(new Spatial());
         var motion:Motion = new Motion();
         motion.rotationVelocity = Utils.randNumInRange(25,100);
         entity.add(motion);
         var waveMotion:WaveMotion = new WaveMotion();
         var waveMotionData:WaveMotionData = new WaveMotionData();
         waveMotionData.property = "x";
         waveMotionData.magnitude = Utils.randNumInRange(3,8);
         waveMotionData.rate = 0.05;
         waveMotionData.radians = 3.141592653589793 * Utils.randNumInRange(1,4);
         waveMotion.data.push(waveMotionData);
         entity.add(waveMotion);
         entity.add(new SpatialAddition());
         super.addEntity(entity);
      }
   }
}

