function update()
{
   if(tray._ymouse < 273 && tray._xmouse > 0 && tray._xmouse < 640 && !closingTray)
   {
      tray._y += -tray._y / 4;
   }
   else
   {
      if(tray._y > startY + 1)
      {
         tray._y += (startY - tray._y) / 4;
      }
      else
      {
         tray._y = startY;
         closingTray = false;
      }
      costHint.showing = false;
   }
   if(goldDisplay < gold)
   {
      goldDisplay++;
      fldGold.text = goldDisplay;
      addGoldPiece();
   }
   else if(goldDisplay > gold)
   {
      goldDisplay--;
      fldGold.text = goldDisplay;
      addGoldPiece();
   }
   costHint._x += (_xmouse - costHint._x) / 4;
   costHint._y += (_ymouse + 60 - costHint._y) / 4;
   if(costHint.showing)
   {
      costHint._alpha += (100 - costHint._alpha) / 4;
   }
   else
   {
      costHint._alpha += -costHint._alpha / 2;
   }
}
function setClicks()
{
   for(i = 0; i < 27; i++)
   {
      propHit = tray["propHit" + i];
      propHit.num = i;
      propHit.toolName = toolNames[i][0];
      propHit.cost = toolNames[i][1];
      propHit.onRelease = clickProp;
      propHit.onRollOver = rollOverProp;
   }
   tray.btnBlimp.onRelease = clickBlimp;
   tray.btnExit.onRelease = clickExit;
   tray.btnSnapshot.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Snapshot");
      snapshotDialog._visible = true;
      closingTray = true;
   };
   snapshotDialog.btnSmall.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Take Small Snapshot");
      _root.scene.snapshot(0.125);
      snapshotDialog._visible = false;
   };
   snapshotDialog.btnMedium.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Take Medium Snapshot");
      _root.scene.snapshot(0.25);
      snapshotDialog._visible = false;
   };
   snapshotDialog.btnLarge.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Take Large Snapshot");
      _root.scene.snapshot(0.3333333333333333);
      snapshotDialog._visible = false;
   };
   snapshotDialog.btnCancel.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Cancel Snapshot");
      snapshotDialog._visible = false;
   };
   tray.bg.onRollOver = function()
   {
      _root.useArrow();
      costHint.showing = false;
   };
   goldWarning.btnOK.onRelease = function()
   {
      goldWarning._visible = false;
      _root.scene.spawnMoreGold();
   };
}
function rollOverProp()
{
   showingTray = true;
   costHint.fldCost.htmlText = this.toolName + "\n" + "cost: " + this.cost;
   costHint.box._width = costHint.fldCost._width + 20;
   costHint.box._height = costHint.fldCost._height + 10;
   costHint.showing = true;
   costHint._alpha = 0;
}
function clickProp()
{
   if(gold >= this.cost)
   {
      _root.trackCampaign(campaignName, "Clicked", this.toolName, "Successful Purchase");
      closingTray = true;
      _root.scene.clickProp(this.num, this.cost);
   }
   else
   {
      _root.trackCampaign(campaignName, "Clicked", this.toolName, "Not Enough Gold");
      closingTray = true;
      goldWarning._visible = true;
   }
}
function clickExit() /*: 3 */
{
   _root.trackCampaign(campaignName, "Clicked", "Exit");
   exitDialog.gotoAndStop(1);
   exitDialog.btnYes.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Take Survey");
      _root.avatar.FunBrain_so.data.UGC_tookSurvey = true;
      var _loc2_ = "https://www.research.net/s/PoptropicaLabs-Land?Age=" + _root.CharacterAge + "&Gender=" + _root.CharacterGender;
      getURL(_loc2_, "_blank");
      setExit();
   };
   exitDialog.btnNo.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Deny Survey");
      setExit();
   };
   closingTray = true;
   exitDialog._visible = true;
   setExit();
}
function setExit()
{
   exitDialog.nextFrame();
   exitDialog.btnYes.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Confirm Exit");
      exitDemo();
   };
   exitDialog.btnNo.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Cancel Exit");
      exitDialog._visible = false;
   };
}
function clickBlimp()
{
   _root.trackCampaign(campaignName, "Clicked", "Explore");
   confirmationDialog.btnYes.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Confirm Explore");
      loadMap();
   };
   confirmationDialog.btnNo.onRelease = function()
   {
      _root.trackCampaign(campaignName, "Clicked", "Cancel Explore");
      confirmationDialog._visible = false;
   };
   closingTray = true;
   confirmationDialog._visible = true;
}
function clickZoom()
{
   if(_root.scene._xscale == 100)
   {
      _root.scene._xscale = _root.scene._yscale = 25;
      _root.scene.rightLimit = startRightLimit * 0.25;
      _root.scene.downLimit = startDownLimit * 0.25;
      _root.camera._x = 0;
      _root.camera._y = 0;
   }
   else
   {
      _root.scene._xscale = _root.scene._yscale = 100;
      _root.scene.rightLimit = startRightLimit;
      _root.scene.downLimit = startDownLimit;
   }
}
function exitDemo()
{
   var _loc2_ = _root.char.avatar.FunBrain_so.data;
   if(_loc2_.lastRoom == undefined || _loc2_.lastIsland == undefined)
   {
      _loc2_.lastRoom = "City2";
      _loc2_.lastIsland = "Early";
   }
   _root.char.loadScene(_loc2_.lastRoom, _loc2_[lastRoom + "xPos"], _loc2_[lastRoom + "yPos"], _loc2_.lastIsland);
}
function loadMap()
{
   _root.popup("Demo/landPrototypeMap.swf", true, false, true);
}
function addGoldPiece()
{
   var _loc1_ = attachMovie("GoldPiece", "g" + getNextHighestDepth(), getNextHighestDepth());
   _loc1_._x = 0;
   _loc1_._y = 480;
   _loc1_._xscale = Math.random() * 50 + 50;
   _loc1_._rotation = Math.random() * 360;
   _loc1_.vx = Math.random() * 20;
   _loc1_.vy = -Math.random() * 20;
   _loc1_.onEnterFrame = moveGoldPiece;
}
function moveGoldPiece()
{
   this.vy += 1.5;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += 3;
   if(this._y > 490)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
if(_root._url.substr(0, _root._url.indexOf(":")) == "file" || _root._url.substr(0, _root._url.indexOf(".")) == "http://feta" || _root._url.substr(0, _root._url.indexOf(".")) == "http://ext2" || _root._url.substr(0, _root._url.indexOf(".")) == "http://localhost/pop/base")
{
   testMode = true;
}
var startY = tray._y;
var showingTray = false;
var closingTray = false;
var gold = 0;
var goldDisplay = 0;
var startRightLimit = _root.scene.rightLimit;
var startDownLimit = _root.scene.downLimit;
var campaignName = "LandPrototypeAS2";
var toolNames = [["Stone Pillar", "3"], ["Stone Block", "3"], ["Wood Pillar", "3"], ["Climbing Rope", "6"], ["Mattress", "5"], ["Air Vent", "6"], ["Water Level", "10"], ["Ball", "5"], ["Ground Bomb", "0"], ["Stone Brick Pillar", "3"], ["Wood Block", "3"], ["Wood Platform", "3"], ["Door", "5"], ["Metal Pillar", "3"], ["Metal Block", "3"], ["Metal Platform", "3"], ["Egg", "10"], ["Ground Pile", "0"], ["Stone Material", "3"], ["Stone Brick Material", "3"], ["Wood Material", "3"], ["Metal Material", "3"], ["Glass Material", "3"], ["Bars Material", "3"], ["Bamboo Material", "3"], ["Red Brick Material", "3"], ["Delete Material", "0"]];
takeClick.onRollOver = _root.useArrow;
takeClick._visible = false;
confirmationDialog.bg.onRollOver = _root.useArrow;
confirmationDialog._visible = false;
exitDialog.bg.onRollOver = _root.useArrow;
exitDialog._visible = false;
goldWarning.bg.onRollOver = _root.useArrow;
goldWarning._visible = false;
snapshotDialog.bg.onRollOver = _root.useArrow;
snapshotDialog._visible = false;
costHint._alpha = 0;
costHint.fldCost.autoSize = "center";
costHint.showing = false;
membershipWarning.bg.onRollOver = _root.useArrow;
membershipWarning._visible = false;
setClicks();
if(!_root.isActiveMember() && !testMode)
{
   _root.trackCampaign(campaignName, "MembershipCheatBlock", "Impression");
   membershipWarning._visible = true;
   closingTray = true;
   membershipWarning.btnMembership.onRelease = function()
   {
      _root.trackCampaign(campaignName, "MembershipCheatBlock", "Clicked Membership");
      getURL("about/membership-tour.html", "_blank");
   };
   membershipWarning.btnOK.onRelease = function()
   {
      exitDemo();
   };
}
onEnterFrame = update;
_root.camera.scene.propsTrayLoaded();
