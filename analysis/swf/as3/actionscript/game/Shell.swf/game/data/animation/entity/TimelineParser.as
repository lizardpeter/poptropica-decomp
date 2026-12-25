package game.data.animation.entity
{
   import game.data.animation.FrameData;
   import game.data.animation.FrameEvent;
   import game.util.DataUtils;
   
   public class TimelineParser
   {
      
      public function TimelineParser()
      {
         super();
      }
      
      public static function parseXML(param1:XML, param2:int) : Vector.<FrameData>
      {
         var _loc3_:FrameData = null;
         var _loc13_:FrameEvent = null;
         var _loc4_:XMLList = null;
         var _loc11_:XMLList = null;
         var _loc12_:* = undefined;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:Number = NaN;
         var _loc10_:XMLList = param1.children() as XMLList;
         var _loc5_:Vector.<FrameData> = new Vector.<FrameData>();
         var _loc6_:int = 0;
         while(_loc6_ < param2)
         {
            _loc3_ = new FrameData();
            _loc3_.index = _loc6_;
            _loc5_.push(_loc3_);
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc10_.length())
         {
            _loc7_ = Number(_loc10_[_loc6_].attribute("index"));
            _loc3_ = _loc5_[_loc7_];
            if(_loc10_[_loc6_].attribute("label"))
            {
               _loc3_.label = String(_loc10_[_loc6_].attribute("label"));
            }
            _loc4_ = _loc10_[_loc6_].children() as XMLList;
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length())
            {
               _loc13_ = new FrameEvent();
               _loc13_.args = [];
               if(_loc4_[_loc8_].attribute("method"))
               {
                  _loc13_.type = DataUtils.getString(_loc4_[_loc8_].attribute("method"));
               }
               _loc11_ = _loc4_[_loc8_].children() as XMLList;
               _loc9_ = 0;
               while(_loc9_ < _loc11_.length())
               {
                  _loc12_ = _loc11_[_loc9_];
                  if(!isNaN(Number(_loc12_)))
                  {
                     _loc13_.args.push(DataUtils.getNumber(_loc12_));
                  }
                  else
                  {
                     _loc13_.args.push(DataUtils.getString(_loc12_));
                  }
                  _loc9_++;
               }
               _loc3_.addEvent(_loc13_);
               _loc8_++;
            }
            _loc5_[_loc7_] = _loc3_;
            _loc6_++;
         }
         return _loc5_;
      }
   }
}

