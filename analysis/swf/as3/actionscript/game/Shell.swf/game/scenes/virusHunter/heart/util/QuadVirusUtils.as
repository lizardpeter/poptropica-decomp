package game.scenes.virusHunter.heart.util
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Children;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.ItemGroup;
   import game.scenes.virusHunter.heart.components.ArmSegment;
   import game.scenes.virusHunter.heart.components.QuadVirus;
   import game.scenes.virusHunter.heart.components.RigidArm;
   import game.scenes.virusHunter.heart.components.RigidArmExtend;
   import game.scenes.virusHunter.heart.components.RigidArmMode;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.PanAction;
   import game.systems.actionChain.actions.UnlockControlAction;
   import game.systems.actionChain.actions.ZeroMotionAction;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class QuadVirusUtils
   {
      
      private var virusEntity:Entity;
      
      private var scene:ShipScene;
      
      private var player:Entity;
      
      private var deathEntity:Entity;
      
      private var playAnim:Boolean = false;
      
      private var armDoneCount:int;
      
      private var onSceneComplete:Function;
      
      public function QuadVirusUtils(virusEntity:Entity, scene:ShipScene, player:Entity)
      {
         super();
         this.virusEntity = virusEntity;
         this.scene = scene;
         this.player = player;
      }
      
      public function extendVirusArms(growCallback:Function = null, segmentCallback:Function = null) : void
      {
         var entity:Entity = null;
         var mode:RigidArmMode = null;
         var i:int = 0;
         var childArms:Vector.<Entity> = (virusEntity.get(Children) as Children).children;
         var extend:RigidArmExtend = new RigidArmExtend();
         extend.segmentFile = "smallSegment.swf";
         extend.segmentRadius = 28;
         extend.targetSegments = 8;
         extend.extendTime = 0.25;
         armDoneCount = 0;
         if(Boolean(segmentCallback))
         {
            extend.onSegmentAdded.add(segmentCallback);
         }
         if(Boolean(growCallback))
         {
            extend.onExtendComplete.add(growCallback);
         }
         for(i = childArms.length - 1; i >= 0; )
         {
            entity = childArms[i];
            entity.add(extend);
            mode = entity.get(RigidArmMode);
            mode.addMode(2);
            i--;
         }
      }
      
      public function retractVirusArms(growCallback:Function = null, segmentCallback:Function = null) : void
      {
         var entity:Entity = null;
         var mode:RigidArmMode = null;
         var i:int = 0;
         var childArms:Vector.<Entity> = (virusEntity.get(Children) as Children).children;
         var extend:RigidArmExtend = new RigidArmExtend();
         extend.segmentRadius = 28;
         extend.targetSegments = 2;
         extend.extendTime = 0.25;
         armDoneCount = 0;
         if(Boolean(segmentCallback))
         {
            extend.onSegmentAdded.add(segmentCallback);
         }
         if(Boolean(growCallback))
         {
            extend.onExtendComplete.add(growCallback);
         }
         for(i = childArms.length - 1; i >= 0; )
         {
            entity = childArms[i];
            entity.add(extend);
            mode = entity.get(RigidArmMode);
            mode.removeMode(2);
            mode.addMode(4);
            i--;
         }
      }
      
      public function doVirusDeathScene(completeFunc:Function = null) : void
      {
         this.scene.loadFile("quadVirusDeath.swf",this.virusDeathLoaded);
         this.onSceneComplete = completeFunc;
         this.playAnim = false;
         SceneUtil.addTimedEvent(this.scene,new TimedEvent(1.75,1,playDeathSounds));
         var deathAction:ActionChain = new ActionChain(this.scene);
         deathAction.lockInput = true;
         deathAction.lockPosition = true;
         deathAction.addAction(new PanAction(virusEntity));
         deathAction.addAction(new CallFunctionAction(Command.create(this.retractVirusArms,this.armRetractDone,null)));
         deathAction.execute();
      }
      
      private function playDeathSounds() : void
      {
         var audio:Audio = virusEntity.get(Audio);
         if(!audio)
         {
            audio = new Audio();
            virusEntity.add(audio);
         }
         audio.play("effects/consume_virus_L.mp3",false);
      }
      
      public function doVirusIntro(onComplete:Function = null) : void
      {
         this.onSceneComplete = onComplete;
         var introChain:ActionChain = new ActionChain(scene);
         introChain.lockInput = true;
         introChain.lockPosition = true;
         introChain.autoUnlock = false;
         introChain.addAction(new ZeroMotionAction(player));
         var cf:CallFunctionAction = new CallFunctionAction(Command.create(scene.playMessage,"virus_attack",false));
         cf.endDelay = 3;
         introChain.addAction(cf);
         introChain.addAction(new PanAction(virusEntity));
         cf = new CallFunctionAction(growVirus);
         cf.endDelay = 0.5;
         introChain.addAction(cf);
         introChain.addAction(new CallFunctionAction(Command.create(extendVirusArms,armExtendDone,null)));
         introChain.execute();
      }
      
      private function growVirus() : void
      {
         var spatial:Spatial = (virusEntity.get(QuadVirus) as QuadVirus).body.get(Spatial) as Spatial;
         TweenMax.to(spatial,1,{
            "yoyo":true,
            "scaleX":1.12,
            "scaleY":1.12
         });
      }
      
      private function armExtendDone(armEntity:Entity) : void
      {
         var mode:RigidArmMode = armEntity.get(RigidArmMode);
         mode.removeMode(2);
         var arm:RigidArm = armEntity.get(RigidArm) as RigidArm;
         arm.saveAngles();
         if(++armDoneCount < 4)
         {
            return;
         }
         var resumeChain:ActionChain = new ActionChain(scene);
         resumeChain.autoUnlock = true;
         resumeChain.lockInput = true;
         var pan:PanAction = new PanAction(player);
         pan.startDelay = 2;
         resumeChain.addAction(pan);
         resumeChain.addAction(new UnlockControlAction(player,true));
         resumeChain.execute();
         if(Boolean(onSceneComplete))
         {
            onSceneComplete();
         }
      }
      
      private function armRetractDone(armEntity:Entity) : void
      {
         var mode:RigidArmMode = armEntity.get(RigidArmMode);
         mode.removeMode(4);
         if(++armDoneCount < 4)
         {
            return;
         }
         if(deathEntity != null)
         {
            playDeathAnim();
         }
         else
         {
            playAnim = true;
         }
      }
      
      public function virusDeathLoaded(deathClip:MovieClip) : void
      {
         if(deathClip == null)
         {
            trace("End animation not loaded.");
            return;
         }
         this.deathEntity = TimelineUtils.convertClip(deathClip,this.scene);
         this.deathEntity.add(new Display(deathClip),Display);
         if(this.playAnim)
         {
            this.playDeathAnim();
         }
      }
      
      private function playDeathAnim() : void
      {
         var deathClip:DisplayObjectContainer = (deathEntity.get(Display) as Display).displayObject;
         var virusDisplay:Display = virusEntity.get(Display) as Display;
         virusDisplay.displayObject.parent.addChild(deathClip);
         virusDisplay.visible = false;
         var virusSpatial:Spatial = virusEntity.get(Spatial);
         var deathSpatial:Spatial = new Spatial(virusSpatial.x,virusSpatial.y);
         deathSpatial.rotation = virusSpatial.rotation - 90;
         deathEntity.add(deathSpatial,Spatial);
         var tl:Timeline = deathEntity.get(Timeline) as Timeline;
         tl.labelReached.add(this.waitDeathEnd);
         tl.gotoAndPlay(1);
      }
      
      public function waitDeathEnd(label:String) : void
      {
         var tl:Timeline = null;
         var sp:Spatial = null;
         if(label == "end")
         {
            tl = this.deathEntity.get(Timeline) as Timeline;
            tl.labelReached.remove(this.waitDeathEnd);
            sp = this.deathEntity.get(Spatial);
            this.scene.addSceneItem("goo",sp.x,sp.y);
            this.scene.removeEntity(this.deathEntity,true);
            this.scene.removeEntity(this.virusEntity,true);
            this.scene.playMessage("sample_taken",false);
            SceneUtil.setCameraTarget(this.scene,player);
            if(Boolean(onSceneComplete))
            {
               onSceneComplete();
            }
         }
      }
      
      private function defeatedDone(dData:DialogData) : void
      {
         var itemGroup:ItemGroup = scene.getGroupById("itemGroup") as ItemGroup;
         itemGroup.unpause();
         if(Boolean(onSceneComplete))
         {
            onSceneComplete();
         }
      }
      
      public function explode() : void
      {
         var armEntity:Entity = null;
         var arm:RigidArm = null;
         var segment:ArmSegment = null;
         var motion:Motion = null;
         var vel:Number = NaN;
         var i:int = 0;
         var j:int = 0;
         var vSpatial:Spatial = virusEntity.get(Spatial);
         var children:Vector.<Entity> = (virusEntity.get(Children) as Children).children;
         for(i = children.length - 1; i >= 0; )
         {
            armEntity = children[i];
            arm = armEntity.get(RigidArm) as RigidArm;
            for(j = arm.segments.length - 1; j >= 0; )
            {
               segment = arm.segments[j];
               motion = segment.entity.get(Motion) as Motion;
               j--;
            }
            this.scene.removeEntity(armEntity);
            i--;
         }
      }
   }
}

