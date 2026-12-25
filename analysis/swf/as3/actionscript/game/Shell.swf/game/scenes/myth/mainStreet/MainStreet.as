package game.scenes.myth.mainStreet
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import fl.transitions.easing.None;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.hit.Door;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Attack;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.display.BitmapWrapper;
   import game.data.scene.characterDialog.DialogData;
   import game.data.specialAbility.SpecialAbilityData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.myth.MythEvents;
   import game.scenes.myth.shared.abilities.Electrify;
   import game.scenes.myth.shared.abilities.Grow;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class MainStreet extends PlatformerGameScene
   {
      
      private var _count:int = 0;
      
      private var _pieces:int = 11;
      
      private var grassHopper:Entity;
      
      private var _events:MythEvents;
      
      public function MainStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/mainStreet/";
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
         if(PlatformUtils.isMobileOS)
         {
            super.removeEntity(getEntityById("doorMidasGym"));
         }
         _events = super.events as MythEvents;
         if(PerformanceUtils.qualityLevel >= 40)
         {
            setupClouds();
         }
         setupGoat();
         setupGrasshopper();
         setupLockedGate();
         super.addSystem(new ThresholdSystem(),2);
         super.shellApi.eventTriggered.add(eventTriggers);
         if(super.shellApi.checkEvent("teleport"))
         {
            if(PerformanceUtils.qualityLevel >= 50)
            {
               transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            }
            if(transportGroup)
            {
               transportGroup.transportIn(player);
            }
            else
            {
               this.shellApi.removeEvent("teleport");
               this.shellApi.triggerEvent("teleport_finished");
            }
            if(super.shellApi.checkEvent("teleport_herc"))
            {
               if(transportGroup)
               {
                  transportGroup.transportIn(super.getEntityById("herc"),false);
               }
               super.shellApi.removeEvent("teleport_herc");
            }
         }
         removeIslandParts();
      }
      
      private function removeIslandParts() : void
      {
         var specialAbilityData:SpecialAbilityData = null;
         var lookAspectData:LookAspectData = null;
         var lookData:LookData = null;
         var specialAbility:SpecialAbilityControl = player.get(SpecialAbilityControl);
         if(specialAbility)
         {
            for each(specialAbilityData in specialAbility.specials)
            {
               if(specialAbilityData.id == "Grow" && !shellApi.checkEvent("gotItem_" + "hadesCrown"))
               {
                  lookAspectData = SkinUtils.getLookAspect(player,"hair");
                  lookData = new LookData();
                  lookData.applyAspect(lookAspectData);
                  specialAbility.removeSpecialByClass(Grow);
                  SkinUtils.setSkinPart(player,"hair","hades2");
               }
               else if(specialAbilityData.id == "Electrify" && !shellApi.checkEvent("gotItem_" + "poseidonTrident"))
               {
                  lookAspectData = SkinUtils.getLookAspect(player,"item");
                  lookData = new LookData();
                  lookData.applyAspect(lookAspectData);
                  specialAbility.removeSpecialByClass(Electrify);
                  SkinUtils.removeLook(player,lookData);
               }
            }
            super.shellApi.saveLook();
         }
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var dialog:Dialog = null;
         if(event == "zeus_gate_open" && !super.shellApi.checkEvent("hercules_lost"))
         {
            breakLock();
         }
         if(event == "teleport_finished")
         {
            if(super.shellApi.checkEvent("hercules_chilling"))
            {
               if(!shellApi.checkEvent("zeus_gate_open"))
               {
                  SceneUtil.lockInput(this);
                  dialog = player.get(Dialog);
                  dialog.say("unlock_gate");
               }
            }
            super.shellApi.removeEvent("teleport_finished");
         }
      }
      
      private function setupClouds() : void
      {
         var sprite:Sprite = null;
         var bitmapData:BitmapData = null;
         var bitmap:Bitmap = null;
         var number:int = 0;
         var poof:Entity = null;
         var startX:Number = NaN;
         var startY:Number = NaN;
         var motion:Motion = null;
         var points:Vector.<Point> = new Vector.<Point>();
         points.push(new Point(2900,1025),new Point(2965,985),new Point(3040,975),new Point(3110,1000),new Point(3104,1030),new Point(3015,1060));
         points.push(new Point(2700,844),new Point(2775,806),new Point(2846,795),new Point(2930,835),new Point(2900,850),new Point(2820,860));
         points.push(new Point(3100,865),new Point(3160,830),new Point(3230,815),new Point(3315,840),new Point(3300,870),new Point(3200,880));
         points.push(new Point(3365,860),new Point(3425,820),new Point(3500,800),new Point(3580,840),new Point(3560,860),new Point(3475,870));
         var cloud:Entity = getEntityById("clouds");
         var display:Display = cloud.get(Display);
         var clip:MovieClip = display.displayObject["poof"] as MovieClip;
         var wrapper:BitmapWrapper = this.convertToBitmapSprite(clip["content"]);
         var displayObjectBounds:Rectangle = clip.getBounds(clip);
         var offsetMatrix:Matrix = new Matrix(1,0,0,1,displayObjectBounds.left,displayObjectBounds.top);
         var clouds:int = 24;
         for(number = 0; number < clouds; )
         {
            sprite = new Sprite();
            bitmapData = new BitmapData(clip.width,clip.height,true,0);
            bitmapData.draw(wrapper.data,null);
            bitmap = new Bitmap(bitmapData,"auto",true);
            bitmap.transform.matrix = offsetMatrix;
            sprite.addChild(bitmap);
            sprite.mouseChildren = false;
            sprite.mouseEnabled = false;
            poof = EntityUtils.createMovingEntity(this,sprite,display.displayObject);
            startX = points[number].x - 0.5 * sprite.width;
            startY = points[number].y;
            EntityUtils.position(poof,startX,startY);
            Display(poof.get(Display)).alpha = 0.6;
            motion = poof.get(Motion);
            motion.rotationFriction = 0;
            motion.rotationVelocity = Math.random() * 60 - 30;
            number++;
         }
         wrapper.sprite.visible = false;
         wrapper.bitmap.visible = false;
      }
      
      private function setupGrasshopper() : void
      {
         var frog:MovieClip = super._hitContainer["frog"] as MovieClip;
         _hitContainer.setChildIndex(_hitContainer["frog"],_hitContainer.numChildren - 1);
         grassHopper = EntityUtils.createSpatialEntity(this,super._hitContainer["frog"]);
         grassHopper = TimelineUtils.convertClip(frog,this,grassHopper);
         Timeline(grassHopper.get(Timeline)).gotoAndStop("standRight");
         grassHopper.add(new Tween());
         SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() * 3,1,hop,true));
      }
      
      private function hop() : void
      {
         var tween:Tween = null;
         var spatial:Spatial = null;
         var dir:int = Math.random() * 2;
         var dist:int = 0;
         var up:Number = EntityUtils.getPosition(grassHopper).y;
         if(dir <= 0)
         {
            Timeline(grassHopper.get(Timeline)).gotoAndStop("hopLeft");
            dist = -100;
         }
         else
         {
            Timeline(grassHopper.get(Timeline)).gotoAndStop("hopRight");
            dist = 100;
         }
         tween = grassHopper.get(Tween);
         spatial = grassHopper.get(Spatial);
         tween.to(grassHopper.get(Spatial),0.5,{
            "x":EntityUtils.getPosition(grassHopper).x + dist,
            "ease":None.easeNone,
            "onComplete":Command.create(land,dist)
         },"hopper");
         tween.to(spatial,0.25,{
            "y":up - 30,
            "ease":None.easeNone,
            "onComplete":startDescend
         });
      }
      
      private function startDescend() : void
      {
         var tween:Tween = grassHopper.get(Tween);
         var spatial:Spatial = grassHopper.get(Spatial);
         var down:Number = EntityUtils.getPosition(grassHopper).y;
         tween.to(spatial,0.25,{
            "y":down + 30,
            "ease":None.easeNone
         });
      }
      
      private function land(dir:Number) : void
      {
         if(dir < 0)
         {
            Timeline(grassHopper.get(Timeline)).gotoAndStop("standLeft");
         }
         else
         {
            Timeline(grassHopper.get(Timeline)).gotoAndStop("standRight");
         }
         Timeline(grassHopper.get(Timeline)).gotoAndStop("stand");
         SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() * 3,1,hop,true));
      }
      
      private function setupGoat() : void
      {
         var goat:MovieClip = super._hitContainer["goat1"]["avatar"]["head"]["eyes"] as MovieClip;
         var goatEnt:Entity = TimelineUtils.convertClip(goat,this);
         var timeline:Timeline = goatEnt.get(Timeline);
         SceneUtil.addTimedEvent(this,new TimedEvent(4,0,Command.create(timeline.gotoAndPlay,"close"),true),"goatblink");
      }
      
      private function breakLock() : void
      {
         var entity:Entity = super.getEntityById("herc");
         CharUtils.setAnim(entity,Attack);
         var timeline:Timeline = entity.get(Timeline);
         timeline.labelReached.add(hercLabelHandler);
      }
      
      public function hercLabelHandler(label:String) : void
      {
         var entity:Entity = null;
         var timeline:Timeline = null;
         if(label == "trigger")
         {
            shatterLock();
            entity = super.getEntityById("herc");
            timeline = CharUtils.getTimeline(entity);
            timeline.labelReached.remove(hercLabelHandler);
         }
      }
      
      private function shatterLock() : void
      {
         var number:int = 0;
         var entity:Entity = null;
         var motion:Motion = null;
         var spatial:Spatial = null;
         var threshold:Threshold = null;
         var sprite:Sprite = null;
         var bitmapData:BitmapData = null;
         var bitmap:Bitmap = null;
         var clip:DisplayObject = _hitContainer["lockPiece"];
         var wrapper:BitmapWrapper = this.convertToBitmapSprite(clip);
         var displayObjectBounds:Rectangle = clip.getBounds(clip);
         var offsetMatrix:Matrix = new Matrix(1,0,0,1,displayObjectBounds.left,displayObjectBounds.top);
         clip = _hitContainer["lock"];
         if(PerformanceUtils.determineQualityLevel() < 40)
         {
            _pieces = 5;
         }
         for(number = 1; number < _pieces + 1; )
         {
            sprite = new Sprite();
            bitmapData = new BitmapData(displayObjectBounds.width,displayObjectBounds.height,true,0);
            bitmapData.draw(wrapper.data,null);
            bitmap = new Bitmap(bitmapData,"auto",true);
            bitmap.transform.matrix = offsetMatrix;
            sprite.addChild(bitmap);
            sprite.mouseChildren = false;
            sprite.mouseEnabled = false;
            entity = EntityUtils.createSpatialEntity(this,sprite,_hitContainer);
            spatial = entity.get(Spatial);
            spatial.x = clip.x + Math.random() * 20 - 10;
            spatial.y = clip.y - 90 + Math.random() * 20;
            spatial.scaleX = spatial.scaleY = (Math.random() * 50 + 75) / 100;
            spatial.rotation = Math.random() * 360;
            motion = new Motion();
            motion.velocity.x = -Math.random() * 40;
            motion.velocity.y = -Math.random() * 120 + 5;
            motion.acceleration = new Point();
            motion.acceleration.y = 500;
            entity.add(motion);
            threshold = new Threshold("y",">");
            threshold.threshold = 1110;
            threshold.entered.addOnce(removePiece);
            entity.add(threshold);
            number++;
         }
         shellApi.triggerEvent("herc_break_lock");
         _hitContainer.removeChild(clip);
      }
      
      private function removePiece() : void
      {
         var entity:Entity = null;
         var dialog:Dialog = null;
         _count++;
         if(_count == _pieces)
         {
            SceneUtil.lockInput(this,false);
            entity = getEntityById("herc");
            dialog = entity.get(Dialog);
            dialog.say("after_you");
         }
      }
      
      private function setupLockedGate() : void
      {
         var entity:Entity = null;
         if(shellApi.checkEvent("zeus_gate_open"))
         {
            _hitContainer.removeChild(_hitContainer["lock"]);
         }
         else
         {
            entity = getEntityById("doorMountOlympus1");
            SceneInteraction(entity.get(SceneInteraction)).reached.removeAll();
            SceneInteraction(entity.get(SceneInteraction)).reached.add(doorReached);
         }
      }
      
      private function doorReached(char:Entity, door:Entity) : void
      {
         SceneUtil.lockInput(this);
         if(shellApi.checkEvent("zeus_gate_open"))
         {
            Door(door.get(Door)).open = true;
         }
         else
         {
            Dialog(char.get(Dialog)).sayById("gate_locked");
            Dialog(char.get(Dialog)).complete.add(unlockInput);
         }
      }
      
      private function unlockInput(dialogData:DialogData = null) : void
      {
         SceneUtil.lockInput(this,false);
      }
   }
}

