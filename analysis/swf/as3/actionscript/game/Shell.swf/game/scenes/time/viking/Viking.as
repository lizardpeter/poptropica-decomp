package game.scenes.time.viking
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.hit.Door;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.Animation;
   import game.data.animation.entity.character.Score;
   import game.particles.emitter.Rain;
   import game.particles.emitter.specialAbility.FlameBlast;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.shared.emitters.Candle;
   import game.scenes.time.viking.components.LightningFlash;
   import game.scenes.time.viking.systems.LightningFlashSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscSectorZone;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class Viking extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      private var lightningEnt:Entity;
      
      private var explodingRocks:Entity;
      
      private var interaction:Interaction;
      
      private var _events:TimeEvents;
      
      private var itemReturned:Boolean = false;
      
      public function Viking()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/viking/";
         super.init(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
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
         this.addSystem(new LightningFlashSystem(),2);
         setUpExplodingRocks();
         var char:Entity = super.getEntityById("captain");
         var charGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         charGroup.addFSM(char);
         super.loaded();
         placeTimeDeviceButton();
         addRain();
         addThunderAndLightning();
         if(super.shellApi.checkItemUsedUp("amulet"))
         {
            SkinUtils.setSkinPart(char,"overshirt","amulet",true);
            itemReturned = true;
         }
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
         var entranceBlocked:Boolean = !shellApi.checkEvent("cave_open");
         EntityUtils.setSleep(getEntityById("hiddenDoor"),entranceBlocked);
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var char:Entity = null;
         if(event == "gotItem_" + "amulet")
         {
            if(!itemReturned && !shellApi.checkHasItem("amulet"))
            {
               char = super.getEntityById("captain");
               CharUtils.setAnim(char,Score,false,0,0,true);
               RigAnimation(CharUtils.getRigAnim(char)).ended.add(onCelebrateEnd);
               shellApi.triggerEvent("item_returned_sound");
               if(timeButton)
               {
                  timeButton.get(TimeDeviceButton).flashButton();
               }
               itemReturned = true;
            }
         }
         else if(event == "gunpowder_placed")
         {
            explodeRocks();
         }
         else if(event == "cave_open")
         {
            Timeline(explodingRocks.get(Timeline)).gotoAndStop("open");
            EntityUtils.setSleep(getEntityById("hiddenDoor"),false);
            addFire();
         }
      }
      
      private function onCelebrateEnd(anim:Animation = null) : void
      {
         var char:Entity = super.getEntityById("captain");
         SkinUtils.setSkinPart(char,"overshirt","amulet",true);
      }
      
      private function setUpExplodingRocks() : void
      {
         explodingRocks = TimelineUtils.convertClip(super._hitContainer["caveRocks"],this,explodingRocks);
         explodingRocks.add(new Display(super._hitContainer["caveRocks"]));
         var doorEnt:Entity = super.getEntityById("hiddenDoor");
         if(!shellApi.checkEvent("cave_open",shellApi.island))
         {
            Timeline(explodingRocks.get(Timeline)).gotoAndStop("closed");
            if(shellApi.checkEvent("hasItem_" + "gunpowder"))
            {
               interaction = InteractionCreator.addToEntity(explodingRocks,["click"]);
               interaction.click.addOnce(placeGunpowder);
            }
            else
            {
               interaction = InteractionCreator.addToEntity(explodingRocks,["click"]);
               interaction.click.add(Command.create(rocksReached,doorEnt));
            }
         }
         else
         {
            Timeline(explodingRocks.get(Timeline)).gotoAndStop("open");
            addFire();
         }
      }
      
      private function rocksReached(rocks:Entity, door:Entity) : void
      {
         if(shellApi.checkEvent("cave_open"))
         {
            Door(door.get(Door)).open = true;
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("examine_rocks");
         }
      }
      
      private function placeGunpowder(ent:Entity) : void
      {
         shellApi.removeItem("gunpowder");
         shellApi.triggerEvent("gunpowder_placed");
      }
      
      private function explodeRocks() : void
      {
         Timeline(explodingRocks.get(Timeline)).gotoAndPlay("closed");
         Timeline(explodingRocks.get(Timeline)).labelReached.add(clearDoorway);
      }
      
      private function clearDoorway(timer:String) : void
      {
         addRockExplode();
         shellApi.triggerEvent("cave_open",true);
         shellApi.triggerEvent("gunpowder_explode");
      }
      
      private function addFire() : void
      {
         var fire:Candle = new Candle();
         fire.init();
         EmitterCreator.create(this,super._hitContainer,fire,2400,714);
      }
      
      private function addRockExplode() : void
      {
         var explode:FlameBlast = new FlameBlast();
         explode.counter = new Blast(3);
         explode.addInitializer(new Lifetime(0.2,0.4));
         explode.addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),300,200,-3.141592653589793,0)));
         explode.addInitializer(new Position(new DiscZone(new Point(0,0),18)));
         explode.addInitializer(new ImageClass(Blob,[20,10066329],true,6));
         explode.addAction(new Age());
         explode.addAction(new Move());
         explode.addAction(new RotateToDirection());
         EmitterCreator.create(this,super._hitContainer,explode,2420,650);
      }
      
      private function addRain() : void
      {
         var rain:Rain = new Rain();
         rain.init(new Random(20,30),new Rectangle(0,0,this.shellApi.viewportWidth * 2,this.shellApi.viewportHeight * 2));
         var emitter:Entity = EmitterCreator.create(this,this._hitContainer,rain,-this.shellApi.viewportWidth,-this.shellApi.viewportHeight,null,"rain",this.player.get(Spatial));
      }
      
      private function addThunderAndLightning() : void
      {
         lightningEnt = EntityUtils.createSpatialEntity(this,groupContainer);
         var lightningFlash:LightningFlash = new LightningFlash();
         lightningFlash.delay = Math.random() * 10;
         lightningFlash.soundEvent = "thunder_clap";
         lightningFlash.flashing = false;
         lightningFlash.startColorTrans = container.transform.colorTransform;
         var colorTransform:ColorTransform = new ColorTransform();
         colorTransform.color = 14803425;
         lightningFlash.flashingColorTrans = colorTransform;
         lightningEnt.add(lightningFlash);
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

