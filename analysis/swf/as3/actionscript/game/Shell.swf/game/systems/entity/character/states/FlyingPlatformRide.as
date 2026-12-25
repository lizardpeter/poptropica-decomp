package game.systems.entity.character.states
{
   import game.components.motion.MotionTarget;
   import game.data.animation.entity.character.StandNinja;
   import game.util.CharUtils;
   
   public class FlyingPlatformRide extends FlyingPlatformState
   {
      
      public function FlyingPlatformRide()
      {
         super();
         super.type = "ride";
      }
      
      override public function start() : void
      {
         node.looperCollider.isHit = false;
         node.looperCollider.collisionType = null;
         setAnim(StandNinja);
         super.updateStage = updateRide;
      }
      
      override public function check() : Boolean
      {
         node.fsmControl.setState("hurt");
         return true;
      }
      
      override public function update(param1:Number) : void
      {
         super.update(param1);
         super.updateStage();
      }
      
      private function updateRide() : void
      {
         var _loc1_:MotionTarget = null;
         if(node.motionControl.moveToTarget)
         {
            _loc1_ = node.entity.get(MotionTarget);
            CharUtils.setDirection(node.entity,_loc1_.targetX > node.spatial.x);
         }
      }
   }
}

