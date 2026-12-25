package game.data.character
{
   import ash.core.Entity;
   import game.util.DataUtils;
   import game.util.SkinUtils;
   
   public class ExpressionData
   {
      
      public var pupilState:*;
      
      public var lookData:LookData;
      
      public function ExpressionData(param1:XML = null)
      {
         super();
         parse(param1);
      }
      
      public function parse(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.hasOwnProperty("pupilState"))
         {
            pupilState = DataUtils.getString(param1.pupilState);
         }
         lookData = LookParser.parseChar(param1);
      }
      
      public function toXML() : XML
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc1_:XML = <expression/>;
         if(pupilState != null)
         {
            _loc1_.appendChild(new XML("<pupilState>" + pupilState + "</pupilState>"));
         }
         _loc3_ = 0;
         while(_loc3_ < SkinUtils.LOOK_ASPECTS.length)
         {
            _loc2_ = SkinUtils.LOOK_ASPECTS[_loc3_];
            if(DataUtils.validString(lookData.getValue(_loc2_)))
            {
               _loc1_.appendChild(new XML("<" + _loc2_ + ">" + lookData.getValue(_loc2_) + "</" + _loc2_ + ">"));
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function duplicate() : ExpressionData
      {
         var _loc1_:ExpressionData = new ExpressionData();
         _loc1_.lookData = lookData.duplicate();
         _loc1_.pupilState = pupilState;
         return _loc1_;
      }
      
      public function applyExpression(param1:Entity) : void
      {
         var _loc2_:LookData = SkinUtils.getLook(param1,true);
         _loc2_.merge(lookData);
         SkinUtils.applyLook(param1,_loc2_,false);
         if(pupilState != null)
         {
            SkinUtils.setEyeStates(param1,_loc2_.getValue("eyeState"),pupilState,false);
         }
      }
   }
}

