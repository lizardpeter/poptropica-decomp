function startup()
{
   _root.makeBackdrop();
   _root.makeBackground();
   _root.makeForeground();
   _root.loadSceneChars(6);
   sizeGuide._visible = false;
   viewFinderButton.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(viewFinderTarget);
      viewFinderTarget.targetFunction = loadViewFinder;
   };
   viewFinderButton.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit3D");
      _root.pointer.labelFld.text = "USE";
   };
   clickURL.onRollOver = function()
   {
      _root.useArrow();
   };
   clickURL.onRelease = function()
   {
      _root.trackCampaign(gCampaignName, "ClickToSponsor", "Poster");
      getURL(gClickURL, "_blank");
   };
   exitSceneButton.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit");
      _root.pointer.exit._rotation = 0;
      _root.pointer.exit._xscale = -100;
      _root.pointer.labelFld.text = "EXIT";
   };
   exitSceneButton.onRelease = function()
   {
      char.clickClipTarget(exitTarget);
      exitTarget.targetFunction = function()
      {
         _root.popup("travelmap.swf", false);
      };
   };
   exitSceneButton2.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit");
      _root.pointer.exit._rotation = 0;
      _root.pointer.exit._xscale = -100;
      _root.pointer.labelFld.text = "EXIT";
   };
   exitSceneButton2.onRelease = function()
   {
      char.clickClipTarget(exitTarget2);
      exitTarget2.targetFunction = function()
      {
         _root.popup("travelmap.swf", false);
      };
   };
}
function init()
{
}
function playedToday()
{
   var _loc3_ = _root.avatar.FunBrain_so.data.lastViewfinderDate;
   var _loc2_ = new Date();
   var _loc4_ = [_loc2_.getFullYear(), _loc2_.getMonth() + 1, _loc2_.getDate()];
   trace("Viewfinder :: LastPlayed : " + _loc3_ + " today : " + _loc4_);
   if(_loc3_.toString() == _loc4_.toString())
   {
      trace("Viewfinder :: Played today");
      return true;
   }
   else
   {
      return false;
   }
   return false;
}
function init2()
{
   if(playedToday())
   {
      char1.talkyText = "You can only use the\nviewfinder once per day.";
      viewFinderButton.onRelease = function()
      {
         _root.manualSay(char1, "Sorry, friend. You can\nonly use the viewfinder\nonce per day.");
      };
   }
   _root.trackCampaign(gCampaignName, "EnteredScene");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 16724736, "casual", 15, "scottishMan", "scottishMan", 9, "scottishMan", "scottishMan", 1, 1, "scottishMan", 1);
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1.talkyText = "See the sights through my viewfinder!\nYou get a prize if you can spot Nessie!";
   char2.createNPC(50, 50, 0, 0, "specific", 1, "undefined", 16506827, 14929585, "casual", 16, "rowBoatMan", "rowBoatMan", "rowBoatMan", "rowBoatMan", "rowBoatMan", 1, 1, "rowBoatMan", "rowBoatMan");
   char2.avatar.nextFrame();
   char2.interaction = "phrase";
   char2.talkyText = "All of the best photos of Nessie\nhave been taken above the water.";
   char3.createNPC(50, 50, 0, 0, "specific", 1, "undefined", 13806194, 15263976, "casual", "subGuide", "SubGuide", 1, "subGuide", "subGuide", "jefferson", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3.interaction = "phrase";
   char3.talkyText = "The only way to find Nessie is\nto search in the deep, deep water.";
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 15764267, "casual", "Nessie_tourist", "freckles", "pSingerGuy2", "Nessie_tourist1", "Nessie_tourist1", "Sears4", 1, "Nessie_tourist1", 1, 1);
   char4.avatar.nextFrame();
   char4.interaction = "phrase";
   char4.talkyText = "I've been waiting for Nessie\nto appear for days. I hope she\nshows soon - I really have\nto go to the bathroom!";
   char5.createNPC(250, 250, 0, 0, "specific", 2, "undefined", 16703704, 16777215, "squint", "shadyCop", "bags", "sponsorFizzy", "Nessie_tourist2", "Nessie_tourist2", "jefferson", 1, 1, "camera", 1);
   char5.avatar.nextFrame();
   char5.interaction = "phrase";
   char5.talkyText = "If I spend any more time looking\nthrough that viewfinder for\nthe Loch Ness Monster, I'm going\nto go blind.";
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 0, "squint", "pNerd", 1, "pNerdBoy", "pNerdBoy", "sponsor_POK-King", "bartholdi", 1, "Nessie_tourist3", 1, 1);
   char6.avatar.nextFrame();
   char6.interaction = "phrase";
   char6.talkyText = "I don't believe in monsters,\npersonally, but Loch Ness\nis gorgeous!";
   _root.nextFrame();
}
function loadViewFinder()
{
   var _loc2_ = new Date();
   var _loc3_ = [_loc2_.getFullYear(), _loc2_.getMonth() + 1, _loc2_.getDate()];
   _root.avatar.FunBrain_so.data.lastViewfinderDate = _loc3_;
   _root.avatar.FunBrain_so.data.flush();
   viewFinderButton.onRelease = function()
   {
      _root.manualSay(char1, "Sorry, friend. You can\nonly use the viewfinder\nonce per day.");
   };
   _root.trackCampaign(gCampaignName, "Load Viewfinder");
   _root.popup("CryptidPromo/viewfinder.swf", true, true, true);
}
function closeViewFinder(itemFound)
{
   trace("CLOSE VIEWFINDER!");
   _root.takeClick._visible = false;
   _root.popupBack.btnClose.onRelease();
   char._xscale = -char.charScale;
   char1.talkyText = "I've seen some amazing\nsights through that\nviewfinder.  Amazing indeed...";
   switch(itemFound)
   {
      case "nessie":
         _root.trackCampaign(gCampaignName, "Saw Nessie");
         if(_root.camera.scene.char.avatar.checkItem(3158))
         {
            _root.manualSay(char1, "Wow, you spotted Nessie again?\nWhat are the chances?!  Only\none prize per winner, though.");
         }
         else
         {
            _root.takeClick._visible = true;
            _root.manualSay(char1, "Looks like you spotted\nNessie!  Congratulations!\n  Take this prize.");
            char1.sayFunction = function()
            {
               if(!_root.camera.scene.char.avatar.checkItem(3158))
               {
                  setTimeout(getPreviewCard, 800, 3158, "Outfit");
               }
               delete char1.sayFunction;
            };
         }
         char1.talkyText = "You must have some\nsharp eyes to spot\n'ol Nessie.";
         break;
      case "terrier":
         _root.manualSay(char1, "Watch out for 'ol Sparky!");
         break;
      case "dog":
         _root.manualSay(char1, "Looks like Rusty\ngot loose again.");
         break;
      case "seagull":
         _root.manualSay(char1, "Lots of seagulls out today.");
         break;
      case "pelican":
         _root.manualSay(char1, "That pelican is always\nstealing my fish!");
         break;
      case "crawfish":
         _root.manualSay(char1, "Those pirates better\nkeep their distance.");
         break;
      case "balloonBoy":
         _root.manualSay(char1, "That kid's always got\nhis head in the clouds.");
         break;
      default:
         _root.manualSay(char1, "Spot anything good?");
         char1.talkyText = "I've seen some amazing\nsights through that\nviewfinder.  Amazing indeed...";
   }
}
function getPreviewCard(cardID, cardName)
{
   trace("getPreviewCard" + arguments);
   getAutoCard(cardID, gCampaignName, undefined, cardName);
}
function getAutoCard(cardNum, campaignName, islands, cardName) /*: 6 3 5 0 4 */
{
   trace("getAutoCard" + arguments);
   _root.takeClick._visible = false;
   _root.pickedItem = cardNum;
   char.avatar.getItemForIslands(cardNum);
   _root.popup("getcard.swf");
   _root.trackCampaign(campaignName, "ObjectCollected", cardName);
}
var baseGround = 2275;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "Lochness Castle Promo";
var roomNo = 0;
var gClickURL = "http://www.poptropica.com/cryptids_island.html";
var gCampaignName = "CryptidsPromo";
startup();
