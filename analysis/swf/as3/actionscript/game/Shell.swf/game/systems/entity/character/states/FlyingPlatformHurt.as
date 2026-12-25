package game.systems.entity.character.states
{
   import game.data.animation.entity.character.Hurt;
   
   public class FlyingPlatformHurt extends FlyingPlatformState
   {
      
      public function FlyingPlatformHurt()
      {
         super();
         super.type = "hurt";
      }
      
      override public function start() : void
      {
         node.looperCollider.isHit = false;
         node.looperCollider.collisionType = null;
         setAnim(Hurt,false);
         node.timeline.handleLabel("ending",returnToStand,false);
         node.flyingPlatformHealth.playerHit = true;
      }
      
      private function returnToStand() : void
      {
         if(node.flyingPlatformHealth.calculateHits())
         {
            node.flyingPlatformHealth.handleLose();
         }
         else
         {
            node.timeline.removeLabelHandler(returnToStand);
            node.fsmControl.setState("ride");
         }
      }
      
      override public function check() : Boolean
      {
         node.fsmControl.setState("hurt");
         return true;
      }
   }
}

