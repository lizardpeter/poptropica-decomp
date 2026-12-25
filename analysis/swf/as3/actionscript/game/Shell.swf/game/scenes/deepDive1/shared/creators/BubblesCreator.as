package game.scenes.deepDive1.shared.creators
{
   import ash.core.Entity;
   import engine.group.Group;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.scenes.deepDive1.shared.components.Bubbles;
   import game.scenes.deepDive1.shared.systems.BubblesSystem;
   
   public class BubblesCreator
   {
      
      private var _player:Entity;
      
      private var _group:Group;
      
      private var _container:Sprite;
      
      public function BubblesCreator($group:Group, $player:Entity, $container:Sprite = null)
      {
         super();
         _group = $group;
         _player = $player;
         if($container == null)
         {
         }
         _container = $container;
      }
      
      public function CreateBubbleField($amount:int = 100, $width:Number = 500, $height:Number = 500, $debug:Boolean = false, $offsetX:Number = 0, $offsetY:Number = 0) : Entity
      {
         var bubbles:Entity = new Entity();
         bubbles.add(new Bubbles($amount,_container,$width,$height,_player,$debug,$offsetX,$offsetY));
         bubbles.add(new Sleep());
         _group.addEntity(bubbles);
         _group.addSystem(new BubblesSystem(),92);
         return bubbles;
      }
   }
}

