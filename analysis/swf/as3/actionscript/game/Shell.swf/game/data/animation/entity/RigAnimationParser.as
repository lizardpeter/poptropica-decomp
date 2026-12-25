package game.data.animation.entity
{
   import fl.motion.Motion;
   import game.util.DataUtils;
   
   public class RigAnimationParser
   {
      
      public function RigAnimationParser()
      {
         super();
      }
      
      public function parse(param1:XML) : RigAnimationData
      {
         var _loc3_:PartAnimationData = null;
         var _loc4_:Motion = null;
         var _loc6_:uint = 0;
         var _loc5_:XML = param1 as XML;
         var _loc7_:RigAnimationData = new RigAnimationData();
         _loc7_.name = DataUtils.getString(_loc5_.attribute("name"));
         _loc7_.noEnd = DataUtils.getBoolean(_loc5_.attribute("noEnd"));
         var _loc2_:XMLList = _loc5_.parts.children() as XMLList;
         _loc7_.duration = DataUtils.useNumber(_loc2_[0].attribute("duration"),0);
         _loc7_.frames = TimelineParser.parseXML(XML(_loc5_.events),_loc7_.duration);
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length())
         {
            _loc3_ = new PartAnimationData();
            _loc4_ = new Motion(_loc2_[_loc6_]);
            _loc3_.motion = _loc4_;
            _loc3_.name = DataUtils.getString(_loc2_[_loc6_].child(0).child(0).@instanceName);
            _loc3_.x = DataUtils.useNumber(_loc2_[_loc6_].child(0).child(0).@x,0);
            _loc3_.y = DataUtils.useNumber(_loc2_[_loc6_].child(0).child(0).@y,0);
            _loc3_.rotation = DataUtils.useNumber(_loc2_[_loc6_].child(0).child(0).@rotation,0);
            _loc3_.xScale = DataUtils.useNumber(_loc2_[_loc6_].child(0).child(0).@scaleX,1);
            _loc3_.yScale = DataUtils.useNumber(_loc2_[_loc6_].child(0).child(0).@scaleY,1);
            _loc3_.transformPoint = _loc4_.source.transformationPoint;
            _loc3_.dimensions = _loc4_.source.dimensions;
            _loc3_.createOffsets();
            _loc7_.addPart(_loc3_);
            _loc6_++;
         }
         return _loc7_;
      }
   }
}

