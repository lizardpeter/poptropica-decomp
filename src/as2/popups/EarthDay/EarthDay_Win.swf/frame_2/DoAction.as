function initCampaignVars()
{
   gCampaignName = _root.campaignVars.campaign_name;
   gTrackingPixel = _root.campaignVars.impression_URL;
   gMovieClickURL = _root.campaignVars.click_through_URL;
   gClickURL = _root.campaignVars.click_through_URL;
   gFile2 = _root.campaignVars.campaign_file2;
   trace("*** initCampaignVars() ***");
   trace("gCampaignName : " + gCampaignName);
   trace("gTrackingPixel : " + gTrackingPixel);
   trace("gMovieClickURL : " + gMovieClickURL);
   trace("gClickURL : " + gClickURL);
   trace("gFile2 : " + gFile2);
}
function setupClickURLs(scope, symbolName, clickNames) /*: 8 6 5 4 */
{
   var _loc1_ = undefined;
   var _loc3_ = undefined;
   var _loc2_ = 0;
   for(var _loc7_ in scope)
   {
      _loc1_ = scope[_loc7_];
      if(typeof _loc1_ == "movieclip" || typeof _loc1_ == "button")
      {
         _loc3_ = _loc1_._name;
         if(_loc3_.slice(0, symbolName.length) == symbolName)
         {
            if(clickNames)
            {
               setupClickURL(_loc1_, clickNames[_loc2_]);
               _loc2_++;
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
      getURL(gMovieClickURL, "_blank");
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
      getURL(gMovieClickURL, "_blank");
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
         ArrayUtils.shuffleArray(_loc5_);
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
   if(Utils.isNull(gFile2))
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
   if(!Utils.isNull(trackingPixel))
   {
      _loc1_ = trackingPixel;
   }
   if(!Utils.isNull(_loc1_))
   {
      trace("ads : Sending tracking pixel : " + _loc1_);
      getURL("javascript: loadTrackingPixel('" + (_loc1_ + random(10000)) + "')", "");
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
}
var gStartedQuiz = false;
var numComplete = 0;
var gIsBillboard = false;
var gVideoEventSubChoice = "";
var gCampaignName;
var gTrackingPixel;
var gMovieClickURL;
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
exitButton.onRelease = function()
{
   _root.avatar.FunBrain_so.data.EarthDay_win = true;
   _root.avatar.FunBrain_so.flush();
   _root.char.loadScene("GlobalEarthDay_Exterior", 646, 855);
};
exitButton.onRollOver = function()
{
   _root.useArrow();
};
var loader = new MovieClipLoader();
var loaderListener = new Object();
loaderListener.onLoadInit = function(mc)
{
   mc._xscale = mc._yscale = 45;
   mc._x += mc._width * 0.5;
   mc._y += mc._height * 0.5;
};
loader.addListener(loaderListener);
loader.loadClip("items/item3110.swf", card2);
bgHit.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
