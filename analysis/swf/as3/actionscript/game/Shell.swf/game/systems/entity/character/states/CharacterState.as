package game.systems.entity.character.states
{
   import game.components.Viewport;
   import game.data.animation.Animation;
   import game.nodes.entity.character.CharacterStateNode;
   import game.systems.animation.FSMState;
   import game.util.ClassUtils;
   import org.osflash.signals.ISlot;
   
   public class CharacterState extends FSMState
   {
      
      public static const CLICK_DELAY:Number = 0.15;
      
      public static const JUMP:String = "jump";
      
      public static const CLIMB:String = "climb";
      
      public static const SWIM:String = "swim";
      
      public static const DIVE:String = "dive";
      
      public static const LAND:String = "land";
      
      public static const STAND:String = "stand";
      
      public static const WALK:String = "walk";
      
      public static const RUN:String = "run";
      
      public static const SKID:String = "skid";
      
      public static const DUCK:String = "duck";
      
      public static const FALL:String = "fall";
      
      public static const HURT:String = "hurt";
      
      public static const IDLE:String = "idle";
      
      public static const PUSH:String = "push";
      
      public function CharacterState()
      {
         super();
      }
      
      public function get node() : CharacterStateNode
      {
         return CharacterStateNode(super._node);
      }
      
      public function setViewport(param1:Viewport) : void
      {
      }
      
      public function mirror(param1:CharacterState) : CharacterState
      {
         return param1;
      }
      
      public function directionByVelocity() : void
      {
         if(node.motion.velocity.x > 0)
         {
            node.spatial.scaleX = -node.spatial.scale;
         }
         else if(node.motion.velocity.x < 0)
         {
            node.spatial.scaleX = node.spatial.scale;
         }
      }
      
      protected function resetMotion() : void
      {
         node.motion.maxVelocity.x = node.charMotionControl.maxVelocityX;
         node.motion.maxVelocity.y = node.charMotionControl.maxVelocityY;
         node.motion.friction.x = 0;
      }
      
      protected function setAnim(param1:Class, param2:Boolean = false) : void
      {
         var _loc3_:ISlot = null;
         if(node.primary != null)
         {
            node.primary.next = param1;
            if(param2)
            {
               _loc3_ = node.primary.ended.add(onEnd);
               _loc3_.params = [param1];
            }
         }
      }
      
      private function onEnd(param1:Animation, param2:Class) : void
      {
         if(node)
         {
            if(ClassUtils.getClassByObject(param1) == param2)
            {
               node.primary.ended.remove(onEnd);
               node.charMotionControl.animEnded = true;
            }
         }
      }
      
      protected function getCurrentAnim() : Class
      {
         return ClassUtils.getClassByObject(node.primary.current);
      }
      
      override public function exit() : void
      {
         if(node)
         {
            if(node.primary)
            {
               node.primary.ended.remove(onEnd);
            }
         }
         super.exit();
      }
   }
}

