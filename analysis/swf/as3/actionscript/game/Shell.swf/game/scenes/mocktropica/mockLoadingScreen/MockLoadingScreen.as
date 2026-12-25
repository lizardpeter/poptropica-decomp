package game.scenes.mocktropica.mockLoadingScreen
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.Emitter;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.Zone;
   import game.components.input.Input;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.particles.emitter.Burst;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.mockLoadingScreen.components.PixelCollapseComponent;
   import game.scenes.mocktropica.mockLoadingScreen.systems.PixelCollapseSystem;
   import game.scenes.mocktropica.server.Server;
   import game.scenes.mocktropica.shared.AchievementGroup;
   import game.systems.hit.ZoneHitSystem;
   import game.ui.transitions.components.LoadingScreenLetterComponent;
   import game.ui.transitions.systems.LoadingScreenLetterSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class MockLoadingScreen extends PlatformerGameScene
   {
      
      private var _hittingHead:Boolean = false;
      
      private var _currentEntity:Entity;
      
      private var _lettersLeft:uint = 10;
      
      private var _mockEvents:MocktropicaEvents;
      
      public function MockLoadingScreen()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/mockLoadingScreen/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _mockEvents = super.events as MocktropicaEvents;
         super.shellApi.removeEvent("achievement_classic");
         this.addSystem(new LoadingScreenLetterSystem(),10);
         this.addSystem(new ZoneHitSystem(),14);
         setupPoptropicaLogo();
         SceneUtil.lockInput(this,true);
         SceneUtil.addTimedEvent(this,new TimedEvent(4,1,enterScene));
      }
      
      private function setupPoptropicaLogo() : void
      {
         var i:int = 0;
         var do3D:Boolean = false;
         var doWave:Boolean = false;
         var entity:Entity = null;
         var zone:Zone = null;
         for(i = 1; i <= 16; )
         {
            do3D = false;
            if(i < 11)
            {
               do3D = true;
            }
            doWave = true;
            if(i > 11)
            {
               doWave = false;
            }
            entity = EntityUtils.createSpatialEntity(this,super._hitContainer["l" + i]);
            entity.add(new Id("l" + i));
            entity.add(new LoadingScreenLetterComponent(entity.get(Spatial),i,doWave,do3D,do3D));
            entity.add(shellApi.inputEntity.get(Input));
            if(do3D)
            {
               zone = new Zone();
               entity.add(zone);
               zone.shapeHit = true;
               zone.pointHit = false;
               zone.entered.add(handleZoneEntered);
            }
            i++;
         }
      }
      
      private function handleZoneEntered(zoneId:String, characterId:String) : void
      {
         var entity:Entity = null;
         var spatial:Spatial = null;
         if(_hittingHead)
         {
            return;
         }
         _hittingHead = true;
         var motion:Motion = super.player.get(Motion);
         motion.velocity.y = motion.acceleration.y = motion.totalVelocity.y = 200;
         if(SkinUtils.getSkinPart(super.player,"facial").value == "mk_helmet")
         {
            super.shellApi.triggerEvent("playBreakSound");
            super._hitContainer[zoneId + "Extrusion"].visible = false;
            super._hitContainer[zoneId + "Outline"].visible = false;
            _currentEntity = entity = super.getEntityById(zoneId);
            Display(entity.get(Display)).visible = false;
            spatial = entity.get(Spatial);
            createBurst(spatial.x,spatial.y,super._hitContainer);
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,finishLetterBreak));
         }
         else
         {
            super.shellApi.triggerEvent("playHurtSound");
            Dialog(player.get(Dialog)).sayById("owMyNoggin");
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,finishHeadPain));
         }
      }
      
      private function finishHeadPain() : void
      {
         _hittingHead = false;
      }
      
      private function finishLetterBreak() : void
      {
         _hittingHead = false;
         _currentEntity.remove(LoadingScreenLetterComponent);
         _currentEntity.remove(Zone);
         _lettersLeft--;
         if(_lettersLeft <= 0)
         {
            doAchievement();
         }
      }
      
      private function createBurst(x:Number, y:Number, container:DisplayObjectContainer) : void
      {
         var emitter:Burst = new Burst();
         emitter.init(8,4278407321,4294967295,20,0.5,1.5,true,false);
         var entity:Entity = EmitterCreator.create(this,container,emitter);
         entity.get(Spatial).x = x;
         entity.get(Spatial).y = y;
         var sleep:Sleep = new Sleep();
         sleep.ignoreOffscreenSleep = true;
         entity.add(sleep);
         Emitter(entity.get(Emitter)).remove = true;
      }
      
      private function enterScene() : void
      {
         CharUtils.moveToTarget(super.player,200,super.sceneData.bounds.bottom,false,makeComment);
      }
      
      private function makeComment(entity:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("cheap");
         SceneUtil.lockInput(this,false);
      }
      
      private function doAchievement() : void
      {
         var achievement:AchievementGroup = new AchievementGroup(this);
         this.addChildGroup(achievement);
         achievement.completeAchievement("achievement_classic");
         achievement.onAchievementComplete.addOnce(startGlitching);
      }
      
      private function startGlitching() : void
      {
         super.shellApi.triggerEvent("playGlitchSound");
         this.addSystem(new PixelCollapseSystem(),10);
         var pixelCollapseClip:MovieClip = new MovieClip();
         pixelCollapseClip.x = 0;
         pixelCollapseClip.y = 0;
         super._hitContainer.addChild(pixelCollapseClip);
         var entity:Entity = EntityUtils.createSpatialEntity(this,pixelCollapseClip);
         entity.add(new Id("pixelCollapseEntity"));
         entity.add(new PixelCollapseComponent(Display(entity.get(Display)),super.sceneData.cameraLimits.right,super.sceneData.cameraLimits.bottom,20));
         SceneUtil.addTimedEvent(this,new TimedEvent(7,1,loadServerScene));
      }
      
      private function loadServerScene() : void
      {
         super.shellApi.loadScene(Server);
      }
   }
}

