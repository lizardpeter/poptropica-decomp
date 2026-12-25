package game.scenes.mocktropica.cheeseInterior
{
   import ash.core.Entity;
   import com.greensock.TweenLite;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.data.AudioWrapper;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.VariableTimeline;
   import game.components.hit.Mover;
   import game.components.hit.Zone;
   import game.components.motion.Proximity;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Attack;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Throw;
   import game.data.scene.characterDialog.DialogData;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.basement.Basement;
   import game.scenes.mocktropica.cheeseInterior.components.CheeseMachine;
   import game.scenes.mocktropica.cheeseInterior.components.ScreenShake;
   import game.scenes.mocktropica.cheeseInterior.components.ValueMatch;
   import game.scenes.mocktropica.cheeseInterior.components.Wheel;
   import game.scenes.mocktropica.cheeseInterior.components.WheelTarget;
   import game.scenes.mocktropica.cheeseInterior.systems.CheeseMachineSystem;
   import game.scenes.mocktropica.cheeseInterior.systems.ScreenShakeSystem;
   import game.scenes.mocktropica.cheeseInterior.systems.ValueMatchSystem;
   import game.scenes.mocktropica.cheeseInterior.systems.VariableTimelineSystem;
   import game.scenes.mocktropica.cheeseInterior.systems.WheelTargetSystem;
   import game.scenes.mocktropica.cheeseInterior.systems.WheelUpdateSystem;
   import game.scenes.mocktropica.shared.AchievementGroup;
   import game.scenes.mocktropica.shared.MocktropicaScene;
   import game.scenes.time.greece2.components.SmokeWisp;
   import game.scenes.time.greece2.components.smokePoint;
   import game.scenes.time.greece2.systems.SmokeWispSystem;
   import game.scenes.virusHunter.condoInterior.classes.DropletEmitter;
   import game.scenes.virusHunter.joesCondo.util.ClipUtils;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.ActionCommand;
   import game.systems.actionChain.actions.AnimationAction;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.GetItemAction;
   import game.systems.actionChain.actions.MoveAction;
   import game.systems.actionChain.actions.PanAction;
   import game.systems.actionChain.actions.RemoveItemAction;
   import game.systems.actionChain.actions.SetSkinAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.systems.actionChain.actions.WaitSignalAction;
   import game.systems.motion.ProximitySystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class CheeseInterior extends MocktropicaScene
   {
      
      private const WHEEL_OFF_ANGLE:Number = 0;
      
      private const WHEEL_ON_ANGLE:Number = 1.7453292519943295;
      
      private const MACHINE_DIAL_MIN:Number = 1290;
      
      private const MACHINE_DIAL_MAX:Number = 1334;
      
      private const MIN_MACHINE_SPEED:Number = 1;
      
      private const MEDIUM_MACHINE_SPEED:Number = 3;
      
      private const MAX_MACHINE_SPEED:Number = 6;
      
      private var conveyer:Entity;
      
      private var wheel:Entity;
      
      private var indicator:Entity;
      
      private var cheeseMachine:Entity;
      
      private var designer:Entity;
      
      private var destroyedMachineClip:MovieClip;
      
      private var brokeMachine:Boolean = false;
      
      private var mockEvents:MocktropicaEvents;
      
      private var fadeClip:Sprite;
      
      private var curActionChain:ActionChain;
      
      private var designerStart:Point;
      
      private var curTween:TweenLite;
      
      private var achievements:AchievementGroup;
      
      public function CheeseInterior()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/cheeseInterior/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var spatial:Spatial = null;
         var dialog:Dialog = null;
         this.addSystem(new VariableTimelineSystem(),4);
         this.addSystem(new ValueMatchSystem(),2);
         this.addSystem(new WheelUpdateSystem(),2);
         this.addSystem(new WheelTargetSystem(),1);
         this.addSystem(new CheeseMachineSystem(),2);
         this.mockEvents = super.events as MocktropicaEvents;
         if(this.shellApi.checkEvent("rescued_designer"))
         {
            this.removeMachineClips();
            this.initSmoke();
            this.initDrops();
            this.removeEntity(this.getEntityById("designer"));
            this._hitContainer.removeChild(this.hitContainer["topConveyorDummy"]);
            this.getEntityById("topConveyer").remove(Mover);
            this.getEntityById("bottomConveyer").remove(Mover);
            brokeMachine = true;
         }
         else
         {
            this.designer = this.getEntityById("designer");
            spatial = this.designer.get(Spatial);
            this.designerStart = new Point(spatial.x,spatial.y);
            this.hideDestroyedMachine();
            this.initWheel();
            this.initIndicator();
            this.initMachine();
            if(!this.shellApi.checkItemEvent("curds"))
            {
               dialog = this.player.get(Dialog);
               dialog.start.add(this.testEnableCurdZone);
            }
         }
         this.achievements = new AchievementGroup(this);
         this.addChildGroup(this.achievements);
         this.achievements.completeAchievement("achievement_cheese_ball");
         this.shellApi.eventTriggered.add(this.onEventTriggered);
         super.loaded();
      }
      
      private function onEventTriggered(event:String, save:Boolean, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event != "freecurds")
         {
            if(event == "axe_used")
            {
               this.useClimbingAxe();
            }
            else if(event == "enableCurds" && !this.shellApi.checkItemEvent("curds"))
            {
               SceneUtil.lockInput(this,false);
               this.enableCheeseCurdZone();
            }
         }
      }
      
      private function initWheel() : void
      {
         var e:Entity = this.wheel = new Entity();
         var mc:MovieClip = this._hitContainer["wheel"];
         mc.gotoAndStop(1);
         var si:SceneInteraction = new SceneInteraction();
         si.reached.add(this.reachedWheel);
         e.add(new Id("wheel"));
         e.add(new Display(mc),Display);
         e.add(new Spatial(mc.x,mc.y),Spatial);
         e.add(new Wheel(),Wheel);
         e.add(si,SceneInteraction);
         InteractionCreator.addToEntity(e,["up","down","click"]);
         this.addEntity(e);
         ToolTipCreator.addToEntity(e);
      }
      
      private function initIndicator() : void
      {
         var e:Entity = this.indicator = new Entity();
         var mc:MovieClip = this._hitContainer["indicator"];
         var spatial:Spatial = new Spatial(mc.x,mc.y);
         var wheelObj:Wheel = this.wheel.get(Wheel) as Wheel;
         var valueMatch:ValueMatch = new ValueMatch(wheelObj,"angle",0,1.7453292519943295);
         valueMatch.addMatchVariable(spatial,"x",1290,1334);
         e.add(valueMatch,ValueMatch);
         e.add(new Display(mc),Display);
         e.add(spatial,Spatial);
         this.addEntity(e);
      }
      
      private function initMachine() : void
      {
         var mover:Mover = null;
         var e:Entity = this.cheeseMachine = new Entity();
         var mc:MovieClip = this._hitContainer["assemblyLine"];
         e.add(new Display(mc),Display);
         e.add(new Spatial(mc.x,mc.y),Spatial);
         var tl:VariableTimeline = new VariableTimeline();
         tl.loop = true;
         e.add(tl,VariableTimeline);
         tl.playing = true;
         var machine:CheeseMachine = new CheeseMachine(this.wheel,this.indicator);
         e.add(machine,CheeseMachine);
         var valueMatch:ValueMatch = new ValueMatch(machine,"machineSpeed",1,6);
         valueMatch.addMatchVariable(tl,"rate",1,6);
         var conveyer:Entity = this.getEntityById("topConveyer");
         if(conveyer)
         {
            mover = conveyer.get(Mover) as Mover;
            if(mover)
            {
               valueMatch.addMatchVariable(mover.velocity,"x",62,390);
            }
         }
         conveyer = this.getEntityById("bottomConveyer");
         if(conveyer)
         {
            mover = conveyer.get(Mover) as Mover;
            if(mover)
            {
               valueMatch.addMatchVariable(mover.velocity,"x",-60,-390);
            }
         }
         e.add(valueMatch,ValueMatch);
         this.addEntity(e);
         e = new Entity();
         mc = this._hitContainer["topConveyorDummy"];
         mc.visible = false;
         e.add(new Spatial(mc.x,mc.y),Spatial);
         var proximity:Proximity = new Proximity(300,this.player.get(Spatial));
         proximity.entered.add(onPlayerNearTopConveyor);
         proximity.exited.add(onPlayerNotNearTopConveyor);
         e.add(proximity);
         addEntity(e);
         this.addSystem(new ProximitySystem());
      }
      
      private function hideDestroyedMachine() : void
      {
         this.destroyedMachineClip = this._hitContainer["destroyed"];
         this._hitContainer.removeChild(this.destroyedMachineClip);
      }
      
      private function removeMachineClips() : void
      {
         this._hitContainer.removeChild(this._hitContainer["indicator"]);
         this._hitContainer.removeChild(this._hitContainer["wheel"]);
         this._hitContainer.removeChild(this._hitContainer["assemblyLine"]);
         this._hitContainer.removeChild(this._hitContainer["speedMachine"]);
      }
      
      private function doSceneFade(entity:Entity, machine:CheeseMachine) : void
      {
         this.fadeClip = ClipUtils.makeFadeClip(super.overlayContainer,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight);
         this.fadeClip.alpha = 0;
         this.curTween = TweenLite.to(this.fadeClip,2.5,{
            "alpha":1,
            "onComplete":destroyMachine
         });
      }
      
      private function destroyMachine() : void
      {
         this.player.remove(ScreenShake);
         this.wheel.remove(Wheel);
         this.indicator.remove(ValueMatch);
         this.cheeseMachine.remove(VariableTimeline);
         var machineClip:MovieClip = (this.cheeseMachine.get(Display) as Display).displayObject as MovieClip;
         var index:int = this._hitContainer.getChildIndex(machineClip);
         this._hitContainer.removeChild(machineClip);
         this._hitContainer.addChildAt(this.destroyedMachineClip,index);
         this.removeEntity(this.cheeseMachine,true);
         this.removeEntity(this.indicator,true);
         this._hitContainer.removeChild(this._hitContainer["speedMachine"]);
         this.getEntityById("topConveyer").remove(Mover);
         this.getEntityById("bottomConveyer").remove(Mover);
         this.initSmoke();
         this.initDrops();
         var wrap:AudioWrapper = AudioUtils.play(this,"effects/cheesey_doom.mp3");
         wrap.complete.addOnce(this.doFadeIn);
      }
      
      private function machineDestroyed() : void
      {
         this.overlayContainer.removeChild(this.fadeClip);
         this.fadeClip = null;
         var actChain:ActionChain = new ActionChain(this);
         actChain.lockInput = true;
         actChain.addAction(new TalkAction(this.designer,"machineBroke1"));
         actChain.addAction(new TalkAction(this.player,"machineBroke2"));
         actChain.addAction(new TalkAction(this.designer,"machineBroke3"));
         actChain.addAction(new RemoveItemAction("designer_id","designer"));
         actChain.execute(this.destroyedSequenceDone);
      }
      
      private function destroyedSequenceDone(chain:ActionChain) : void
      {
         this.achievements.completeAchievement("achievement_curd_burglar",onAchievementComplete);
         this.shellApi.completeEvent("rescued_designer");
      }
      
      private function loadBasement() : void
      {
         this.shellApi.loadScene(Basement);
      }
      
      private function onAchievementComplete() : void
      {
         shellApi.takePhotoByEvent("rescued_designer",loadBasement);
      }
      
      private function testEnableCurdZone(data:DialogData) : void
      {
         var dialog:Dialog = null;
         if(data.id == "nullquestion2" && !this.shellApi.checkItemEvent("curds"))
         {
            SceneUtil.lockInput(this,true);
            dialog = this.player.get(Dialog) as Dialog;
            dialog.start.remove(this.testEnableCurdZone);
         }
      }
      
      private function reachedWheel(char:Entity, wheel:Entity) : void
      {
         if(this.brokeMachine == true)
         {
            return;
         }
         var wheelTarget:WheelTarget = this.wheel.get(WheelTarget);
         if(!wheelTarget)
         {
            wheelTarget = new WheelTarget();
            this.wheel.add(wheelTarget,WheelTarget);
         }
         var wheelInfo:Wheel = this.wheel.get(Wheel);
         var actChain:ActionChain = new ActionChain(this);
         actChain.autoUnlock = true;
         actChain.lockInput = true;
         var act:ActionCommand = new AnimationAction(player,Throw);
         act.noWait = true;
         actChain.addAction(act);
         actChain.addAction(new CallFunctionAction(Command.create(wheelTarget.setTargetAngle,1.7453292519943295)));
         actChain.addAction(new CallFunctionAction(Command.create((this.cheeseMachine.get(CheeseMachine) as CheeseMachine).setTargetSpeed,3)));
         actChain.addAction(new WaitSignalAction(wheelTarget.onTargetDone));
         actChain.execute(this.playerTurnedWheel);
      }
      
      private function playerTurnedWheel(actChain:ActionChain) : void
      {
         if(this.brokeMachine != true)
         {
            this.designerTurnOffWheel();
         }
      }
      
      private function onWheelTurnedOn(wheel:Entity) : void
      {
         var actChain:ActionChain = new ActionChain(this);
         actChain.autoUnlock = true;
         actChain.lockInput = true;
         actChain.addAction(new MoveAction(this.designer,this.wheel,null,(wheel.get(Spatial) as Spatial).x));
         this.curActionChain = actChain;
         actChain.execute(this.designerTurnOffWheel);
      }
      
      private function designerTurnOffWheel() : void
      {
         if(this.brokeMachine == true)
         {
            return;
         }
         var actChain:ActionChain = new ActionChain(this);
         actChain.addAction(new MoveAction(this.designer,this.wheel));
         actChain.addAction(new TalkAction(this.designer,"dont_touch"));
         actChain.addAction(new AnimationAction(this.designer,Throw));
         var wheelTarget:WheelTarget = this.wheel.get(WheelTarget) as WheelTarget;
         actChain.addAction(new CallFunctionAction(Command.create(wheelTarget.setTargetAngle,0)));
         actChain.addAction(new CallFunctionAction(Command.create((this.cheeseMachine.get(CheeseMachine) as CheeseMachine).setTargetSpeed,1)));
         actChain.addAction(new WaitSignalAction(wheelTarget.onTargetDone));
         var act:MoveAction = new MoveAction(this.designer,this.designerStart);
         act.noWait = true;
         actChain.addAction(act);
         actChain.execute(this.onWheelTurnedOff);
      }
      
      private function onWheelTurnedOff(actChain:ActionChain) : void
      {
      }
      
      private function useClimbingAxe() : void
      {
         if(this.brokeMachine == true)
         {
            (player.get(Dialog) as Dialog).sayById("no_use_axe");
            return;
         }
         var wheelSpatial:Spatial = this.wheel.get(Spatial) as Spatial;
         var pSpatial:Spatial = this.player.get(Spatial) as Spatial;
         var dx:Number = wheelSpatial.x - pSpatial.x;
         var dy:Number = pSpatial.y - wheelSpatial.y;
         if(Math.abs(dx) > 400 || dy > 150)
         {
            (player.get(Dialog) as Dialog).sayById("no_use_axe");
            return;
         }
         var actionChain:ActionChain = new ActionChain(this);
         actionChain.lockInput = true;
         actionChain.autoUnlock = false;
         actionChain.addAction(new SetSkinAction(this.player,"item","mk_axec",false,true));
         actionChain.addAction(new MoveAction(this.player,wheelSpatial,new Point(100,80),wheelSpatial.x));
         actionChain.addAction(new MoveAction(this.designer,new Point(1530,461),null,wheelSpatial.x));
         actionChain.addAction(new AnimationAction(this.player,Attack));
         actionChain.execute(this.useAxeDone);
         var tl:Timeline = this.player.get(Timeline) as Timeline;
         tl.handleLabel("trigger",this.breakWheel,true);
      }
      
      private function breakWheel() : void
      {
         AudioUtils.play(this,"effects/metal_impact_07.mp3");
         var wheelClip:MovieClip = (this.wheel.get(Display) as Display).displayObject as MovieClip;
         wheelClip.gotoAndStop(2);
      }
      
      private function useAxeDone(chain:ActionChain) : void
      {
         SkinUtils.getSkinPart(this.player,"item").revertValue();
         this.brokeMachine = true;
         CharUtils.setAnim(this.designer,Grief,false);
         var machine:CheeseMachine = this.cheeseMachine.get(CheeseMachine) as CheeseMachine;
         machine.setTargetSpeed(6);
         machine.breakMachine(5);
         machine.onMachineBroken.addOnce(this.doSceneFade);
         var target:WheelTarget = this.wheel.get(WheelTarget);
         if(target == null)
         {
            target = new WheelTarget();
            this.wheel.add(target,WheelTarget);
         }
         target.setTargetAngle(1.7453292519943295);
         this.addSystem(new ScreenShakeSystem(),2);
         var shake:ScreenShake = new ScreenShake(10);
         this.player.add(shake,ScreenShake);
      }
      
      private function enableCheeseCurdZone() : void
      {
         var e:Entity = this.getEntityById("cheeseCurdZone");
         var zone:Zone = e.get(Zone);
         zone.entered.add(this.enteredCheeseCurdZone);
      }
      
      private function enteredCheeseCurdZone(zone:String, char:String) : void
      {
         if(char != "player")
         {
            return;
         }
         var chain:ActionChain = new ActionChain(this);
         chain.lockInput = true;
         chain.addAction(new PanAction(designer));
         chain.addAction(new TalkAction(designer,"freecurds"));
         chain.addAction(new GetItemAction("curds"));
         chain.execute(gotCurds);
      }
      
      private function gotCurds(chain:ActionChain) : void
      {
         this.removeEntity(this.getEntityById("cheeseCurdZone"));
         SceneUtil.setCameraTarget(this,this.player);
         this.achievements.completeAchievement("achievement_mic_squeak");
      }
      
      private function onPlayerNearTopConveyor(e:Entity) : void
      {
         trace("[CheeseInterior] onPlayerNearTopConveyor");
         var a:AudioWrapper = AudioUtils.play(this,"effects/conveyor_belt_01_L.mp3",1,true);
      }
      
      private function onPlayerNotNearTopConveyor(e:Entity) : void
      {
         trace("[CheeseInterior] onPlayerNotNearTopConveyor");
      }
      
      private function doFadeIn() : void
      {
         this.curTween = TweenLite.to(this.fadeClip,2.5,{
            "alpha":0,
            "onComplete":machineDestroyed
         });
      }
      
      private function initDrops() : void
      {
         var emitter:DropletEmitter = null;
         var dropper:Entity = null;
         var i:int = 1;
         var clip:MovieClip = this._hitContainer["dropper" + i];
         while(clip)
         {
            if(i != 1)
            {
               emitter = new DropletEmitter(clip.x,clip.y,16711264,3,138);
            }
            else
            {
               emitter = new DropletEmitter(clip.x,clip.y,16711264,3,214);
            }
            dropper = EmitterCreator.create(this,super._hitContainer,emitter);
            emitter.init();
            this._hitContainer.removeChild(clip);
            i++;
            clip = this._hitContainer["dropper" + i];
         }
      }
      
      private function initSmoke() : void
      {
         var e:Entity = null;
         var w:SmokeWisp = null;
         var sys:SmokeWispSystem = new SmokeWispSystem();
         this.addSystem(sys,2);
         var i:int = 1;
         var mc:MovieClip = this._hitContainer["smoke" + i];
         while(mc)
         {
            w = new SmokeWisp();
            w.shiftRange = 20;
            w.drawPoints = new Vector.<smokePoint>();
            w.lineMc = mc;
            e = EntityUtils.createSpatialEntity(this,w.lineMc);
            e.add(w,SmokeWisp);
            i++;
            mc = this._hitContainer["smoke" + i];
         }
      }
      
      override public function destroy() : void
      {
         if(this.curTween != null)
         {
            this.curTween.kill();
            this.curTween = null;
         }
         super.destroy();
      }
   }
}

