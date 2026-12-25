package game.data.scene
{
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class CameraLayerParser
   {
      
      public function CameraLayerParser()
      {
         super();
      }
      
      public function parse(param1:XMLList, param2:Array, param3:Array) : Dictionary
      {
         var _loc11_:XML = null;
         var _loc8_:CameraLayerData = null;
         var _loc13_:Number = NaN;
         var _loc12_:String = null;
         var _loc10_:String = null;
         var _loc5_:uint = 0;
         var _loc4_:XMLList = param1.children();
         var _loc7_:Dictionary = new Dictionary();
         var _loc6_:Number = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length())
         {
            _loc11_ = _loc4_[_loc5_];
            _loc12_ = DataUtils.getString(_loc11_.asset);
            _loc10_ = DataUtils.getString(_loc11_.attribute("id"));
            if(_loc10_ == null && _loc12_ != null)
            {
               _loc10_ = _loc12_.slice(0,_loc12_.length - 4);
            }
            _loc8_ = new CameraLayerData();
            _loc8_.asset = _loc12_;
            _loc8_.rate = DataUtils.getNumber(_loc11_.rate);
            _loc8_.id = _loc10_;
            _loc8_.hit = DataUtils.useBoolean(_loc11_.attribute("hit"),false);
            _loc8_.autoScale = DataUtils.useBoolean(_loc11_.attribute("autoScale"),true);
            _loc8_.matchViewportSize = DataUtils.useBoolean(_loc11_.attribute("matchViewportSize"),false);
            _loc8_.bitmap = DataUtils.useBoolean(_loc11_.attribute("bitmap"),!_loc8_.hit);
            _loc8_.offsetX = DataUtils.useNumber(_loc11_.offsetX,0);
            _loc8_.offsetY = DataUtils.useNumber(_loc11_.offsetY,0);
            _loc8_.width = DataUtils.useNumber(_loc11_.width,NaN);
            _loc8_.height = DataUtils.useNumber(_loc11_.height,NaN);
            _loc8_.wrapX = DataUtils.useNumber(_loc11_.wrapX,0);
            _loc8_.wrapY = DataUtils.useNumber(_loc11_.wrapY,0);
            _loc8_.event = DataUtils.useString(_loc11_.attribute("event"),"default");
            _loc8_.elementsToBitmap = DataUtils.getArray(_loc11_.elementsToBitmap);
            _loc8_.absoluteFilePaths = DataUtils.useBoolean(_loc11_.asset.attribute("absoluteFilePaths"),false);
            _loc8_.tileSize = DataUtils.useNumber(_loc11_.tileSize,512);
            _loc8_.condition = DataUtils.getString(_loc11_.condition.attribute("type"));
            _loc8_.conditionValue = DataUtils.getString(_loc11_.condition);
            _loc8_.autoStart = DataUtils.useBoolean(_loc11_.autoStart,false);
            _loc8_.subGroup = DataUtils.useString(_loc11_.subGroup,null);
            _loc8_.align = DataUtils.useBoolean(_loc11_.align,true);
            _loc8_.motionRate = DataUtils.useNumber(_loc11_.motionRate,0);
            if(_loc8_.conditionValue != null)
            {
               if(_loc8_.conditionValue.indexOf(",") > -1)
               {
                  _loc8_.conditionValue = _loc8_.conditionValue.split(",");
               }
            }
            _loc13_ = DataUtils.getNumber(_loc11_.zIndex);
            if(_loc7_[_loc8_.id] == null)
            {
               _loc7_[_loc8_.id] = new Dictionary();
               if(isNaN(_loc13_))
               {
                  _loc13_ = _loc6_;
               }
            }
            else
            {
               var _loc15_:int = 0;
               var _loc14_:* = _loc7_[_loc8_.id];
               for(var _loc9_:String in _loc14_)
               {
                  _loc13_ = Number(CameraLayerData(_loc7_[_loc8_.id][_loc9_]).zIndex);
               }
            }
            _loc8_.zIndex = _loc13_;
            _loc6_ = _loc13_ + 1;
            _loc7_[_loc8_.id][_loc8_.event] = _loc8_;
            if(_loc8_.asset != null)
            {
               if(_loc8_.absoluteFilePaths)
               {
                  param3.push(_loc8_.asset);
               }
               else
               {
                  param2.push(_loc8_.asset);
               }
            }
            _loc5_++;
         }
         return _loc7_;
      }
   }
}

