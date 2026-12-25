package game.scenes.carnival.shared.game3d.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import game.scenes.carnival.shared.game3d.geom.Shape3D;
   import org.osflash.signals.Signal;
   
   public class Hit3D extends Component
   {
      
      public var shape:Shape3D;
      
      public var hitType:int;
      
      public var hitCheck:int;
      
      public var onHit:Signal;
      
      public function Hit3D(shape:Shape3D, code:int = 0, check:int = 0)
      {
         super();
         this.onHit = new Signal(Entity,Entity);
         this.shape = shape;
         this.hitType = code;
         this.hitCheck = check;
      }
   }
}

