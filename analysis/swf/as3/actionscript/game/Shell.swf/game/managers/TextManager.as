package game.managers
{
   import engine.Manager;
   import flash.utils.Dictionary;
   import game.data.display.EffectData;
   import game.data.text.TextStyleData;
   import game.util.DataUtils;
   
   public class TextManager extends Manager
   {
      
      private static const XML_PATH:String = "style/";
      
      private const SHADOW:String = "shadow";
      
      private const EFFECT:String = "effect";
      
      private const COLOR:String = "color";
      
      private var _typeDict:Dictionary = new Dictionary();
      
      public function TextManager()
      {
         super();
      }
      
      override protected function construct() : void
      {
         super.construct();
      }
      
      public function getStyleData(param1:String, param2:String) : TextStyleData
      {
         var _loc3_:TextStyleData = null;
         if(_typeDict[param1] != null)
         {
            if(_typeDict[param1][param2] != null)
            {
               _loc3_ = _typeDict[param1][param2];
            }
         }
         else
         {
            trace("");
         }
         return _loc3_;
      }
      
      public function getStylesByType(param1:String) : Dictionary
      {
         if(_typeDict[param1] != null)
         {
            return _typeDict[param1];
         }
         return null;
      }
      
      public function parse(param1:XML) : void
      {
         var _loc4_:Dictionary = null;
         var _loc8_:Array = null;
         var _loc5_:String = null;
         var _loc6_:TextStyleData = null;
         var _loc7_:String = null;
         var _loc2_:Object = null;
         for each(var _loc10_:XML in param1.children())
         {
            _loc5_ = DataUtils.getString(_loc10_.attribute("id"));
            _loc4_ = _typeDict[_loc5_];
            if(_loc4_ == null)
            {
               _loc4_ = new Dictionary();
               _typeDict[_loc5_] = _loc4_;
            }
            for each(var _loc9_:XML in _loc10_.children())
            {
               _loc6_ = new TextStyleData(_loc5_);
               for each(var _loc12_:XML in _loc9_.children())
               {
                  _loc7_ = _loc12_.name().localName;
                  _loc6_.addAttribute(_loc7_,_loc12_);
                  if(_loc7_ == "shadow")
                  {
                     _loc2_ = {};
                     for each(var _loc3_:XML in _loc12_.children())
                     {
                        if(_loc3_.name().localName == "color")
                        {
                           _loc2_[_loc3_.name().localName] = DataUtils.getUint(_loc3_.replace("#","0x"));
                        }
                        else
                        {
                           _loc2_[_loc3_.name().localName] = DataUtils.getNumber(_loc3_);
                        }
                     }
                     _loc6_.shadow = _loc2_;
                  }
                  else if(_loc7_ == "effect")
                  {
                     _loc6_.effectData = new EffectData(_loc12_);
                  }
               }
               _loc8_ = DataUtils.getArray(_loc9_.attribute("id"));
               for each(var _loc11_:String in _loc8_)
               {
                  _loc11_ = _loc11_.replace(/[\s\r\n]*/gim,"");
                  _loc6_.id = _loc11_;
                  _loc4_[_loc11_] = _loc6_;
               }
            }
         }
      }
   }
}

