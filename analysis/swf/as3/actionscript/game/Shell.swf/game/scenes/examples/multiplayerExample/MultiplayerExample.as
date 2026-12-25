package game.scenes.examples.multiplayerExample
{
   import ash.core.Entity;
   import engine.components.SpatialAddition;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Dialog;
   import game.components.motion.WaveMotion;
   import game.creators.ui.ButtonCreator;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Grief;
   import game.scene.template.PlatformerGameScene;
   import game.scene.template.SFSceneGroup;
   import game.systems.motion.WaveMotionSystem;
   import game.util.CharUtils;
   import game.util.TweenUtils;
   
   public class MultiplayerExample extends PlatformerGameScene
   {
      
      private var _eqButton:Entity;
      
      public function MultiplayerExample()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/multiplayerExample/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         shellApi.sceneManager.enableMultiplayer();
         var sfSceneGroup:SFSceneGroup = this.getGroupById("sfsSceneGroup") as SFSceneGroup;
         sfSceneGroup.objectRecieved.add(onObjectRecieved);
         _eqButton = ButtonCreator.createButtonEntity(_hitContainer["shakeButton"],this,sendEarthQuake,_hitContainer);
         super.loaded();
      }
      
      private function sendEarthQuake(... p) : void
      {
         trace(" ---> Sending an object to the server");
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         sfSceneGroup.shareObject({"sceneFunction":"earthquake"});
      }
      
      private function onObjectRecieved(obj:Object, whoSentIt:Entity) : void
      {
         trace(" <--- Recieved an object from server");
         if(obj.hasOwnProperty("sceneFunction"))
         {
            this[obj.sceneFunction](whoSentIt);
         }
      }
      
      private function earthquake(whoSentIt:Entity) : void
      {
         Dialog(whoSentIt.get(Dialog)).say("EARTHQUAKE!");
         cameraShake();
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         for each(var player:Entity in sfSceneGroup.allSFPlayers())
         {
            if(player != whoSentIt)
            {
               CharUtils.setAnim(player,Grief);
            }
         }
      }
      
      private function cameraShake() : void
      {
         var spatialAddition:SpatialAddition = null;
         var cameraEntity:Entity = super.getEntityById("camera");
         var waveMotion:WaveMotion = cameraEntity.get(WaveMotion);
         if(waveMotion != null)
         {
            cameraEntity.remove(WaveMotion);
            spatialAddition = cameraEntity.get(SpatialAddition);
            spatialAddition.y = 0;
         }
         else
         {
            waveMotion = new WaveMotion();
         }
         var waveMotionData:WaveMotionData = new WaveMotionData();
         waveMotionData.property = "y";
         waveMotionData.magnitude = 3;
         waveMotionData.rate = 0.5;
         waveMotion.data.push(waveMotionData);
         cameraEntity.add(waveMotion);
         cameraEntity.add(new SpatialAddition());
         TweenUtils.globalTo(this,waveMotionData,3,{"magnitude":0});
         if(!super.hasSystem(WaveMotionSystem))
         {
            super.addSystem(new WaveMotionSystem(),10);
         }
      }
   }
}

