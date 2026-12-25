class flextnet.components.FrameRate extends mx.core.UIComponent
{
   var avg_display;
   var boundingBox_mc;
   var cmp;
   var container_mc;
   var createEmptyMovieClip;
   var createLabel;
   var display;
   var getStyle;
   var invalidate;
   var setStyle;
   static var symbolName = "FrameRate";
   static var symbolOwner = flextnet.components.FrameRate;
   static var version = "1.3.0.0";
   var className = "FrameRate";
   var lastTime = 0;
   var totalElapsed = 0;
   var frameCount = 0;
   var __showAverage = false;
   var __decimalPlaces = 2;
   function FrameRate()
   {
      super();
   }
   function init()
   {
      super.init();
      this.boundingBox_mc._visible = false;
      this.boundingBox_mc._width = 0;
      this.boundingBox_mc._height = 0;
   }
   function createChildren()
   {
      this.display = this.createLabel("display_txt",0,"0");
      this.display.autoSize = "left";
      this.display.selectable = false;
      this.container_mc = this.createEmptyMovieClip("cnter",2);
      this.container_mc.cmp = this;
      this.container_mc.onEnterFrame = function()
      {
         this.cmp.updateScene();
      };
      this.avg_display = this.createLabel("avg_display_txt",1,"");
      this.avg_display.autoSize = "left";
      this.avg_display.selectable = false;
      this.size();
   }
   function updateScene()
   {
      var _loc6_ = getTimer();
      var _loc4_ = _loc6_ - this.lastTime;
      this.lastTime = _loc6_;
      this.avg_display._visible = this.__showAverage;
      var _loc7_;
      var _loc2_;
      var _loc3_;
      var _loc5_;
      if(_loc4_ != 0)
      {
         _loc7_ = 1000 / _loc4_;
         _loc2_ = Math.pow(10,this.__decimalPlaces);
         _loc3_ = Math.round(_loc7_ * _loc2_) / _loc2_;
         this.display.text = _loc3_;
         this.totalElapsed += _loc4_;
         this.frameCount = this.frameCount + 1;
         if(this.__showAverage)
         {
            _loc5_ = this.totalElapsed / this.frameCount;
            _loc5_ = 1000 / _loc5_;
            _loc3_ = Math.round(_loc5_ * _loc2_) / _loc2_;
            this.avg_display.text = _loc3_;
            this.avg_display._y = this.display._y + this.display._height;
         }
      }
   }
   function draw()
   {
      super.draw();
   }
   function size()
   {
      super.size();
      this.invalidate();
   }
   function reset()
   {
      this.totalElapsed = 0;
      this.frameCount = 0;
   }
   function set showAverage(val)
   {
      this.__showAverage = val;
      this.avg_display._visible = val;
   }
   function get showAverage()
   {
      return this.__showAverage;
   }
   function set decimalPlaces(val)
   {
      this.__decimalPlaces = Math.floor(Math.max(val,0));
      this.__decimalPlaces = Math.min(this.__decimalPlaces,4);
   }
   function get decimalPlaces()
   {
      return this.__decimalPlaces;
   }
   function set font_Size(val)
   {
      if(val >= 8 && val <= 96)
      {
         this.setStyle("fontSize",val);
      }
   }
   function get font_Size()
   {
      return this.getStyle("fontSize");
   }
   function set font_Color(val)
   {
      this.setStyle("color",val);
   }
   function get font_Color()
   {
      return this.getStyle("color");
   }
   function set font_Family(val)
   {
      this.setStyle("fontFamily",val);
   }
   function get font_Family()
   {
      return this.getStyle("fontFamily");
   }
   function set font_Weight(val)
   {
      this.setStyle("fontWeight",val);
   }
   function get font_Weight()
   {
      return this.getStyle("fontWeight");
   }
   function set embed_Fonts(val)
   {
      this.setStyle("embedFonts",val);
   }
   function get embed_Fonts()
   {
      return this.getStyle("embedFonts");
   }
}
