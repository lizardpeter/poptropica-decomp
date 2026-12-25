function pressNumber()
{
   if(fldEntry.length < 8)
   {
      if(fldEntry.length == 3)
      {
         fldEntry.text += "-";
      }
      fldEntry.text += this.sym;
   }
}
i = 0;
while(i <= 11)
{
   btn = this["btn" + i];
   btn.sym = i;
   if(i == 10)
   {
      btn.sym = "*";
   }
   else if(i == 11)
   {
      btn.sym = "#";
   }
   btn.onRelease = pressNumber;
   i++;
}
btnCancel.onRelease = function()
{
   fldEntry.text = "";
};
btnCall.onRelease = function()
{
   takeClick.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   dialedNum = fldEntry.text;
   fldEntry.text = "DIALING . . .";
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete onEnterFrame;
         if(dialedNum == "555-7383")
         {
            _root.camera.scene.validCall();
         }
         else
         {
            _root.camera.scene.invalidCall();
         }
         _root.popupBack.btnClose.onRelease();
      }
   };
};
