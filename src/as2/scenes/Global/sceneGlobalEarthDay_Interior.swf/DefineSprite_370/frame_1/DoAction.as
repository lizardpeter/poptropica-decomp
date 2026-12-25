function initCampaignVars()
{
   gCampaignName = _root.campaignVars.campaign_name;
   gTrackingPixel = _root.campaignVars.impression_URL;
   gMovieClickURL = _root.campaignVars.click_through_URL;
   gClickURL = _root.campaignVars.click_through_URL;
   gFile2 = _root.campaignVars.campaign_file2;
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
         utils.ArrayUtils.shuffleArray(_loc5_);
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
   if(utils.Utils.isNull(gFile2))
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
   if(!utils.Utils.isNull(trackingPixel))
   {
      _loc1_ = trackingPixel;
   }
   if(!utils.Utils.isNull(_loc1_))
   {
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
function startup()
{
   _root.makeBackground();
   _root.loadSceneChars(3);
}
function init()
{
}
function init2()
{
   this.initAppliances();
   this.gameTimer.addEventListener("TimesUp", mx.utils.Delegate.create(this, TimesUpEvent));
   this.createEmptyMovieClip("enter1", this.getNextHighestDepth());
   this.initMeter();
   _root.trackCampaign("EarthDay", "Started");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "norm", 16769649, 7489066, "open", "sponsorCWMB1", 1, "montgomery", "dinerWaitress", "librarian", "distressedMom", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.onRollOver = null;
   char1.onPress = null;
   char2.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16769649, 16361819, "squint", "cry", "sideBurns", 1, "prisoner1", "scuba", "badAgent", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2.onRollOver = null;
   char2.onPress = null;
   char3.createNPC(0, 0, 0, 0, "specific", 1, "norm", 16769649, 0, "squint", "van", 1, "pRockerGuy1", "musicLoverG", "Nim2", "badAgent", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3.onRollOver = null;
   char4.onPress = null;
   _root.nextFrame();
   char1._xscale = -char1.charScale;
   _root.popup("EarthDay/EarthDay_Start.swf", true, false, true);
}
function beginGame()
{
   this.gameTimer.startTimer();
   this.enter1.onEnterFrame = enterFrame;
   char1.clickTarget(charRightLimit, char1._y);
   this.updateMeter();
}
function enterFrame()
{
   this.cacheAsBitmap = true;
   timerClip._x = -_root.camera._x + 35;
   timerClip._y = -_root.camera._y + 453;
   meterVar.mc._x = -_root.camera._x + 85;
   meterVar.mc._y = -_root.camera._y + 433;
   _root.camera.scene.turnOff._x = _root.camera._xmouse - 30;
   _root.camera.scene.turnOff._y = _root.camera._ymouse - 30;
   moveTimer--;
   if(moveTimer < 0)
   {
      moveTimer = 600;
      moveNPC();
   }
   this._parent.checkHits();
}
function resetGame()
{
   _root.trackCampaign("EarthDay", "Replayed");
   char._x = 460;
   char._y = 1035;
   for(var _loc3_ = 0; _loc3_ < 13; _loc3_++)
   {
      if(String(_loc3_ / 2).length > 1)
      {
         this.appliances[_loc3_].turnOff();
      }
      else
      {
         this.appliances[_loc3_].turnOn();
      }
   }
   beginGame();
}
function checkHits()
{
   if(char3.hitTest(applianceHit0))
   {
      npcGesture(0);
      appliances[0].turnOn();
   }
   else if(char3.hitTest(applianceHit1))
   {
      npcGesture(1);
      appliances[1].turnOn();
   }
   else if(char3.hitTest(applianceHit2))
   {
      npcGesture(2);
      appliances[2].turnOn();
   }
   else if(char3.hitTest(applianceHit3))
   {
      npcGesture(3);
      appliances[3].turnOn();
   }
   else if(char3.hitTest(applianceHit4))
   {
      npcGesture(4);
      appliances[4].turnOn();
   }
   else if(char3.hitTest(applianceHit5))
   {
      npcGesture(5);
      appliances[5].turnOn();
   }
   if(char2.hitTest(applianceHit6))
   {
      npcGesture(6);
      appliances[6].turnOn();
   }
   else if(char2.hitTest(applianceHit7))
   {
      npcGesture(7);
      appliances[7].turnOn();
   }
   else if(char2.hitTest(applianceHit8))
   {
      npcGesture(8);
      appliances[8].turnOn();
   }
   else if(char2.hitTest(applianceHit9))
   {
      npcGesture(9);
      appliances[9].turnOn();
   }
   if(char1.hitTest(appliance10))
   {
      npcGesture(10);
      appliances[10].turnOn();
   }
   else if(char1.hitTest(appliance11))
   {
      npcGesture(11);
      appliances[11].turnOn();
   }
   else if(char1.hitTest(appliance12))
   {
      npcGesture(12);
      appliances[12].turnOn();
   }
}
function npcGesture(app)
{
   if(!this.appliances[app].isOn)
   {
      _loc2_ = this.attachMovie("flash", "flash" + this.getNextHighestDepth(), this.getNextHighestDepth());
      _loc2_._x = this["appliance" + app]._x;
      _loc2_._y = this["appliance" + app]._y;
   }
}
function TimesUpEvent()
{
   this.gameOver();
}
function gameOver()
{
   if(calcConsumption() < 30)
   {
      if(!char.avatar.checkItem(3110))
      {
         char.avatar.getItem(3110, "Store");
      }
      _root.trackCampaign("EarthDay", "Won");
      _root.popup("EarthDay/EarthDay_Win.swf", true, false, true);
   }
   else
   {
      _root.trackCampaign("EarthDay", "Lost");
      _root.popup("EarthDay/EarthDay_Lose.swf", true, false, true);
   }
   this.enter1.onEnterFrame = null;
}
function updateMeter()
{
   this.meterVar.update(calcConsumption());
}
function calcConsumption()
{
   var _loc5_ = undefined;
   var _loc4_ = this.appliances.length;
   var _loc3_ = 0;
   for(var _loc2_ = 0; _loc2_ < this.appliances.length; _loc2_++)
   {
      if(this.appliances[_loc2_].isOn)
      {
         _loc3_++;
      }
   }
   _loc5_ = Math.ceil(_loc3_ / _loc4_ * 100);
   return _loc5_;
}
function moveNPC()
{
   var _loc3_ = Math.ceil(Math.random() * 3);
   var _loc2_ = this["char" + _loc3_];
   if(_loc2_._x > 200)
   {
      _loc2_.clickTarget(charLeftLimit, _loc2_._y);
   }
   else
   {
      _loc2_.clickTarget(charRightLimit, _loc2_._y);
   }
}
function initMeter()
{
   this.meterVar = new code.classes.Meter(meter);
}
function initAppliances()
{
   this.appliances = new Array();
   for(var _loc2_ = 0; _loc2_ < 13; _loc2_++)
   {
      _loc3_ = undefined;
      if(String(_loc2_ / 2).length > 1)
      {
         _loc3_ = true;
      }
      else
      {
         _loc3_ = false;
      }
      _loc4_ = new code.classes.Appliance(_loc2_, this["appliance" + _loc2_], _loc3_);
      this.appliances.push(_loc4_);
   }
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
var baseGround = char._y;
var gravity = 1.5;
var leftLimit = -panBoundingBox._x;
var rightLimit = panBoundingBox._x + panBoundingBox._width;
var upLimit = -panBoundingBox._y;
var downLimit = panBoundingBox._height;
var roomName = "Descriptive Name";
var roomNo = 0;
var hasItems = false;
var appliances;
var npcData;
var consumptionRate;
var holder;
var gameTimer = new GameTimer(this, this.timerClip, this.timerClip.time, 1000, 60000, 0, true);
this.timerClip.time = 60;
var meterVar;
var moveTimer = 600;
var moveCount = 0;
var charRightLimit = 1350;
var charLeftLimit = 30;
startup();
