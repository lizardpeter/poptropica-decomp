package game.data.character.part
{
   import game.components.entity.character.ColorSet;
   import game.util.ColorUtil;
   
   public class ColorAspectData
   {
      
      public var skinPartId:SkinPartId;
      
      public var id:String;
      
      public var _colorSet:ColorSet;
      
      private var _value:Number;
      
      private var _previousValue:Number;
      
      private var _invalidate:Boolean = false;
      
      private var _parentColor:ColorAspectData;
      
      public var childrenColors:Vector.<ColorAspectData>;
      
      public function ColorAspectData(param1:SkinPartId, param2:String = "", param3:Number = NaN)
      {
         super();
         this.skinPartId = param1;
         this.id = param2;
         if(!isNaN(param3))
         {
            _value = param3;
         }
         childrenColors = new Vector.<ColorAspectData>();
      }
      
      public function get value() : Number
      {
         return _value;
      }
      
      public function set value(param1:Number) : void
      {
         _previousValue = _value;
         _value = param1;
      }
      
      public function get previousValue() : Number
      {
         return _previousValue;
      }
      
      public function get invalidate() : Boolean
      {
         return _invalidate;
      }
      
      public function set invalidate(param1:Boolean) : void
      {
         _invalidate = param1;
         if(param1)
         {
            if(_colorSet)
            {
               _colorSet.invalidate = true;
            }
         }
      }
      
      public function get parentColor() : ColorAspectData
      {
         return _parentColor;
      }
      
      public function set parentColor(param1:ColorAspectData) : void
      {
         _parentColor = param1;
         if(param1 != null)
         {
            if(param1.childrenColors == null)
            {
               param1.childrenColors = new Vector.<ColorAspectData>();
            }
            param1.childrenColors.push(this);
         }
      }
      
      public function addChildColor(param1:ColorAspectData) : ColorAspectData
      {
         param1.parentColor = this;
         return param1;
      }
      
      public function getAdjustedColor(param1:Number = NaN) : Number
      {
         if(isNaN(param1))
         {
            if(!isNaN(_colorSet.darkenPercent))
            {
               return ColorUtil.darkenColor(this.value,_colorSet.darkenPercent);
            }
            return this.value;
         }
         return ColorUtil.darkenColor(this.value,param1);
      }
      
      public function remove() : void
      {
         var _loc1_:ColorAspectData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(_parentColor)
         {
            _loc2_ = _parentColor.childrenColors.indexOf(this);
            if(_loc2_ != -1)
            {
               _parentColor.childrenColors.splice(_loc2_,1);
            }
         }
         if(childrenColors)
         {
            _loc3_ = childrenColors.length - 1;
            while(_loc3_ != -1)
            {
               _loc1_ = childrenColors[_loc3_];
               _loc1_.invalidate = true;
               if(_loc1_.skinPartId.equals(this.skinPartId))
               {
                  _loc1_.remove();
               }
               else
               {
                  _loc1_.parentColor = null;
                  _loc1_.revertValue();
               }
               _loc3_--;
            }
         }
         _colorSet.invalidate = true;
         _colorSet.removeColorAspect(this);
         childrenColors = null;
      }
      
      public function revertValue() : void
      {
         if(!isNaN(_previousValue))
         {
            _value = _previousValue;
         }
      }
   }
}

