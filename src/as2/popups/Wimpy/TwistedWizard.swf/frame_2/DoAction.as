function winEvent()
{
   if(!gLaunchedFromGames)
   {
      _root.camera.scene.twistedWizardWin();
   }
   _root.closePopup();
}
function loseEvent()
{
   if(!gLaunchedFromGames)
   {
      _root.camera.scene.twistedWizardLose();
   }
   _root.closePopup();
}
var gGame = new TwistedWizard(this);
var gLaunchedFromGames = false;
if(_root.avatar.FunBrain_so.data.playingTwistedWizardFromGames)
{
   _root.char.avatar.FunBrain_so.data.playingTwistedWizardFromGames = false;
   _root.char.avatar.FunBrain_so.flush();
   gLaunchedFromGames = true;
   gGame.setEasyMode();
}
else if(_root.char.avatar.checkItem(_root.camera.scene.gameGuideNum))
{
   gGame.enableCheats();
}
gGame.addEventListener("Win", Delegate.create(this, winEvent));
gGame.addEventListener("Lose", Delegate.create(this, loseEvent));
Stage.scaleMode = "noScale";
