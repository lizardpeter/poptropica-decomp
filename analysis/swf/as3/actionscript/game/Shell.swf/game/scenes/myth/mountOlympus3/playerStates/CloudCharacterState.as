package game.scenes.myth.mountOlympus3.playerStates
{
   import engine.util.Command;
   import game.data.animation.Animation;
   import game.scenes.myth.mountOlympus3.nodes.CloudCharacterStateNode;
   import game.systems.animation.FSMState;
   import game.util.ClassUtils;
   
   public class CloudCharacterState extends FSMState
   {
      
      public static const ATTACK:String = "cloudAttack";
      
      public static const STAND:String = "cloudStand";
      
      public static const HURT:String = "cloudHurt";
      
      public static const STATES:Vector.<String> = new <String>["cloudStand","cloudAttack","cloudHurt"];
      
      private var _timer:Number = 0;
      
      private const MAX_TIME:Number = 0.5;
      
      private const SPEED_MIN:int = 100;
      
      private const SPEED_MAX:int = 800;
      
      private const MIN_DIST:int = 60;
      
      private const MID_DIST:int = 120;
      
      private const MAX_DIST:int = 300;
      
      public function CloudCharacterState()
      {
         super();
      }
      
      public function get node() : CloudCharacterStateNode
      {
         return CloudCharacterStateNode(super._node);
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
      
      protected function setAnim(animClass:Class, listendForEnd:Boolean = false) : void
      {
         node.primary.next = animClass;
         if(listendForEnd)
         {
            node.charMotionControl.animEnded = false;
            node.primary.ended.add(Command.create(onEnd,animClass));
         }
      }
      
      private function onEnd(anim:Animation, animClass:Class) : void
      {
         if(ClassUtils.getClassByObject(anim) == animClass)
         {
            node.primary.ended.remove(Command.create(onEnd,animClass));
            node.charMotionControl.animEnded = true;
         }
      }
      
      protected function getCurrentAnim() : Class
      {
         return ClassUtils.getClassByObject(node.primary.current);
      }
   }
}

