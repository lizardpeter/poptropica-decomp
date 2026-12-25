function initProducts()
{
   products = new Array(4);
   products[0] = new Commodity(0, "Grain");
   products[1] = new Commodity(1, "Spice");
   products[2] = new Commodity(2, "Medicine");
   products[3] = new Commodity(3, "Silk");
   island.products = products;
}
function initShips()
{
   var _loc2_ = new Array();
   var _loc1_ = undefined;
   _loc1_ = _loc2_[0] = new ShipType(0, "Sitting Duck", 20);
   _loc1_.price = 0;
   _loc1_.cannons = 0;
   _loc1_.sailSpeed = 6;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 30;
   _loc1_ = _loc2_[1] = new ShipType(1, "Jimmy Rigger", 60);
   _loc1_.price = 3000;
   _loc1_.cannons = 1;
   _loc1_.sailSpeed = 7;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 50;
   _loc1_ = _loc2_[2] = new ShipType(2, "Carabelle", 200);
   _loc1_.price = 9000;
   _loc1_.cannons = 1;
   _loc1_.sailSpeed = 8;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 70;
   _loc1_ = _loc2_[3] = new ShipType(3, "Sea Sultan", 600);
   _loc1_.price = 30000;
   _loc1_.cannons = 2;
   _loc1_.sailSpeed = 9;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 90;
   _loc1_ = _loc2_[4] = new ShipType(4, "The Koi", 1800);
   _loc1_.price = 90000;
   _loc1_.cannons = 3;
   _loc1_.sailSpeed = 12;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 100;
   _loc1_ = _loc2_[5] = new ShipType(5, "Steaming Fury", 5000);
   _loc1_.price = 300000;
   _loc1_.cannons = 4;
   _loc1_.sailSpeed = 12;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 140;
   _loc1_ = _loc2_[6] = new ShipType(6, "Phoenix Warbird", 6000);
   _loc1_.price = 1000000;
   _loc1_.cannons = 5;
   _loc1_.sailSpeed = 13;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 180;
   _loc1_ = _loc2_[7] = new ShipType(7, "Pirate 1", 500);
   _loc1_.cannons = 1;
   _loc1_.sailSpeed = 7;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 30;
   _loc1_ = _loc2_[8] = new ShipType(8, "Pirate 2", 500);
   _loc1_.cannons = 2;
   _loc1_.sailSpeed = 8;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 50;
   _loc1_ = _loc2_[9] = new ShipType(9, "Pirate 3", 500);
   _loc1_.cannons = 3;
   _loc1_.sailSpeed = 9;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 70;
   _loc1_ = _loc2_[10] = new ShipType(10, "Pirate 4", 500);
   _loc1_.cannons = 3;
   _loc1_.sailSpeed = 11;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 100;
   _loc1_ = _loc2_[11] = new ShipType(11, "Pirate 5", 500);
   _loc1_.cannons = 4;
   _loc1_.sailSpeed = 12;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 120;
   _loc1_ = _loc2_[12] = new ShipType(12, "Crawfish", 500);
   _loc1_.cannons = 5;
   _loc1_.sailSpeed = 13;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 180;
   _loc1_.autoHeal = true;
   _loc1_ = _loc2_[13] = new ShipType(13, "Loan Shark", 500);
   _loc1_.cannons = 4;
   _loc1_.sailSpeed = 12;
   _loc1_.fireSpeed = 3;
   _loc1_.life = 100;
   island.shipTypes = _loc2_;
}
function initPorts()
{
   var _loc1_ = new Array(5);
   _loc1_[0] = new TradePort(0, "Parrot Port", [25, 25, 38, 25]);
   _loc1_[1] = new TradePort(1, "Golden Harbor", [13, 28, 28, 28]);
   _loc1_[2] = new TradePort(2, "Bouffant Bay", [25, 25, 15, 35]);
   _loc1_[3] = new TradePort(3, "Dragon Cove", [25, 35, 25, 15]);
   _loc1_[4] = new TradePort(4, "Pirate Outpost", [38, 15, 25, 25]);
   _loc1_[5] = new TradePort(5, "Fort Ridley", [-1, -1, -1, -1]);
   _loc1_[6] = new TradePort(6, "Treasure Island", [-1, -1, -1, -1]);
   island.ports = _loc1_;
}
function initCrews()
{
   var _loc2_ = new Array();
   var _loc1_ = undefined;
   _loc1_ = new Crew(0, "Cabin Boy", "");
   _loc1_.look = "1,13806194,4470824,11044955,76,open,1,astroManure,4,skullMainBoy,skullMainBoy,fisherman,1,1,1,1,FLpirate3,none:";
   _loc1_.talk = ["Wow, this place\nis beautiful!", "I've never been\nthis far from home!", "Ready to set sail, captain!", "I'll keep an eye\non the ship, captain!", "This place gives\nme the creeps!", "I'm coming with you,\nand there's nothing you\ncan do about it!", "Captain Crawfish\ndoesn't scare me!"];
   _loc2_[0] = _loc1_;
   _loc1_ = new Crew(1, "Cook", "");
   _loc1_.look = "1,16639670,16777215,13285521,75,casual,fisherman2,astroManure,4,fisherman3,fisherman3,fisherman3,1,1,1,fisherman3,astroCurrator,none:";
   _loc1_.talk = ["Looks like we\nmight be having some\nparrot stew tonight!", "Mmm, I love the smell\nof this here port.", "Argh, this place be\ntoo stuffy for me.", "I smell fish!", "Ye can't trust pirates,\nbut they sure can cook\nup a good casserole!", "Finally, I can return\nto the high seas!", "Somethin' smells wrong\nhere, captain."];
   _loc2_[1] = _loc1_;
   _loc1_ = new Crew(2, "Navigator (+ship speed)", "sailSpeed:2");
   _loc1_.look = "0,16703704,13457961,13349804,52,open,freckles,skullNavigator,4,skullNavigator,skullNavigator,skullNavigator,scroll,1,1,1,skullNavigator,none:";
   _loc1_.talk = ["My navigation skills will\nincrease our ship's speed.", "When do we\nset sail, captain?", "The storms around here\ncan be pretty dangerous!", "Dragon Cove is home to the\ngreatest ship craftsmen!", "I wouldn't trust these\nfolks, captain!", "Ready to set\nsail, captain!", "I wonder why we didn't\nsee this place before..."];
   _loc2_[2] = _loc1_;
   _loc1_ = new Crew(3, "Cargo Master (+cargo space)", "cargoSpace:0.5");
   _loc1_.pct = true;
   _loc1_.look = "1,16639670,16362007,13285521,58,squint,beardMed2,skullMainServant,4,skullMainFarmer2,skullWarehouse1,15,1,1,1,1,skullCannon,none:";
   _loc1_.talk = ["Ah, beautiful Parrot Port.", "Be sure to visit the\nGolden Harbor Bank, captain.", "I've rearranged the\ncargo to allow for\nmore room, Captain!", "Ready to load up and\nset sail, captain?", "I don't trust pirates!", "So this is where you\nstarted, eh captain?", "Hmm, strange place."];
   _loc2_[3] = _loc1_;
   _loc1_ = new Crew(4, "Cannoneer (+reload speed)", "fireSpeed:-0.5");
   _loc1_.pct = true;
   _loc1_.look = "1,13806194,4470824,11044955,55,squint,skullPirate1,skullPirate4,4,skullPirate8,skullCannon,astroGuard1,1,1,1,skullCannon,skullCannon,none:";
   _loc1_.talk = ["Let's take to\nthe seas, captain!", "I can't wait to get\nrevenge on Captain Crawfish!", "Ahoy, captain!", "Are we going to\nfind a ship with\nmore cannons, captain?", "I'm the fastest\ncannoneer around!", "This fort has taken\nsome serious damage!", "Hmm... this place\nlooks familiar to me."];
   _loc2_[4] = _loc1_;
   _loc1_ = new Crew(5, "Shipwright (auto heal)", "autoHeal:true");
   _loc1_.look = "1,16639670,0,13285521,76,squint,magician,skullOrleansGuard,4,skullChinaShipwright,skullChinaShipwright,pPharaoh,mallet,1,1,skullChinaShipwright,skullChinaShipwright,none:";
   _loc1_.talk = ["Glad to be with\nthe crew, captain.", "I hope you've found my\nservices helpful, captain!", "I'm ready to work, captain!", "With my help,\nwe'll be able to make\nrepairs at sea.", "I don't like the\nlooks of this place!", "This place could really\nuse some repairs!", "Where are we, captain?"];
   _loc2_[5] = _loc1_;
   island.crews = _loc2_;
}
function doInsult(pirateName)
{
   PirateInsult.DoShow(pirateName);
}
function shipDied()
{
   function loseCargo()
   {
      island.player.shipDied();
      infoBar.doHide();
   }
   showInfo(loseCargo);
}
function loanPastDue()
{
   if(island.player.loan == null)
   {
      return false;
   }
   return island.player.loan.days < 0;
}
function visitPort()
{
   if(island.doDay() == false)
   {
      return;
   }
   var _loc2_ = this.attachMovie("DayBox", "myDay", 9000);
   _loc2_._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2 - 50;
   _loc2_._y = -_loc2_._height;
   _loc2_.fld.text = "Day " + island.curDay;
   _loc2_.inFunc = waitAndHide;
   _loc2_.onEnterFrame = slideIn;
}
function showInfo(f)
{
   if(infoBar == null)
   {
      _loc1_ = infoBar = attachMovie("InfoBar", "myInfo", 1000);
      _loc1_._x = (com.poptropica.models.PopModelConst.__get__gameplayWidth() - _loc1_._width) / 2;
      _loc1_._y = -_loc1_._height;
      infoBar.showFunc = slideIn;
      infoBar.hideFunc = slideOut;
      _loc1_.btnClose.onRelease = function()
      {
         infoBar.lock = 0;
         hidePanes();
      };
   }
   infoBar.inFunc = f;
   infoBar.doShow(island.player);
}
function doSalvage(lev)
{
   function showSalvage()
   {
      island.player.getSalvage(lev);
      infoBar.doHide();
   }
   if(lev == null || lev == undefined)
   {
      lev = 1;
   }
   showInfo(showSalvage);
}
function repayLoan()
{
   function doPay()
   {
      _root.takeClick._visible = false;
      island.player.repayLoan();
      infoBar.doHide();
   }
   if(island.player.canPayLoan() == false)
   {
      return false;
   }
   _root.takeClick._visible = true;
   showInfo(doPay);
   return true;
}
function buyCrew(id, price)
{
   function doBuy()
   {
      island.addCrew(id, false, price);
      infoBar.doHide();
   }
   if(island.player.gold < price)
   {
      return false;
   }
   var _loc1_ = island.crews[id];
   if(_loc1_ == null || island.player.hasCrew(id))
   {
      return false;
   }
   showInfo(doBuy);
}
function showStats()
{
   if(statsBox == null)
   {
      statsBox = attachMovie("StatsBox", "statsBox", 20);
      statsBox._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2;
      statsBox._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2;
      statsBox.init(island);
   }
   statsBox.doShow(island.player);
}
function showHelp()
{
   curPane = this.attachMovie("HelpBox", "myHelp", 40);
   curPane._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2;
   curPane._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2;
   curPane.btnClose.onRelease = hidePanes;
   TradeMask.DoShow();
}
function showNewLoan()
{
   if(island.player.loan != null)
   {
      return false;
   }
   TradeMask.DoShow();
   showInfo();
   curPane = this.attachMovie("LoanPane", "myLoan", 30);
   curPane._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2;
   curPane._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2;
   curPane.init(island.player);
}
function slideIn()
{
   this._y += -this._y / 4;
   if(Math.abs(this._y) < 1)
   {
      this._y = 0;
      delete this.onEnterFrame;
      if(this.inFunc != null)
      {
         this.inFunc();
      }
   }
}
function slideOut()
{
   this._y += (-this._height - this._y) / 5;
   if(Math.abs(this._y + this._height) < 1)
   {
      this._y = -this._height;
      delete this.onEnterFrame;
      this._visible = false;
   }
}
function waitAndHide()
{
   this.t = 31;
   this.onEnterFrame = function()
   {
      if(--this.t <= 0)
      {
         this.onEnterFrame = slideOut;
      }
   };
}
function hidePanes()
{
   infoBar.doHide();
   if(curPane != null)
   {
      curPane.removeMovieClip();
   }
   TradeMask.DoHide();
}
function showShipPane()
{
   TradeMask.DoShow();
   curPane = this.attachMovie("ShipPane", "shipPane", 120);
   curPane._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2;
   curPane._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2;
   curPane.doShow(island.shipTypes, island.player);
   showInfo();
}
function doMsg(s, u) /*: 5 4 3 */
{
   _root.useArrow();
   if(this.msgBox == null)
   {
      msgBox = this.attachMovie("MsgBox", "msgBox", 10000);
   }
   else if(this.msgBox._visible == true)
   {
      return;
   }
   msgBox.doMsg(s, u);
}
function showTrade()
{
   TradeMask.DoShow();
   curPane = this.attachMovie("TradePane", "tradePane", 120);
   curPane.init(island.player.curPort);
   curPane._x = com.poptropica.models.PopModelConst.__get__gameplayWidth() / 2;
   curPane._y = com.poptropica.models.PopModelConst.__get__gameplayHeight() / 2;
   showInfo();
}
var infoBar;
var statsBox;
var msgBox;
var curPane;
btnStats.onRelease = showStats;
btnStats.onRollOver = _root.useArrow;
PirateInsult.Init(insult_mc);
TradeMask.Init(bg);
var island = new TradeIsland();
initProducts();
initCrews();
initShips();
initPorts();
island.comm.loadData();
