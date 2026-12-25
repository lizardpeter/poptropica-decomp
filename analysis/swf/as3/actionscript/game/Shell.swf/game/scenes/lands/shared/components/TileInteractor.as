package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import game.scenes.lands.shared.classes.TileSelector;
   import game.scenes.lands.shared.classes.TileTypeSpecial;
   import org.osflash.signals.Signal;
   
   public class TileInteractor extends Component
   {
      
      public var target:TileSelector;
      
      public var onInteracted:Signal = new Signal(Entity,TileTypeSpecial);
      
      public function TileInteractor(target:TileSelector)
      {
         super();
         this.target = target;
      }
   }
}

