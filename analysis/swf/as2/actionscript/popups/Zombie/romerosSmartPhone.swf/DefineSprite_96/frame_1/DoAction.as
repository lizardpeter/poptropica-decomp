function updateEntry()
{
   entryTXT.text = "VIDEO DIARY ENTRY " + _parent.videoNum + "/4";
   _parent.timeBar.loadBar.gotoAndPlay(1);
   _parent.timeBar.resetTime();
   if(_parent.videoNum == 1)
   {
      buttonPrev._alpha = 50;
      buttonNext._alpha = 100;
      if(_parent.char3.avatar.skinColor == 6514591)
      {
         _parent.char3.avatar.changeSkinColor(15783342);
         _parent.char3.avatar.hairColor = 4471431;
         _parent.char3.avatar.setParts();
      }
   }
   else if(_parent.videoNum >= 4)
   {
      buttonNext._alpha = 50;
      buttonPrev._alpha = 100;
      if(_parent.char3.avatar.skinColor == 15783342)
      {
         _parent.char3.avatar.changeSkinColor(6514591);
         _parent.char3.avatar.hairColor = 4471431;
         _parent.char3.avatar.setParts();
      }
   }
   else
   {
      buttonPrev._alpha = 100;
      buttonNext._alpha = 100;
      if(_parent.char3.avatar.skinColor == 6514591)
      {
         _parent.char3.avatar.changeSkinColor(15783342);
         _parent.char3.avatar.hairColor = 12893362;
         _parent.char3.avatar.setParts();
      }
   }
   if(_parent.videoNum == 2)
   {
      _parent.char3.avatar.loadPart("item","z_smoothie");
   }
   else
   {
      _parent.char3.avatar.loadPart("item","");
   }
}
updateEntry();
buttonNext.onRelease = function()
{
   if(_parent.videoNum < 4)
   {
      _parent.videoNum = _parent.videoNum + 1;
      updateEntry();
   }
};
buttonPrev.onRelease = function()
{
   if(_parent.videoNum > 1)
   {
      _parent.videoNum = _parent.videoNum - 1;
      updateEntry();
   }
};
