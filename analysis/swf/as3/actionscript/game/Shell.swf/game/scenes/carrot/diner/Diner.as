package game.scenes.carrot.diner
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.character.part.SkinPart;
   import game.components.render.Reflection;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Drink;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Ring;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.PointZone;
   
   public class Diner extends PlatformerGameScene
   {
      
      private var missingPoster:MissingPoster;
      
      private var _events:CarrotEvents;
      
      public function Diner()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/diner/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = super.events as CarrotEvents;
         bubblesInSoda();
         this.player.add(new Reflection());
         this.getEntityById("waitress").add(new Reflection());
         this.getEntityById("char1").add(new Reflection());
         var char3:Entity = this.getEntityById("char3");
         if(char3)
         {
            char3.add(new Reflection());
         }
         SceneInteraction(super.getEntityById("interaction1").get(SceneInteraction)).reached.add(sceneInteractionTriggered);
         SceneInteraction(super.getEntityById("interaction2").get(SceneInteraction)).reached.add(sceneInteractionTriggered);
      }
      
      private function sceneInteractionTriggered(character:Entity, interaction:Entity) : void
      {
         var drinkMixer:DrinkMixer = null;
         if(Id(interaction.get(Id)).id == "interaction1")
         {
            missingPoster = super.addChildGroup(new MissingPoster(super.overlayContainer)) as MissingPoster;
         }
         else if(Id(interaction.get(Id)).id == "interaction2")
         {
            MotionUtils.zeroMotion(player);
            drinkMixer = super.addChildGroup(new DrinkMixer(super.overlayContainer)) as DrinkMixer;
            drinkMixer.sendDrink.add(handleDrink);
         }
      }
      
      private function bubblesInSoda() : void
      {
         var soda:Entity = null;
         var audioGroup:AudioGroup = null;
         var i:int = 0;
         var emitter:Emitter2D = null;
         for(i = 1; i <= 5; )
         {
            emitter = new Emitter2D();
            emitter.counter = new Steady(10);
            emitter.addInitializer(new ImageClass(Ring,[1,2],true));
            emitter.addInitializer(new Position(new LineZone(new Point(-24,0),new Point(24,0))));
            emitter.addInitializer(new Velocity(new PointZone(new Point(0,-25))));
            emitter.addInitializer(new ScaleImageInit(0.5,1));
            emitter.addInitializer(new ColorInit(1728053247,1728053247));
            emitter.addInitializer(new Lifetime(0.55));
            emitter.addAction(new Age());
            emitter.addAction(new Move());
            emitter.addAction(new Accelerate(0,-25));
            soda = EntityUtils.createSpatialEntity(this,super._hitContainer["s" + i]);
            soda.add(new Id("soda" + i));
            audioGroup = super.getGroupById("audioGroup") as AudioGroup;
            audioGroup.addAudioToEntity(soda);
            EmitterCreator.create(this,EntityUtils.getDisplayObject(soda),emitter);
            i++;
         }
      }
      
      private function handleDrink(newHairColor:uint) : void
      {
         CharUtils.setAnim(player,Drink);
         SkinUtils.setSkinPart(player,"item","glass");
         CharUtils.setPartColor(super.player,"item",newHairColor,"default");
         Timeline(CharUtils.getTimeline(player)).handleLabel("setColor",Command.create(setHairColor,newHairColor));
         Timeline(CharUtils.getTimeline(player)).handleLabel("ending",removeGlass);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.9,1,drink));
      }
      
      private function drink() : void
      {
         AudioUtils.play(this,"effects/drink_soda_01.mp3",1,false,["effects"]);
      }
      
      private function setHairColor(newHairColor:uint) : void
      {
         SkinUtils.setSkinPart(player,"hairColor",newHairColor,true);
         super.shellApi.saveLook();
      }
      
      private function removeGlass() : void
      {
         var skinPart:SkinPart = SkinUtils.getSkinPart(player,"item");
         skinPart.remove();
      }
   }
}

