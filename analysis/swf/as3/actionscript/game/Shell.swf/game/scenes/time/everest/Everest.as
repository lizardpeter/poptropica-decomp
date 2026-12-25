package game.scenes.time.everest
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import game.components.hit.Zone;
   import game.creators.entity.EmitterCreator;
   import game.particles.emitter.Snow;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import org.flintparticles.common.counters.Random;
   
   public class Everest extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      private var _events:TimeEvents;
      
      public function Everest()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/everest/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         super.loaded();
         if(PerformanceUtils.qualityLevel > 60)
         {
            createSnowEmitter();
         }
         configureSnowFall();
         placeTimeDeviceButton();
         _events = TimeEvents(events);
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function createSnowEmitter() : void
      {
         var snow:Snow = new Snow();
         snow.init(new Random(20,25),new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight));
         EmitterCreator.createSceneWide(this,snow);
      }
      
      private function configureSnowFall() : void
      {
         var snowEntity:Entity = super.getEntityById("zone1");
         Display(snowEntity.get(Display)).visible = true;
         var zone:Zone = snowEntity.get(Zone);
         zone.pointHit = true;
         zone.entered.add(snowHit);
      }
      
      private function snowHit(zoneId:String, characterId:String) : void
      {
         var i:int = 0;
         var movieClip:MovieClip = null;
         var entity:Entity = null;
         var motion:Motion = null;
         var zone1:MovieClip = this._hitContainer["zone1"];
         for(i = 1; i <= 8; )
         {
            movieClip = this._hitContainer["zone1"]["s" + i];
            entity = EntityUtils.createMovingEntity(this,movieClip,zone1);
            motion = entity.get(Motion);
            motion.velocity.y = Math.random() * 400 + 600;
            i++;
         }
         shellApi.triggerEvent("snow_crumble");
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

