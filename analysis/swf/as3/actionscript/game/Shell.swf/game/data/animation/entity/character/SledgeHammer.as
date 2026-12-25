package game.data.animation.entity.character
{
   import ash.core.Entity;
   
   public class SledgeHammer extends Default
   {
      
      private const LABEL_STOP:String = "stop";
      
      public function SledgeHammer()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/sledgeHammer.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         if(param2 == "beginning")
         {
            super.turnOffItemMotion(param1,true);
         }
         else if(param2 == "ending")
         {
            super.turnOffItemMotion(param1,false);
         }
      }
   }
}

