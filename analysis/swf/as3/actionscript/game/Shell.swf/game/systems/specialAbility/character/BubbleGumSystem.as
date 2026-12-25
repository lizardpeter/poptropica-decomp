package game.systems.specialAbility.character
{
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import game.components.specialAbility.character.BubbleGum;
   import game.creators.entity.EmitterCreator;
   import game.nodes.specialAbility.character.BubbleGumNode;
   import game.systems.GameSystem;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class BubbleGumSystem extends GameSystem
   {
      
      public function BubbleGumSystem()
      {
         super(BubbleGumNode,updateNode);
         this._defaultPriority = 2;
      }
      
      private function updateNode(param1:BubbleGumNode, param2:Number) : void
      {
         var _loc3_:DisplayObjectContainer = null;
         var _loc4_:Class = null;
         var _loc6_:Object = null;
         var _loc7_:BubbleGum = param1.gum;
         var _loc5_:Spatial = param1.spatial;
         if(!_loc7_.popped)
         {
            if(_loc5_.scaleX < _loc7_.maxScale)
            {
               _loc5_.scaleX += 1 * param2;
               _loc5_.scaleY += 1 * param2;
            }
            else if(_loc7_.vy > _loc7_.maxHeight)
            {
               _loc7_.vy += _loc7_.ay;
               _loc7_.vx += _loc7_.ax;
               _loc5_.y += _loc7_.vy;
               _loc5_.x += _loc7_.vx;
            }
            else
            {
               _loc3_ = param1.display.displayObject.parent;
               if(param1.gum.particleClass)
               {
                  _loc4_ = param1.gum.particleClass;
                  _loc6_ = new _loc4_();
                  _loc6_.init();
                  EmitterCreator.create(group,_loc3_,_loc6_ as Emitter2D,_loc5_.x,_loc5_.y);
               }
               param1.entity.group.removeEntity(param1.entity);
            }
         }
      }
      
      private function popBubble(param1:BubbleGumNode) : void
      {
      }
   }
}

