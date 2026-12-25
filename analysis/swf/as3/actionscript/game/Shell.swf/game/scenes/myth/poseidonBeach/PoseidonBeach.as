package game.scenes.myth.poseidonBeach
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Dialog;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.HitCreator;
   import game.data.scene.hit.WaterHitData;
   import game.scenes.myth.poseidonBeach.components.FlagComponent;
   import game.scenes.myth.poseidonBeach.popups.Hangman;
   import game.scenes.myth.poseidonBeach.systems.FlagSystem;
   import game.scenes.myth.shared.Fountain;
   import game.scenes.myth.shared.MythScene;
   import game.systems.ParticleSystem;
   import game.systems.hit.WaterHitSystem;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import org.flintparticles.common.displayObjects.Blob;
   
   public class PoseidonBeach extends MythScene
   {
      
      private const WATER_DENSITY:Number = 1;
      
      private const RANDOM:String = "random";
      
      public function PoseidonBeach()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/poseidonBeach/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var transportGroup:TransportGroup = null;
         super.loaded();
         super.shellApi.eventTriggered.add(eventTriggers);
         addSystem(new FlagSystem(),2);
         setupFountains();
         setupFlag();
         if(super.shellApi.checkEvent("teleport"))
         {
            if(PerformanceUtils.qualityLevel >= 50)
            {
               transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
               transportGroup.transportIn(player);
            }
            else
            {
               this.shellApi.removeEvent("teleport");
               this.shellApi.triggerEvent("teleport_finished");
            }
         }
      }
      
      private function eventTriggers(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "aphrodite_test")
         {
            SceneUtil.delay(this,0.6,showPopup);
         }
         else if(event == "lookGirl")
         {
            SceneUtil.lockInput(this,true);
            SceneUtil.setCameraTarget(this,getEntityById("char2"));
            Dialog(getEntityById("char2").get(Dialog)).complete.add(unlock);
         }
      }
      
      private function unlock(... p) : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
      }
      
      private function setupFountains() : void
      {
         var entity:Entity = null;
         var audio:Audio = null;
         var audioRange:AudioRange = null;
         var spawnNumber:int = 35;
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(new Blob(8));
         audioRange = new AudioRange(600,0.01,1);
         var fountain:Fountain = new Fountain();
         if(PerformanceUtils.qualityLevel <= 50)
         {
            spawnNumber = 10;
         }
         fountain.init(bitmapData,spawnNumber,-180,155,420);
         entity = EntityUtils.createSpatialEntity(this,_hitContainer["fountain"]);
         EmitterCreator.create(this,_hitContainer["fountain"],fountain,0,0,entity);
         entity.add(audioRange).add(new Id("fountain"));
         _audioGroup.addAudioToEntity(entity);
         audio = entity.get(Audio);
         audio.playCurrentAction("random");
         addSystem(new ParticleSystem(),2);
         var waterHit:WaterHitSystem = super.getSystem(WaterHitSystem) as WaterHitSystem;
         if(!waterHit)
         {
            waterHit = new WaterHitSystem();
            addSystem(waterHit,15);
         }
         var water:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["aqua"]);
         water.add(new Id("water"));
         var waterHitData:WaterHitData = new WaterHitData();
         waterHitData.density = 1;
         waterHitData.splashColor1 = 4306657;
         waterHitData.splashColor2 = 5098462;
         var hitCreator:HitCreator = new HitCreator();
         hitCreator.makeHit(water,"water",waterHitData);
         hitCreator.addHitSoundsToEntity(water,_audioGroup.audioData,shellApi);
      }
      
      private function setupFlag() : void
      {
         var number:int = 0;
         var spatial:Spatial = null;
         var clip:DisplayObject = null;
         var entity:Entity = null;
         var audio:Audio = new Audio();
         var audioRange:AudioRange = new AudioRange(600,0.01,1);
         var flag:FlagComponent = new FlagComponent();
         if(PerformanceUtils.qualityLevel >= 50)
         {
            entity = EntityUtils.createSpatialEntity(this,_hitContainer["flag"]);
            DisplayUtils.destroyDisplayObject(_hitContainer["lqFlag"]);
            for(number = 0; number < 6; )
            {
               clip = Display(entity.get(Display)).displayObject.getChildByName("pt" + number);
               spatial = new Spatial(clip.x,clip.y);
               flag.points.push(spatial);
               flag.startY.push(spatial.y);
               if(number == 1 || number == 3 || number == 4)
               {
                  flag.timers.push(1.5);
               }
               else
               {
                  flag.timers.push(0);
               }
               number++;
            }
            entity.add(flag);
         }
         else
         {
            DisplayUtils.destroyDisplayObject(_hitContainer["flag"]);
            entity = EntityUtils.createSpatialEntity(this,_hitContainer["lqFlag"]);
            BitmapTimelineCreator.convertToBitmapTimeline(entity,_hitContainer["lqFlag"],true,null,1.5);
            Timeline(entity.get(Timeline)).playing = true;
         }
         entity.add(new Id("flag")).add(audioRange);
         _audioGroup.addAudioToEntity(entity);
         audio = entity.get(Audio);
         audio.playCurrentAction("random");
      }
      
      private function showPopup() : void
      {
         var popup:Hangman = super.addChildGroup(new Hangman(super.overlayContainer)) as Hangman;
         popup.id = "hangman";
         popup.complete.add(Command.create(completeHangman,popup));
         popup.fail.add(Command.create(failedHangman,popup));
         popup.closeClicked.add(quitHangman);
      }
      
      private function completeHangman(popup:Hangman) : void
      {
         popup.close();
         SceneUtil.delay(this,0.5,Command.create(super.shellApi.triggerEvent,"aphrodite_test_passed",true));
      }
      
      private function failedHangman(popup:Hangman) : void
      {
         popup.close();
         SceneUtil.delay(this,0.5,Command.create(super.shellApi.triggerEvent,"aphrodite_test_failed",false,false));
      }
      
      private function quitHangman(... args) : void
      {
         SceneUtil.lockInput(this,false);
      }
   }
}

