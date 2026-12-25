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
function getCampaignItems(items, itemNames, cardScale, hideAfterLoad, islands) /*: 10 8 6 9 0 7 */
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
      if(!_root.char.avatar.checkItem(_loc4_, islands))
      {
         _root.char.avatar.getItemForIslands(_loc4_, islands);
         _root.trackCampaign(gCampaignName, "ObjectCollected", _loc5_);
      }
   }
}
function init()
{
   gChoice = "Win";
   gSubChoice = "";
   gCampaignName = "ShrinkPromo";
   _root.trackCampaign(gCampaignName, gChoice, gSubChoice);
   score.text = 0;
   bonus.text = 0;
   totalClip.total.text = "";
   totalClip._xscale = totalClip._yscale = 0;
   totalLabel._visible = bonus._visible = bonusLabel._visible = false;
   prizeText._alpha = 0;
   newRankLabel._visible = false;
   rankLabel._visible = false;
   card0._visible = false;
   membersOnlyText._visible = false;
   checkForPrize();
   title.text = "Course Complete!";
   if(gTotalScore > gMaxPrizeScore)
   {
      gBarMaxScore = gMaxPrizeScore;
   }
   this.onEnterFrame = function()
   {
      if(Number(gLSO.data.shrinkRayPromo_score) > 400000)
      {
         gScoreIncrement = 10000;
      }
      if(Number(score.text) + gScoreIncrement <= Number(gLSO.data.shrinkRayPromo_score))
      {
         score.text = Number(score.text) + gScoreIncrement;
      }
      else
      {
         score.text = gLSO.data.shrinkRayPromo_score;
         if(Number(gLSO.data.shrinkRayPromo_bonus) > 0)
         {
            bonus._visible = bonusLabel._visible = true;
            if(Number(bonus.text) + gScoreIncrement <= Number(gLSO.data.shrinkRayPromo_bonus))
            {
               bonus.text = Number(bonus.text) + gScoreIncrement;
            }
            else
            {
               newRankLabel._visible = true;
               rankLabel._visible = true;
               totalLabel._visible = true;
               bonus.text = gLSO.data.shrinkRayPromo_bonus;
               totalClip.total.text = gTotalScore;
               utils.ImageUtils.customBounceTransition(totalClip);
               if(_root.camera.scene.gPrizeIndex > 0 || gLSO.data.shrinkRayPromo_win)
               {
                  updateBar();
               }
               if(gPrize != null)
               {
                  setTimeout(showPrize, 500);
               }
               delete this.onEnterFrame;
            }
         }
         else
         {
            newRankLabel._visible = true;
            rankLabel._visible = true;
            totalLabel._visible = true;
            totalClip.total.text = gTotalScore;
            utils.ImageUtils.customBounceTransition(totalClip);
            if(_root.camera.scene.gPrizeIndex > 0 || gLSO.data.shrinkRayPromo_win)
            {
               updateBar();
            }
            setTimeout(showPrizes, 500);
            delete this.onEnterFrame;
         }
      }
   };
   startButton.onRelease = function()
   {
      _root.trackCampaign(gCampaignName, "Replay");
      gLSO.data.shrinkRayPromo_restart = true;
      gLSO.flush();
      _root.char.loadScene("Promo", 266, 2260, "Shrink");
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
   setupPrizes();
   hideMembersOnly();
   meter.bar._yscale = 0;
}
function hideMembersOnly()
{
   barPrize2.membersOnly._visible = false;
   barPrize3.membersOnly._visible = false;
   barPrize4.membersOnly._visible = false;
   var _loc2_ = new Color(barPrize0.item.skinShape);
   _loc2_.setRGB(_root.char.avatar.skinColor);
   _loc2_ = new Color(barPrize2.item.skinShape);
   _loc2_.setRGB(_root.char.avatar.skinColor);
   _loc2_ = new Color(barPrize3.item.skinShape);
   _loc2_.setRGB(_root.char.avatar.skinColor);
}
function updateBar(finalBar) /*: 10 9 */
{
   var _loc3_ = 100 / _root.camera.scene.PRIZE_SCORE.length;
   var _loc4_ = _loc3_ * (gBarPrizeIndex + 1);
   caurina.transitions.Tweener.addTween(meter.bar, {transition: "linear", time: 0.75, _yscale: _loc4_, onComplete: Delegate.create(this, nextBarPrize, finalBar)});
}
function nextBarPrize(finalBar)
{
   if(!finalBar)
   {
      utils.ImageUtils.customBounceTransition(this["barPrize" + gBarPrizeIndex]);
      this["barPrize" + gBarPrizeIndex]._alpha = 100;
      this["barPrize" + gBarPrizeIndex].itemBg.gotoAndStop("won");
   }
   if(gBarPrizeIndex < gCurrentPrizeIndex)
   {
      gBarPrizeIndex++;
      updateBar();
   }
   else if(gShowMembersOnly)
   {
      if(finalBar)
      {
         membersOnlyText._visible = true;
         membersOnlyText.onRelease = Delegate.create(this, learnMore);
         membersOnlyText.onRollOver = _root.useArrow;
         barPrize2.membersOnly._visible = true;
         barPrize3.membersOnly._visible = true;
         barPrize4.membersOnly._visible = true;
         newRankLabel.text = "Upgrade Locked!";
      }
      else
      {
         gBarPrizeIndex++;
         updateBar(true);
      }
   }
}
function setupPrizes()
{
   for(var _loc3_ = 0; _loc3_ < _root.camera.scene.PRIZE_NAME.length; _loc3_++)
   {
      _loc5_ = _root.camera.scene.PRIZE_NAME[_loc3_];
      _loc4_ = this["barPrize" + _loc3_];
      _loc4_.onRollOver = Delegate.create(this, showUnlockName, _loc4_, _loc5_);
      _loc4_.onRollOut = Delegate.create(this, hideUnlockName);
   }
}
function showUnlockName(clip, unlockName)
{
   hideUnlockName();
   gUnlockName = this.attachMovie("unlockName", "unlockName", this.getNextHighestDepth());
   gUnlockName._x = clip._x;
   gUnlockName._y = clip._y - clip._height * 0.55;
   gUnlockName.label.text = unlockName;
}
function hideUnlockName()
{
   gUnlockName.removeMovieClip();
}
function showPrize() /*: 4 */
{
   caurina.transitions.Tweener.addTween(prizeText, {_alpha: 100, time: 0.5, transition: "linear"});
   caurina.transitions.Tweener.addTween(card0, {_alpha: 100, time: 0.5, transition: "linear"});
}
function checkForPrize()
{
   var _loc4_ = "";
   var _loc2_ = "Rank " + Number(_root.camera.scene.gPrizeIndex) + "/" + 5;
   var _loc3_ = _root.camera.scene.MAX_PRIZE_INDEX_MEMBER - _root.camera.scene.gPrizeIndex + 1;
   var _loc5_ = _root.isActiveMember();
   if(gLSO.data.shrinkRayPromo_win)
   {
      gCurrentPrizeIndex = _root.camera.scene.gPrizeIndex;
   }
   else
   {
      gCurrentPrizeIndex = _root.camera.scene.gPrizeIndex - 1;
   }
   if(_root.camera.scene.gPrizeIndex <= _root.camera.scene.gCurrentMaxPrizeIndex && gLSO.data.shrinkRayPromo_win)
   {
      gPrize = _root.camera.scene.PRIZE_ORDER[_root.camera.scene.gPrizeIndex];
      _loc6_ = _root.camera.scene.PRIZE_NAME[_root.camera.scene.gPrizeIndex];
      _root.trackCampaign(gCampaignName, "New Unlock", _root.camera.scene.gPrizeIndex);
      card0._visible = true;
      getCampaignItems([gPrize], [_loc6_], 65, true, ["Store"]);
      _loc3_--;
      _loc4_ = "Got new upgrade!";
      if(_loc3_ == 0)
      {
         _loc4_ = "You got all the upgrades!";
         _loc2_ = "Nice work!";
      }
      else if(_loc3_ == 1)
      {
         _loc2_ = "1 upgrade left to go!";
      }
      else
      {
         _loc2_ = _loc3_ + " upgrades left to go!";
      }
   }
   else if(!_loc5_)
   {
      if(_root.camera.scene.gPrizeIndex - 1 == _root.camera.scene.gCurrentMaxPrizeIndex && gTotalScore >= _root.camera.scene.PRIZE_SCORE[_root.camera.scene.gPrizeIndex])
      {
         _loc4_ = "";
         _root.trackCampaign(gCampaignName, "Non-member hit max");
         gCurrentPrizeIndex = 1;
         gShowMembersOnly = true;
      }
      if(_loc3_ == 1)
      {
         _loc2_ = "1 upgrade left to go!";
      }
      else
      {
         _loc2_ = _loc3_ + " upgrades left to go!";
      }
   }
   newRankLabel.text = _loc4_;
   rankLabel.text = _loc2_;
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
var gLSO = SharedObject.getLocal("Char", "/");
var gPrize = null;
var gTotalScore = Number(gLSO.data.shrinkRayPromo_score) + Number(gLSO.data.shrinkRayPromo_bonus);
var gMaxPrizeScore = _root.camera.scene.PRIZE_SCORE[_root.camera.scene.PRIZE_SCORE.length - 1];
var gScoreIncrement = 1000;
var gBarMaxScore = gTotalScore;
var gBarScore = 0;
var gBarPrizeIndex = 0;
var gUnlockName;
var gShowMembersOnly = false;
var gCurrentPrizeIndex = 0;
init();
