function initCampaignVars()
{
   gCampaignName = _root.campaignVars.campaign_name;
   gTrackingPixel = _root.campaignVars.impression_URL;
   gClickURL = _root.campaignVars.click_through_URL;
   gFile2 = _root.campaignVars.campaign_file2;
   trace("*** initCampaignVars() ***");
   trace("gCampaignName : " + gCampaignName);
   trace("gTrackingPixel : " + gTrackingPixel);
   trace("gClickURL : " + gClickURL);
   trace("gFile2 : " + gFile2);
}
function setupClickURLs(scope, symbolName, clickNames) /*: 10 8 7 4 */
{
   var _loc2_ = undefined;
   var _loc5_ = undefined;
   var _loc3_ = new Array();
   for(var _loc9_ in scope)
   {
      _loc2_ = scope[_loc9_];
      if(typeof _loc2_ == "movieclip" || typeof _loc2_ == "object")
      {
         _loc5_ = _loc2_._name;
         if(_loc5_.slice(0, symbolName.length) == symbolName)
         {
            if(clickNames)
            {
               _loc3_.push(_loc2_);
            }
            else
            {
               setupClickURL(_loc2_);
            }
         }
      }
   }
   var _loc6_ = undefined;
   if(_loc3_.length > 0)
   {
      _loc3_.sort();
      for(_loc1_ = 0; _loc1_ < _loc3_.length; _loc1_++)
      {
         if(clickNames[_loc1_] != undefined)
         {
            _loc6_ = clickNames[_loc1_];
         }
         setupClickURL(_loc3_[_loc1_], _loc6_);
      }
   }
}
function setupClickURL(clickSymbol, clickName)
{
   if(clickName == undefined)
   {
      clickName = "";
   }
   clickSymbol.onRelease = function()
   {
      if(gIsBillboard)
      {
         _root.trackCampaign(gCampaignName, "ClickToSponsor", "Posters", "Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName, "ClickToSponsor", "Posters", clickName);
      }
      openURL(gClickURL);
   };
   clickSymbol.onRollOver = function()
   {
      _root.useArrow();
   };
}
function setupQuiz(questionList)
{
   var _loc5_ = new Array();
   var _loc6_ = undefined;
   var _loc4_ = 0;
   quiz._visible = false;
   for(i = 1; i <= 9; i++)
   {
      question = this["question" + i];
      if(questionList)
      {
         _loc6_ = questionList[i - 1];
         _loc5_ = [1, 2, 3];
         shuffleArray(_loc5_);
         question.textQ = _loc6_[0];
         for(_loc3_ = 1; _loc3_ < 4; _loc3_++)
         {
            _loc4_ = _loc5_.pop();
            question["text" + _loc4_] = _loc6_[_loc3_];
            if(_loc3_ == 1)
            {
               question.correctNum = _loc4_;
            }
         }
      }
      question.num = i;
      question.onRollOver = _root.useArrow;
      question.onRelease = function()
      {
         if(!quiz._visible)
         {
            quiz.curNum = this.num;
            quiz.correctNum = this.correctNum;
            quiz.fldQ.htmlText = this.textQ;
            quiz.fld1.htmlText = this.text1;
            quiz.fld2.htmlText = this.text2;
            quiz.fld3.htmlText = this.text3;
            char.clickClipTarget(quizTarget);
         }
      };
   }
   quizTarget.targetFunction = function()
   {
      quiz.fadeIn();
      char._xscale = -char.charScale;
      if(!gStartedQuiz)
      {
         gStartedQuiz = true;
         _root.trackCampaign(gCampaignName, "StartedArcadeGame");
      }
   };
}
function setupBillBoard()
{
   gIsBillboard = true;
   _root.trackCampaign(gCampaignName, "VideoImpressions", "Billboard");
   setupClickURL(clickURL);
}
function loadVideo(noTrackingPixel, noResize, videoWidth, videoHeight, trackingPixel)
{
   if(isNull(gFile2))
   {
      videoContainer.play();
   }
   if(!noTrackingPixel)
   {
      sendTrackingPixel(trackingPixel);
   }
   var _loc1_ = new Object();
   _loc1_.metadataReceived = function(eventObject)
   {
      if(!noResize)
      {
         videoContainer.video.setSize(videoContainer.video.preferredWidth, videoContainer.video.preferredHeight);
      }
      else if(videoHeight != undefined && videoWidth != undefined)
      {
         trace("ads : using custom video dimensions : " + videoWidth + "/" + videoHeight);
         videoContainer.video.setSize(videoWidth, videoHeight);
      }
      videoContainer.video.play();
   };
   videoContainer.video.addEventListener("metadataReceived", _loc1_);
   videoContainer.video.contentPath = gFile2;
}
function sendTrackingPixel(trackingPixel)
{
   var _loc1_ = gTrackingPixel;
   if(!isNull(trackingPixel))
   {
      _loc1_ = trackingPixel;
   }
   if(!isNull(_loc1_))
   {
      if(_loc1_.indexOf("[RANDOM]") > 0)
      {
         _loc1_ = stringReplace(_loc1_, "[RANDOM]", String(random(10000)));
      }
      trace("ads : Sending tracking pixel : " + _loc1_);
      getURL("javascript: loadTrackingPixel('" + _loc1_ + "')", "");
   }
}
function openURL(url)
{
   if(url.indexOf("[RANDOM]") > 0)
   {
      url = stringReplace(url, "[RANDOM]", String(random(10000)));
   }
   getURL(url, "_blank");
}
function setupVideo(videoEventSubChoice)
{
   if(videoEventSubChoice != undefined)
   {
      gVideoEventSubChoice = videoEventSubChoice;
   }
   videoContainer.playButton.onRelease = videoStarted;
   videoContainer.playButton.onRollOver = function()
   {
      _root.useArrow();
   };
}
function videoStarted()
{
   trace("videoContainer.video.playButton.onRelease");
   videoContainer.gotoAndStop("video");
   if(gIsBillboard)
   {
      _root.trackCampaign(gCampaignName, "VideoClicked", "Billboard");
   }
   else
   {
      _root.trackCampaign(gCampaignName, "VideoClicked", gVideoEventSubChoice);
   }
   videoContainer.video.complete = videoComplete;
}
function videoComplete()
{
   trace("videoContainer.video.complete");
   if(gIsBillboard)
   {
      _root.trackCampaign(gCampaignName, "VideoComplete", "Billboard");
   }
   else
   {
      _root.trackCampaign(gCampaignName, "VideoComplete", gVideoEventSubChoice);
   }
   videoContainer.gotoAndPlay("fade");
}
function videoTransitionComplete()
{
   videoContainer.videoButton.onRelease = function()
   {
      trace("videoContainer.videoButton.onRelease");
      if(gIsBillboard)
      {
         _root.trackCampaign(gCampaignName, "ClickToSponsor", "Video", "Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName, "ClickToSponsor", "Video", gVideoEventSubChoice);
      }
      openURL(gClickURL);
   };
   videoContainer.videoButton.onRollOver = function()
   {
      _root.useArrow();
   };
   videoContainer.replayButton.onRelease = function()
   {
      trace("videoContainer.video.replayButton");
      videoContainer.gotoAndStop("video");
      videoContainer.video.complete = videoComplete;
      if(gIsBillboard)
      {
         _root.trackCampaign(gCampaignName, "VideoReplayed", "Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName, "VideoReplayed", gVideoEventSubChoice);
      }
   };
   videoContainer.replayButton.onRollOver = function()
   {
      _root.useArrow();
   };
   if(gMegaVideo)
   {
      if(gItemCardID != null && gItemCardName != null)
      {
         getItemCard(gItemCardID, gItemCardName);
      }
   }
}
function isNull(stringToCheck)
{
   if(stringToCheck == undefined || stringToCheck == "undefined" || onlySpaces(stringToCheck) || stringToCheck == null || stringToCheck == "null")
   {
      return true;
   }
   else
   {
      return false;
   }
}
function onlySpaces(stringToCheck)
{
   var _loc1_ = stringToCheck.split(" ");
   var _loc2_ = _loc1_.join("");
   if(length(_loc2_) == 0)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function stringReplace(block, find, replace) /*: 4 2 3 1 */
{
   return block.split(find).join(replace);
}
function shuffleArray(targetArray)
{
   var _loc6_ = targetArray[targetArray.length - 1];
   for(var _loc2_ = 0; _loc2_ < targetArray.length; _loc2_++)
   {
      _loc4_ = targetArray[_loc2_];
      _loc3_ = Math.floor(Math.random() * targetArray.length);
      targetArray[_loc2_] = targetArray[_loc3_];
      targetArray[_loc3_] = _loc4_;
   }
   if(targetArray[0] == _loc6_)
   {
      _loc7_ = targetArray[0];
      _loc5_ = Math.ceil(Math.random() * (targetArray.length - 1));
      targetArray[0] = targetArray[_loc5_];
      targetArray[_loc5_] = _loc7_;
   }
}
function getItemCard(cardID, cardName)
{
   trace("getItemCard" + arguments);
   if(!_root.char.avatar.checkItem(cardID))
   {
      showItemCard(cardID, gCampaignName, undefined, cardName);
   }
}
function showItemCard(cardNum, campaignName, islands, cardName) /*: 7 3 6 4 5 */
{
   trace("showItemCard" + arguments);
   _root.takeClick._visible = false;
   _root.pickedItem = cardNum;
   _root.char.avatar.getItemForIslands(cardNum, islands);
   _root.popup("getcard.swf");
   _root.trackCampaign(campaignName, "ObjectCollected", cardName);
}
function trackSubChoice()
{
   if(gSubChoice != "")
   {
      _root.trackCampaign(gCampaignName, gSubChoice, "Quest");
   }
}
function setupClickURL()
{
   clickURL.onRelease = function()
   {
      _root.trackCampaign(gCampaignName, "ClickToSponsor", gChoice, gSubChoice);
      getURL(gClickURL, "_blank");
   };
   clickURL.onRollOver = _root.useArrow;
}
function getCampaignItems(items, itemNames, cardScale, hideAfterLoad, islands) /*: 10 7 6 9 0 8 */
{
   if(cardScale != undefined)
   {
      gCardScale = cardScale;
   }
   gLoaderListener.onLoadInit = function(mc)
   {
      mc._xscale = mc._yscale = gCardScale;
      mc._x += mc._width * 0.5;
      mc._y += mc._height * 0.5;
      if(hideAfterLoad)
      {
         mc._alpha = 0;
      }
   };
   gLoader.addListener(gLoaderListener);
   var _loc4_ = undefined;
   var _loc5_ = undefined;
   for(var _loc3_ = 0; _loc3_ < items.length; _loc3_++)
   {
      _loc4_ = items[_loc3_];
      _loc5_ = itemNames[_loc3_];
      if(itemNames == undefined)
      {
         _loc5_ = String(_loc4_);
      }
      gLoader.loadClip("items/item" + _loc4_ + ".swf", this["card" + _loc3_]);
      if(!_root.char.avatar.checkItem(_loc4_))
      {
         _root.char.avatar.getItemForIslands(_loc4_, islands);
         _root.trackCampaign(gCampaignName, "ObjectCollected", _loc5_);
      }
   }
}
function gotoURL()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", gChoice, gSubChoice);
   getURL(gClickURL, "_blank");
}
function clickedStartButton()
{
   if(gNonMemberDone)
   {
      showNonMemberPopup();
   }
   else
   {
      _root.trackCampaign(gCampaignName, "NextShift");
      _root.camera.scene.nextShift();
      _root.closePopup();
   }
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
var gStartedQuiz = false;
var numComplete = 0;
var gIsBillboard = false;
var gVideoEventSubChoice = "";
var gMegaVideo = false;
var gItemCardID = null;
var gItemCardName = null;
var gCampaignName;
var gTrackingPixel;
var gClickURL;
var gFile2;
var gChoice = "";
var gSubChoice = "";
var gCardScale = 40;
var gLoader = new MovieClipLoader();
var gLoaderListener = new Object();
initCampaignVars();
setupClickURL();
var gCampaignName = "TrainPromo";
var gClickURL = "http://www.poptropica.com/island-tour/mystery-train-island.html";
var gChoice = "Win";
var gNonMemberDone = false;
var gPopupClip;
var guestsServed = _root.camera.scene.totalGuestsServed();
startButton.onRelease = Delegate.create(this, clickedStartButton);
if(guestsServed == 1)
{
   totalGuests.text = "Shift 1 complete!\nYou've served 1 guest so far!";
}
else
{
   totalGuests.text = "Shift " + _root.avatar.FunBrain_so.data.trainPromo_shift + " complete!\nYou've served " + guestsServed + " guests so far!";
}
clickURL.onRelease = Delegate.create(this, gotoURL);
clickURL.onRollOver = function()
{
   _root.useArrow();
};
startButton.onRollOver = function()
{
   _root.useArrow();
};
quitButton.onRelease = function()
{
   _root.popup("travelmap.swf");
};
quitButton.onRollOver = function()
{
   _root.useArrow();
};
if(_root.camera.scene.vipServed() > -1)
{
   vipFrame.attachMovie("vip" + _root.camera.scene.vipServed(), "vip", vipFrame.getNextHighestDepth());
   vipFrame._alpha = 0;
   itemFrame._alpha = 0;
   caurina.transitions.Tweener.addTween(vipFrame, {time: 1, transition: "linear", _alpha: 100});
   caurina.transitions.Tweener.addTween(itemFrame, {time: 1, transition: "linear", _alpha: 100});
   getCampaignItems([_root.camera.scene.itemWon()], [String(_root.camera.scene.itemWon())], 35, true);
   card0._alpha = 0;
   caurina.transitions.Tweener.addTween(card0, {time: 1, transition: "linear", _alpha: 100});
}
else
{
   vipFrame._visible = false;
   itemFrame._visible = false;
   card0._visible = false;
}
if(gNonMemberDone)
{
   _root.trackCampaign(gCampaignName, "NonMemberReachedEnd");
}
gNonMemberDone = false;
