package game.ui.toolTips
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.group.UIView;
   import flash.display.DisplayObjectContainer;
   import flash.filters.DropShadowFilter;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import game.components.ui.ToolTip;
   import game.data.text.TextStyleData;
   import game.data.ui.ToolTipData;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.TextUtils;
   
   public class ToolTipView extends UIView
   {
      
      private static const BASE_TEXT_MARGIN:int = 14;
      
      private var _toolTipData:Dictionary;
      
      private var filterMobile:DropShadowFilter = new DropShadowFilter(0,0,16777215,1,3,3,12,3);
      
      public function ToolTipView(param1:DisplayObjectContainer = null, param2:Dictionary = null)
      {
         super(param1);
         _toolTipData = param2;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function loadToolTipAsset(param1:Entity) : void
      {
         var _loc3_:ToolTip = param1.get(ToolTip);
         var _loc2_:ToolTipData = _toolTipData[_loc3_.type];
         _loc3_.loadingAsset = true;
         super.shellApi.loadFile(super.shellApi.assetPrefix + _loc2_.asset,toolTipLoaded,param1);
      }
      
      private function toolTipLoaded(param1:DisplayObjectContainer, param2:Entity) : void
      {
         if(param2.get(Display) == null)
         {
            trace(this," :: ERROR :: toolTipLoaded : failed to retrive asset.");
            return;
         }
         param2.get(Display).displayObject = super.groupContainer.addChild(param1);
         param2.get(Display).alpha = 0;
         var _loc5_:ToolTip = param2.get(ToolTip);
         _loc5_.loadingAsset = false;
         var _loc3_:SpatialOffset = param2.get(SpatialOffset);
         if(_loc3_ == null)
         {
            _loc3_ = new SpatialOffset();
            param2.add(_loc3_);
         }
         var _loc4_:Spatial = param2.get(Spatial);
         _loc3_.x -= param1.width * 0.5 * (_loc4_.scaleX + _loc3_.scaleX);
         _loc3_.y -= param1.height * 0.5 * (_loc4_.scaleY + _loc3_.scaleY);
         if(DataUtils.validString(_loc5_.label))
         {
            addLabel(param1,_loc5_.label,super.shellApi.textManager.getStyleData("ui","tooltip"),"topCenter");
         }
         param1.mouseEnabled = false;
         param1.mouseChildren = false;
      }
      
      public function addLabel(param1:DisplayObjectContainer, param2:String, param3:TextStyleData = null, param4:String = "") : void
      {
         var _loc5_:TextField = new TextField();
         if(param3)
         {
            TextUtils.applyStyle(param3,_loc5_);
         }
         _loc5_.embedFonts = true;
         _loc5_.antiAliasType = "normal";
         _loc5_.text = param2;
         _loc5_.autoSize = "center";
         _loc5_.x = 0;
         _loc5_.y = 0;
         var _loc6_:Number = param1.width / param1.scaleX - _loc5_.width;
         var _loc7_:Number = param1.height / param1.scaleY - _loc5_.height;
         _loc5_.x = _loc6_ * 0.5;
         _loc5_.y = _loc7_ * 0.5;
         _loc5_.y = param1.y - _loc5_.height;
         _loc5_.filters = [filterMobile];
         if(_loc5_.filters.length > 0 && PlatformUtils.isMobileOS)
         {
            super.convertToBitmapSprite(_loc5_,param1,false,2);
            _loc5_.filters = null;
         }
         else
         {
            param1.addChild(_loc5_);
         }
      }
   }
}

