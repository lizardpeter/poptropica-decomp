package game.scenes.myth.grove.components
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   
   public class LavaComponent extends Component
   {
      
      public var position:Position;
      
      public var emitter:Emitter2D;
      
      public var pilar:MovieClip;
      
      public var minScale:int = 100;
      
      public var platformSpatial:Spatial;
      
      public function LavaComponent(clip:MovieClip, spatial:Spatial)
      {
         super();
         pilar = clip;
         pilar.height = minScale;
         platformSpatial = spatial;
      }
   }
}

