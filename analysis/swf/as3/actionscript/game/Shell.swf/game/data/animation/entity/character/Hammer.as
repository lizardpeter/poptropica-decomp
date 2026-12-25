package game.data.animation.entity.character
{
   import ash.core.Entity;
   import game.components.entity.character.part.item.ItemMotion;
   import game.util.CharUtils;
   
   public class Hammer extends Default
   {
      
      public function Hammer()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/hammer.xml";
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         if(param2 == "beginning")
         {
            turnOffItemMotion(param1,true);
         }
         else if(param2 == "beginning")
         {
            turnOffItemMotion(param1,false);
         }
      }
      
      override protected function turnOffItemMotion(param1:Entity, param2:Boolean = true) : void
      {
         var _loc4_:ItemMotion = null;
         var _loc3_:Entity = CharUtils.getPart(param1,"item");
         if(_loc3_)
         {
            _loc4_ = _loc3_.get(ItemMotion);
            if(_loc4_)
            {
               if(param2)
               {
                  _loc4_.state = "";
               }
               else
               {
                  _loc4_.state = "shoulder";
               }
            }
         }
      }
   }
}

