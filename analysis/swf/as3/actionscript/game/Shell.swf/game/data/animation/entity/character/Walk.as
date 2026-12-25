package game.data.animation.entity.character
{
   import ash.core.Entity;
   import game.components.audio.HitAudio;
   import game.components.entity.collider.EmitterCollider;
   import game.components.hit.CurrentHit;
   import game.data.scene.hit.EmitterHitData;
   
   public class Walk extends Default
   {
      
      public function Walk()
      {
         super();
         super.apeXmlPath = "entity/character/animation/ape/navigation/walk.xml";
         super.characterXmlPath = "entity/character/animation/human/navigation/walk.xml";
         super.creatureXmlPath = "entity/character/animation/creature/navigation/walk.xml";
         super.horseXmlPath = "entity/character/animation/horse//walk.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         var _loc5_:EmitterHitData = null;
         var _loc4_:HitAudio = param1.get(HitAudio);
         var _loc3_:EmitterCollider = param1.get(EmitterCollider);
         var _loc6_:CurrentHit = param1.get(CurrentHit);
         if(_loc6_ != null)
         {
            if(_loc6_.hit)
            {
               _loc5_ = _loc6_.hit.get(EmitterHitData);
            }
         }
         if(_loc4_ != null)
         {
            if(param2 == "step")
            {
               _loc4_.active = true;
               _loc4_.action = "step";
            }
         }
         if(_loc3_)
         {
            if(param2 == "step")
            {
               _loc3_.setEmitterData(_loc5_,"step");
            }
         }
      }
   }
}

