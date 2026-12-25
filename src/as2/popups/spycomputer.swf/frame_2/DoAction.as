function moveCursorToEnd()
{
   startText = fldScreen.text;
   Selection.setFocus("fldScreen");
   Selection.setSelection(fldScreen.length, fldScreen.length);
}
stop();
fldScreen.scroll = 20;
pass = "LASER";
correctText = "\r...PASSCODE ACCEPTED\rENTER PASSCODE 2 > ";
wrongText = "\r...INVALID PASSCODE\rENTER PASSCODE 1 > ";
step = 1;
numLetters = 0;
startLength = fldScreen.length;
startText = fldScreen.text;
btnEnter.onRelease = function()
{
   if(fldScreen.text == startText + pass)
   {
      fldScreen.text += correctText;
      moveCursorToEnd();
      if(step == 1)
      {
         pass = "HAIR";
         correctText = "\r...PASSCODE ACCEPTED\rENTER PASSCODE 3 > ";
         wrongText = "\r...INVALID PASSCODE\rENTER PASSCODE 2 > ";
      }
      else if(step == 2)
      {
         pass = "REMOVAL";
         correctText = "\r...PASSCODE ACCEPTED\rTELEPORTER ONLINE... ";
         wrongText = "\r...INVALID PASSCODE\rENTER PASSCODE 3 > ";
      }
      else if(step == 3)
      {
         play();
         takeClick.onRollOver = function()
         {
         };
      }
      step++;
      greenScreen._alpha = 50;
      greenScreen.onEnterFrame = function()
      {
         if(this._alpha > 0)
         {
            this._alpha -= 10;
         }
         else
         {
            this._alpha = 0;
            delete this.onEnterFrame;
         }
      };
   }
   else
   {
      fldScreen.text += wrongText;
      moveCursorToEnd();
      redScreen._alpha = 50;
      redScreen.onEnterFrame = function()
      {
         if(this._alpha > 0)
         {
            this._alpha -= 10;
         }
         else
         {
            this._alpha = 0;
            delete this.onEnterFrame;
         }
      };
   }
   numLetters = 0;
};
