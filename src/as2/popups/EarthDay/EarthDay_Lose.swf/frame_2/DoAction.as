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
function setupClickURLs(scope, symbolName, clickNames) /*: 8 6 3 5 */
{
   var _loc1_ = undefined;
   var _loc2_ = undefined;
   var _loc4_ = 0;
   for(var _loc7_ in scope)
   {
      _loc1_ = scope[_loc7_];
      if(typeof _loc1_ == "movieclip" || typeof _loc1_ == "object")
      {
         _loc2_ = _loc1_._name;
         trace(_loc2_ + " elementName.slice(0, symbolName.length) : " + _loc2_.slice(0, symbolName.length));
         if(_loc2_.slice(0, symbolName.length) == symbolName)
         {
            if(clickNames)
            {
               setupClickURL(_loc1_, clickNames[_loc4_]);
               _loc4_++;
            }
            else
            {
               setupClickURL(_loc1_);
            }
         }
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
      getURL(gClickURL, "_blank");
   };
   clickSymbol.onRollOver = function()
   {
      _root.useArrow();
   };
}
function setupPosters()
{
   poster.onRelease = function()
   {
      if(gIsBillboard)
      {
         _root.trackCampaign(gCampaignName, "ClickToSponsor", "Posters", "Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName, "ClickToSponsor", "Posters");
      }
      getURL(gClickURL, "_blank");
   };
   poster.onRollOver = function()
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
   clickURL.onRelease = function()
   {
      trace("clickURL.onRelease");
      _root.trackCampaign(gCampaignName, "ClickToSponsor", "Billboard");
      getURL(gClickURL, "_blank");
   };
   clickURL.onRollOver = function()
   {
      _root.useArrow();
   };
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
function sendTrackingPixel(trackingPixel, noRandom)
{
   var _loc1_ = gTrackingPixel;
   if(!isNull(trackingPixel))
   {
      _loc1_ = trackingPixel;
   }
   if(!isNull(_loc1_))
   {
      trace("ads : Sending tracking pixel : " + _loc1_);
      if(noRandom)
      {
         getURL("javascript: loadTrackingPixel('" + _loc1_ + "')", "");
      }
      else
      {
         getURL("javascript: loadTrackingPixel('" + (_loc1_ + random(10000)) + "')", "");
      }
   }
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
      getURL(gClickURL, "_blank");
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
initCampaignVars();
var gSubChoice = "Interior Posters";
clickURL.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", gSubChoice);
   getURL(gClickURL, "_blank");
};
clickURL.onRollOver = _root.useArrow;
gSubChoice = "Lose";
_root.trackCampaign("EarthDay", "Lose", "Quest");
exitButton.onRelease = function()
{
   _root.char.loadScene("GlobalEarthDay_Exterior", 646, 855);
};
exitButton.onRollOver = function()
{
   _root.useArrow();
};
replayButton.onRelease = function()
{
   _root.trackCampaign("EarthDay", "Replayed", "Quest");
   _root.camera.scene.resetGame();
   _root.popupBack.btnClose.onRelease();
};
replayButton.onRollOver = function()
{
   _root.useArrow();
};
bgHit.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
