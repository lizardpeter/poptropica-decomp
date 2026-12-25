package game.scenes.lands.shared.particles
{
   import engine.components.Display;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.initializers.ColorsInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.AccelerateToMouse;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   
   public class GlitterEffect extends Emitter2D
   {
      
      private var _display:DisplayObject;
      
      public function GlitterEffect(displayObject:DisplayObject, followObj:Display)
      {
         super();
         this.addActivity(new FollowDisplay(followObj,displayObject));
         this.useInternalTick = true;
         _display = displayObject;
      }
      
      public function init() : void
      {
         this.counter = new Steady(16);
         super.addInitializer(new ImageClass(Dot,[2],true));
         super.addInitializer(new Position(new EllipseZone(new Point(0,-20),10,10)));
         super.addInitializer(new Velocity(new EllipseZone(new Point(0,0),50,50)));
         super.addInitializer(new ColorsInit([16777215,8966143]));
         super.addInitializer(new ScaleImageInit(0.5,1));
         super.addInitializer(new Lifetime(2));
         super.addAction(new Age());
         super.addAction(new Move());
         super.addAction(new Fade(0.8,0));
         super.addAction(new AccelerateToMouse(1000,_display));
      }
      
      public function setGlitterColors(colors:Array) : void
      {
         var colorInit:ColorsInit = null;
         var i:int = 0;
         for(i = this.initializers.length - 1; i >= 0; )
         {
            colorInit = this.initializers[i] as ColorsInit;
            if(colorInit != null)
            {
               colorInit.colors = colors;
               return;
            }
            i--;
         }
      }
   }
}

