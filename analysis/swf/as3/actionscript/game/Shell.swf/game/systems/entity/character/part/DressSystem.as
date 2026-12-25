package game.systems.entity.character.part
{
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.entity.Parent;
   import game.components.entity.character.part.pants.Dress;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.character.part.DressNode;
   import game.systems.GameSystem;
   
   public class DressSystem extends GameSystem
   {
      
      private var startScale:Point = new Point(1,1);
      
      private var minScale:Point = new Point();
      
      private var maxScale:Point = new Point();
      
      private var newScale:Point = new Point();
      
      public function DressSystem()
      {
         super(DressNode,updateNode);
         super._defaultPriority = 92;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
      }
      
      private function updateNode(param1:DressNode, param2:Number) : void
      {
         var _loc4_:Spatial = null;
         var _loc10_:Entity = param1.rig.getJoint("foot1");
         if(_loc10_ == null)
         {
            param1.entity.remove(Dress);
            return;
         }
         _loc4_ = param1.rig.getJoint("foot1").get(Spatial);
         var _loc6_:Spatial = param1.rig.getJoint("foot2").get(Spatial);
         var _loc3_:Spatial = param1.rig.getJoint("leg1").get(Spatial);
         var _loc7_:Spatial = param1.rig.getJoint("leg2").get(Spatial);
         minScale.setTo(startScale.x,startScale.y * 0.7);
         maxScale.setTo(startScale.x * 1.04,startScale.y);
         newScale.setTo(0,0);
         var _loc8_:Number = Math.abs(_loc4_.x - _loc6_.x) * 0.36;
         newScale.x = _loc8_ / 18.36 * startScale.x;
         if(newScale.x > maxScale.x)
         {
            newScale.x = maxScale.x;
         }
         else if(newScale.x < minScale.x)
         {
            newScale.x = minScale.x;
         }
         var _loc9_:Number = Math.max(Math.abs(_loc4_.y - _loc3_.y) * 0.36,Math.abs(_loc6_.y - _loc7_.y) * 0.36);
         newScale.y = _loc9_ / 24.7 * startScale.y;
         if(newScale.y > maxScale.y)
         {
            newScale.y = maxScale.y;
         }
         else if(newScale.y < minScale.y)
         {
            newScale.y = minScale.y;
         }
         var _loc5_:Motion = Parent(param1.entity.get(Parent)).parent.get(Motion);
         if(!_loc5_)
         {
            return;
         }
         if(_loc5_.velocity.length == 0)
         {
            param1.addition.rotation = 0;
         }
         else
         {
            param1.addition.rotation = -Math.abs(_loc5_.velocity.x * 0.01);
         }
      }
   }
}

