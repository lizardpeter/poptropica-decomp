package game.scenes.examples.tiledScene
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scenes.examples.tiledScene.components.TilesAsset;
   import game.scenes.examples.tiledScene.components.TilesData;
   import game.scenes.examples.tiledScene.systems.TilesSystem;
   
   public class TiledGroup extends Group
   {
      
      private var _group:Group;
      
      private var _container:DisplayObjectContainer;
      
      public var tiledEntity:Entity;
      
      public function TiledGroup()
      {
         super();
      }
      
      public function setupGroup($group:Group, $container:DisplayObjectContainer) : void
      {
         trace("initializeing TiledGroup");
         super.addSystem(new TilesSystem(this),92);
         _group = $group;
         _container = $container;
         tiledEntity = new Entity();
         tiledEntity.add(new Id("tiles"));
         tiledEntity.add(new Spatial());
         tiledEntity.add(new Display(_container["tiledDisplay"]));
         tiledEntity.add(new TilesAsset(_container["tiledBuilding"] as MovieClip,100,100,300,300));
         tiledEntity.add(new TilesData());
         super.addEntity(tiledEntity);
      }
   }
}

