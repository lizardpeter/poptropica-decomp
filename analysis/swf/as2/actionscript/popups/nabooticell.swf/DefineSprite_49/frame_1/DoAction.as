function pressNum()
{
   delete onEnterFrame;
   numDigits++;
   if(numDigits <= 7)
   {
      screenText += this.num;
      fldScreen.text = screenText;
   }
}
function pressCall()
{
   fldScreen.text = "dialing...";
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 60)
      {
         screenNumber = Number(screenText);
         if(screenText == "5556789")
         {
            fldScreen.text = "ringing...";
         }
         else if(screenText == "911" || screenText == "2417")
         {
            char.avatar.facialFrame = "policeman";
            char.avatar.overpantsFrame = "policeman";
            char.avatar.setParts();
            char.avatar.savePartsToSO();
            closeGame();
         }
         else if(screenText == "1225")
         {
            char.avatar.facialFrame = "santa";
            char.avatar.itemFrame = "bag";
            char.avatar.setParts();
            char.avatar.savePartsToSO();
            closeGame();
         }
         else if(screenText == "411" || screenText == "0101")
         {
            char.avatar.hairFrame = "fm15";
            char.avatar.setParts();
            char.avatar.savePartsToSO();
            closeGame();
         }
         else if(screenText == "1337")
         {
            char.avatar.mouthFrame = "nerd";
            char.avatar.marksFrame = "acne";
            char.avatar.facialFrame = "nerd";
            char.avatar.shirtFrame = "nerd";
            char.avatar.pantsFrame = "nerd";
            char.avatar.setParts();
            char.avatar.savePartsToSO();
            closeGame();
         }
         else
         {
            fldScreen.text = "invalid #";
         }
      }
      else if(wait == 120)
      {
         if(screenText == "5556789")
         {
            delete onEnterFrame;
            if(_root.desc == "Pyramid1" && !char.avatar.checkEvent("calledVince"))
            {
               if(char.avatar.checkItem(80))
               {
                  _root.camera.scene.phoneCall();
               }
               else
               {
                  _root.manualSay(char,"I don\'t want to draw\nattention to myself!");
               }
               closeGame();
            }
            else
            {
               grow();
            }
         }
         else
         {
            resetScreen();
         }
      }
   };
}
function pressHangup()
{
   resetScreen();
}
function resetScreen()
{
   delete onEnterFrame;
   screenText = "";
   fldScreen.text = screenText;
   numDigits = 0;
}
function grow()
{
   textBubble._xscale = textBubble._yscale = 0;
   textBubble._visible = true;
   textBubble.wait = 0;
   textBubble.onEnterFrame = function()
   {
      this._xscale = this._yscale += (100 - this._xscale) / 4;
      this.wait++;
      if(this.wait > 120)
      {
         shrink();
      }
   };
}
function shrink()
{
   textBubble.onEnterFrame = function()
   {
      this._xscale = this._yscale += (- this._xscale) / 4;
      this.wait++;
      if(this._xscale <= 1)
      {
         delete this.onEnterFrame;
         this._visible = false;
         resetScreen();
      }
   };
}
function closeGame()
{
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
}
resetScreen();
textBubble._visible = false;
char = _root.camera.scene.char;
i = 0;
while(i <= 9)
{
   btn = this["btn" + i];
   btn.num = i;
   btn.onPress = pressNum;
   i++;
}
btnCall.onPress = pressCall;
btnHangup.onPress = pressHangup;
