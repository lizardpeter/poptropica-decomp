package game.systems.entity.character.clipChar
{
   import ash.core.Entity;
   import game.components.timeline.Timeline;
   import game.nodes.entity.character.clipChar.MovieclipStateNode;
   import game.systems.animation.FSMState;
   import game.util.TimelineUtils;
   
   public class MovieclipState extends FSMState
   {
      
      public static const STAND:String = "stand";
      
      public static const RUN:String = "run";
      
      public static const JUMP:String = "jump";
      
      public static const WALK:String = "walk";
      
      public static const LAND:String = "land";
      
      public function MovieclipState()
      {
         super();
      }
      
      public function get node() : MovieclipStateNode
      {
         return MovieclipStateNode(super._node);
      }
      
      protected function setLabel(param1:String, param2:Boolean = true) : void
      {
         if(param2)
         {
            node.timeline.gotoAndPlay(param1);
         }
         else
         {
            node.timeline.gotoAndStop(param1);
         }
      }
      
      protected function setChildLabel(param1:String, param2:String, param3:Boolean = true) : void
      {
         var _loc5_:Timeline = null;
         var _loc4_:Entity = TimelineUtils.getChildClip(node.entity,param1);
         try
         {
            _loc5_ = _loc4_.get(Timeline);
            if(param3)
            {
               _loc5_.gotoAndPlay(param2);
            }
            else
            {
               _loc5_.gotoAndStop(param2);
            }
         }
         catch(error:Error)
         {
            trace("MovieclipState at: " + param1 + " ... Couldn\'t find a timeline on the child entity.");
         }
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
   }
}

