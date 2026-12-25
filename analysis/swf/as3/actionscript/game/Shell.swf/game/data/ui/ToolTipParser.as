package game.data.ui
{
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class ToolTipParser
   {
      
      public function ToolTipParser()
      {
         super();
      }
      
      public function parse(param1:XML) : Dictionary
      {
         var _loc4_:ToolTipData = null;
         var _loc3_:uint = 0;
         var _loc2_:Dictionary = new Dictionary();
         var _loc5_:XMLList = param1.children();
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length())
         {
            _loc4_ = parseToolTip(_loc5_[_loc3_]);
            _loc2_[_loc4_.type] = _loc4_;
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function parseToolTip(param1:XML) : ToolTipData
      {
         var _loc2_:ToolTipData = new ToolTipData();
         _loc2_.type = DataUtils.getString(param1.type);
         _loc2_.asset = DataUtils.getString(param1.asset);
         _loc2_.hotSpot = DataUtils.getPoint(param1.hotSpot[0]);
         _loc2_.transparentOnUp = DataUtils.getBoolean(param1.transparentOnUp);
         _loc2_.nativeCursor = DataUtils.getBoolean(param1.nativeCursor);
         _loc2_.dynamic = DataUtils.getBoolean(param1.dynamic);
         return _loc2_;
      }
   }
}

