function gotoURL()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", gChoice, gSubChoice);
   getURL(gClickURL, "_blank");
}
function startup() /*: 4 */
{
   caurina.transitions.properties.ColorShortcuts.init();
   clickURL.onRelease = Delegate.create(this, gotoURL);
   clickURL.onRollOver = function()
   {
      _root.useArrow();
   };
   startButton.onRelease = Delegate.create(this, clickedStartButton);
   gUpgradeToggleState = new Object();
   gUpgradeToggleState[game.UpgradeType.BUSBOY] = false;
   gUpgradeToggleState[game.UpgradeType.COOK] = false;
   gUpgradeToggleState[game.UpgradeType.DRINK] = false;
   gUpgradeToggleState[game.UpgradeType.HOST] = false;
   gUpgradeToggleState[game.UpgradeType.TRAY] = false;
   startButton.onRollOver = function()
   {
      _root.useArrow();
   };
   quitButton.onRelease = function()
   {
      _root.loadSceneAS3("game.scenes.hub.town.Town");
      return;
      var _loc2_ = SharedObject.getLocal("char", "/");
      _loc2_.data.dontReturn = true;
      _loc2_.flush();
      _root.popup("travelmap.swf");
   };
   quitButton.onRollOver = function()
   {
      _root.useArrow();
   };
   setupUpgradeButtons();
   if(_root.camera.scene.maxUpgrades() == 1)
   {
      totalUpgrades.text = "Pick 1 upgrade!";
   }
   else
   {
      totalUpgrades.text = "Pick " + _root.camera.scene.maxUpgrades() + " upgrades!";
   }
}
function clickedStartButton()
{
   _root.trackCampaign(gCampaignName, "Start", "Quest");
   _root.camera.scene.beginNextShift();
   _root.popupClipPromo.removeMovieClip();
}
function setUpgrade(upgrade)
{
   trace("set upgrade popup : " + upgrade + " current state : " + gUpgradeToggleState[upgrade]);
   if(!gUpgradeToggleState[upgrade])
   {
      if(gTotalUpgrades >= _root.camera.scene.maxUpgrades())
      {
         if(gLastToggled != null)
         {
            setUpgrade(gLastToggled);
         }
         else
         {
            return;
         }
      }
      gLastToggled = upgrade;
      gUpgradeToggleState[upgrade] = true;
      gTotalUpgrades++;
      this["upgradeButton_" + upgrade + "_check"]._visible = true;
      _root.camera.scene.setUpgrade(upgrade, true);
   }
   else
   {
      gUpgradeToggleState[upgrade] = false;
      gTotalUpgrades--;
      this["upgradeButton_" + upgrade + "_check"]._visible = false;
      _root.camera.scene.setUpgrade(upgrade, false);
   }
}
function setupUpgradeButtons()
{
   var _loc3_ = undefined;
   var _loc4_ = undefined;
   var _loc6_ = undefined;
   for(var _loc5_ in gUpgradeToggleState)
   {
      trace(_loc5_ + " : " + gUpgradeToggleState[_loc5_] + " " + this["upgradeButton_" + _loc5_] + " : " + this["upgradeButton_" + _loc5_ + "_check"]);
      _loc3_ = this["upgradeButton_" + _loc5_];
      _loc4_ = this["upgradeButton_" + _loc5_ + "_check"];
      _loc3_.onRollOver = _root.useArrow;
      _loc4_._visible = false;
      _loc3_.onRelease = Delegate.create(this, setUpgrade, _loc5_);
      if(_root.camera.scene.getUpgrade(_loc5_))
      {
         setUpgrade(_loc5_, true);
      }
   }
}
function upgradeButtonRollOver(upgrade)
{
   this["membersOnlyItem_" + upgrade].memberText._visible = true;
   _root.useArrow();
}
function upgradeButtonRollOut(upgrade)
{
   this["membersOnlyItem_" + upgrade].memberText._visible = false;
}
function showNonMemberPopup()
{
   gPopupClip = this.attachMovie("popup", "popup", this.getNextHighestDepth());
   gPopupClip.closeButton.onRelease = function()
   {
      gPopupClip.removeMovieClip();
   };
   gPopupClip.moreInfoButton.onRelease = function()
   {
      gPopupClip.removeMovieClip();
      learnMore();
   };
}
function learnMore()
{
   _root.trackCampaign(gCampaignName, "Get MemberShip Clicked");
   var _loc3_ = this.createEmptyMovieClip("send_mc", this.getNextHighestDepth());
   trace("learn more!" + _loc3_);
   _loc3_.login = _root.avatar.loadLogin();
   _loc3_.logged_in = _root.avatar.isRegistred() ? 1 : 0;
   _loc3_.getURL("http://www.poptropica.com/about/membership-tour.html", "_blank", "POST");
}
var gCampaignName = "TrainPromo";
var gClickURL = "http://www.poptropica.com/island-tour/mystery-train-island.html";
var gChoice = "UpgradeScreen";
var gPopupClip;
var gUpgradeToggleState;
var gTotalUpgrades = 0;
var gLastToggled = null;
var gPopupClip;
startup();
