function startup()
{
   utils.SceneUtils.init(_root, this);
   utils.SceneUtils.addEventListener("CharLoadComplete", Delegate.create(this, loadGame));
   utils.SceneUtils.createSceneShell();
   LSO = SharedObject.getLocal("Char", "/");
}
function loadGame()
{
   _root.camera.scene.roomName = "Blimp Game";
   _root.camera.scene.roomNo = 1;
   _root.camera.scene.pauseGame = Delegate.create(this, pauseGame);
   _root.camera.scene.resumeGame = Delegate.create(this, resumeGame);
   gGame = new Game(_root, this.scene, this.level, LSO.data.BlimpGame_continue);
   LSO.data.BlimpGame_continue = false;
   LSO.flush();
}
function advanceLevel()
{
   if(this.level <= MAX_LEVEL)
   {
      this.level = Number(Number(this.level) + 1);
      return true;
   }
   return false;
}
function resetLevel()
{
   this.level = 0;
}
function pauseGame()
{
   gGame.pauseGame(true);
}
function resumeGame()
{
   gGame.pauseGame(false);
}
function start()
{
   gGame.start();
}
function reStart(easyMode)
{
   gGame.reStart(easyMode);
}
function gameContinue()
{
   LSO.data.BlimpGame_continue = true;
   LSO.flush();
   _root.camera.scene.char.loadScene("GlobalBlimpGame" + Number(this.level + 1));
}
function gameGiveUp()
{
   gGame.gameGiveUp();
}
var gGame;
var LSO;
var MAX_LEVEL = 4;
startup();
var level = 2;
