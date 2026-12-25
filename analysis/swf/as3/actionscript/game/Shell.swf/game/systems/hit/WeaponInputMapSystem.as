package game.systems.hit
{
   import ash.core.Engine;
   import game.components.hit.WeaponControl;
   import game.nodes.hit.WeaponInputControlNode;
   import game.systems.GameSystem;
   
   public class WeaponInputMapSystem extends GameSystem
   {
      
      public function WeaponInputMapSystem()
      {
         super(WeaponInputControlNode,updateNode);
      }
      
      public function updateNode(param1:WeaponInputControlNode, param2:Number) : void
      {
         var _loc3_:WeaponControl = param1.weaponControl;
         if(_loc3_.fire && inputIsUp(param1))
         {
            _loc3_.fire = false;
         }
         else if(!_loc3_.fire && inputIsDown(param1))
         {
            _loc3_.fire = true;
         }
      }
      
      private function inputIsUp(param1:WeaponInputControlNode) : Boolean
      {
         var _loc2_:Boolean = false;
         if(param1.weaponControlInput)
         {
            _loc2_ = param1.interaction.keyIsUp == param1.weaponControlInput.fireKey;
         }
         return !param1.interaction.isDown || _loc2_;
      }
      
      private function inputIsDown(param1:WeaponInputControlNode) : Boolean
      {
         var _loc2_:Boolean = false;
         if(param1.weaponControlInput)
         {
            _loc2_ = param1.interaction.keyIsDown == param1.weaponControlInput.fireKey;
         }
         return param1.interaction.isDown || _loc2_;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(WeaponInputControlNode);
         super.removeFromEngine(param1);
      }
   }
}

