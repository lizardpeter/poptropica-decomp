package game.systems.entity.character.states.movieClip
{
   import ash.core.Entity;
   import game.components.timeline.Timeline;
   import game.systems.animation.FSMState;
   import game.util.TimelineUtils;
   
   public class MCState extends FSMState
   {
      
      public function MCState()
      {
         super();
      }
      
      public function get node() : MCStateNode
      {
         return MCStateNode(this._node);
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

