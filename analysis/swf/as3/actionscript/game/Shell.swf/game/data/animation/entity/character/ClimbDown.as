package game.data.animation.entity.character
{
   import ash.core.Entity;
   import game.components.audio.HitAudio;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.timeline.Timeline;
   
   public class ClimbDown extends Default
   {
      
      private static const LABEL_CLIMB_END:String = "climbDown";
      
      public function ClimbDown()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/navigation/climbDown.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc3_:String = param2;
         if("climbDown" === _loc3_)
         {
            climbEnd(param1);
         }
      }
      
      private function climbEnd(param1:Entity) : void
      {
         var _loc2_:CharacterMotionControl = param1.get(CharacterMotionControl);
         var _loc3_:Timeline = Timeline(param1.get(Timeline));
         if(!_loc2_.climbingUp)
         {
            _loc3_.playing = true;
            playAudio(param1);
         }
         else
         {
            _loc3_.paused = true;
            stopAudio(param1);
         }
      }
      
      private function playAudio(param1:Entity) : void
      {
         var _loc2_:HitAudio = param1.get(HitAudio);
         if(_loc2_ != null)
         {
            if(!_loc2_.active)
            {
               _loc2_.active = true;
               _loc2_.action = "climbDown";
            }
         }
      }
      
      private function stopAudio(param1:Entity) : void
      {
         var _loc2_:HitAudio = param1.get(HitAudio);
         if(_loc2_.active)
         {
            _loc2_.active = false;
         }
      }
   }
}

