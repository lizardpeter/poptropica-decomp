package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.specialAbility.WhoopeeComponent;
   import game.creators.entity.EmitterCreator;
   import game.systems.specialAbility.character.WhoopeeCushionSystem;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.easing.Quadratic;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class WhoopeeCushion extends PlaceObject
   {
      
      public var _numSounds:Number = 0;
      
      public var _audioPrefix:String;
      
      public var _doAirEffect:Boolean = false;
      
      public var _sprayOffsetX:Number = 0;
      
      public var _sprayOffsetY:Number = 0;
      
      public function WhoopeeCushion()
      {
         super();
      }
      
      override protected function additionalSetup(groundEntity:Entity) : void
      {
         var emitter:Emitter2D = null;
         var emitterEntity:Entity = null;
         groundEntity.get(Spatial).scaleY = 0.8;
         if(_doAirEffect)
         {
            emitter = new Emitter2D();
            emitter.counter = new Steady(0);
            emitter.addInitializer(new ImageClass(Blob,[10,15658734],true));
            emitter.addInitializer(new AlphaInit(0.25,0.5));
            emitter.addInitializer(new Lifetime(0.5,1));
            emitter.addInitializer(new Velocity(new LineZone(new Point(15,0),new Point(20,10))));
            emitter.addInitializer(new Position(new EllipseZone(new Point(_sprayOffsetX,_sprayOffsetY),0,2)));
            emitter.addAction(new Age(Quadratic.easeOut));
            emitter.addAction(new Move());
            emitter.addAction(new ScaleImage(0.7,0.3));
            emitter.addAction(new Fade(0.7,0));
            emitter.addAction(new Accelerate(30,-20));
            emitterEntity = EmitterCreator.create(super.group,groundEntity.get(Display).displayObject,emitter,0,0);
         }
         var whoopeeCushion:WhoopeeComponent = new WhoopeeComponent();
         whoopeeCushion.emitterEntity = emitterEntity;
         whoopeeCushion.doAirEffect = _doAirEffect;
         groundEntity.add(whoopeeCushion);
         super.group.addSystem(new WhoopeeCushionSystem(),2);
         if(_audioPrefix)
         {
            whoopeeCushion.audioPrefix = _audioPrefix;
            whoopeeCushion.numberOfSounds = _numSounds;
         }
         groundEntity.add(new Audio()).add(new AudioRange(500,0.01,1)).add(new Id("whoopeeCushion"));
      }
   }
}

