package game.scenes.lands.shared.particles
{
   import engine.components.Display;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import org.flintparticles.common.activities.ActivityBase;
   import org.flintparticles.common.emitters.Emitter;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class FollowDisplay extends ActivityBase
   {
      
      private var _renderer:DisplayObject;
      
      private var display:Display;
      
      public function FollowDisplay(followDisplay:Display = null, renderer:DisplayObject = null)
      {
         super();
         this.display = followDisplay;
         this.renderer = renderer;
      }
      
      public function get renderer() : DisplayObject
      {
         return _renderer;
      }
      
      public function set renderer(value:DisplayObject) : void
      {
         _renderer = value;
      }
      
      override public function update(emitter:Emitter, time:Number) : void
      {
         var e:Emitter2D = Emitter2D(emitter);
         var p:Point = new Point(0,0);
         p = this.display.displayObject.localToGlobal(p);
         p = _renderer.globalToLocal(p);
         e.x = p.x;
         e.y = p.y;
      }
   }
}

