package game.data.character
{
   import game.util.DataUtils;
   
   public class LookParser
   {
      
      public function LookParser()
      {
         super();
      }
      
      public static function parseChar(param1:XML) : LookData
      {
         var _loc2_:LookData = new LookData();
         if(param1.hasOwnProperty("gender"))
         {
            _loc2_.applyAspect(new LookAspectData("gender",DataUtils.getString(param1.gender)));
         }
         if(param1.hasOwnProperty("skinColor"))
         {
            _loc2_.applyAspect(new LookAspectData("skinColor",DataUtils.getNumber(param1.skinColor)));
         }
         if(param1.hasOwnProperty("hairColor"))
         {
            _loc2_.applyAspect(new LookAspectData("hairColor",DataUtils.getNumber(param1.hairColor)));
         }
         if(param1.hasOwnProperty("eyeState"))
         {
            _loc2_.applyAspect(new LookAspectData("eyeState",DataUtils.getString(param1.eyeState)));
         }
         if(param1.hasOwnProperty("eyes"))
         {
            _loc2_.applyAspect(new LookAspectData("eyes",DataUtils.getString(param1.eyes)));
         }
         if(param1.hasOwnProperty("marks"))
         {
            _loc2_.applyAspect(new LookAspectData("marks",DataUtils.getString(param1.marks)));
         }
         if(param1.hasOwnProperty("mouth"))
         {
            _loc2_.applyAspect(new LookAspectData("mouth",DataUtils.getString(param1.mouth)));
         }
         if(param1.hasOwnProperty("facial"))
         {
            _loc2_.applyAspect(new LookAspectData("facial",DataUtils.getString(param1.facial)));
         }
         else
         {
            _loc2_.applyAspect(new LookAspectData("facial","empty"));
         }
         if(param1.hasOwnProperty("hair"))
         {
            _loc2_.applyAspect(new LookAspectData("hair",DataUtils.getString(param1.hair)));
         }
         if(param1.hasOwnProperty("pants"))
         {
            _loc2_.applyAspect(new LookAspectData("pants",DataUtils.getString(param1.pants)));
         }
         if(param1.hasOwnProperty("shirt"))
         {
            _loc2_.applyAspect(new LookAspectData("shirt",DataUtils.getString(param1.shirt)));
         }
         if(param1.hasOwnProperty("overpants"))
         {
            _loc2_.applyAspect(new LookAspectData("overpants",DataUtils.getString(param1.overpants)));
         }
         if(param1.hasOwnProperty("overshirt"))
         {
            _loc2_.applyAspect(new LookAspectData("overshirt",DataUtils.getString(param1.overshirt)));
         }
         if(param1.hasOwnProperty("item"))
         {
            _loc2_.applyAspect(new LookAspectData("item",DataUtils.getString(param1.item)));
         }
         if(param1.hasOwnProperty("item2"))
         {
            _loc2_.applyAspect(new LookAspectData("item2",DataUtils.getString(param1.item2)));
         }
         if(param1.hasOwnProperty("pack"))
         {
            _loc2_.applyAspect(new LookAspectData("pack",DataUtils.getString(param1.pack)));
         }
         if(param1.hasOwnProperty("body"))
         {
            _loc2_.applyAspect(new LookAspectData("body",DataUtils.getString(param1.body)));
         }
         if(param1.hasOwnProperty("head"))
         {
            _loc2_.applyAspect(new LookAspectData("head",DataUtils.getString(param1.head)));
         }
         if(param1.hasOwnProperty("hands"))
         {
            _loc2_.applyAspect(new LookAspectData("hand1",DataUtils.getString(param1.hands)));
            _loc2_.applyAspect(new LookAspectData("hand1",DataUtils.getString(param1.hands)));
         }
         else
         {
            if(param1.hasOwnProperty("hand1"))
            {
               _loc2_.applyAspect(new LookAspectData("hand1",DataUtils.getString(param1.hand1)));
            }
            if(param1.hasOwnProperty("hand1"))
            {
               _loc2_.applyAspect(new LookAspectData("hand1",DataUtils.getString(param1.hand2)));
            }
         }
         if(param1.hasOwnProperty("feet"))
         {
            _loc2_.applyAspect(new LookAspectData("foot1",DataUtils.getString(param1.feet)));
            _loc2_.applyAspect(new LookAspectData("foot2",DataUtils.getString(param1.feet)));
         }
         else
         {
            if(param1.hasOwnProperty("foot1"))
            {
               _loc2_.applyAspect(new LookAspectData("foot1",DataUtils.getString(param1.foot1)));
            }
            if(param1.hasOwnProperty("foot2"))
            {
               _loc2_.applyAspect(new LookAspectData("foot2",DataUtils.getString(param1.foot2)));
            }
         }
         if(param1.hasOwnProperty("body"))
         {
            _loc2_.applyAspect(new LookAspectData("body",DataUtils.getString(param1.body)));
         }
         if(param1.hasOwnProperty("head"))
         {
            _loc2_.applyAspect(new LookAspectData("head",DataUtils.getString(param1.head)));
         }
         if(param1.hasOwnProperty("hands"))
         {
            _loc2_.applyAspect(new LookAspectData("hand1",DataUtils.getString(param1.hands)));
            _loc2_.applyAspect(new LookAspectData("hand1",DataUtils.getString(param1.hands)));
         }
         else
         {
            if(param1.hasOwnProperty("hand1"))
            {
               _loc2_.applyAspect(new LookAspectData("hand1",DataUtils.getString(param1.hand1)));
            }
            if(param1.hasOwnProperty("hand1"))
            {
               _loc2_.applyAspect(new LookAspectData("hand1",DataUtils.getString(param1.hand2)));
            }
         }
         if(param1.hasOwnProperty("feet"))
         {
            _loc2_.applyAspect(new LookAspectData("foot1",DataUtils.getString(param1.feet)));
            _loc2_.applyAspect(new LookAspectData("foot2",DataUtils.getString(param1.feet)));
         }
         else
         {
            if(param1.hasOwnProperty("foot1"))
            {
               _loc2_.applyAspect(new LookAspectData("foot1",DataUtils.getString(param1.foot1)));
            }
            if(param1.hasOwnProperty("foot2"))
            {
               _loc2_.applyAspect(new LookAspectData("foot2",DataUtils.getString(param1.foot2)));
            }
         }
         return _loc2_;
      }
   }
}

