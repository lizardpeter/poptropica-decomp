package game.data.animation.entity.character
{
   import ash.core.Entity;
   import game.components.audio.HitAudio;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.timeline.Timeline;
   
   public class Climb extends Default
   {
      
      private const LABEL_CLIMB_UP:String = "climbUp";
      
      private const LABEL_CLIMB_MID:String = "climbMid";
      
      public function Climb()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/navigation/climb.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         switch(param2)
         {
            case "climbUp":
               climbUp(param1);
               break;
            case "climbMid":
               climbMid(param1);
         }
      }
      
      private function climbUp(param1:Entity) : void
      {
         var _loc2_:CharacterMotionControl = param1.get(CharacterMotionControl);
         var _loc3_:Timeline = Timeline(param1.get(Timeline));
         if(_loc2_ && _loc2_.climbingUp)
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
      
      private function climbMid(param1:Entity) : void
      {
         var _loc2_:CharacterMotionControl = param1.get(CharacterMotionControl);
         var _loc3_:Timeline = Timeline(param1.get(Timeline));
         if(_loc2_.climbingUp)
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
               _loc2_.action = "climb";
            }
         }
      }
      
      private function stopAudio(param1:Entity) : void
      {
         var _loc2_:HitAudio = param1.get(HitAudio);
         if(_loc2_ != null)
         {
            if(_loc2_.active)
            {
               _loc2_.active = false;
            }
         }
      }
   }
}

