package game.util
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.data.text.TextStyleData;
   
   public class TextUtils
   {
      
      public function TextUtils()
      {
         super();
      }
      
      public static function convertText(param1:TextField, param2:TextFormat, param3:String = "") : TextField
      {
         var _loc4_:TextField = TextUtils.refreshText(param1);
         _loc4_.embedFonts = true;
         _loc4_.defaultTextFormat = param2;
         if(!DataUtils.validString(param3))
         {
            param3 = "";
         }
         _loc4_.text = param3 != "" ? param3 : param1.text;
         return _loc4_;
      }
      
      public static function refreshText(param1:TextField, param2:String = "") : TextField
      {
         var _loc3_:TextField = null;
         if(param1)
         {
            _loc3_ = cloneTextField(param1,param2);
            DisplayUtils.swap(_loc3_,param1);
            return _loc3_;
         }
         trace("TextUtils :: WARNING :: refreshText() : TextField given was null");
         return param1;
      }
      
      public static function cloneTextField(param1:TextField, param2:String = "") : TextField
      {
         var _loc3_:TextField = new TextField();
         _loc3_.alpha = param1.alpha;
         _loc3_.alwaysShowSelection = param1.alwaysShowSelection;
         _loc3_.antiAliasType = param1.antiAliasType;
         _loc3_.autoSize = param1.autoSize;
         _loc3_.background = param1.background;
         _loc3_.backgroundColor = param1.backgroundColor;
         _loc3_.border = param1.border;
         _loc3_.borderColor = param1.borderColor;
         _loc3_.condenseWhite = param1.condenseWhite;
         _loc3_.displayAsPassword = param1.displayAsPassword;
         _loc3_.embedFonts = true;
         _loc3_.filters = param1.filters;
         _loc3_.gridFitType = param1.gridFitType;
         _loc3_.height = param1.height;
         _loc3_.htmlText = param1.htmlText;
         _loc3_.mask = param1.mask;
         _loc3_.maxChars = param1.maxChars;
         _loc3_.mouseEnabled = param1.mouseEnabled;
         _loc3_.mouseWheelEnabled = param1.mouseWheelEnabled;
         _loc3_.multiline = param1.multiline;
         _loc3_.name = param1.name;
         _loc3_.restrict = param1.restrict;
         _loc3_.rotation = param1.rotation;
         _loc3_.scrollH = param1.scrollH;
         _loc3_.scrollRect = param1.scrollRect;
         _loc3_.scrollV = param1.scrollV;
         _loc3_.selectable = param1.selectable;
         _loc3_.sharpness = param1.sharpness;
         _loc3_.styleSheet = param1.styleSheet;
         _loc3_.text = param1.text;
         _loc3_.textColor = param1.textColor;
         _loc3_.thickness = param1.thickness;
         _loc3_.transform = param1.transform;
         _loc3_.type = param1.type;
         _loc3_.useRichTextClipboard = param1.useRichTextClipboard;
         _loc3_.visible = param1.visible;
         _loc3_.width = param1.width;
         _loc3_.wordWrap = param1.wordWrap;
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         var _loc5_:TextFormat = param1.defaultTextFormat;
         var _loc4_:TextFormat = TextUtils.cloneTextFormat(_loc5_);
         if(param2)
         {
            _loc4_.font = param2;
         }
         _loc3_.setTextFormat(_loc4_);
         _loc3_.defaultTextFormat = _loc4_;
         return _loc3_;
      }
      
      public static function cloneTextFormat(param1:TextFormat) : TextFormat
      {
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.align = param1.align;
         _loc2_.blockIndent = param1.blockIndent;
         _loc2_.bold = param1.bold;
         _loc2_.bullet = param1.bullet;
         _loc2_.color = param1.color;
         _loc2_.font = param1.font;
         _loc2_.indent = param1.indent;
         _loc2_.italic = param1.italic;
         _loc2_.kerning = param1.kerning;
         _loc2_.leading = param1.leading;
         _loc2_.leftMargin = param1.leftMargin;
         _loc2_.letterSpacing = param1.letterSpacing;
         _loc2_.rightMargin = param1.rightMargin;
         _loc2_.size = param1.size;
         _loc2_.tabStops = param1.tabStops;
         _loc2_.target = param1.target;
         _loc2_.underline = param1.underline;
         _loc2_.url = param1.url;
         return _loc2_;
      }
      
      public static function addShadow(param1:TextField, param2:Number = 0.15, param3:Number = 0, param4:Number = -1, param5:Number = 2) : TextField
      {
         var _loc8_:int = 0;
         var _loc7_:TextField = TextUtils.cloneTextField(param1);
         var _loc6_:DisplayObjectContainer = param1.parent;
         if(_loc6_)
         {
            _loc8_ = _loc6_.getChildIndex(param1);
            _loc6_.addChildAt(_loc7_,_loc8_);
         }
         _loc7_.textColor = param3;
         _loc7_.defaultTextFormat.color = param3;
         _loc7_.x += param4;
         _loc7_.y += param5;
         _loc7_.blendMode = "layer";
         _loc7_.embedFonts = true;
         _loc7_.alpha = param2;
         _loc7_.selectable = false;
         _loc7_.mouseEnabled = false;
         return _loc7_;
      }
      
      public static function verticalAlignTextField(param1:TextField) : void
      {
         param1.y += Math.round((param1.height - param1.textHeight) / 2);
      }
      
      public static function formatAsBlock(param1:String, param2:Number = 30) : String
      {
         var _loc3_:String = null;
         var _loc7_:uint = 0;
         var _loc4_:uint = Math.ceil(param1.length / param2);
         var _loc8_:uint = Math.floor(param1.length / _loc4_);
         var _loc5_:String = "";
         var _loc6_:* = 0;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc3_ = param1.charAt(_loc7_);
            var _temp_1:* = uint(Number(_loc6_) + 1);
            _loc6_++;
            if(_temp_1 >= _loc8_ && _loc3_ == " ")
            {
               _loc6_ = 0;
               _loc3_ = "\n";
            }
            else if(_loc6_ >= _loc8_ && _loc3_ == "-")
            {
               _loc6_ = 0;
               _loc3_ = "-\n";
            }
            _loc5_ += _loc3_;
            _loc7_++;
         }
         return _loc5_;
      }
      
      public static function applyStyle(param1:TextStyleData, param2:TextField) : void
      {
         var _loc3_:TextFormat = null;
         if(param1)
         {
            _loc3_ = param2.getTextFormat();
            if(param1.alignment != null)
            {
               _loc3_.align = param1.alignment;
            }
            if(param1.fontFamily != null && param1.fontFamily != "")
            {
               _loc3_.font = param1.fontFamily;
            }
            if(!isNaN(param1.color))
            {
               _loc3_.color = param1.color;
            }
            if(!isNaN(param1.size))
            {
               _loc3_.size = param1.size;
            }
            if(param1.bold)
            {
               _loc3_.bold = param1.bold;
            }
            if(param1.italic)
            {
               _loc3_.italic = param1.italic;
            }
            if(param1.underline)
            {
               _loc3_.underline = param1.underline;
            }
            if(!isNaN(param1.leading))
            {
               _loc3_.leading = param1.leading;
            }
            if(!isNaN(param1.letterSpacing))
            {
               _loc3_.letterSpacing = param1.letterSpacing;
            }
            if(!isNaN(param1.indent))
            {
               _loc3_.indent = param1.indent;
            }
            if(!isNaN(param1.marginLeft))
            {
               _loc3_.leftMargin = param1.marginLeft;
            }
            if(!isNaN(param1.marginRight))
            {
               _loc3_.rightMargin = param1.marginRight;
            }
            if(param1.hasShadow)
            {
               addShadow(param2,param1.shadow["alpha"],param1.shadow["color"],param1.shadow["offsetX"],param1.shadow["offsetY"]);
            }
            if(param1.effectData && param1.effectData.filters.length > 0)
            {
               param2.filters = param1.effectData.filters;
            }
            param2.setTextFormat(_loc3_);
            param2.defaultTextFormat = _loc3_;
            param2.embedFonts = true;
            if(param1.verticalAlign)
            {
               verticalAlignTextField(param2);
            }
         }
         else if(param2)
         {
            trace("STYLE DATA WAS NULL: " + param2.name);
         }
         else
         {
            trace("STYLE DATA WAS NULL");
         }
      }
   }
}

