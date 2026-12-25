package game.scenes.shrink.schoolInterior
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.Emitter;
   import game.components.scene.SceneInteraction;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.scene.template.PlatformerGameScene;
   import game.util.EntityUtils;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class SchoolInterior extends PlatformerGameScene
   {
      
      public function SchoolInterior()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/shrink/schoolInterior/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setUpFountains();
      }
      
      private function setUpFountains() : void
      {
         var audioRange:AudioRange = null;
         var clip:MovieClip = null;
         var display:Display = null;
         var fountain:Entity = null;
         var fountainEmitter:SprayEmitter = null;
         var number:int = 0;
         var sceneInteraction:SceneInteraction = null;
         var sprayEntity:Entity = null;
         var deathZone:DeathZone = new DeathZone(new RectangleZone(2500,440,3400,500));
         for(number = 1; number < 3; )
         {
            clip = _hitContainer["fountainButton" + number];
            fountainEmitter = new SprayEmitter();
            fountainEmitter.init(10,0.925,-2.356194490192345,500,1000,13162465,11584460,deathZone);
            sprayEntity = EmitterCreator.create(this,_hitContainer,fountainEmitter,clip.x + 20,clip.y - 40,null,"spray" + number,null,false);
            display = sprayEntity.get(Display);
            display.moveToBack();
            fountain = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            audioRange = new AudioRange(1000,0,1,Quad.easeIn);
            fountain.add(new Audio()).add(new Id("fountain" + number)).add(audioRange);
            fountain.add(new SceneInteraction());
            display = fountain.get(Display);
            InteractionCreator.addToEntity(fountain,["click"]);
            sceneInteraction = fountain.get(SceneInteraction);
            sceneInteraction.reached.add(Command.create(sprayFountain,sprayEntity.get(Emitter)));
            ToolTipCreator.addToEntity(fountain);
            number++;
         }
      }
      
      public function sprayFountain(player:Entity, fountain:Entity, emitter:Emitter) : void
      {
         if(emitter.emitter.counter.running)
         {
            Audio(fountain.get(Audio)).stop("effects/water_fountain_01_L.mp3","effects");
            emitter.emitter.counter.stop();
         }
         else
         {
            Audio(fountain.get(Audio)).play("effects/water_fountain_01_L.mp3",true,"position");
            emitter.start = true;
            emitter.emitter.counter.resume();
         }
      }
   }
}

