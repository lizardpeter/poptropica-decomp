package game.scenes.con2.shared.turnBased
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   
   public class TurnBasedGroup extends Group
   {
      
      protected var container:DisplayObjectContainer;
      
      protected var players:Vector.<Entity>;
      
      protected var currentPlayer:Entity;
      
      protected var index:uint;
      
      private const GROUP_ID:String = "turnBaseGroup";
      
      public function TurnBasedGroup(container:DisplayObjectContainer)
      {
         super();
         this.container = container;
         this.players = new Vector.<Entity>();
         this.index = 0;
         this.id = "turnBaseGroup";
      }
      
      public function start() : void
      {
      }
      
      protected function nextTurn() : void
      {
      }
      
      protected function result() : void
      {
      }
      
      public function addPlayer(entity:Entity = null, id:String = "") : void
      {
         var userControlled:Boolean = false;
         if(!entity)
         {
            entity = new Entity();
         }
         if(!entity.has(Id))
         {
            entity.add(new Id(id));
         }
         if(!entity.has(TurnBasePlayer))
         {
            userControlled = false;
            if(entity.get(Id).id == "player")
            {
               userControlled = true;
            }
            entity.add(new TurnBasePlayer(userControlled));
         }
         parent.addEntity(entity);
         players.push(entity);
      }
      
      public function getPlayerById(id:String) : Entity
      {
         for each(var entity:Entity in players)
         {
            if(entity.get(Id).id == id)
            {
               return entity;
            }
         }
         return null;
      }
   }
}

