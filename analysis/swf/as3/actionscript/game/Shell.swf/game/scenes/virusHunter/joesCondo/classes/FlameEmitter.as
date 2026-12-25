package game.scenes.virusHunter.joesCondo.classes
{
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.initializers.ChooseInitializer;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.InitializerGroup;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class FlameEmitter extends Emitter2D
   {
      
      public function FlameEmitter()
      {
         super();
      }
      
      public function init() : void
      {
         counter = new Steady(64);
         var grp1:InitializerGroup = new InitializerGroup();
         grp1.addInitializer(new ImageClass(Dot,[1,14483456],true));
         grp1.addInitializer(new Position(new DiscZone(new Point(0,0),5,0)));
         grp1.addInitializer(new Lifetime(1,2));
         var grp2:InitializerGroup = new InitializerGroup();
         grp2.addInitializer(new ImageClass(Dot,[1,16755200],true));
         grp2.addInitializer(new Position(new DiscZone(new Point(0,0),3,0)));
         grp2.addInitializer(new Lifetime(0.8,1.5));
         var grp3:InitializerGroup = new InitializerGroup();
         grp3.addInitializer(new ImageClass(Dot,[1,16776960],true));
         grp3.addInitializer(new Position(new DiscZone(new Point(0,0),2,0)));
         grp3.addInitializer(new Lifetime(0.5,1));
         addInitializer(new ChooseInitializer([grp1,grp2,grp3]));
         addAction(new Age());
         addAction(new Move());
         addAction(new RandomDrift(2,0));
         addAction(new Accelerate(0,-10));
      }
   }
}

