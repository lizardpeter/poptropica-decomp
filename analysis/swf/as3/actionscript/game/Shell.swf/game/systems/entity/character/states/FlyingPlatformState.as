package game.systems.entity.character.states
{
   import engine.util.Command;
   import game.data.animation.Animation;
   import game.nodes.entity.character.FlyingPlatformStateNode;
   import game.systems.animation.FSMState;
   import game.util.ClassUtils;
   
   public class FlyingPlatformState extends FSMState
   {
      
      public static const HURT:String = "hurt";
      
      public static const RIDE:String = "ride";
      
      public static const STATES:Vector.<String> = new <String>["hurt","ride"];
      
      public function FlyingPlatformState()
      {
         super();
      }
      
      public function get node() : FlyingPlatformStateNode
      {
         return FlyingPlatformStateNode(super._node);
      }
      
      protected function setAnim(param1:Class, param2:Boolean = true) : void
      {
         node.primary.next = param1;
         if(param2)
         {
            node.primary.ended.add(Command.create(onEnd,param1));
         }
      }
      
      private function onEnd(param1:Animation, param2:Class) : void
      {
         if(ClassUtils.getClassByObject(param1) == param2)
         {
            node.primary.ended.remove(Command.create(onEnd,param2));
            node.charMotionControl.animEnded = true;
         }
      }
      
      protected function getCurrentAnim() : Class
      {
         return ClassUtils.getClassByObject(node.primary.current);
      }
   }
}

