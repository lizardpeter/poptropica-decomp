class TextWriter extends MovieClip
{
   static var HILITE_COLOR = 170;
   static var FRAME_RATE = 31;
   static var NO_TOKEN = -1;
   static var ClueChar = "|";
   static var EmoteChar = "*";
   var textSpeed = 30;
   function TextWriter()
   {
      super();
   }
   function init(client)
   {
      this._visible = false;
      this.fldChat.text = "";
      this.user = client;
      this.timer = 0;
      this.tokenFormat = this.fldChat.getTextFormat();
      this.tokenFormat.color = TextWriter.HILITE_COLOR;
   }
   function doClear()
   {
      this.tokenStart = TextWriter.NO_TOKEN;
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
      this.tokenStart = TextWriter.NO_TOKEN;
      this.timer = 0;
      this.textStr = str;
      this.readPos = this.writePos = 0;
      this.fldChat.text = "";
      this.onEnterFrame = this.doTick;
   }
   function skipToEnd()
   {
      if(this.onEnterFrame == null)
      {
         return;
      }
      delete this.onEnterFrame;
      this.fldChat.text = "";
      this.writePos = this.readPos = 0;
      var _loc2_ = 0;
      var _loc4_ = this.textStr.length;
      var _loc3_ = undefined;
      while(this.readPos < _loc4_)
      {
         _loc3_ = this.textStr.charAt(this.readPos);
         if(_loc3_ == TextWriter.EmoteChar)
         {
            this.fldChat.text += this.textStr.slice(_loc2_, this.readPos);
            this.readPos++;
            this.readPos = this.textStr.indexOf(TextWriter.EmoteChar, this.readPos);
            _loc2_ = ++this.readPos;
            this.writePos = this.fldChat.length;
         }
         else if(_loc3_ == TextWriter.ClueChar)
         {
            this.fldChat.text += this.textStr.slice(_loc2_, this.readPos);
            this.writePos = this.fldChat.length;
            _loc2_ = this.readPos + 1;
            this.readPos = this.textStr.indexOf(TextWriter.ClueChar, _loc2_);
            this.fldChat.text += this.textStr.slice(_loc2_, this.readPos);
            _loc2_ = ++this.readPos;
            this.fldChat.setTextFormat(this.writePos, this.fldChat.length, this.tokenFormat);
            this.writePos = this.fldChat.length;
         }
         else
         {
            this.readPos++;
         }
      }
      this.fldChat.text += this.textStr.slice(_loc2_);
   }
   function doTick()
   {
      if(++this.timer * this.textSpeed < TextWriter.FRAME_RATE)
      {
         return;
      }
      this.timer -= TextWriter.FRAME_RATE / this.textSpeed;
      var _loc2_ = this.textStr.charAt(this.readPos);
      if(_loc2_ != TextWriter.ClueChar && _loc2_ != TextWriter.EmoteChar)
      {
         this.fldChat.replaceText(this.writePos, this.writePos + 1, _loc2_);
         if(this.tokenStart != TextWriter.NO_TOKEN)
         {
            this.fldChat.setTextFormat(this.writePos, this.tokenFormat);
         }
         this.readPos++;
         this.writePos++;
         this.user.doText(_loc2_);
      }
      else if(_loc2_ == TextWriter.EmoteChar)
      {
         this.doEmoteToken();
      }
      else if(this.tokenStart == TextWriter.NO_TOKEN)
      {
         this.tokenStart = ++this.readPos;
      }
      else
      {
         this.user.onToken(this.textStr.slice(this.tokenStart, this.readPos++), _loc2_);
         this.tokenStart = TextWriter.NO_TOKEN;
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
   function doEmoteToken()
   {
      this.readPos++;
      var _loc2_ = this.textStr.indexOf(TextWriter.EmoteChar, this.readPos);
      this.user.onToken(this.textStr.slice(this.readPos, _loc2_), TextWriter.EmoteChar);
      this.readPos = _loc2_ + 1;
   }
}
