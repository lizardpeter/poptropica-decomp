function setTrainiing()
{
   fldTraining.text = "";
   curIndex = 0;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 0)
      {
         basho.avatar.head.mouth.gotoAndStop("talk");
         nextChar = _root.ninjaTrainingText.charAt(curIndex);
         if(nextChar == "." || nextChar == "," || nextChar == ":" || nextChar == "!" || nextChar == "?")
         {
            wait = -10;
            basho.avatar.head.mouth.gotoAndStop(basho.avatar.mouthFrame);
         }
         fldTraining.text += nextChar;
         if(curIndex == _root.ninjaTrainingText.length)
         {
            endTraining();
         }
         curIndex++;
      }
   };
}
function endTraining()
{
   delete paper.onRelease;
   basho.avatar.head.mouth.gotoAndStop(basho.avatar.mouthFrame);
   btnContinue._visible = true;
   btnContinue._xscale = btnContinue._yscale = 0;
   onEnterFrame = function()
   {
      btnContinue._xscale = btnContinue._yscale += (100 - btnContinue._xscale) / 2;
   };
}
function loadTrainingItem(cardNum)
{
   card.loadMovie("items/item" + cardNum + ".swf");
}
stop();
basho._alpha = 100;
basho.avatar.head.mouth.gotoAndStop("talk");
btnContinue._visible = false;
btnContinue.onRollOver = _root.useArrow;
btnContinue.onRelease = function()
{
   _root.camera.scene.continueTraining();
   _root.closePopup();
};
paper.onRelease = function()
{
   fldTraining.text = _root.ninjaTrainingText;
   endTraining();
};
if(_root.ninjaTrainingItem)
{
   loadTrainingItem(_root.ninjaTrainingItem);
   _root.ninjaTrainingItem = null;
}
else
{
   card._visible = false;
   cardShadow._visible = false;
}
setTrainiing();
String;
