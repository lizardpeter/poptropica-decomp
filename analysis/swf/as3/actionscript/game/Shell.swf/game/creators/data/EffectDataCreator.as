package game.creators.data
{
   import fl.motion.ColorMatrix;
   import flash.filters.BevelFilter;
   import flash.filters.BlurFilter;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import game.util.DataUtils;
   
   public class EffectDataCreator
   {
      
      private static const dropShadowParams:Array = ["blurX","blurY","strength","quality","angle","distance","color","knockout","innerGlow","hideObject"];
      
      private static const blurParams:Array = ["blurX","blurY","quality"];
      
      private static const glowParams:Array = ["blurX","blurY","strength","quality","color","knockout","innerGlow"];
      
      private static const bevelParams:Array = ["blurX","blurY","strength","quality","shadow","highlight","angle","distance","knockout","type"];
      
      private static const adjustColorParams:Array = ["brightness","contrast","saturation","hue"];
      
      public function EffectDataCreator()
      {
         super();
      }
      
      public static function parseEffect(param1:XML, param2:String = "") : *
      {
         var _loc3_:* = undefined;
         var _loc10_:Array = null;
         var _loc4_:ColorMatrix = null;
         var _loc7_:* = null;
         var _loc11_:XMLList = null;
         var _loc5_:XML = null;
         var _loc9_:String = null;
         var _loc8_:* = undefined;
         var _loc6_:uint = 0;
         if(!DataUtils.validString(param2))
         {
            param2 = DataUtils.getString(param1.name);
         }
         if(DataUtils.validString(param2))
         {
            switch(param2)
            {
               case "adjustColorFilter":
                  _loc4_ = new ColorMatrix();
                  _loc4_.adjustBrightness(Number(param1.brightness));
                  _loc4_.adjustContrast(Number(param1.contrast));
                  _loc4_.adjustSaturation(Number(param1.saturation));
                  _loc4_.adjustHue(Number(param1.hue));
                  return new ColorMatrixFilter(_loc4_);
               case "dropShadow":
                  _loc3_ = new DropShadowFilter();
                  _loc10_ = dropShadowParams;
                  break;
               case "blur":
                  _loc3_ = new BlurFilter();
                  _loc10_ = blurParams;
                  break;
               case "glowFilter":
                  _loc3_ = new GlowFilter();
                  _loc10_ = glowParams;
                  break;
               case "bevelFilter":
                  _loc3_ = new BevelFilter();
                  _loc10_ = bevelParams;
                  break;
               default:
                  return null;
            }
            _loc11_ = param1.children();
            _loc6_ = 1;
            while(_loc6_ < _loc11_.length())
            {
               _loc5_ = _loc11_[_loc6_];
               _loc9_ = _loc5_.name();
               if(_loc9_ != "name")
               {
                  if(_loc10_.indexOf(_loc9_) != -1)
                  {
                     if(_loc9_ == "type")
                     {
                        _loc3_[_loc9_] = DataUtils.getString(_loc5_);
                     }
                     else if(_loc9_ == "knockout" || _loc9_ == "innerShadow" || _loc9_ == "hideObject")
                     {
                        _loc3_[_loc9_] = DataUtils.getBoolean(_loc5_);
                     }
                     else
                     {
                        _loc3_[_loc9_] = DataUtils.getNumber(_loc5_);
                     }
                  }
               }
               _loc6_++;
            }
         }
         return _loc3_;
      }
   }
}

