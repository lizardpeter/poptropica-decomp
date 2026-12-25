package game.scenes.viking.shared.balanceGame
{
   import ash.core.Entity;
   import engine.components.Motion;
   import game.systems.GameSystem;
   
   public class BalanceGameSystem extends GameSystem
   {
      
      private var player:Entity;
      
      private var playerDelta:Number = 0;
      
      public function BalanceGameSystem()
      {
         super(BalanceSegementNode,nodeUpdate,nodeAdd);
         this._defaultPriority = 10;
      }
      
      public function nodeAdd(node:BalanceSegementNode) : void
      {
         this.player = node.entity.group.shellApi.player;
      }
      
      public function nodeUpdate(node:BalanceSegementNode, time:Number) : void
      {
         var tilt:Number = NaN;
         var pMotion:Motion = null;
         var tiltChange:Number = NaN;
         var t:Number = NaN;
         if(node.balance.tilting)
         {
            tilt = node.balance.findTotalTilt();
            if(Math.abs(tilt) < node.balance.tiltLimit)
            {
               if(Math.abs(tilt) > node.balance.warningLimit)
               {
                  node.balance.warningSignal.dispatch(true);
               }
               else
               {
                  node.balance.warningSignal.dispatch(false);
               }
               pMotion = player.get(Motion);
               playerDelta = pMotion.velocity.x;
               tiltChange = 0;
               if(playerDelta > 0)
               {
                  tiltChange = -node.balance.tiltSpeed;
               }
               else if(playerDelta < 0)
               {
                  tiltChange = node.balance.tiltSpeed;
               }
               else
               {
                  t = tilt > 0 ? 1 : -1;
                  tiltChange = t * node.balance.tiltSpeed * 0.7;
               }
               node.balance.addTiltForce(tiltChange);
            }
            else
            {
               node.balance.stopTilt();
               node.balance.failSignal.dispatch();
            }
         }
         else
         {
            node.balance.stopTilt();
         }
      }
   }
}

