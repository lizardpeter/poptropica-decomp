package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class FocusTileComponent extends Component
   {
      
      public var tile:LandTile;
      
      public var type:TileType;
      
      public var tileMap:TileMap;
      
      public var enabled:Boolean;
      
      public function FocusTileComponent()
      {
         super();
      }
   }
}

