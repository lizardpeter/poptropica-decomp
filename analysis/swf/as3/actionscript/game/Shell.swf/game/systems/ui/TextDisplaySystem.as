package game.systems.ui
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.ui.TextDisplay;
   import game.nodes.ui.TextDisplayNode;
   import game.util.EntityUtils;
   import game.util.StringUtil;
   
   public class TextDisplaySystem extends System
   {
      
      private static const CURSOR_BLINK_WAIT:uint = 100;
      
      private var _nodes:NodeList;
      
      private var _game:Engine;
      
      private var CURSOR_BLINK_WAIT:uint = 100;
      
      public function TextDisplaySystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(TextDisplayNode);
         _game = param1;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:TextDisplayNode = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            if(!EntityUtils.sleeping(_loc2_.entity))
            {
               updateNode(_loc2_);
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function updateNode(param1:TextDisplayNode) : void
      {
         var _loc2_:TextDisplay = param1.textDisplay;
         if(_loc2_.hasCaret)
         {
            if(!_loc2_._caret)
            {
               createCaret(param1);
            }
            if(_loc2_.isCaretBlink)
            {
               updateCaretBlink(param1);
            }
         }
         if(_loc2_._clear)
         {
            _loc2_.tf.text = "";
            _loc2_._lines.length = 0;
            _loc2_._lines.push("");
            _loc2_._lineIndex = 0;
            _loc2_._deletes = 0;
            _loc2_.queue = "";
            _loc2_._clear = false;
         }
         if(_loc2_._deletes > 0)
         {
            while(_loc2_._deletes > 0)
            {
               if(_loc2_.queue.length > 0)
               {
                  _loc2_.queue = StringUtil.removeLast(_loc2_.queue);
               }
               else
               {
                  _loc2_._lines[_loc2_._lineIndex] = StringUtil.removeLast(_loc2_._lines[_loc2_._lineIndex]);
                  _loc2_.tf.text = StringUtil.removeLast(_loc2_.tf.text);
                  if(_loc2_._lines[_loc2_._lineIndex].length == 0)
                  {
                     removeLine(_loc2_,_loc2_._lineIndex);
                     _loc2_._lineIndex = _loc2_._lineIndex > 0 ? _loc2_._lineIndex - 1 : 0;
                  }
                  updateCaretPosition(_loc2_);
                  _loc2_._isFull = false;
               }
               _loc2_._deletes--;
            }
         }
         if(_loc2_.queue.length > 0)
         {
            if(_loc2_.delay > 0)
            {
               _loc2_._duration--;
               if(_loc2_._duration <= 0)
               {
                  if(!checkForNewLine(_loc2_))
                  {
                     writeNextChar(_loc2_);
                  }
                  _loc2_._duration = _loc2_.delay;
               }
            }
            else
            {
               while(_loc2_.queue.length > 0)
               {
                  if(!checkForNewLine(_loc2_))
                  {
                     writeNextChar(_loc2_);
                  }
               }
            }
         }
      }
      
      private function writeNextChar(param1:TextDisplay) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = 0;
         if(!param1._isFull)
         {
            _loc3_ = param1.queue.charAt(0);
            param1.tf.text += _loc3_;
            _loc2_ = param1.tf.getLineIndexOfChar(param1.tf.text.length - 1);
            if(_loc2_ != param1._lineIndex)
            {
               param1.tf.text = StringUtil.removeLast(param1.tf.text);
               param1._isFull = !addLine(param1);
               writeNextChar(param1);
               return;
            }
            var _loc4_:int = param1._lineIndex;
            var _loc5_:String = param1._lines[_loc4_] + _loc3_;
            param1._lines[_loc4_] = _loc5_;
            param1.tf.setSelection(param1.tf.text.length,param1.tf.text.length);
            if(param1.hasCaret)
            {
               param1._caret.visible = true;
            }
         }
         param1.queue = StringUtil.removeFirst(param1.queue);
         if(param1.hasCaret)
         {
            updateCaretPosition(param1);
         }
      }
      
      private function checkForNewLine(param1:TextDisplay) : Boolean
      {
         var _loc2_:int = 0;
         if(param1.queue.length > 1 && param1.queue.substr(0,1) == "\n")
         {
            param1.queue = param1.queue.substring(1);
            if(!addLine(param1))
            {
               param1.queue = "";
            }
            return true;
         }
         if(param1.lineCharMax > 0)
         {
            _loc2_ = int(param1._lineIndex == 0 ? param1._lines[param1._lineIndex].length - 2 : param1._lines[param1._lineIndex].length);
            if(_loc2_ == param1.lineCharMax)
            {
               param1._isFull = !addLine(param1);
            }
         }
         return false;
      }
      
      private function addLine(param1:TextDisplay) : Boolean
      {
         var _loc2_:Boolean = false;
         if(param1.lineMax > 0 && param1._lines.length + 1 > param1.lineMax)
         {
            if(param1.lineScroll)
            {
               removeLine(param1,0);
               param1._lines.push("");
               param1.tf.text += "\n";
               _loc2_ = true;
            }
         }
         else
         {
            param1._lines.push("");
            param1.tf.text += "\n";
            _loc2_ = true;
         }
         param1._lineIndex = param1._lines.length - 1;
         return _loc2_;
      }
      
      private function removeLine(param1:TextDisplay, param2:int = -1) : void
      {
         if(param2 == -1)
         {
            param2 = param1._lineIndex;
         }
         param1._lines.splice(param2,1);
         reapplyLines(param1);
      }
      
      private function reapplyLines(param1:TextDisplay) : void
      {
         var _loc2_:int = 0;
         param1.tf.text = "";
         _loc2_ = 0;
         while(_loc2_ < param1._lines.length)
         {
            param1.tf.text += param1._lines[_loc2_];
            if(param1._lines.length != _loc2_ + 1)
            {
               param1.tf.text += "\n";
            }
            _loc2_++;
         }
      }
      
      private function updateCaretBlink(param1:TextDisplayNode) : void
      {
         param1.textDisplay._caretCounter--;
         if(param1.textDisplay._caretCounter < 0)
         {
            param1.textDisplay._caret.visible = param1.textDisplay._caret.visible ? false : true;
            param1.textDisplay._caretCounter = param1.textDisplay.caretDelay;
         }
      }
      
      private function updateCaretPosition(param1:TextDisplay) : void
      {
         var _loc2_:Rectangle = null;
         if(param1.hasCaret)
         {
            _loc2_ = param1.tf.getCharBoundaries(param1.tf.length - 1);
            param1._caret.x = Math.ceil(param1.tf.x + _loc2_.right);
            param1._caret.y = Math.ceil(param1.tf.y + _loc2_.top);
         }
      }
      
      private function createCaret(param1:TextDisplayNode) : void
      {
         param1.textDisplay._caret = new Sprite();
         param1.display.displayObject.addChild(param1.textDisplay._caret);
         param1.textDisplay._caret.graphics.beginFill(Number(param1.textDisplay.tf.defaultTextFormat.color));
         param1.textDisplay.tf.text += "|";
         var _loc2_:Rectangle = param1.textDisplay.tf.getCharBoundaries(0);
         param1.textDisplay._caret.graphics.drawRect(0,0,_loc2_.width / 2,_loc2_.height);
         param1.textDisplay.tf.text = StringUtil.removeLast(param1.textDisplay.tf.text);
         param1.textDisplay._caret.graphics.endFill();
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(TextDisplayNode);
         _nodes = null;
      }
   }
}

