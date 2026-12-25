package game.scenes.time.everest3
{
   import ash.core.Entity;
   import engine.components.Motion;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Sleep;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.HitCreator;
   import game.data.scene.hit.HazardHitData;
   import game.particles.emitter.Snow;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.everest3.components.FallingIcicle;
   import game.scenes.time.everest3.systems.FallingIcicleSystem;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import org.flintparticles.common.counters.Random;
   
   public class Everest3 extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      public function Everest3()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/everest3/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         super.addSystem(new FallingIcicleSystem(),10);
         setupFallingIcicle();
         if(PerformanceUtils.qualityLevel > 60)
         {
            createSnowEmitter();
         }
         placeTimeDeviceButton();
         var fallDoor:Entity = super.getEntityById("fallDoor");
         Sleep(fallDoor.get(Sleep)).ignoreOffscreenSleep = true;
         Sleep(fallDoor.get(Sleep)).sleeping = false;
      }
      
      private function createSnowEmitter() : void
      {
         var snow:Snow = new Snow();
         snow.init(new Random(20,25),new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight));
         EmitterCreator.createSceneWide(this,snow);
      }
      
      private function setupFallingIcicle() : void
      {
         var i:int = 0;
         var snowball:MovieClip = null;
         var snowballEntity:Entity = null;
         var totalSnowBalls:int = 5;
         var icicleDisplay:MovieClip = this._hitContainer["fallingIcicle"];
         this._hitContainer.setChildIndex(icicleDisplay,this._hitContainer.numChildren - 1);
         var snowballArray:Array = [];
         var hazardHitData:HazardHitData = new HazardHitData();
         hazardHitData.knockBackCoolDown = 0.75;
         hazardHitData.knockBackVelocity = new Point(1500,400);
         hazardHitData.velocityByHitAngle = false;
         var hitCreator:HitCreator = new HitCreator();
         var icicle:Entity = hitCreator.createHit(icicleDisplay,"hazard",hazardHitData,this,false);
         var motion:Motion = new Motion();
         icicle.add(motion);
         icicle.remove(Sleep);
         hitCreator.addAudioToHit(icicle,"icicle_fall_hit_01.mp3");
         for(i = 1; i <= totalSnowBalls; )
         {
            snowball = this._hitContainer["fallingIcicle"]["icicleSnow" + i];
            snowballEntity = EntityUtils.createSpatialEntity(this,snowball,icicleDisplay);
            snowballArray.push(snowballEntity);
            i++;
         }
         var fallingIcicle:FallingIcicle = new FallingIcicle();
         fallingIcicle.state = "stopped";
         fallingIcicle.velocity = 650;
         fallingIcicle.range = new Point(1180,2200);
         fallingIcicle.waitTime = 1.2;
         fallingIcicle.snowballs = snowballArray;
         icicle.add(fallingIcicle);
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

