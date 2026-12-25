package game.components.ui
{
   import ash.core.Component;
   import flash.display.Sprite;
   import flash.text.TextField;
   
   public class TextDisplay extends Component
   {
      
      public var queue:String = "";
      
      public var tf:TextField;
      
      public var delay:int = 0;
      
      public var wordWrap:Boolean = true;
      
      public var lineMax:int = 0;
      
      public var lineCharMax:int = 0;
      
      public var lineScroll:Boolean = true;
      
      public var hasCaret:Boolean = false;
      
      public var isCaretBlink:Boolean = true;
      
      public var caretDelay:int = 31;
      
      public var _deletes:int = 0;
      
      public var _duration:int = 0;
      
      public var _lines:Vector.<String>;
      
      public var _lineIndex:int = 0;
      
      public var _isFull:Boolean = false;
      
      public var _clear:Boolean = false;
      
      public var _caret:Sprite;
      
      public var _caretCounter:int = 0;
      
      public function TextDisplay()
      {
         super();
         _lines = new Vector.<String>();
         _lines.push(new String(""));
         tf = new TextField();
      }
      
      public function clear() : void
      {
         _clear = true;
      }
      
      public function deleteLine() : void
      {
         _deletes = _deletes + 1;
      }
   }
}

