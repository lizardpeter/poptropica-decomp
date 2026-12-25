function moveCursorToEnd()
{
   startLength = fldScreen.length;
   startText = fldScreen.text;
   Selection.setSelection(fldScreen.length, fldScreen.length);
}
stop();
fldScreen.scroll = 20;
fldScreen.restrict = "^>";
pass = "fuzzybunny";
correctText = "\r...password accepted\rcommand> ";
wrongText = "\r...unknown password\renter password> ";
step = 0;
Selection.setFocus("fldScreen");
moveCursorToEnd();
screenHit.onPress = function()
{
   Selection.setFocus("fldScreen");
   moveCursorToEnd();
};
fldScreen.onChanged = function()
{
   if(this.length < startLength)
   {
      this.text += " ";
      moveCursorToEnd();
   }
   lastPos = this.text.lastIndexOf("\r") + 2;
   if(this.length - lastPos > 50)
   {
      this.text += "\r";
      moveCursorToEnd();
   }
};
var enterListener = new Object();
enterListener.onKeyDown = function()
{
   if(Key.isDown(13))
   {
      if(fldScreen.text == startText + pass)
      {
         fldScreen.text += correctText;
         moveCursorToEnd();
         pass = "launch rabbot";
         correctText = "\r...launch sequence initiated";
         wrongText = "\r...unknown command\rcommand> ";
         step++;
         if(step >= 2)
         {
            _parent.nextFrame();
         }
      }
      else
      {
         fldScreen.text += wrongText;
         moveCursorToEnd();
      }
   }
};
Key.addListener(enterListener);
