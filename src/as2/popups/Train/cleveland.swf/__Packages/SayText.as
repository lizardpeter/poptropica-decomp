class SayText extends ClueObject
{
   static var NPC_SAY = 1;
   static var CHAR_SAY = 2;
   static var THINK_SAY = 3;
   function SayText(typeStr, txt)
   {
      super();
      this.myText = txt;
      if(typeStr == "npc")
      {
         this.myType = SayText.NPC_SAY;
      }
      else if(typeStr == "char")
      {
         this.myType = SayText.CHAR_SAY;
      }
      else if(typeStr == "thought")
      {
         this.myType = SayText.THINK_SAY;
      }
      else
      {
         _root.trc("Error in SayText XML Node");
      }
   }
   function getText()
   {
      return this.myText;
   }
   function getType()
   {
      return this.myType;
   }
}
