package game.scenes.examples.bounceMaster
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scenes.examples.bounceMaster.components.BounceMasterGameState;
   import game.scenes.examples.bounceMaster.systems.BounceMasterGameSystem;
   import game.systems.hit.ProximityHitSystem;
   import org.osflash.signals.Signal;
   
   public class BounceMasterGroup extends Group
   {
      
      private var _creator:BounceMasterCreator;
      
      private const STATE_ID:String = "bounceMasterGameState";
      
      public var gameOver:Signal;
      
      public function BounceMasterGroup()
      {
         super();
      }
      
      public function setupGroup(group:Group, container:DisplayObjectContainer, hud:DisplayObjectContainer, width:Number, height:Number) : void
      {
         _creator = new BounceMasterCreator();
         super.addSystem(new ProximityHitSystem(),14);
         super.addSystem(new BounceMasterGameSystem(this,container,_creator,width,height),12);
         var gameStateEntity:Entity = _creator.createGameState(hud,"bounceMasterGameState");
         this.gameOver = BounceMasterGameState(gameStateEntity.get(BounceMasterGameState)).gameOver;
         super.addEntity(gameStateEntity);
      }
      
      public function createCatcher(clip:MovieClip, followSpatial:Spatial) : void
      {
         super.addEntity(_creator.createCatcher(clip,followSpatial));
      }
      
      public function makeCatcher(entity:Entity, hitWidth:Number, hitHeight:Number) : void
      {
         _creator.makeCatcher(entity,hitWidth,hitHeight);
      }
      
      public function startGame() : void
      {
         var gameStateEntity:Entity = super.getEntityById("bounceMasterGameState");
         BounceMasterGameState(gameStateEntity.get(BounceMasterGameState)).gameActive = true;
      }
   }
}

