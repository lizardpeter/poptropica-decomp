class TextWriter2 extends MovieClip
{
   static var HILITE_COLOR = 170;
   static var FRAME_RATE = 31;
   static var NO_TOKEN = -1;
   static var ClueChar = "|";
   static var AnimateChar = "*";
   var textSpeed = 30;
   function TextWriter2()
   {
      super();
   }
   function init(client)
   {
      this.fldChat.text = "";
      this.user = client;
      this.timer = 0;
      this.tokenFormat = this.fldChat.getTextFormat();
      this.tokenFormat.color = TextWriter2.HILITE_COLOR;
   }
   function doClear()
   {
      this.tokenStart = TextWriter2.NO_TOKEN;
      this.timer = this.readPos = this.writePos = 0;
      this.textStr = this.fldChat.text = "";
   }
   function setString(str)
   {
      this.textStr = str;
      this.fldChat.text = "";
   }
   function beginText(str)
   {
      this.tokenStart = TextWriter2.NO_TOKEN;
      this.timer = 0;
      this.textStr = str;
      this.readPos = this.writePos = 0;
      this.fldChat.text = "";
      this.onEnterFrame = this.doTick;
   }
   function doTick()
   {
      if(++this.timer * this.textSpeed < TextWriter2.FRAME_RATE)
      {
         return;
      }
      this.timer -= TextWriter2.FRAME_RATE / this.textSpeed;
      var _loc2_ = this.textStr.charAt(this.readPos);
      if(_loc2_ != TextWriter2.ClueChar && _loc2_ != TextWriter2.AnimateChar)
      {
         this.fldChat.replaceText(this.writePos, this.writePos + 1, _loc2_);
         if(this.tokenStart != TextWriter2.NO_TOKEN)
         {
            this.fldChat.setTextFormat(this.writePos, this.tokenFormat);
         }
         this.readPos++;
         this.writePos++;
         this.user.doText(_loc2_);
      }
      else if(_loc2_ == TextWriter2.AnimateChar)
      {
         this.readPos++;
         this.user.startAnimation();
      }
      else if(this.tokenStart == TextWriter2.NO_TOKEN)
      {
         this.tokenStart = ++this.readPos;
         this.fldChat.text += "...";
         this.user.onTokenStart();
      }
      else
      {
         this.user.onTokenEnd(this.textStr.slice(this.tokenStart, this.readPos++), _loc2_);
         this.tokenStart = TextWriter2.NO_TOKEN;
      }
      if(this.readPos >= this.textStr.length)
      {
         delete this.onEnterFrame;
         this.user.onTextDone();
      }
   }
   function doPause()
   {
      delete this.onEnterFrame;
   }
   function doUnpause()
   {
      this.onEnterFrame = this.doTick;
   }
}
