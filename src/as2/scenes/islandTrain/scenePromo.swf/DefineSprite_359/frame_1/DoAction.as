function startup()
{
   sizeGuide._visible = false;
   _root.makeBackground();
   _root.makeForeground();
   _root.loadSceneChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function startGame()
{
   gGame.start(false, false);
}
function beginNextShift()
{
   gGame.beginNextShift();
}
function nextShift()
{
   gGame.nextShift();
}
function restart()
{
   gGame.restart();
}
function setUpgrade(upgradeType, activate) /*: 3 2 1 */
{
   gGame.setUpgrade(upgradeType, activate);
}
function getUpgrade(upgradeType)
{
   return gGame.getUpgrade(upgradeType);
}
function maxUpgrades()
{
   return Number(gGame.__get__maxUpgrades());
}
function totalGuestsServed()
{
   return Number(gGame.__get__totalGuestsServed());
}
function vipServed()
{
   return Number(gGame.__get__vipServed());
}
function itemWon()
{
   return Number(gGame.__get__itemWon());
}
function init()
{
}
function init2()
{
   gGame = new game.Game(this, _root);
   char.swapDepths(gGame.__get__maxCharacterDepth());
   gGame.addLocation(new game.scene.location.LineStart(lineStart));
   gGame.addLocation(new game.scene.location.Entrance(entrance));
   gGame.addLocation(new game.scene.location.HostStand(hostStand));
   gGame.addLocation(new game.scene.location.CoffeeMaker(coffee, coffeeButton));
   gGame.addLocation(new game.scene.location.SodaMachine(soda, sodaButton));
   gGame.addLocation(new game.scene.location.BeerTap(beer, beerButton));
   gGame.addLocation(new game.scene.location.Trash(trash, trash));
   gGame.addLocation(new game.scene.location.Dishwasher(dishWasher, dishWasherButton));
   gGame.addEmployee(new game.character.npc.Host(char1));
   gGame.addEmployee(new game.character.npc.Cook(char3));
   gGame.addEmployee(new game.character.npc.Busboy(char4));
   gGame.addPlayer(new game.character.Player(char));
   gGame.setup();
   char1.swapDepths(this.getNextHighestDepth());
   char.swapDepths(this.getNextHighestDepth());
   _root.navBar.btnInventory._visible = false;
   _root.navBar.btnWardrobe._visible = false;
   _root.navBar.btnMap._visible = false;
   _root.navBar.btnSave._visible = false;
}
var baseGround = char._y;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "Train Promo";
var roomNo = 0;
var gGame;
startup();
