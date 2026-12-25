package game.data.animation.entity
{
   import game.data.character.LookData;
   import game.util.DataUtils;
   
   public class RigParser
   {
      
      public function RigParser()
      {
         super();
      }
      
      public function parse(param1:XML) : RigData
      {
         var _loc6_:int = 0;
         var _loc5_:XML = null;
         var _loc3_:PartRigData = null;
         var _loc2_:RigData = new RigData();
         _loc2_.type = DataUtils.getString(param1.attribute("beingType"));
         _loc2_.path = DataUtils.getString(param1.attribute("assetSource"));
         var _loc4_:XMLList = XML(param1.children()[0]).children();
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length())
         {
            _loc5_ = _loc4_[_loc6_];
            _loc3_ = new PartRigData();
            _loc3_.layer = _loc6_;
            _loc3_.id = DataUtils.getString(_loc5_.attribute("id"));
            if(_loc5_.hasOwnProperty("joint"))
            {
               _loc3_.jointId = DataUtils.getString(_loc5_.joint);
               _loc3_.animDriven = DataUtils.getBoolean(_loc5_.joint.attribute("animDriven"));
               _loc3_.ignoreRotation = DataUtils.getBoolean(_loc5_.joint.attribute("ignoreRotation"));
            }
            if(_loc5_.hasOwnProperty("partType"))
            {
               _loc3_.partType = DataUtils.getString(_loc5_.partType);
            }
            if(_loc5_.hasOwnProperty("isGraphic"))
            {
               _loc3_.isGraphic = DataUtils.getBoolean(_loc5_.isGraphic);
            }
            _loc2_.addPartData(_loc3_);
            _loc6_++;
         }
         return _loc2_;
      }
      
      public function parseWithLook(param1:XML, param2:LookData) : RigData
      {
         var _loc7_:int = 0;
         var _loc6_:XML = null;
         var _loc8_:String = null;
         var _loc9_:Boolean = false;
         var _loc4_:PartRigData = null;
         var _loc3_:RigData = new RigData();
         _loc3_.type = DataUtils.getString(param1.attribute("beingType"));
         _loc3_.path = DataUtils.getString(param1.attribute("assetSource"));
         var _loc5_:XMLList = XML(param1.children()[0]).children();
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length())
         {
            _loc6_ = _loc5_[_loc7_];
            _loc8_ = DataUtils.getString(_loc6_.attribute("id"));
            _loc9_ = DataUtils.getBoolean(_loc6_.attribute("optional"));
            if(!(_loc9_ && param2.getAspect(_loc8_) == null))
            {
               _loc4_ = new PartRigData();
               _loc4_.layer = _loc7_;
               _loc4_.id = _loc8_;
               if(_loc6_.hasOwnProperty("joint"))
               {
                  _loc4_.jointId = DataUtils.getString(_loc6_.joint);
                  _loc4_.animDriven = DataUtils.getBoolean(_loc6_.joint.attribute("animDriven"));
                  _loc4_.ignoreRotation = DataUtils.getBoolean(_loc6_.joint.attribute("ignoreRotation"));
               }
               if(_loc6_.hasOwnProperty("partType"))
               {
                  _loc4_.partType = DataUtils.getString(_loc6_.partType);
               }
               if(_loc6_.hasOwnProperty("isGraphic"))
               {
                  _loc4_.isGraphic = DataUtils.getBoolean(_loc6_.isGraphic);
               }
               _loc3_.addPartData(_loc4_);
            }
            _loc7_++;
         }
         return _loc3_;
      }
   }
}

