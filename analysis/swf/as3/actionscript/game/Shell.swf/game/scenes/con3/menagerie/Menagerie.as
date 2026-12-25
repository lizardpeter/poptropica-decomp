package game.scenes.con3.menagerie
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.hit.EntityIdList;
   import game.components.hit.Item;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Stand;
   import game.data.scene.characterDialog.DialogData;
   import game.scenes.con3.Con3Scene;
   import game.scenes.con3.shared.ElectricPulseGroup;
   import game.scenes.con3.shared.GauntletResponder;
   import game.scenes.con3.shared.laserPulse.LaserPulse;
   import game.scenes.con3.shared.rayReflect.ReflectToRayCollision;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Menagerie extends Con3Scene
   {
      
      public function Menagerie()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con3/menagerie/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function setUpScene() : void
      {
         super.setUpScene();
         this.addSystem(new BitmapSequenceSystem());
         this.shellApi.eventTriggered.add(this.eventTriggered);
         setupPlayerDialog();
         setupSodaMachine();
         setupShieldBlocker();
         setupElfArcher();
         setupLaserTweaks();
         setupShieldItem();
      }
      
      private function setupLaserTweaks() : void
      {
         var entity:Entity = this.getEntityById("lasersource_2_2");
         var pulse:LaserPulse = entity.get(LaserPulse);
         if(pulse)
         {
            pulse.timeOff += 2;
         }
      }
      
      private function setupPlayerDialog() : void
      {
         var data2:DialogData = null;
         var dialog:Dialog = this.player.get(Dialog);
         var data1:DialogData = dialog.allDialog["machine"];
         data2 = dialog.allDialog["nice_gloves"];
         data2.dialog = data1.dialog;
         data2 = dialog.allDialog["no_power"];
         data2.dialog = data1.dialog;
      }
      
      private function setupElfArcher() : void
      {
         if(!this.shellApi.checkEvent("elf_archer_rescued") && !this.shellApi.checkEvent("elf_archer_spotted"))
         {
            SceneUtil.lockInput(this);
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,viewActor));
            shellApi.completeEvent("elf_archer_spotted");
         }
      }
      
      private function viewActor() : void
      {
         var elfArcher:Entity = getEntityById("elf_archer");
         SceneUtil.setCameraTarget(this,elfArcher);
         var dialog:Dialog = elfArcher.get(Dialog);
         dialog.sayById("help");
         dialog.faceSpeaker = false;
         dialog.complete.addOnce(unlock);
      }
      
      private function unlock(... args) : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
      }
      
      private function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "gotItem_" + "old_shield")
         {
            this.setupShieldBlocker();
         }
      }
      
      private function setupShieldBlocker() : void
      {
         var shield:Entity = null;
         var entity:Entity = null;
         var spatial:Spatial = null;
         var reflect:ReflectToRayCollision = null;
         var graphics:Graphics = null;
         if(!this.shellApi.checkHasItem("old_shield"))
         {
            shield = this.getEntityById("old_shield");
            if(shield)
            {
               DisplayUtils.moveToBack(Display(shield.get(Display)).displayObject);
            }
            entity = EntityUtils.createSpatialEntity(this,this._hitContainer.addChild(new Sprite()));
            entity.add(new EntityIdList());
            entity.add(new Id("old_shield_reflect"));
            spatial = entity.get(Spatial);
            spatial.x = 2684;
            spatial.y = 867;
            spatial.rotation = 45;
            reflect = new ReflectToRayCollision();
            graphics = reflect.shape.graphics;
            graphics.clear();
            graphics.beginFill(255);
            graphics.drawRect(-50,-5,100,10);
            graphics.endFill();
            entity.add(reflect);
         }
         else
         {
            this.removeEntity(this.getEntityById("old_shield_reflect"));
         }
      }
      
      private function setupShieldItem() : void
      {
         var laser:Entity = null;
         var shield:Entity = this.getEntityById("old_shield");
         if(shield)
         {
            laser = this.getEntityById("lasersource_3_1");
            Timeline(laser.get(Timeline)).labelReached.add(onLabelReached);
         }
      }
      
      private function onLabelReached(label:String) : void
      {
         var laser:Entity = null;
         var shield:Entity = this.getEntityById("old_shield");
         if(shield)
         {
            if(label == "onEnd")
            {
               shield.remove(Item);
            }
            else if(label == "offEnd")
            {
               shield.add(new Item());
            }
         }
         else
         {
            laser = this.getEntityById("lasersource_3_1");
            Timeline(laser.get(Timeline)).labelReached.remove(onLabelReached);
         }
      }
      
      private function setupSodaMachine() : void
      {
         var pulseGroup:ElectricPulseGroup = null;
         var gauntletResponder:GauntletResponder = null;
         var machine:Entity = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["soda_machine"]);
         machine.add(new Id("soda_machine"));
         Timeline(machine.get(Timeline)).gotoAndStop(0);
         this.addEntity(machine);
         var glow:Entity = EntityUtils.createMovingEntity(this,this._hitContainer["soda1"]);
         TimelineUtils.convertClip(this._hitContainer["soda1"],this,glow,null,false);
         glow.add(new Id("soda1"));
         if(!this.shellApi.checkEvent("got_soda_3"))
         {
            pulseGroup = this.addChildGroup(new ElectricPulseGroup()) as ElectricPulseGroup;
            pulseGroup.createPanels(this._hitContainer["panel1"],this,this._hitContainer,onPulse,"soda");
            gauntletResponder = glow.get(GauntletResponder);
            gauntletResponder.offset.setTo(-30,0);
         }
         else
         {
            Timeline(machine.get(Timeline)).gotoAndStop("dispenseEnd");
            Timeline(glow.get(Timeline)).gotoAndPlay("on");
         }
      }
      
      private function onPulse(responder:Entity) : void
      {
         var machine:Entity = null;
         if(!this.shellApi.checkEvent("got_soda_3"))
         {
            AudioUtils.play(this,"effects/soda_machine_dispense_01.mp3",1,false,["effects"]);
            machine = this.getEntityById("soda_machine");
            Timeline(machine.get(Timeline)).gotoAndPlay("dispense");
            Timeline(machine.get(Timeline)).handleLabel("dispenseEnd",onSodaDispensed);
            Timeline(responder.get(Timeline)).gotoAndPlay("on");
         }
      }
      
      private function onSodaDispensed() : void
      {
         this.shellApi.completeEvent("got_soda_3");
         this.shellApi.completeEvent("has_soda_3");
         if(shellApi.checkHasItem("soda"))
         {
            shellApi.showItem("soda",null);
         }
         else
         {
            shellApi.getItem("soda",null,true);
         }
      }
      
      override protected function freeActor() : void
      {
         var elfArcher:Entity = this.getEntityById("elf_archer");
         CharUtils.setAnim(elfArcher,Stand,false,30,0,true);
         var dialog:Dialog = elfArcher.get(Dialog);
         dialog.faceSpeaker = true;
         dialog.allowOverwrite = true;
         dialog.sayById("punishment");
         dialog.complete.add(dialogComplete);
      }
      
      private function dialogComplete(data:DialogData) : void
      {
         var elfArcher:Entity = null;
         if(data.id == "hq")
         {
            elfArcher = this.getEntityById("elf_archer");
            SceneUtil.setCameraTarget(this,elfArcher);
            CharUtils.followPath(elfArcher,new <Point>[new Point(632,462),new Point(262,916)],onPathComplete);
            DisplayUtils.moveToTop(Display(elfArcher.get(Display)).displayObject);
         }
      }
      
      private function onPathComplete(entity:Entity) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,elfArcherRescued));
      }
      
      private function elfArcherRescued() : void
      {
         this.shellApi.completeEvent("elf_archer_rescued");
         this.removeEntity(this.getEntityById("elf_archer"));
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,this.player);
      }
   }
}

