function loadTrade()
{
   this.tradeClip = _root.createEmptyMovieClip("TradeClip", _root.popupBackDepth - 13);
   this.tradeClip.loadMovie("scenes/islandTrade/tradeInterface.swf");
   _global.gTradeUser = this;
}
function makeCrew(t, id, price)
{
   if(_global.TradeGame.player.hasCrew(id) == false)
   {
      t.targetFunction = function()
      {
         if(_global.TradeGame.player.gold < price)
         {
            t.a3 = "You cannot afford\nto hire me.";
         }
         else
         {
            t.a3 = "Aye Aye, Captain!\nI'll meet you at the ship.";
            t.askFunction3 = function()
            {
               _root.TradeClip.buyCrew(id, price);
               this.talkyText = this.a3;
               this.interaction = "phrase";
            };
         }
      };
   }
   else
   {
      t._visible = false;
   }
}
function tradeReady()
{
   _root.nextFrame();
}
function startup()
{
   utils.SceneUtils.init(_root, this);
   utils.SceneUtils.addEventListener("CharLoadComplete", mx.utils.Delegate.create(this, loadTradeInterface));
   utils.SceneUtils.createSceneShell();
}
function loadTradeInterface()
{
   loadTrade();
}
function tradeReady(gameData)
{
   _root.camera.scene.pauseGame = mx.utils.Delegate.create(this, pauseGame);
   _root.camera.scene.resumeGame = mx.utils.Delegate.create(this, resumeGame);
   _root.camera.scene.roomNo = 307;
   startBattleMap(gameData);
}
function pauseGame()
{
   BattleMap.pauseGame(true);
}
function resumeGame()
{
   BattleMap.pauseGame(false);
}
function startBattleMap(gameData) /*: 7 6 */
{
   var _loc3_ = new Object();
   trace(_root.camera.scene.char.avatar.FunBrain_so.data["BattleMap_tutorial_" + BattleMap.TUTORIAL_EVENT_BOOTY]);
   trace(_root.camera.scene.char.avatar.FunBrain_so.data["BattleMap_tutorial_" + BattleMap.TUTORIAL_EVENT_DAMAGE]);
   trace(_root.camera.scene.char.avatar.FunBrain_so.data["BattleMap_tutorial_" + BattleMap.TUTORIAL_EVENT_CRAWFISH]);
   _loc3_[BattleMap.TUTORIAL_EVENT_BOOTY] = {complete: _root.camera.scene.char.avatar.FunBrain_so.data["BattleMap_tutorial_" + BattleMap.TUTORIAL_EVENT_BOOTY], message: "Salvage has been spotted ahead! Collect salvage to get cargo and Doubloons!"};
   _loc3_[BattleMap.TUTORIAL_EVENT_DAMAGE] = {complete: _root.camera.scene.char.avatar.FunBrain_so.data["BattleMap_tutorial_" + BattleMap.TUTORIAL_EVENT_DAMAGE], message: "Your ship has been damaged! You can repair your ship by docking at a port."};
   _loc3_[BattleMap.TUTORIAL_EVENT_CRAWFISH] = {complete: _root.camera.scene.char.avatar.FunBrain_so.data["BattleMap_tutorial_" + BattleMap.TUTORIAL_EVENT_CRAWFISH], message: "It's Captain Crawfish! All hands on deck!"};
   BattleMap.init(_root, this, gameData);
   BattleMap.setTradeInterface(_root.TradeClip);
   BattleMap.addEventListener("ExitMap", exitMapEvent);
   BattleMap.addEventListener("CrawfishDefeated", crawfishDefeatedEvent);
   BattleMap.addEventListener("TutorialEvent", tutorialEventComplete);
   BattleMap.showTreasureIsland(_root.camera.scene.char.avatar.checkEvent("trade_gotPieces"));
   BattleMap.createCrawfish(!_root.camera.scene.char.avatar.checkEvent("trade_beatCrawfish"));
   BattleMap.setTutorialEvents(_loc3_);
   BattleMap.start();
}
function tutorialEventComplete(e)
{
   _root.camera.scene.char.avatar.FunBrain_so.data["BattleMap_tutorial_" + e.event] = true;
   _root.camera.scene.char.avatar.FunBrain_so.flush();
}
function crawfishDefeatedEvent(e)
{
   _root.camera.scene.char.avatar.completeEvent("trade_beatCrawfish");
}
function exitMapEvent(e)
{
   trace("Exiting Map!");
   var _loc3_ = e.island;
   var _loc2_ = _loc3_.getScene();
   _root.camera.scene.char.avatar.FunBrain_so.data.BattleMap_lastIsland = _loc3_.getID();
   _root.camera.scene.char.avatar.FunBrain_so.data.BattleMap_dockPositionX = e.dockPosition.x;
   _root.camera.scene.char.avatar.FunBrain_so.data.BattleMap_dockPositionY = e.dockPosition.y;
   _root.camera.scene.char.avatar.FunBrain_so.flush();
   _root.char.loadScene(_loc2_.name, _loc2_.x, _loc2_.y);
}
function useWarbird()
{
   BattleMap.useWarbird();
}
function showInfo()
{
   Hud.infoButtonPressed();
}
function showDebug()
{
   ShipManager.showDebug();
}
startup();
