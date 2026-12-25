package game.components.entity.character
{
   import ash.core.Component;
   import ash.core.Entity;
   import game.data.character.part.ColorAspectData;
   import game.data.character.part.ColorableData;
   import game.data.character.part.SkinPartId;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class ColorSet extends Component
   {
      
      public static const DEFAULT_ID:String = "default";
      
      public var updateComplete:Signal;
      
      public var invalidate:Boolean;
      
      public var colorableClips:Vector.<ColorableData>;
      
      public var colorAspects:Vector.<ColorAspectData>;
      
      public var darkenPercent:Number = NaN;
      
      public function ColorSet()
      {
         super();
         colorAspects = new Vector.<ColorAspectData>();
         colorableClips = new Vector.<ColorableData>();
         updateComplete = new Signal(Entity);
      }
      
      public function addColorAspect(param1:SkinPartId, param2:String = "", param3:Number = NaN) : ColorAspectData
      {
         if(!DataUtils.validString(param2))
         {
            param2 = "default";
         }
         var _loc4_:ColorAspectData = getColorAspect(param2);
         if(_loc4_ == null)
         {
            _loc4_ = new ColorAspectData(param1,param2,param3);
            _loc4_._colorSet = this;
            _loc4_.invalidate = true;
            colorAspects.push(_loc4_);
         }
         else if(_loc4_.value != param3)
         {
            if(!isNaN(param3))
            {
               _loc4_.value = param3;
            }
            _loc4_.invalidate = true;
         }
         return _loc4_;
      }
      
      public function getColorAspect(param1:String = "") : ColorAspectData
      {
         var _loc3_:ColorAspectData = null;
         var _loc2_:int = 0;
         param1 = DataUtils.validString(param1) ? param1 : "default";
         _loc2_ = 0;
         while(_loc2_ < colorAspects.length)
         {
            _loc3_ = colorAspects[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function setColorAspect(param1:Number, param2:String = "") : ColorAspectData
      {
         param2 = DataUtils.validString(param2) ? param2 : "default";
         var _loc3_:ColorAspectData = getColorAspect(param2);
         if(_loc3_)
         {
            _loc3_.value = param1;
            _loc3_.invalidate = true;
         }
         return _loc3_;
      }
      
      public function getColorAspectLast() : ColorAspectData
      {
         if(colorAspects.length > 0)
         {
            return colorAspects[colorAspects.length - 1];
         }
         return null;
      }
      
      public function removeColorAspect(param1:ColorAspectData) : void
      {
         var _loc2_:int = 0;
         if(colorAspects.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < colorAspects.length)
            {
               if(colorAspects[_loc2_] == param1)
               {
                  colorAspects.splice(_loc2_,1);
                  return;
               }
               _loc2_++;
            }
         }
      }
   }
}

