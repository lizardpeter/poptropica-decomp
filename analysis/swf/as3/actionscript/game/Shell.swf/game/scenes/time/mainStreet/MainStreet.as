package game.scenes.time.mainStreet
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import fl.transitions.easing.None;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.OriginPoint;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterWander;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.animation.AnimationSequencer;
   import game.components.hit.Zone;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Stand;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.mainStreet.popups.TimeNews;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class MainStreet extends PlatformerGameScene
   {
      
      private var _labGirl:Entity;
      
      private var _timeButton:Entity;
      
      private var _events:TimeEvents;
      
      private var _crab:Entity;
      
      private var _crabClicks:int = 0;
      
      private var _piecesLanded:int = 0;
      
      private var _piecesFinished:int = 0;
      
      private var _crabTimer:TimedEvent;
      
      public function MainStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/mainStreet/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         _events = super.events as TimeEvents;
         super.shellApi.eventTriggered.add(handleEventTriggered);
         super.addSystem(new ThresholdSystem());
         Motion(this.player.get(Motion)).maxVelocity.y = 1150;
         placeTimeDeviceButton();
         setupConversationSignal();
         setupNewsBoxClick();
         setupRedLight();
         setupCrab();
         _labGirl = getEntityById("labGirl");
         if(!super.shellApi.checkHasItem("warriorMask"))
         {
            if(SkinUtils.getSkinPart(super.player,"facial").value == "aztecmask")
            {
               SkinUtils.setSkinPart(super.player,"facial","empty");
            }
         }
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
         super.loaded();
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var _loc5_:String = event;
         if("enter_lab" === _loc5_)
         {
            if(_labGirl.get(AnimationControl))
            {
               moveNpc(_labGirl,EntityUtils.getPosition(getEntityById("door2")),finishedPath);
            }
         }
      }
      
      private function setupRedLight() : void
      {
         var lightClip:MovieClip = super._hitContainer["redLight"] as MovieClip;
         var lightTimeline:Entity = TimelineUtils.convertClip(lightClip,this);
         if(shellApi.checkEvent("time_repaired"))
         {
            Timeline(lightTimeline.get(Timeline)).gotoAndStop("off");
         }
         else
         {
            Timeline(lightTimeline.get(Timeline)).gotoAndPlay("on");
         }
      }
      
      private function showNewsPaper(character:Entity, interactionEntity:Entity) : void
      {
         shellApi.triggerEvent("openPaper");
         var popup:TimeNews = super.addChildGroup(new TimeNews(super.overlayContainer)) as TimeNews;
         popup.id = "timeNews";
      }
      
      private function setupNewsBoxClick() : void
      {
         SceneInteraction(super.getEntityById("interaction1").get(SceneInteraction)).reached.add(showNewsPaper);
      }
      
      private function setupConversationSignal() : void
      {
         var zone:Zone = null;
         var hit:Entity = super.getEntityById("zone1");
         if(!this.shellApi.checkEvent("enter_lab"))
         {
            zone = hit.get(Zone);
            zone.pointHit = true;
            zone.entered.addOnce(handleConversationSignal);
         }
         else
         {
            this.removeEntity(this._labGirl);
            this._labGirl = null;
            this.removeEntity(hit);
         }
      }
      
      private function handleConversationSignal(zoneId:String, characterId:String) : void
      {
         this._labGirl.remove(AnimationSequencer);
         this._labGirl.remove(CharacterWander);
         var interaction:Interaction = this._labGirl.get(Interaction);
         interaction.click.dispatch(this._labGirl);
         SceneUtil.lockInput(this,true,false);
      }
      
      private function moveNpc(char:Entity, target:Point, finished:Function = null) : void
      {
         CharUtils.setAnim(char,Stand,false,1000,0,true);
         var path:Vector.<Point> = new Vector.<Point>();
         path.push(EntityUtils.getPosition(char),target);
         CharUtils.followPath(char,path,finished);
      }
      
      private function finishedPath(entity:Entity) : void
      {
         removeEntity(entity);
         SceneUtil.lockInput(this,false,false);
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            _timeButton = new Entity();
            _timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(_timeButton.get(TimeDeviceButton)).placeButton(_timeButton,this);
         }
      }
      
      private function setupCrab() : void
      {
         _crab = EntityUtils.createMovingEntity(this,_hitContainer["crab"]);
         _crab = TimelineUtils.convertClip(_hitContainer["crab"],this,_crab);
         moveCrab();
         var interaction:Interaction = InteractionCreator.addToEntity(_crab,["click"]);
         interaction.click.addOnce(clickCrab);
         ToolTipCreator.addUIRollover(_crab,"click");
         setCrabPieces();
      }
      
      private function resetCrab() : void
      {
         Timeline(_crab.get(Timeline)).reset();
         moveCrab();
         Interaction(_crab.get(Interaction)).click.addOnce(clickCrab);
         setCrabPieces();
      }
      
      private function setCrabPieces() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var pc:Entity = null;
         var motion:Motion = null;
         for(i = 1; i <= 10; )
         {
            clip = TimelineClip(_crab.get(TimelineClip)).mc.getChildByName("p" + i) as MovieClip;
            pc = EntityUtils.createMovingEntity(this,clip);
            pc.add(new Id("p" + i));
            pc.add(new Sleep(true,true));
            motion = Motion(pc.get(Motion));
            pc.add(new OriginPoint(motion.x,motion.y,motion.rotation));
            i++;
         }
      }
      
      private function moveCrab() : void
      {
         Timeline(_crab.get(Timeline)).gotoAndPlay("walk");
         var motion:Motion = _crab.get(Motion);
         var nexGoal:Number = GeomUtils.randomInRange(1190,725);
         var length:Number = Math.abs(motion.x - nexGoal);
         while(length < 130 || length > 140)
         {
            nexGoal = GeomUtils.randomInRange(1190,725);
            length = Math.abs(motion.x - nexGoal);
         }
         var tween:Tween = new Tween();
         _crab.add(tween);
         tween.to(motion,2,{
            "x":nexGoal,
            "ease":None.easeNone,
            "onComplete":Command.create(movedCrab)
         },"crabwalk");
      }
      
      private function movedCrab() : void
      {
         Timeline(_crab.get(Timeline)).gotoAndStop("walk");
         _crabTimer = SceneUtil.addTimedEvent(this,new TimedEvent(GeomUtils.randomInRange(0.4,2),1,Command.create(moveCrab),true),"crabwait");
      }
      
      private function clickCrab(... params) : void
      {
         var interaction:Interaction = null;
         if(_crabTimer != null)
         {
            _crabTimer.stop();
         }
         var timeline:Timeline = _crab.get(Timeline);
         timeline.gotoAndPlay("duck");
         var tween:Tween = _crab.get(Tween);
         tween.pauseAllTweens();
         timeline.handleLabel("retract",clickUnPause);
         _crabClicks++;
         if(_crabClicks >= 10)
         {
            _crabClicks = 0;
            explodeCrab();
            shellApi.triggerEvent("crabExplode");
         }
         else
         {
            interaction = _crab.get(Interaction);
            interaction.click.addOnce(clickCrab);
            shellApi.triggerEvent("clickCrab");
         }
      }
      
      private function clickUnPause() : void
      {
         var tween:Tween = _crab.get(Tween);
         tween.pauseAllTweens(false);
      }
      
      private function explodeCrab() : void
      {
         var i:int = 0;
         var pc:Entity = null;
         var motion:Motion = null;
         var threshold:Threshold = null;
         if(_crabTimer != null)
         {
            _crabTimer.stop();
         }
         _crab.add(new Tween());
         var timeline:Timeline = _crab.get(Timeline);
         var interaction:Interaction = _crab.get(Interaction);
         timeline.gotoAndStop("explode");
         timeline.removeLabelHandler(clickUnPause);
         interaction.click.remove(clickCrab);
         var grav:Number = MotionUtils.GRAVITY;
         var ground:Number = 950;
         for(i = 1; i <= 10; )
         {
            pc = getEntityById("p" + i);
            pc.add(new Sleep(false,false));
            motion = Motion(pc.get(Motion));
            pc.add(new OriginPoint(motion.x,motion.y,motion.rotation));
            motion.acceleration.y = grav;
            motion.velocity.x = motion.x / i + Math.random() * 2000 - 1000;
            motion.velocity.y = -((motion.y - ground) / i + Math.random() * 1000 + 200);
            motion.rotationVelocity = Math.random() * 300 - 150;
            motion.friction = new Point(0,0);
            motion.rotationFriction = 0;
            threshold = new Threshold("y",">");
            threshold.threshold = 90;
            threshold.entered.add(Command.create(stopCrabPiece,pc));
            pc.add(threshold);
            i++;
         }
      }
      
      private function stopCrabPiece(pc:Entity) : void
      {
         MotionUtils.zeroMotion(pc);
         var motion:Motion = pc.get(Motion);
         motion.rotationAcceleration = 0;
         motion.rotationVelocity = 0;
         ++_piecesLanded;
         if(_piecesLanded >= 10)
         {
            _piecesLanded = 0;
            SceneUtil.addTimedEvent(this,new TimedEvent(2.5,1,Command.create(reformCrab),true));
         }
      }
      
      private function reformCrab() : void
      {
         var i:int = 0;
         var pc:Entity = null;
         var motion:Motion = null;
         var origin:OriginPoint = null;
         var tween:Tween = _crab.get(Tween);
         for(i = 1; i <= 10; )
         {
            pc = getEntityById("p" + i);
            motion = pc.get(Motion);
            origin = pc.get(OriginPoint);
            tween.to(motion,0.6,{
               "x":origin.x,
               "y":origin.y,
               "rotation":origin.rotation,
               "onComplete":Command.create(pieceFinished,pc)
            });
            i++;
         }
      }
      
      private function pieceFinished(piece:Entity) : void
      {
         EntityUtils.getDisplay(piece).visible = false;
         ++_piecesFinished;
         if(_piecesFinished >= 10)
         {
            _piecesFinished = 0;
            Timeline(_crab.get(Timeline)).gotoAndStop("walk");
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,resetCrab,true));
         }
         removeEntity(piece);
      }
   }
}

