package game.scenes.survival1.shared.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.Emitter;
   import game.components.motion.SpatialToMouse;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.display.BitmapWrapper;
   import game.data.ui.TransitionData;
   import game.scenes.survival1.Survival1Events;
   import game.scenes.survival1.shared.components.BitmapClean;
   import game.scenes.survival1.shared.particles.CampFire;
   import game.scenes.survival1.shared.particles.FlintSparks;
   import game.scenes.survival1.shared.systems.BitmapCleanSystem;
   import game.systems.motion.SpatialToMouseSystem;
   import game.ui.popup.HandBookPopup;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.Utils;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.twoD.renderers.BitmapRenderer;
   
   public class FirePopup extends Popup
   {
      
      private const FLINT_AND_STRIKER:String = "flintAndStriker";
      
      private const BLOW_FIRE:String = "blowFire";
      
      private const RESTART:String = "restart";
      
      private const CLOSE_POPUP:String = "closePopup";
      
      private var PARTICLE_RATE_INCREASE:int = 10;
      
      private var PARTICLE_RATE_START:int = 4;
      
      private var testing:Boolean = false;
      
      private const events:Survival1Events = new Survival1Events();
      
      private const fireIds:Array = ["backFire","frontFire"];
      
      private const buttonIds:Array = ["dryKindling","wetKindling","logs","nest","flintAndStriker","mittens"];
      
      private const fireParts:Array = ["dryKindling","wetKindling","logs","nest"];
      
      private var fireArea:DisplayObjectContainer;
      
      private var windX:int;
      
      private var hasMittens:Boolean = false;
      
      private var groundCleared:Boolean = false;
      
      private var fireBlown:Boolean = false;
      
      private var numStrikes:int = 0;
      
      private var checkedHands:Boolean = false;
      
      private var hand:Entity;
      
      private var snow:Entity;
      
      private var flintAndStriker:Entity;
      
      private var building:Boolean;
      
      public function FirePopup(container:DisplayObjectContainer = null, windX:int = 0, building:Boolean = true)
      {
         super(container);
         this.windX = windX;
         this.building = building;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.transitionIn = new TransitionData();
         this.transitionIn.duration = 0.3;
         this.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         this.transitionOut = this.transitionIn.duplicateSwitch();
         this.pauseParent = true;
         this.darkenBackground = true;
         this.autoOpen = true;
         this.groupPrefix = "scenes/survival1/shared/firePopup/";
         this.screenAsset = "firePopup.swf";
         this.load();
      }
      
      override public function loaded() : void
      {
         var clean:BitmapClean = null;
         super.loaded();
         this.addSystem(new SpatialToMouseSystem());
         this.addSystem(new BitmapCleanSystem());
         if(PerformanceUtils.qualityLevel <= 50)
         {
            PARTICLE_RATE_START / 2;
            PARTICLE_RATE_INCREASE / 2;
         }
         this.setupAspectRatio();
         this.setupFireArea();
         this.setupRandomizedBackground();
         this.setupGround();
         this.setupHandButton();
         this.setupCloseButton();
         if(this.building)
         {
            this.setupButtonPositions();
            this.setupFlintAndStriker();
            this.setupHandbookButton();
            this.setupFirePartButtons();
            this.setupBlowFireButton();
            this.setupFlintAndStrikerButton();
            this.setupRestartButton();
            this.fireArea.removeChild(this.fireArea.getChildByName("striker"));
         }
         else
         {
            this.removeAssetsForDigging();
            clean = this.snow.get(BitmapClean);
            clean.cleaned.add(onDoneDigging);
         }
      }
      
      private function setupButtonPositions() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         if(!this.testing)
         {
            if(!this.shellApi.checkHasItem("dryKindling"))
            {
               this.buttonIds.splice(this.buttonIds.indexOf("dryKindling"),1);
               this.screen.removeChild(this.screen.getChildByName("dryKindlingButton"));
            }
            if(!this.shellApi.checkHasItem("wetKindling"))
            {
               this.buttonIds.splice(this.buttonIds.indexOf("wetKindling"),1);
               this.screen.removeChild(this.screen.getChildByName("wetKindlingButton"));
            }
            if(!this.shellApi.checkHasItem("logs"))
            {
               this.buttonIds.splice(this.buttonIds.indexOf("logs"),1);
               this.screen.removeChild(this.screen.getChildByName("logsButton"));
            }
            if(!this.shellApi.checkHasItem("nest"))
            {
               this.buttonIds.splice(this.buttonIds.indexOf("nest"),1);
               this.screen.removeChild(this.screen.getChildByName("nestButton"));
            }
            if(!this.shellApi.checkHasItem("flint") || !this.shellApi.checkHasItem("striker"))
            {
               this.buttonIds.splice(this.buttonIds.indexOf("flintAndStriker"),1);
               this.screen.removeChild(this.screen.getChildByName("flintAndStrikerButton"));
            }
         }
         var numButtons:int = int(this.buttonIds.length);
         var offsetX:Number = this.shellApi.viewportWidth / numButtons;
         var half:Number = offsetX / 2;
         for(i = numButtons - 1; i >= 0; )
         {
            clip = this.screen.getChildByName(this.buttonIds[i] + "Button");
            clip.x = offsetX * (i + 1) - half;
            i--;
         }
      }
      
      private function onDoneDigging(entity:Entity) : void
      {
         this.getEntityById("closePopupButton").get(Interaction).lock = true;
         if(!this.hasMittens)
         {
            return;
         }
         var clip:MovieClip = this.fireArea.getChildByName("striker") as MovieClip;
         DisplayUtils.moveToTop(clip);
         var tween:Tween = this.getGroupEntityComponent(Tween);
         tween.to(clip,0.5,{
            "scaleX":2,
            "scaleY":2,
            "onComplete":this.close
         });
         this.removed.addOnce(getStrikerItem);
      }
      
      private function getStrikerItem(group:Group) : void
      {
         this.shellApi.getItem("striker",null,true);
         this.shellApi.triggerEvent("retrieved_striker",true);
      }
      
      private function removeAssetsForDigging() : void
      {
         var container:DisplayObjectContainer = this.screen;
         container.removeChild(container.getChildByName("dryKindlingButton"));
         container.removeChild(container.getChildByName("wetKindlingButton"));
         container.removeChild(container.getChildByName("logsButton"));
         container.removeChild(container.getChildByName("nestButton"));
         container.removeChild(container.getChildByName("flintAndStrikerButton"));
         container.removeChild(container.getChildByName("handbookButton"));
         container.removeChild(container.getChildByName("restartButton"));
         container.removeChild(container.getChildByName("flintAndStriker"));
         container.removeChild(container.getChildByName("blowFireButton"));
      }
      
      private function setupGround() : void
      {
         var wrapper:BitmapWrapper = null;
         this.snow = new Entity();
         this.addEntity(this.snow);
         if(this.building)
         {
            wrapper = this.convertToBitmapSprite(this.fireArea.getChildByName("fireSnow"));
         }
         else
         {
            wrapper = this.convertToBitmapSprite(DisplayObjectContainer(this.fireArea.getChildByName("fireSnow")).getChildByName("strikerSnow"));
         }
         var display:Display = new Display(wrapper.sprite,wrapper.sprite.parent);
         this.snow.add(display);
         InteractionCreator.addToEntity(this.snow,["down","up","releaseOutside"]);
         var clean:BitmapClean = new BitmapClean(50,0.9,true);
         clean.startCleaning.add(onStartCleaning);
         clean.cleaned.add(onCleaned);
         this.snow.add(clean);
      }
      
      private function setupFlintAndStriker() : void
      {
         var clip:MovieClip = this.screen.getChildByName("flintAndStriker");
         this.flintAndStriker = EntityUtils.createSpatialEntity(this,clip);
         TimelineUtils.convertClip(clip,this,this.flintAndStriker,null,false);
         this.flintAndStriker.get(Display).visible = false;
         var timeline:Timeline = this.flintAndStriker.get(Timeline);
         timeline.handleLabel("strike",makeSparks,false);
         timeline.handleLabel("down",onFlintAndStrikerHit,false);
         var sparks:Entity = EmitterCreator.create(this,this.screen,new FlintSparks(),0,0,null,"sparks",null,false);
         var spatial:Spatial = sparks.get(Spatial);
         spatial.x = clip.x + 20;
         spatial.y = clip.y + 20;
      }
      
      private function makeSparks() : void
      {
         AudioUtils.play(this,"effects/flint_strike_0" + Utils.randInRange(1,3) + ".mp3");
         var entity:Entity = this.getEntityById("sparks");
         entity.get(Emitter).start = true;
      }
      
      private function onFlintAndStrikerHit() : void
      {
         var hasParts:Boolean = false;
         var entity:Entity = null;
         var id:String = null;
         this.numStrikes++;
         if(this.numStrikes >= 3)
         {
            this.flintAndStriker.get(Display).visible = false;
            this.flintAndStriker.get(Timeline).gotoAndStop(0);
            this.numStrikes = 0;
            hasParts = false;
            for each(id in this.fireParts)
            {
               if(this.fireArea.getChildByName(id).visible)
               {
                  hasParts = true;
                  entity = this.getEntityById(id + "Button");
                  entity.get(Interaction).lock = true;
               }
            }
            entity = this.getEntityById("flintAndStrikerButton");
            entity.get(Display).displayObject.getChildByName("flint").visible = true;
            entity.get(Display).displayObject.getChildByName("striker").visible = true;
            entity.get(Interaction).lock = hasParts;
            if(hasParts)
            {
               entity = this.getEntityById("mittensButton");
               entity.get(Display).displayObject.getChildByName("mittens").visible = true;
               entity.get(Interaction).lock = true;
               this.setMittenAndGround(false);
               this.setFireParticles(true);
               this.checkLitFire();
            }
         }
      }
      
      private function checkLitFire() : void
      {
         if(!this.groundCleared || this.fireArea.getChildByName("wetKindling").visible)
         {
            this.triggerFireStatusEventAndClose("fire_too_wet");
         }
         else if(this.windX != 0)
         {
            this.triggerFireStatusEventAndClose("fire_too_windy");
         }
         else if(!this.fireArea.getChildByName("nest").visible || this.fireArea.getChildByName("dryKindling").visible || this.fireArea.getChildByName("logs").visible)
         {
            this.triggerFireStatusEventAndClose("fire_built_wrong");
         }
         else
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,this.showBlowFireButton));
         }
      }
      
      private function showBlowFireButton() : void
      {
         var entity:Entity = null;
         entity = this.getEntityById("blowFireButton");
         entity.get(Display).visible = true;
         entity.get(Interaction).lock = false;
         for each(var id:String in this.buttonIds)
         {
            entity = this.getEntityById(id + "Button");
            if(entity)
            {
               entity.get(Display).visible = false;
            }
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(6,1,this.fireBurnTimeout));
      }
      
      private function fireBurnTimeout() : void
      {
         if(this.fireBlown)
         {
            return;
         }
         this.triggerFireStatusEventAndClose("fire_died");
      }
      
      private function setFireParticles(on:Boolean) : void
      {
         var id:String = null;
         var entity:Entity = null;
         var emitter:Emitter = null;
         if(on)
         {
            AudioUtils.play(this,"effects/fire_burst_01.mp3");
            AudioUtils.play(this,"effects/fire_03_L.mp3",1,true);
            for each(id in this.fireIds)
            {
               entity = this.getEntityById(id);
               emitter = entity.get(Emitter);
               emitter.emitter.counter.resume();
               emitter.start = true;
            }
         }
         else
         {
            AudioUtils.stop(this,"effects/fire_03_L.mp3");
            AudioUtils.stop(this,"effects/fire_05_L.mp3");
            for each(id in this.fireIds)
            {
               entity = this.getEntityById(id);
               emitter = entity.get(Emitter);
               emitter.emitter.counter.stop();
               Steady(emitter.emitter.counter).rate = PARTICLE_RATE_START;
            }
         }
      }
      
      private function setMittenAndGround(on:Boolean) : void
      {
         var spatial:Spatial = null;
         var entity:Entity = this.getEntityById("mittensButton");
         var value:String = entity.get(Button).value;
         entity.get(Display).displayObject.getChildByName(value).visible = !on;
         if(on)
         {
            this.snow.get(BitmapClean).locked = false;
            this.hand.get(SpatialToMouse).locked = false;
         }
         else
         {
            this.snow.get(BitmapClean).locked = true;
            this.hand.get(SpatialToMouse).locked = true;
            spatial = this.hand.get(Spatial);
            spatial.x = spatial.y = -100;
         }
      }
      
      private function setupAspectRatio() : void
      {
         var clip:MovieClip = null;
         var scaleX:Number = this.shellApi.viewportWidth / 960;
         var scaleY:Number = this.shellApi.viewportHeight / 640;
         var y:Number = this.shellApi.viewportHeight - 80;
         clip = this.screen.getChildByName("fireArea");
         clip.x = clip.x * scaleX;
         clip.y *= scaleY;
         clip = this.screen.getChildByName("background");
         clip.scaleX = scaleX;
         clip.scaleY = scaleY;
         clip = this.screen.getChildByName("dryKindlingButton");
         clip.y = y;
         clip = this.screen.getChildByName("wetKindlingButton");
         clip.y = y;
         clip = this.screen.getChildByName("logsButton");
         clip.y = y;
         clip = this.screen.getChildByName("nestButton");
         clip.y = y;
         clip = this.screen.getChildByName("flintAndStrikerButton");
         clip.y = y;
         clip = this.screen.getChildByName("mittensButton");
         clip.y = y;
         if(!this.building)
         {
            clip.x = this.shellApi.viewportWidth / 2;
         }
         clip = this.screen.getChildByName("blowFireButton");
         clip.x = clip.x * scaleX;
         clip.y = y;
         clip = this.screen.getChildByName("flintAndStriker");
         clip.x = clip.x * scaleX;
         clip.y *= scaleY;
         this.screen.getChildByName("restartButton").x = this.screen.getChildByName("restartButton").x * scaleX;
         this.screen.getChildByName("closePopupButton").x = this.screen.getChildByName("closePopupButton").x * scaleX;
      }
      
      private function setupHandButton() : void
      {
         var value:String = null;
         var clip:MovieClip = this.screen.getChildByName("mittensButton");
         if(this.shellApi.checkHasItem("mittens") || this.testing)
         {
            value = "mittens";
            this.hasMittens = true;
            clip.removeChild(clip.getChildByName("hand"));
            DisplayObjectContainer(clip.getChildByName("background")).removeChild(DisplayObjectContainer(clip.getChildByName("background")).getChildByName("handShadow"));
            this.screen.removeChild(this.screen.getChildByName("hand"));
         }
         else
         {
            value = "hand";
            this.hasMittens = false;
            clip.removeChild(clip.getChildByName("mittens"));
            DisplayObjectContainer(clip.getChildByName("background")).removeChild(DisplayObjectContainer(clip.getChildByName("background")).getChildByName("mittenShadow"));
            this.screen.removeChild(this.screen.getChildByName("mittens"));
         }
         this.convertToBitmap(clip.getChildByName("background"));
         var display:DisplayObjectContainer = this.screen.getChildByName(value);
         display.mouseEnabled = false;
         display.mouseChildren = false;
         this.hand = EntityUtils.createSpatialEntity(this,display);
         this.hand.add(new SpatialToMouse(this.screen,null,true));
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this,this.onHandButtonClicked);
         entity.add(new Id(clip.name));
         entity.get(Button).value = value;
      }
      
      private function onHandButtonClicked(entity:Entity) : void
      {
         var value:String = entity.get(Button).value;
         var childIcon:DisplayObject = entity.get(Display).displayObject.getChildByName(value);
         this.setMittenAndGround(childIcon.visible);
      }
      
      private function onStartCleaning(entity:Entity) : void
      {
         AudioUtils.play(this,"effects/ls_snow_slide_0" + Utils.randInRange(1,2) + ".mp3",1,false,["effects"]);
         if(this.hasMittens)
         {
            return;
         }
         if(this.checkedHands)
         {
            return;
         }
         this.checkedHands = true;
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,this.handTooCold));
      }
      
      private function handTooCold() : void
      {
         this.shellApi.triggerEvent("fire_cold_hands");
         this.setMittenAndGround(false);
         this.close();
      }
      
      private function onCleaned(entity:Entity) : void
      {
         this.groundCleared = true;
      }
      
      private function setupBlowFireButton() : void
      {
         var entity:Entity = ButtonCreator.createButtonEntity(this.screen.getChildByName("blowFireButton"),this,this.onBlowFireButtonClicked);
         entity.add(new Id("blowFireButton"));
         entity.get(Display).visible = false;
         entity.get(Interaction).lock = true;
      }
      
      private function onBlowFireButtonClicked(entity:Entity = null) : void
      {
         var id:String = null;
         var emitter:Emitter = null;
         entity = this.getEntityById("blowFireButton");
         entity.get(Display).visible = false;
         entity.get(Interaction).lock = true;
         for each(id in this.buttonIds)
         {
            entity = this.getEntityById(id + "Button");
            if(entity)
            {
               entity.get(Display).visible = true;
            }
         }
         this.fireBlown = true;
         AudioUtils.play(this,"effects/fire_05_L.mp3",1,true);
         AudioUtils.stop(this,"effects/fire_03_L.mp3");
         for each(id in this.fireIds)
         {
            entity = this.getEntityById(id);
            emitter = entity.get(Emitter);
            Steady(emitter.emitter.counter).rate = PARTICLE_RATE_INCREASE;
         }
      }
      
      private function setupHandbookButton() : void
      {
         var clip:MovieClip = this.screen.getChildByName("handbookButton");
         if(this.shellApi.checkHasItem("handbookPages") || this.testing)
         {
            ButtonCreator.createButtonEntity(clip,this,this.onHandbookButtonClicked);
            clip.removeChild(clip.getChildByName("handbookShadow"));
            this.convertToBitmap(clip.getChildByName("background"));
         }
         else
         {
            clip.parent.removeChild(clip);
         }
      }
      
      private function onHandbookButtonClicked(entity:Entity) : void
      {
         var survivalGuide:HandBookPopup = new HandBookPopup(this.groupContainer);
         survivalGuide.configData("survivalHandbook.swf","scenes/survival1/shared/survivalHandbookPopup/",6,"handbookPage","handbook");
         survivalGuide.ready.addOnce(this.hidePopup);
         survivalGuide.removed.addOnce(this.showPopup);
         this.addChildGroup(survivalGuide);
      }
      
      private function hidePopup(group:Group) : void
      {
         this.screen.visible = false;
      }
      
      private function showPopup(group:Group) : void
      {
         this.screen.visible = true;
      }
      
      private function setupFirePartButtons() : void
      {
         var i:int = 0;
         var part:String = null;
         var clip:MovieClip = null;
         var entity:Entity = null;
         for(i = this.fireParts.length - 1; i >= 0; )
         {
            part = this.fireParts[i];
            clip = this.screen.getChildByName(part + "Button");
            if(clip)
            {
               entity = ButtonCreator.createButtonEntity(clip,this,this.onFirePartButtonClicked);
               entity.add(new Id(clip.name));
               entity.get(Button).value = part;
               this.convertToBitmap(clip.getChildByName("background"));
            }
            i--;
         }
      }
      
      private function onFirePartButtonClicked(entity:Entity) : void
      {
         var value:String = entity.get(Button).value;
         var childIcon:DisplayObject = entity.get(Display).displayObject.getChildByName(value);
         this.playFirePartSound(value);
         childIcon.visible = childIcon.visible ? false : true;
         var firePart:Bitmap = this.fireArea.getChildByName(value) as Bitmap;
         if(childIcon.visible)
         {
            firePart.visible = false;
         }
         else
         {
            firePart.visible = true;
            DisplayUtils.moveToTop(firePart);
            entity = this.getEntityById("frontFire");
            DisplayUtils.moveToTop(entity.get(Display).displayObject);
         }
         this.checkStackedFire();
         this.setMittenAndGround(false);
      }
      
      private function playFirePartSound(value:String) : void
      {
         switch(value)
         {
            case "nest":
               AudioUtils.play(this,"effects/grass_rustle_01.mp3");
               break;
            case "dryKindling":
            case "wetKindling":
               AudioUtils.play(this,"effects/wood_impact_multiple_01.mp3");
               break;
            case "logs":
               AudioUtils.play(this,"effects/wood_impact_logs_01.mp3");
         }
      }
      
      private function checkStackedFire() : void
      {
         var rate:int = 0;
         var entity:Entity = null;
         var emitter:Emitter = null;
         var nestIndex:int = 0;
         var dryKindlingIndex:int = 0;
         var logsIndex:int = 0;
         if(!this.groundCleared)
         {
            return;
         }
         if(!this.fireBlown)
         {
            return;
         }
         var dryKindling:DisplayObject = this.fireArea.getChildByName("dryKindling");
         var wetKindling:DisplayObject = this.fireArea.getChildByName("wetKindling");
         var logs:DisplayObject = this.fireArea.getChildByName("logs");
         var nest:DisplayObject = this.fireArea.getChildByName("nest");
         if(wetKindling.visible)
         {
            this.triggerFireStatusEventAndClose("fire_too_wet");
         }
         else
         {
            rate = PARTICLE_RATE_INCREASE;
            if(dryKindling.visible)
            {
               rate += PARTICLE_RATE_INCREASE;
            }
            if(logs.visible)
            {
               rate += PARTICLE_RATE_INCREASE;
            }
            for each(var id:String in this.fireIds)
            {
               entity = this.getEntityById(id);
               emitter = entity.get(Emitter);
               Steady(emitter.emitter.counter).rate = rate;
            }
            if(dryKindling.visible && logs.visible)
            {
               nestIndex = this.fireArea.getChildIndex(nest);
               dryKindlingIndex = this.fireArea.getChildIndex(dryKindling);
               logsIndex = this.fireArea.getChildIndex(logs);
               if(dryKindlingIndex > nestIndex && logsIndex > dryKindlingIndex)
               {
                  AudioUtils.play(this,"music/MiniGameWin.mp3");
                  this.triggerFireStatusEventAndClose("fire_completed");
               }
            }
         }
      }
      
      private function triggerFireStatusEventAndClose(event:String) : void
      {
         var entity:Entity = null;
         var save:Boolean = false;
         if(event == "fire_completed")
         {
            save = true;
            SceneUtil.addTimedEvent(this,new TimedEvent(6,1,this.close));
         }
         else
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(4,1,Command.create(this.setFireParticles,false)));
            SceneUtil.addTimedEvent(this,new TimedEvent(7,1,this.close));
         }
         this.shellApi.triggerEvent(event,save);
         for each(var id:String in this.buttonIds)
         {
            entity = this.getEntityById(id + "Button");
            if(entity)
            {
               entity.get(Interaction).lock = true;
            }
         }
         this.getEntityById("restartButton").get(Interaction).lock = true;
         this.getEntityById("closePopupButton").get(Interaction).lock = true;
      }
      
      private function setupFlintAndStrikerButton() : void
      {
         var entity:Entity = null;
         var clip:MovieClip = this.screen.getChildByName("flintAndStrikerButton");
         if(clip)
         {
            entity = ButtonCreator.createButtonEntity(clip,this,this.onFlintAndStrikerButtonClicked);
            entity.add(new Id(clip.name));
            this.convertToBitmap(clip.getChildByName("background"));
         }
      }
      
      private function onFlintAndStrikerButtonClicked(entity:Entity) : void
      {
         var button:* = null;
         var id:* = null;
         var flintIcon:DisplayObject = entity.get(Display).displayObject.getChildByName("flint");
         var strikerIcon:DisplayObject = entity.get(Display).displayObject.getChildByName("striker");
         if(flintIcon.visible)
         {
            flintIcon.visible = false;
            strikerIcon.visible = false;
            this.flintAndStriker.get(Display).visible = true;
            this.flintAndStriker.get(Timeline).gotoAndPlay(0);
         }
         else
         {
            flintIcon.visible = true;
            strikerIcon.visible = true;
            this.numStrikes = 0;
            this.flintAndStriker.get(Display).visible = false;
            this.flintAndStriker.get(Timeline).gotoAndStop(0);
         }
         this.setMittenAndGround(false);
      }
      
      private function setupRestartButton() : void
      {
         ButtonCreator.createButtonEntity(this.screen.getChildByName("restartButton"),this,this.onRestartButtonClicked);
      }
      
      private function onRestartButtonClicked(entity:Entity) : void
      {
         var clip:DisplayObjectContainer = null;
         var id:String = null;
         this.fireArea.getChildByName("dryKindling").visible = false;
         this.fireArea.getChildByName("wetKindling").visible = false;
         this.fireArea.getChildByName("logs").visible = false;
         this.fireArea.getChildByName("nest").visible = false;
         clip = this.screen.getChildByName("dryKindlingButton");
         if(clip)
         {
            clip.getChildByName("dryKindling").visible = true;
         }
         clip = this.screen.getChildByName("wetKindlingButton");
         if(clip)
         {
            clip.getChildByName("wetKindling").visible = true;
         }
         clip = this.screen.getChildByName("logsButton");
         if(clip)
         {
            clip.getChildByName("logs").visible = true;
         }
         clip = this.screen.getChildByName("nestButton");
         if(clip)
         {
            clip.getChildByName("nest").visible = true;
         }
         clip = this.screen.getChildByName("flintAndStrikerButton");
         if(clip)
         {
            clip.getChildByName("flint").visible = true;
            clip.getChildByName("striker").visible = true;
         }
         clip = this.screen.getChildByName("mittensButton");
         if(clip)
         {
            if(clip.getChildByName("hand"))
            {
               clip.getChildByName("hand").visible = true;
            }
            if(clip.getChildByName("mitten"))
            {
               clip.getChildByName("mitten").visible = true;
            }
         }
         this.setMittenAndGround(false);
         this.setFireParticles(false);
         this.fireBlown = false;
         this.flintAndStriker.get(Display).visible = false;
         this.flintAndStriker.get(Timeline).gotoAndStop(0);
         for each(id in this.buttonIds)
         {
            entity = this.getEntityById(id + "Button");
            if(entity)
            {
               entity.get(Interaction).lock = false;
            }
         }
         this.numStrikes = 0;
      }
      
      private function setupCloseButton() : void
      {
         ButtonCreator.createButtonEntity(this.screen.getChildByName("closePopupButton"),this,this.onCloseClicked);
      }
      
      private function onCloseClicked(entity:Entity) : void
      {
         this.setMittenAndGround(false);
         this.close();
      }
      
      private function setupRandomizedBackground() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var point:Point = null;
         var scaleX:Number = NaN;
         var scaleY:Number = NaN;
         var outer:Rectangle = null;
         var inner:Rectangle = null;
         var background:DisplayObjectContainer = this.screen.getChildByName("background");
         if(PerformanceUtils.qualityLevel <= 50)
         {
            for(i = 1; i <= 11; )
            {
               clip = this.screen.getChildByName("frontSwap" + i);
               clip.parent.removeChild(clip);
               i++;
            }
            for(i = 1; i <= 2; )
            {
               clip = this.screen.getChildByName("frontGrass" + i);
               clip.parent.removeChild(clip);
               i++;
            }
            for(i = 1; i <= 5; )
            {
               clip = background.getChildByName("backSwap" + i) as MovieClip;
               clip.parent.removeChild(clip);
               i++;
            }
            for(i = 1; i <= 3; )
            {
               clip = background.getChildByName("backGrass" + i) as MovieClip;
               clip.parent.removeChild(clip);
               i++;
            }
         }
         else
         {
            scaleX = this.shellApi.viewportWidth / 960;
            scaleY = this.shellApi.viewportHeight / 640;
            outer = new Rectangle();
            outer.left = 0;
            outer.top = 140 * scaleY;
            outer.right = this.shellApi.viewportWidth;
            outer.bottom = this.shellApi.viewportHeight;
            inner = new Rectangle();
            inner.left = this.fireArea.x - 200;
            inner.top = this.fireArea.y - 50;
            inner.right = this.fireArea.x + 200;
            inner.bottom = this.fireArea.y + 200;
            for(i = 1; i <= 11; )
            {
               clip = this.screen.getChildByName("frontSwap" + i);
               point = GeomUtils.getPointWithinRects(outer,inner);
               clip.x = point.x;
               clip.y = point.y;
               if(clip.y < this.fireArea.y)
               {
                  clip.parent.setChildIndex(clip,clip.parent.getChildIndex(this.fireArea));
               }
               this.convertToBitmap(clip);
               i++;
            }
            for(i = 1; i <= 2; )
            {
               clip = this.screen.getChildByName("frontGrass" + i);
               point = GeomUtils.getPointWithinRects(outer,inner);
               clip.x = point.x;
               clip.y = point.y;
               if(clip.y < this.fireArea.y)
               {
                  clip.parent.setChildIndex(clip,clip.parent.getChildIndex(this.fireArea));
               }
               this.makeGrass(clip);
               i++;
            }
            for(i = 1; i <= 5; )
            {
               clip = background.getChildByName("backSwap" + i) as MovieClip;
               clip.x = Utils.randNumInRange(0,960);
               this.convertToBitmap(clip);
               i++;
            }
            for(i = 1; i <= 3; )
            {
               clip = background.getChildByName("backGrass" + i) as MovieClip;
               clip.x = Utils.randNumInRange(0,960);
               this.makeGrass(clip);
               i++;
            }
         }
         this.convertToBitmap(background.getChildByName("snow"));
         this.convertToBitmap(background.getChildByName("sky"));
      }
      
      private function makeGrass(clip:MovieClip) : void
      {
         var entity:Entity = EntityUtils.createDisplayEntity(this,clip);
         TimelineUtils.convertClip(clip,this,entity);
         var timeline:Timeline = entity.get(Timeline);
         if(this.windX < 0)
         {
            timeline.gotoAndPlay("startLeft");
         }
         else if(this.windX > 0)
         {
            timeline.gotoAndPlay("startRight");
         }
         else
         {
            timeline.gotoAndStop(0);
         }
      }
      
      private function setupFireArea() : void
      {
         this.fireArea = this.screen.getChildByName("fireArea");
         this.convertToBitmap(this.fireArea.getChildByName("clearedGround"));
         for each(var part:String in this.fireParts)
         {
            this.convertToBitmap(this.fireArea.getChildByName(part));
            this.fireArea.getChildByName(part).visible = false;
         }
         this.createFireParticles();
      }
      
      private function createFireParticles() : void
      {
         var i:int = 0;
         var entity:Entity = null;
         var displayObject:BitmapRenderer = null;
         var display:Display = null;
         var emitter:Emitter = null;
         var height:Number = this.fireArea.y;
         var accelerationX:Number = 0;
         if(windX < 0)
         {
            accelerationX = -200;
         }
         else if(windX > 0)
         {
            accelerationX = 200;
         }
         var radii:Array = [120,80];
         var indices:Array = [3,7];
         for(i = 0; i < this.fireIds.length; )
         {
            entity = new Entity();
            this.addEntity(entity);
            entity.add(new Id(this.fireIds[i]));
            entity.add(new Spatial(20,50));
            displayObject = new BitmapRenderer(new Rectangle(-500,-height,1000,height + 100),false);
            display = new Display(displayObject,this.fireArea);
            display.isStatic = true;
            display.setIndex(indices[i]);
            entity.add(display);
            emitter = new Emitter();
            emitter.emitter = new CampFire(radii[i],PARTICLE_RATE_START,accelerationX);
            emitter.stop = true;
            displayObject.addEmitter(emitter.emitter);
            entity.add(emitter);
            i++;
         }
      }
   }
}

