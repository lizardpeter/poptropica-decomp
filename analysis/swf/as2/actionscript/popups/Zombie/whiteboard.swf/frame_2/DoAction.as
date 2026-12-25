function initCampaignVars()
{
   var _loc3_ = com.poptropica.models.AdCampaignType.MAIN_STREET;
   if(_root.camera.scene.ad)
   {
      _loc3_ = com.poptropica.models.AdCampaignType.BILLBOARD;
   }
   var _loc2_ = com.poptropica.models.PopModel.getInstance().getCampaignInfo(_loc3_,_root.island);
   if(_loc2_ != null)
   {
      gCampaignName = _loc2_.campaign_name;
      gTrackingPixel = _loc2_.impression_URL;
      gClickURL = _loc2_.click_through_URL;
      gFile2 = _loc2_.campaign_file2;
   }
   else if(_root.campaignVars)
   {
      gCampaignName = _root.campaignVars.campaign_name;
      gTrackingPixel = _root.campaignVars.impression_URL;
      gClickURL = _root.campaignVars.click_through_URL;
      gFile2 = _root.campaignVars.campaign_file2;
   }
   else
   {
      trace("*** initCampaignVars() no campaigns! ***");
   }
   trace("*** initCampaignVars() ***");
   trace("initCampaignVars :: gCampaignName : " + gCampaignName);
   trace("initCampaignVars :: gTrackingPixel : " + gTrackingPixel);
   trace("initCampaignVars :: gClickURL : " + gClickURL);
   trace("initCampaignVars :: gFile2 : " + gFile2);
}
function setupClickURLs(scope, symbolName, clickNames)
{
   var _loc2_;
   var _loc5_;
   var _loc3_ = new Array();
   for(var _loc9_ in scope)
   {
      _loc2_ = scope[_loc9_];
      if(typeof _loc2_ == "movieclip" || typeof _loc2_ == "object")
      {
         _loc5_ = _loc2_._name;
         if(_loc5_.slice(0,symbolName.length) == symbolName)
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
   var _loc6_;
   var _loc1_;
   if(_loc3_.length > 0)
   {
      _loc3_.sort();
      _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         if(clickNames[_loc1_] != undefined)
         {
            _loc6_ = clickNames[_loc1_];
         }
         setupClickURL(_loc3_[_loc1_],_loc6_);
         _loc1_ = _loc1_ + 1;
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
         _root.trackCampaign(gCampaignName,"ClickToSponsor","Posters","Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName,"ClickToSponsor","Posters",clickName);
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
   var _loc6_;
   var _loc4_ = 0;
   quiz._visible = false;
   i = 1;
   var _loc3_;
   while(i <= 9)
   {
      question = this["question" + i];
      if(questionList)
      {
         _loc6_ = questionList[i - 1];
         _loc5_ = [1,2,3];
         shuffleArray(_loc5_);
         question.textQ = _loc6_[0];
         _loc3_ = 1;
         while(_loc3_ < 4)
         {
            _loc4_ = _loc5_.pop();
            question["text" + _loc4_] = _loc6_[_loc3_];
            if(_loc3_ == 1)
            {
               question.correctNum = _loc4_;
            }
            _loc3_ = _loc3_ + 1;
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
      i++;
   }
   quizTarget.targetFunction = function()
   {
      quiz.fadeIn();
      char._xscale = - char.charScale;
      if(!gStartedQuiz)
      {
         gStartedQuiz = true;
         _root.trackCampaign(gCampaignName,"StartedArcadeGame");
      }
   };
}
function setupBillBoard()
{
   gIsBillboard = true;
   _root.trackCampaign(gCampaignName,"VideoImpressions","Billboard");
   setupClickURL(clickURL);
}
function loadVideo(selectedVideo, noTrackingPixel, noResize, videoWidth, videoHeight, trackingPixel)
{
   if(selectedVideo == undefined || selectedVideo == null || isNaN(selectedVideo) || selectedVideo < 0 || selectedVideo > gVideos.length - 1)
   {
      selectedVideo = 0;
   }
   gLastPlayedVideos.push(selectedVideo);
   var _loc1_;
   if(gVideos.length > 1)
   {
      _loc1_ = 0;
      while(_loc1_ < gVideoSounds.length)
      {
         if(_loc1_ == selectedVideo)
         {
            gVideoSounds[_loc1_].setVolume(100);
         }
         else
         {
            gVideoSounds[_loc1_].setVolume(0);
         }
         _loc1_ = _loc1_ + 1;
      }
      if(isNull(gVideoFiles[selectedVideo]))
      {
         gVideos[selectedVideo].play();
      }
   }
   else if(isNull(gFile2) && isNull(gVideoFiles[selectedVideo]))
   {
      gVideos[selectedVideo].play();
   }
   if(!noTrackingPixel)
   {
      sendTrackingPixel(trackingPixel);
   }
   var _loc2_ = new Object();
   _loc2_.metadataReceived = function(eventObject)
   {
      if(!noResize)
      {
         gVideos[selectedVideo].video.setSize(gVideos[selectedVideo].video.preferredWidth,gVideos[selectedVideo].video.preferredHeight);
      }
      else if(videoHeight != undefined && videoWidth != undefined)
      {
         trace("ads : using custom video dimensions : " + videoWidth + "/" + videoHeight);
         gVideos[selectedVideo].video.setSize(videoWidth,videoHeight);
      }
      gVideos[selectedVideo].video.play();
   };
   gVideos[selectedVideo].video.addEventListener("metadataReceived",_loc2_);
   if(gVideos.length > 1)
   {
      gVideos[selectedVideo].video.contentPath = gVideoFiles[selectedVideo];
   }
   else if(isNull(gVideoFiles[0]))
   {
      gVideos[selectedVideo].video.contentPath = gFile2;
   }
   else
   {
      gVideos[selectedVideo].video.contentPath = gVideoFiles[0];
   }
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
         _loc1_ = stringReplace(_loc1_,"[RANDOM]",String(random(10000)));
      }
      trace("ads : Sending tracking pixel : " + _loc1_);
      getURL("javascript: loadTrackingPixel(\'" + _loc1_ + "\')","");
   }
}
function openURL(url)
{
   if(url.indexOf("[RANDOM]") > 0)
   {
      url = stringReplace(url,"[RANDOM]",String(random(10000)));
   }
   getURL(url,"_blank");
}
function setupVideo(videoEventSubChoice, videoList, videoFileList)
{
   var _loc3_;
   if(videoList == undefined || videoList == null || videoList.length == 0)
   {
      gVideos.push(videoContainer);
      gVideoSounds.push(new Sound(gVideos[0]));
      gVideos[0].videoID = 0;
      if(videoEventSubChoice != undefined)
      {
         gVideoEventSubChoices.push(videoEventSubChoice);
      }
      else
      {
         gVideoEventSubChoices.push("");
      }
   }
   else
   {
      _loc3_ = 0;
      while(_loc3_ < videoList.length)
      {
         gVideoFiles.push(videoFileList[_loc3_]);
         if(_loc3_ == 0)
         {
            gVideos.push(videoContainer);
         }
         else
         {
            gVideos.push(this["videoContainer" + _loc3_]);
         }
         gVideoSounds.push(new Sound(gVideos[_loc3_]));
         gVideos[_loc3_].videoID = _loc3_;
         if(videoEventSubChoice != undefined)
         {
            gVideoEventSubChoices.push(videoEventSubChoice + " - " + videoList[_loc3_]);
         }
         else
         {
            gVideoEventSubChoices.push(videoList[_loc3_]);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   _loc3_ = 0;
   while(_loc3_ < gVideos.length)
   {
      gVideos[_loc3_].playButton.onRelease = function()
      {
         videoStarted(this._parent.videoID);
      };
      gVideos[_loc3_].playButton.onRollOver = function()
      {
         _root.useArrow();
      };
      _loc3_ = _loc3_ + 1;
   }
}
function videoStarted(selectedVideo)
{
   trace("videoContainer.video.playButton.onRelease");
   gVideos[selectedVideo].gotoAndStop("video");
   if(gIsBillboard)
   {
      _root.trackCampaign(gCampaignName,"VideoClicked","Billboard");
   }
   else
   {
      _root.trackCampaign(gCampaignName,"VideoClicked",gVideoEventSubChoices[selectedVideo]);
   }
   gVideos[selectedVideo].video.complete = function()
   {
      videoComplete(selectedVideo);
   };
}
function videoComplete(selectedVideo)
{
   trace("videoContainer.video.complete");
   var _loc2_;
   if(gVideos.length > 1)
   {
      gVideoSounds[selectedVideo].setVolume(100);
      _loc2_ = 0;
      while(_loc2_ < gLastPlayedVideos.length)
      {
         if(gLastPlayedVideos[_loc2_] == selectedVideo)
         {
            gLastPlayedVideos.splice(_loc2_,1);
            _loc2_ = gLastPlayedVideos.length;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(gLastPlayedVideos.length > 0)
      {
         gVideoSounds[gLastPlayedVideos[gLastPlayedVideos.length - 1]].setVolume(100);
      }
   }
   if(gIsBillboard)
   {
      _root.trackCampaign(gCampaignName,"VideoComplete","Billboard");
   }
   else
   {
      _root.trackCampaign(gCampaignName,"VideoComplete",gVideoEventSubChoices[selectedVideo]);
   }
   gVideos[selectedVideo].gotoAndPlay("fade");
}
function videoTransitionComplete(selectedVideo)
{
   if(selectedVideo == undefined || selectedVideo == null || isNaN(selectedVideo) || selectedVideo < 0 || selectedVideo > gVideos.length - 1)
   {
      selectedVideo = 0;
   }
   gVideos[selectedVideo].videoButton.onRelease = function()
   {
      trace("videoContainer.videoButton.onRelease");
      if(gIsBillboard)
      {
         _root.trackCampaign(gCampaignName,"ClickToSponsor","Video","Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName,"ClickToSponsor","Video",gVideoEventSubChoices[selectedVideo]);
      }
      openURL(gClickURL);
   };
   gVideos[selectedVideo].videoButton.onRollOver = function()
   {
      _root.useArrow();
   };
   gVideos[selectedVideo].replayButton.onRelease = function()
   {
      trace("videoContainer.video.replayButton");
      gVideos[selectedVideo].gotoAndStop("video");
      gVideos[selectedVideo].video.complete = function()
      {
         videoComplete(selectedVideo);
      };
      if(gIsBillboard)
      {
         _root.trackCampaign(gCampaignName,"VideoReplayed","Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName,"VideoReplayed",gVideoEventSubChoices[selectedVideo]);
      }
   };
   gVideos[selectedVideo].replayButton.onRollOver = function()
   {
      _root.useArrow();
   };
   if(gMegaVideo)
   {
      if(gItemCardID != null && gItemCardName != null)
      {
         getItemCard(gItemCardID,gItemCardName);
      }
   }
}
function isNull(stringToCheck)
{
   if(stringToCheck == undefined || stringToCheck == "undefined" || onlySpaces(stringToCheck) || stringToCheck == null || stringToCheck == "null")
   {
      return true;
   }
   return false;
}
function onlySpaces(stringToCheck)
{
   var _loc1_ = stringToCheck.split(" ");
   var _loc2_ = _loc1_.join("");
   if(length(_loc2_) == 0)
   {
      return true;
   }
   return false;
}
function stringReplace(block, find, replace)
{
   return block.split(find).join(replace);
}
function shuffleArray(targetArray)
{
   var _loc6_ = targetArray[targetArray.length - 1];
   var _loc2_ = 0;
   var _loc4_;
   var _loc3_;
   while(_loc2_ < targetArray.length)
   {
      _loc4_ = targetArray[_loc2_];
      _loc3_ = Math.floor(Math.random() * targetArray.length);
      targetArray[_loc2_] = targetArray[_loc3_];
      targetArray[_loc3_] = _loc4_;
      _loc2_ = _loc2_ + 1;
   }
   var _loc7_;
   var _loc5_;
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
      showItemCard(cardID,gCampaignName,undefined,cardName);
   }
}
function showItemCard(cardNum, campaignName, islands, cardName)
{
   trace("showItemCard" + arguments);
   _root.takeClick._visible = false;
   _root.pickedItem = cardNum;
   _root.char.avatar.getItemForIslands(cardNum,islands);
   _root.popup("getcard.swf");
   _root.trackCampaign(campaignName,"ObjectCollected",cardName);
}
function trackSubChoice()
{
   if(gSubChoice != "")
   {
      _root.trackCampaign(gCampaignName,gSubChoice,"Quest");
   }
}
function setupClickURL()
{
   clickURL.onRelease = function()
   {
      _root.trackCampaign(gCampaignName,"ClickToSponsor",gChoice,gSubChoice);
      getURL(gClickURL,"_blank");
   };
   clickURL.onRollOver = _root.useArrow;
}
function getCampaignItems(items, itemNames, cardScale, hideAfterLoad, islands)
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
   var _loc4_;
   var _loc5_;
   var _loc3_ = 0;
   while(_loc3_ < items.length)
   {
      _loc4_ = items[_loc3_];
      _loc5_ = itemNames[_loc3_];
      if(itemNames == undefined)
      {
         _loc5_ = String(_loc4_);
      }
      gLoader.loadClip("items/item" + _loc4_ + ".swf",this["card" + _loc3_]);
      if(!_root.char.avatar.checkItem(_loc4_))
      {
         _root.char.avatar.getItemForIslands(_loc4_,islands);
         _root.trackCampaign(gCampaignName,"ObjectCollected",_loc5_);
      }
      _loc3_ = _loc3_ + 1;
   }
}
function CheckValues()
{
   var _loc6_ = 1;
   var _loc4_;
   while(_loc6_ <= 4)
   {
      _loc4_ = 1;
      while(_loc4_ <= 6)
      {
         _root.camera.scene.wb_array[_loc6_ - 1][_loc4_ - 1] = this["x" + _loc6_ + "_" + _loc4_].active;
         _loc4_ = _loc4_ + 1;
      }
      _loc6_ = _loc6_ + 1;
   }
   var _loc7_ = true;
   var _loc5_ = 0;
   var _loc3_;
   while(_loc5_ < _root.camera.scene.wb_array.length)
   {
      _loc3_ = 0;
      while(_loc3_ < _root.camera.scene.wb_array[_loc5_].length)
      {
         if(_root.camera.scene.wb_array[_loc5_][_loc3_] != correctArray[_loc5_][_loc3_])
         {
            _loc7_ = false;
         }
         _loc3_ = _loc3_ + 1;
      }
      _loc5_ = _loc5_ + 1;
   }
   var _loc8_;
   var _loc9_;
   var _loc10_;
   if(_loc7_ == true)
   {
      _root.trc("solved!");
      _root.camera.scene.solvedWB = true;
      solvedWhiteBoard = true;
      _root.camera.scene.char.avatar.completeEvent("zombie_solvedWhiteboard");
      _loc8_ = [];
      _loc9_ = [];
      _loc8_.push(new com.greensock.TweenMax(content.blueBerries,0,{colorMatrixFilter:{colorize:6710988},delay:0.2}));
      _loc8_.push(new com.greensock.TweenMax(x1_2,0,{colorMatrixFilter:{colorize:6710988},delay:0.2}));
      _loc8_.push(new com.greensock.TweenMax(x2_2,0,{colorMatrixFilter:{colorize:6710988},delay:0.2}));
      _loc9_.push(new com.greensock.TweenMax(content.blueBerries,0,{colorMatrixFilter:{},delay:0.2}));
      _loc9_.push(new com.greensock.TweenMax(x1_2,0,{colorMatrixFilter:{},delay:0.2}));
      _loc9_.push(new com.greensock.TweenMax(x2_2,0,{colorMatrixFilter:{},delay:0.2}));
      _loc10_ = new com.greensock.TimelineMax({repeat:4,onComplete:Completed});
      _loc10_.insertMultiple(_loc8_);
      _loc10_.appendMultiple(_loc9_);
   }
   else
   {
      _root.trc("not yet solved.");
   }
}
function Completed()
{
   _root.camera.scene.SolvedWhiteboard();
}
var gStartedQuiz = false;
var numComplete = 0;
var gIsBillboard = false;
var gVideoEventSubChoices = new Array();
var gMegaVideo = false;
var gItemCardID = null;
var gItemCardName = null;
var gCampaignName;
var gTrackingPixel;
var gClickURL;
var gFile2;
var gVideoFiles = new Array();
var gVideos = new Array();
var gVideoSounds = new Array();
var gLastPlayedVideos = new Array();
var gChoice = "";
var gSubChoice = "";
var gCardScale = 40;
var gLoader = new MovieClipLoader();
var gLoaderListener = new Object();
initCampaignVars();
setupClickURL();
var correctArray = [[true,true,false,true,false,true],[false,true,true,false,true,false],[true,false,false,true,true,false],[false,false,true,false,true,true]];
var solvedWhiteBoard = false;
if(_root.camera.scene.char.avatar.checkEvent("zombie_solvedWhiteboard"))
{
   solvedWhiteBoard = true;
   com.greensock.TweenMax.to(content.blueBerries,0,{colorMatrixFilter:{colorize:6710988}});
   com.greensock.TweenMax.to(x1_2,0,{colorMatrixFilter:{colorize:6710988}});
   com.greensock.TweenMax.to(x2_2,0,{colorMatrixFilter:{colorize:6710988}});
}
notes.onRollOver = function()
{
   notes.mRoll = true;
   notes.play();
};
notes.onRollOut = function()
{
   notes.mRoll = false;
   notes.play();
};
notes.onRelease = function()
{
   _root.camera.scene.openingNoteBook = true;
   _root.camera.scene.OpenNoteBook();
};
postit.onRollOver = function()
{
   postit.play();
};
if(!_root.camera.scene.char.avatar.checkEvent("zombie_gotJoeDietPlan"))
{
   content.puddy._visible = false;
   x2_1._visible = false;
   x2_2._visible = false;
   x2_3._visible = false;
   x2_4._visible = false;
   x2_5._visible = false;
   x2_6._visible = false;
}
if(!_root.camera.scene.char.avatar.checkEvent("zombie_gotRomeroReceipt"))
{
   content.romero._visible = false;
   x1_1._visible = false;
   x1_2._visible = false;
   x1_3._visible = false;
   x1_4._visible = false;
   x1_5._visible = false;
   x1_6._visible = false;
}
if(!_root.camera.scene.char.avatar.checkEvent("zombie_gotValleyRain"))
{
   content.gamer._visible = false;
   x3_1._visible = false;
   x3_2._visible = false;
   x3_3._visible = false;
   x3_4._visible = false;
   x3_5._visible = false;
   x3_6._visible = false;
}
if(!_root.camera.scene.char.avatar.checkEvent("zombie_gotDJReceipt"))
{
   content.saturday._visible = false;
   x4_1._visible = false;
   x4_2._visible = false;
   x4_3._visible = false;
   x4_4._visible = false;
   x4_5._visible = false;
   x4_6._visible = false;
}
if(_root.camera.scene.char.avatar.FunBrain_so.data.zombie_wb_array)
{
   _root.trc("DATA FOUND");
   _root.camera.scene.wb_array = _root.camera.scene.char.avatar.FunBrain_so.data.zombie_wb_array;
}
else
{
   _root.trc("NO DATA FOUND");
   _root.camera.scene.wb_array = [[false,false,false,false,false,false],[false,false,false,false,false,false],[false,false,false,false,false,false],[false,false,false,false,false,false]];
   _root.trc(_root.camera.scene.wb_array);
}
var c = 0;
while(c < _root.camera.scene.wb_array.length)
{
   var d = 0;
   while(d < _root.camera.scene.wb_array[c].length)
   {
      if(_root.camera.scene.wb_array[c][d] == true)
      {
         this["x" + (c + 1) + "_" + (d + 1)].active = true;
         this["x" + (c + 1) + "_" + (d + 1)].gotoAndStop(2);
      }
      else
      {
         this["x" + (c + 1) + "_" + (d + 1)].active = false;
      }
      d++;
   }
   c++;
}
var a = 1;
while(a <= 4)
{
   var b = 1;
   while(b <= 6)
   {
      this["x" + a + "_" + b].onRollOver = function()
      {
         if(!solvedWhiteBoard)
         {
            this._alpha = 50;
            this.gotoAndStop(2);
         }
      };
      this["x" + a + "_" + b].onRollOut = function()
      {
         if(!solvedWhiteBoard)
         {
            this._alpha = 100;
            if(this.active == false)
            {
               this.gotoAndStop(1);
            }
            else
            {
               this.gotoAndStop(2);
            }
         }
      };
      this["x" + a + "_" + b].onRelease = function()
      {
         if(!solvedWhiteBoard)
         {
            this._alpha = 100;
            if(this.active == false)
            {
               this.gotoAndStop(2);
               this.active = true;
            }
            else
            {
               this.gotoAndStop(1);
               this.active = false;
            }
            CheckValues();
         }
      };
      b++;
   }
   a++;
}
gSubChoice = "Start";
init();
_root.useArrow;
