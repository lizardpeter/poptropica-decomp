function startup()
{
   utils.SceneUtils.init(_root, this);
   utils.SceneUtils.addEventListener("CharLoadComplete", Delegate.create(this, loadGame));
   utils.SceneUtils.createSceneShell();
}
function loadGame()
{
   _root.camera.scene.roomName = "Dragon Battle";
   _root.camera.scene.roomNo = 459;
   _root.camera.scene.pauseGame = Delegate.create(this, pauseGame);
   _root.camera.scene.resumeGame = Delegate.create(this, resumeGame);
   gGame = new DragonBattle(_root, this.scene);
}
function pauseGame()
{
   gGame.pauseGame(true);
}
function resumeGame()
{
   gGame.pauseGame(false);
}
var gGame;
startup();
