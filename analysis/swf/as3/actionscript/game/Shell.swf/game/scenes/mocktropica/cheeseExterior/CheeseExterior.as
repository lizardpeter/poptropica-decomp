package game.scenes.mocktropica.cheeseExterior
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.MotionBounds;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.scene.characterDialog.DialogData;
   import game.particles.emitter.Rain;
   import game.scene.template.CharacterGroup;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.cheeseExterior.components.GlitchSign;
   import game.scenes.mocktropica.cheeseExterior.systems.GlitchSignSystem;
   import game.scenes.mocktropica.shared.*;
   import game.scenes.virusHunter.joesCondo.util.SimpleUtils;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.flintparticles.common.counters.Steady;
   
   public class CheeseExterior extends MocktropicaScene
   {
      
      private var guard:Entity;
      
      private var mockEvents:MocktropicaEvents;
      
      private var _narfCreator:NarfCreator;
      
      private var pets:Vector.<Entity>;
      
      private var badAttitude:Boolean = true;
      
      private var glitched:Boolean;
      
      private var _events:MocktropicaEvents;
      
      public function CheeseExterior()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/cheeseExterior/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var rain:Rain = null;
         var boy:Entity = null;
         var grp:AchievementGroup = null;
         super.loaded();
         this.guard = this.getEntityById("guard");
         this.mockEvents = this.events as MocktropicaEvents;
         DisplayUtils.convertToBitmap(this._hitContainer["sidewalk"]);
         this.addSystem(new GlitchSignSystem(),2);
         if(super.shellApi.checkEvent("set_rain"))
         {
            rain = new Rain();
            rain.init(new Steady(50),new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight),2);
            EmitterCreator.createSceneWide(this,rain);
         }
         if(super.shellApi.checkEvent("boy_left_main_street_cheese") && !super.shellApi.checkEvent("boy_left_cheese_exterior"))
         {
            loadPets();
         }
         else
         {
            boy = this.getEntityById("boy");
            this.removeEntity(boy);
         }
         if(this.shellApi.checkEvent("is_happy"))
         {
            SkinUtils.setSkinPart(this.guard,"mouth","1",true);
            SkinUtils.setEyeStates(this.guard,"open",null,true);
         }
         else
         {
            this.disableFactoryDoor();
         }
         if(!this.shellApi.checkEvent("developer_returned"))
         {
            this.glitched = true;
            this.initSigns(true);
         }
         else
         {
            this.initSigns(false);
         }
         this.initCows();
         if(this.shellApi.checkEvent("set_night"))
         {
            AudioUtils.play(this,"ambient/nighttime_crickets.mp3",1,true);
         }
         else
         {
            this.removeEntity(this.getEntityById("overlayNight"));
         }
         if(!this.shellApi.checkEvent("set_rain"))
         {
            this.removeEntity(this.getEntityById("overlayRain"));
         }
         this.initBuckets();
         if(this.shellApi.checkHasItem("curds"))
         {
            grp = new AchievementGroup(this);
            this.addChildGroup(grp);
            grp.completeAchievement("achievement_scene_stealer");
         }
      }
      
      private function loadPets() : void
      {
         var i:int = 0;
         _narfCreator = new NarfCreator(this,super.getGroupById("characterGroup") as CharacterGroup,this._hitContainer);
         pets = new Vector.<Entity>();
         var boy:Entity = this.getEntityById("boy");
         for(i = 0; i < 6; )
         {
            _narfCreator.create(boy,narfLoaded);
            i++;
         }
         var boyDialog:Dialog = getEntityById("boy").get(Dialog);
         boyDialog.sayById("boy_multiplying");
         boyDialog.complete.addOnce(boyDoneTalking);
         SceneUtil.lockInput(this);
         CharUtils.lockControls(this.player);
      }
      
      private function narfLoaded(entity:Entity) : void
      {
         this._hitContainer.setChildIndex(Display(this.player.get(Display)).displayObject,this._hitContainer.numChildren - 1);
         pets.push(entity);
      }
      
      private function boyDoneTalking(dialogData:DialogData) : void
      {
         var boy:Entity = getEntityById("boy");
         var charGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         charGroup.addFSM(boy);
         CharacterMotionControl(boy.get(CharacterMotionControl)).maxVelocityX = 400;
         SceneInteraction(boy.get(SceneInteraction)).reached.removeAll();
         MotionBounds(boy.get(MotionBounds)).box.left = -600;
         CharUtils.followPath(boy,new <Point>[new Point(700,1640),new Point(-500,1640)],boyOffScreen);
      }
      
      private function boyOffScreen(entity:Entity) : void
      {
         CharUtils.lockControls(this.player,false,false);
         SceneUtil.lockInput(this,false);
         removeEntity(entity);
         for each(var pet:Entity in pets)
         {
            removeEntity(pet);
         }
      }
      
      private function initCows() : void
      {
         var pixelator:MovieClip = null;
         var i:int = 1;
         var mc:MovieClip = this._hitContainer["cow" + i];
         while(mc != null)
         {
            if(Math.random() < 0.5)
            {
               mc.gotoAndStop(1);
            }
            else
            {
               mc.gotoAndStop(2);
            }
            pixelator = mc.pixelateCow;
            if(glitched)
            {
               pixelator.gotoAndPlay(Math.floor(Math.random() * pixelator.totalFrames) + 1);
            }
            else
            {
               mc.removeChild(pixelator);
            }
            i++;
            mc = this._hitContainer["cow" + i];
         }
      }
      
      private function reachedFactoryDoor(interactor:Entity, interactedWith:Entity) : void
      {
         SimpleUtils.manualSay(this.guard,"beat_it");
      }
      
      private function initSigns(glitched:Boolean = false) : void
      {
         var entity:Entity = null;
         var mc:MovieClip = null;
         var tl:Timeline = null;
         var i:int = 0;
         var signNames:Vector.<String> = new <String>["mainSign","parkingSign","cowSign","yodelSign"];
         for(i = signNames.length - 1; i >= 0; )
         {
            mc = this._hitContainer[signNames[i]];
            entity = TimelineUtils.convertClip(mc,this);
            tl = entity.get(Timeline);
            if(glitched)
            {
               entity.add(new GlitchSign());
            }
            else
            {
               tl.gotoAndStop(1);
            }
            i--;
         }
      }
      
      private function initBuckets() : void
      {
         var bucket:Entity = null;
         var mc:MovieClip = null;
         var si:SceneInteraction = null;
         var i:int = 0;
         for(i = 1; i <= 2; )
         {
            if(this.glitched == false)
            {
               this._hitContainer.removeChild(this._hitContainer["cheeseFlower" + i]);
            }
            else
            {
               mc = this._hitContainer["bucket" + i];
               mc.flower = this._hitContainer["cheeseFlower" + i];
               mc.flower.visible = false;
               bucket = EntityUtils.createSpatialEntity(this,this._hitContainer["bucket" + i]);
               si = new SceneInteraction();
               bucket.add(new Id("bucket" + i));
               bucket.add(si,SceneInteraction);
               si.reached.add(reachedBucket);
               InteractionCreator.addToEntity(bucket,["up","down","click"]);
               ToolTipCreator.addToEntity(bucket);
            }
            i++;
         }
      }
      
      private function reachedBucket(interactor:Entity, interacted:Entity) : void
      {
         var flower:MovieClip = (interacted.get(Display) as Display).displayObject["flower"];
         if(flower)
         {
            flower.visible = !flower.visible;
         }
      }
      
      private function disableFactoryDoor() : void
      {
         var factoryDoor:Entity = this.getEntityById("doorCheeseInterior");
         var si:SceneInteraction = factoryDoor.get(SceneInteraction);
         si.reached.removeAll();
         si.reached.add(reachedFactoryDoor);
      }
   }
}

