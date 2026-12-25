package game.scenes.myth.apollo
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.character.Character;
   import game.components.motion.Edge;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.ui.ToolTip;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.scenes.myth.shared.Flute;
   import game.scenes.myth.shared.MythScene;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class Apollo extends MythScene
   {
      
      private const FLUTE_MUSIC:String = "apollo_flute.mp3";
      
      private const REED_PIPE:String = "reedPipe";
      
      private const PIPE_TUNE:String = "pipeTune";
      
      private const NOTE_THRESHOLD:Number = 1880;
      
      private const NOTE_X:Number = 1947.75;
      
      private var NOTE_SCALE_X:Number;
      
      private var NOTE_SCALE_Y:Number;
      
      private var _isPlaying:Boolean;
      
      private var _noteNumber:int = 1;
      
      private var _fadedNotes:int = 0;
      
      public function Apollo()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/apollo/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var entity:Entity = null;
         var number:int = 0;
         super.loaded();
         super.addSystem(new TweenSystem(),2);
         super.addSystem(new ThresholdSystem(),2);
         super.shellApi.eventTriggered.add(eventTriggers);
         _isPlaying = false;
         for(number = 1; number < 7; )
         {
            entity = EntityUtils.createMovingEntity(this,_hitContainer["muse_note" + number]);
            entity.add(new Id("muse_note" + number));
            _audioGroup.addAudioToEntity(entity);
            Display(entity.get(Display)).alpha = 0;
            number++;
         }
         NOTE_SCALE_X = Spatial(entity.get(Spatial)).scaleX;
         NOTE_SCALE_Y = Spatial(entity.get(Spatial)).scaleY;
         if(super.shellApi.checkHasItem("reedPipe"))
         {
            super.removeEntity(super.getEntityById("pipesInteraction"));
            if(!super.shellApi.checkHasItem("pipeTune"))
            {
               for(number = 1; number < 10; )
               {
                  entity = super.getEntityById("statue" + number);
                  SceneInteraction(entity.get(SceneInteraction)).reached.add(lockAtStatue);
                  number++;
               }
            }
         }
         else
         {
            SceneInteraction(super.getEntityById("pipesInteraction").get(SceneInteraction)).reached.removeAll();
            SceneInteraction(super.getEntityById("pipesInteraction").get(SceneInteraction)).reached.add(getReedPipe);
         }
         if(super.shellApi.checkEvent("simon_says_failed"))
         {
            super.shellApi.removeEvent("simon_says_failed");
         }
      }
      
      override protected function addCharacterDialog(container:Sprite) : void
      {
         setupTalkingStatues();
         super.addCharacterDialog(container);
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var entity:Entity = null;
         var audio:Audio = null;
         var number:int = 0;
         trace(event);
         switch(event)
         {
            case "simon_start":
               entity = super.getEntityById("sceneSound");
               audio = entity.get(Audio);
               audio.fade("music/" + "apollo_flute.mp3",0,0.016666666666666666,1,"music");
               simonPopup();
               break;
            case "play_music":
               if(!_isPlaying)
               {
                  playNote();
                  _isPlaying = true;
               }
               break;
            case "unlock_motion":
               CharUtils.lockControls(player,false,false);
               for(number = 1; number < 10; )
               {
                  entity = super.getEntityById("statue" + number);
                  Interaction(entity.get(Interaction)).lock = false;
                  ToolTipCreator.addToEntity(entity);
                  number++;
               }
         }
      }
      
      private function playNote() : void
      {
         var entity:Entity = super.getEntityById("muse_note" + _noteNumber);
         var display:Display = entity.get(Display);
         var spatial:Spatial = entity.get(Spatial);
         Motion(entity.get(Motion)).velocity.x = -20;
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("random");
         var tween:Tween = new Tween();
         tween.from(spatial,0.5,{
            "scaleX":0.5,
            "scaleY":0.5
         });
         tween.to(display,0.5,{
            "alpha":1,
            "onComplete":Command.create(floatOn,entity)
         });
         entity.add(tween).add(new Threshold("x","<"));
         _noteNumber++;
      }
      
      private function floatOn(entity:Entity) : void
      {
         var number:int = 0;
         var statue:Entity = null;
         var threshold:Threshold = entity.get(Threshold);
         if(_noteNumber < 7)
         {
            if(_noteNumber == 3)
            {
               SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,playNote));
            }
            else
            {
               playNote();
            }
            threshold.threshold = 1880;
            threshold.entered.addOnce(Command.create(fadeOutNote,entity));
         }
         else
         {
            threshold.threshold = 1880;
            threshold.entered.addOnce(Command.create(fadeOutNote,entity));
            if(!super.shellApi.checkHasItem("pipeTune"))
            {
               super.shellApi.getItem("pipeTune",null,true);
               for(number = 1; number < 10; )
               {
                  entity = super.getEntityById("statue" + number);
                  SceneInteraction(entity.get(SceneInteraction)).reached.remove(lockAtStatue);
                  number++;
               }
               SceneUtil.lockInput(this,false);
               CharUtils.lockControls(super.shellApi.player,false,false);
               for(number = 1; number < 10; )
               {
                  statue = super.getEntityById("statue" + number);
                  Interaction(statue.get(Interaction)).lock = false;
                  ToolTipCreator.addToEntity(entity);
                  number++;
               }
            }
         }
      }
      
      private function fadeOutNote(entity:Entity) : void
      {
         var tween:Tween = entity.get(Tween);
         var display:Display = entity.get(Display);
         var spatial:Spatial = entity.get(Spatial);
         _fadedNotes++;
         tween.to(spatial,0.5,{
            "scaleX":0.5,
            "scaleY":0.5
         });
         if(_fadedNotes < 6)
         {
            tween.to(display,0.5,{"alpha":0});
         }
         else
         {
            tween.to(display,0.5,{
               "alpha":0,
               "onComplete":resetNotes
            });
         }
      }
      
      private function resetNotes() : void
      {
         var entity:Entity = null;
         var spatial:Spatial = null;
         var number:int = 0;
         for(number = 1; number < 7; )
         {
            entity = super.getEntityById("muse_note" + number);
            spatial = entity.get(Spatial);
            spatial.x = 1947.75;
            spatial.scaleX = NOTE_SCALE_X;
            spatial.scaleY = NOTE_SCALE_Y;
            Display(entity.get(Display)).alpha = 0;
            entity.remove(Threshold);
            entity.remove(Tween);
            Motion(entity.get(Motion)).velocity.x = 0;
            number++;
         }
         _noteNumber = 1;
         _fadedNotes = 0;
         _isPlaying = false;
      }
      
      private function setupTalkingStatues() : void
      {
         var dialog:Dialog = null;
         var entity:Entity = null;
         var number:int = 0;
         var character:Character = null;
         var sceneInteraction:SceneInteraction = null;
         for(number = 1; number < 10; )
         {
            entity = EntityUtils.createSpatialEntity(this,_hitContainer["statue" + number]);
            dialog = new Dialog();
            dialog.faceSpeaker = true;
            dialog.dialogPositionPercents = new Point(0,0.5);
            entity.add(dialog);
            entity.add(new Id("statue" + number));
            entity.add(new Edge(50,50,50,80));
            character = new Character();
            character.costumizable = false;
            entity.add(character);
            ToolTipCreator.addToEntity(entity);
            InteractionCreator.addToEntity(entity,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.offsetX = 50;
            sceneInteraction.offsetY = 135;
            entity.add(sceneInteraction);
            number++;
         }
      }
      
      private function lockAtStatue(char:Entity, statue:Entity) : void
      {
         var number:int = 0;
         var entity:Entity = null;
         CharUtils.lockControls(player);
         for(number = 1; number < 10; )
         {
            entity = super.getEntityById("statue" + number);
            Interaction(entity.get(Interaction)).lock = true;
            entity.remove(ToolTip);
            number++;
         }
      }
      
      private function getReedPipe(char:Entity, pipe:Entity) : void
      {
         var number:int = 0;
         var entity:Entity = null;
         super.shellApi.getItem("reedPipe",null,true);
         super.removeEntity(super.getEntityById("pipesInteraction"));
         for(number = 1; number < 10; )
         {
            entity = super.getEntityById("statue" + number);
            SceneInteraction(entity.get(SceneInteraction)).reached.add(lockAtStatue);
            number++;
         }
         super.removeEntity(pipe);
      }
      
      private function simonPopup() : void
      {
         var popup:Flute = super.addChildGroup(new Flute(super.overlayContainer,true)) as Flute;
         popup.id = "flute";
         popup.complete.add(Command.create(completeFlute,popup));
         popup.fail.add(Command.create(failFlute,popup));
         popup.closeClicked.add(quitFlute);
      }
      
      private function completeFlute(popup:Flute) : void
      {
         var entity:Entity = super.getEntityById("sceneSound");
         var audio:Audio = entity.get(Audio);
         popup.close();
         audio.play("music/" + "apollo_flute.mp3",true,"fade");
         shellApi.triggerEvent("simon_says_passed",true);
      }
      
      private function failFlute(popup:Flute) : void
      {
         var entity:Entity = super.getEntityById("sceneSound");
         var audio:Audio = entity.get(Audio);
         popup.close();
         audio.play("music/" + "apollo_flute.mp3",true,"fade");
         shellApi.triggerEvent("simon_says_failed",true);
      }
      
      private function quitFlute(popup:Flute) : void
      {
         var entity:Entity = super.getEntityById("sceneSound");
         var audio:Audio = entity.get(Audio);
         audio.play("music/" + "apollo_flute.mp3",true,"fade");
         shellApi.triggerEvent("simon_says_quit");
         shellApi.triggerEvent("unlock_motion");
      }
   }
}

