package game.data.text
{
   import game.data.display.EffectData;
   import game.util.DataUtils;
   
   public class TextStyleData
   {
      
      public static const DIALOG:String = "dialog";
      
      public static const CARD:String = "card";
      
      public static const POPUP:String = "popup";
      
      public static const UI:String = "ui";
      
      public var type:String;
      
      public var id:String;
      
      public var fontFamily:String;
      
      public var size:Number;
      
      public var color:uint;
      
      public var bold:Boolean;
      
      public var italic:Boolean;
      
      public var underline:Boolean;
      
      public var alignment:String;
      
      public var leading:Number;
      
      public var marginLeft:Number;
      
      public var marginRight:Number;
      
      public var indent:Number;
      
      public var letterSpacing:Number;
      
      public var verticalAlign:Boolean;
      
      public var hasShadow:Boolean;
      
      public var shadow:Object = {
         "alpha":0.15,
         "color":0,
         "offsetX":-1,
         "offsetY":2
      };
      
      public var effectData:EffectData;
      
      public function TextStyleData(param1:String, param2:String = null)
      {
         super();
         this.type = param1;
         this.id = param2;
      }
      
      public function addAttribute(param1:String, param2:String) : void
      {
         switch(param1)
         {
            case "fontfamily":
               this.fontFamily = DataUtils.getString(param2);
               break;
            case "align":
               this.alignment = DataUtils.getString(param2);
               break;
            case "size":
               this.size = DataUtils.getNumber(param2);
               break;
            case "color":
               this.color = DataUtils.getUint(param2.replace("#","0x"));
               break;
            case "bold":
               this.bold = DataUtils.getBoolean(param2);
               break;
            case "italic":
               this.italic = DataUtils.getBoolean(param2);
               break;
            case "underline":
               this.underline = DataUtils.getBoolean(param2);
               break;
            case "leading":
               this.leading = DataUtils.getNumber(param2);
               break;
            case "marginleft":
               this.marginLeft = DataUtils.getNumber(param2);
               break;
            case "marginright":
               this.marginRight = DataUtils.getNumber(param2);
               break;
            case "indent":
               this.indent = DataUtils.getNumber(param2);
               break;
            case "letterspacing":
               this.letterSpacing = DataUtils.getNumber(param2);
               break;
            case "verticalalign":
               this.verticalAlign = DataUtils.getBoolean(param2);
               break;
            case "shadow":
               this.hasShadow = true;
         }
      }
   }
}

