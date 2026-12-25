function initCampaignVars()
{
   var _loc4_ = com.poptropica.models.AdCampaignType.MAIN_STREET;
   if(_root.camera.scene.ad)
   {
      _loc4_ = com.poptropica.models.AdCampaignType.BILLBOARD;
   }
   var _loc2_ = com.poptropica.models.PopModel.getInstance().getCampaignInfo(_loc4_, _root.island);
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
   if(_root.camera.scene.adArea && !gIsBillboard)
   {
      _loc3_ = _root.camera.scene.createEmptyMovieClip("adBuildingCameraControl", _root.camera.scene.getNextHighestDepth());
      _loc5_ = new MovieClipLoader();
      _loc5_.loadClip("externalAssets/adPanCam.swf", _loc3_);
      _loc3_._x = _root.camera.scene.char._x;
      _loc3_._y = _root.camera.scene.adArea._y - 125;
   }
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
function loadVideo(selectedVideo, noTrackingPixel, noResize, videoWidth, videoHeight, trackingPixel)
{
   if(selectedVideo == undefined || selectedVideo == null || isNaN(selectedVideo) || selectedVideo < 0 || selectedVideo > gVideos.length - 1)
   {
      selectedVideo = 0;
   }
   gLastPlayedVideos.push(selectedVideo);
   if(gVideos.length > 1)
   {
      for(_loc1_ = 0; _loc1_ < gVideoSounds.length; _loc1_++)
      {
         if(_loc1_ == selectedVideo)
         {
            gVideoSounds[_loc1_].setVolume(100);
         }
         else
         {
            gVideoSounds[_loc1_].setVolume(0);
         }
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
         gVideos[selectedVideo].video.setSize(gVideos[selectedVideo].video.preferredWidth, gVideos[selectedVideo].video.preferredHeight);
      }
      else if(videoHeight != undefined && videoWidth != undefined)
      {
         trace("ads : using custom video dimensions : " + videoWidth + "/" + videoHeight);
         gVideos[selectedVideo].video.setSize(videoWidth, videoHeight);
      }
      gVideos[selectedVideo].video.play();
   };
   gVideos[selectedVideo].video.addEventListener("metadataReceived", _loc2_);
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
function setupVideo(videoEventSubChoice, videoList, videoFileList)
{
   var _loc3_ = undefined;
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
      for(_loc3_ = 0; _loc3_ < videoList.length; _loc3_++)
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
      }
   }
   for(_loc3_ = 0; _loc3_ < gVideos.length; _loc3_++)
   {
      gVideos[_loc3_].playButton.onRelease = function()
      {
         videoStarted(this._parent.videoID);
      };
      gVideos[_loc3_].playButton.onRollOver = function()
      {
         _root.useArrow();
      };
   }
}
function videoStarted(selectedVideo)
{
   trace("videoContainer.video.playButton.onRelease");
   gVideos[selectedVideo].gotoAndStop("video");
   if(gIsBillboard)
   {
      _root.trackCampaign(gCampaignName, "VideoClicked", "Billboard");
   }
   else
   {
      _root.trackCampaign(gCampaignName, "VideoClicked", gVideoEventSubChoices[selectedVideo]);
   }
   gVideos[selectedVideo].video.complete = function()
   {
      videoComplete(selectedVideo);
   };
}
function videoComplete(selectedVideo)
{
   trace("videoContainer.video.complete");
   if(gVideos.length > 1)
   {
      gVideoSounds[selectedVideo].setVolume(100);
      for(_loc2_ = 0; _loc2_ < gLastPlayedVideos.length; _loc2_++)
      {
         if(gLastPlayedVideos[_loc2_] == selectedVideo)
         {
            gLastPlayedVideos.splice(_loc2_, 1);
            _loc2_ = gLastPlayedVideos.length;
         }
      }
      if(gLastPlayedVideos.length > 0)
      {
         gVideoSounds[gLastPlayedVideos[gLastPlayedVideos.length - 1]].setVolume(100);
      }
   }
   if(gIsBillboard)
   {
      _root.trackCampaign(gCampaignName, "VideoComplete", "Billboard");
   }
   else
   {
      _root.trackCampaign(gCampaignName, "VideoComplete", gVideoEventSubChoices[selectedVideo]);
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
         _root.trackCampaign(gCampaignName, "ClickToSponsor", "Video", "Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName, "ClickToSponsor", "Video", gVideoEventSubChoices[selectedVideo]);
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
         _root.trackCampaign(gCampaignName, "VideoReplayed", "Billboard");
      }
      else
      {
         _root.trackCampaign(gCampaignName, "VideoReplayed", gVideoEventSubChoices[selectedVideo]);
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
   if(gTrackingPixelCard)
   {
      trace("card tracking pixel: " + gTrackingPixelCard);
      getURL("javascript: loadTrackingPixel('" + gTrackingPixelCard + "')", "");
   }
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
function changeLook($lookNum)
{
   switch($lookNum)
   {
      case 1:
         currentMark = "bl_promqueenc3";
         char.avatar.marksFrame = "bl_promqueenc3";
         char.avatar.mouthFrame = 265;
         char.avatar.loadPart("marks", "bl_promqueenc3");
         char.avatar.loadPart("mouth", 265);
         break;
      case 2:
         currentMark = "bl_punkc1";
         char.avatar.marksFrame = "bl_punkc1";
         char.avatar.mouthFrame = 19;
         char.avatar.loadPart("marks", "bl_punkc1");
         char.avatar.loadPart("mouth", 19);
         break;
      case 3:
         currentMark = "bl_gothgirlc3";
         char.avatar.marksFrame = "bl_gothgirlc3";
         char.avatar.mouthFrame = 109;
         char.avatar.loadPart("marks", "bl_gothgirlc3");
         char.avatar.loadPart("mouth", 109);
         break;
   }
   updatePlayerChar();
}
function resetLook()
{
   var _loc2_ = _root.camera.scene.char.avatar.FunBrain_so.data.BL_muPriorLook;
   var _loc3_ = _loc2_.split(",");
   char.avatar.setLook(_loc3_);
   char.avatar.setParts();
   updatePlayerChar();
}
function changeLipColor($colorNum)
{
   _root.trc("changeLipColor");
   if(currentMark != null)
   {
      switch(currentMark.slice(0, -1))
      {
         case "bl_promqueenc":
            switch($colorNum)
            {
               case 1:
                  char.avatar.mouthFrame = 443;
                  char.avatar.loadPart("mouth", 443);
                  break;
               case 2:
                  char.avatar.mouthFrame = 444;
                  char.avatar.loadPart("mouth", 444);
                  break;
               case 3:
                  char.avatar.mouthFrame = 265;
                  char.avatar.loadPart("mouth", 265);
                  break;
               case 4:
                  char.avatar.mouthFrame = 445;
                  char.avatar.loadPart("mouth", 445);
                  break;
            }
            break;
         case "bl_punkc":
            switch($colorNum)
            {
               case 1:
                  char.avatar.mouthFrame = 19;
                  char.avatar.loadPart("mouth", 19);
                  break;
               case 2:
                  char.avatar.mouthFrame = 446;
                  char.avatar.loadPart("mouth", 446);
                  break;
               case 3:
                  char.avatar.mouthFrame = 447;
                  char.avatar.loadPart("mouth", 447);
                  break;
               case 4:
                  char.avatar.mouthFrame = 448;
                  char.avatar.loadPart("mouth", 448);
                  break;
            }
            break;
         case "bl_gothgirlc":
            switch($colorNum)
            {
               case 1:
                  char.avatar.mouthFrame = 449;
                  char.avatar.loadPart("mouth", 449);
                  break;
               case 2:
                  char.avatar.mouthFrame = 450;
                  char.avatar.loadPart("mouth", 450);
                  break;
               case 3:
                  char.avatar.mouthFrame = 451;
                  char.avatar.loadPart("mouth", 451);
                  break;
               case 4:
                  char.avatar.mouthFrame = 109;
                  char.avatar.loadPart("mouth", 109);
                  break;
            }
            break;
      }
   }
   updatePlayerChar();
}
function changeMarkColor($colorNum)
{
   if(currentMark != null)
   {
      currentMark = currentMark.slice(0, -1);
      currentMark += String($colorNum);
      char.avatar.marksFrame = currentMark;
      char.avatar.loadPart("marks", currentMark);
   }
   updatePlayerChar();
}
function updatePlayerChar()
{
   var _loc3_ = char.avatar.getLook();
   var _loc2_ = _loc3_.split(",");
   _root.camera.scene.char.avatar.setLook(_loc2_);
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   if(_root.camera.scene.gScene._savedLook == null || _root.camera.scene.gScene._savedLook.fullLook == undefined)
   {
      _root.camera.scene.gScene._savedLook = _root.camera.scene.gScene._player.look;
   }
   _root.camera.scene.gScene._savedLook.fullLook = _loc2_;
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
var currentMark;
var currentMouth;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
var c = 0;
var _player;
var _savedLook;
this.onEnterFrame = function() /*: 6 */
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      _loc4_ = _root.camera.scene.char.avatar.getLook();
      _loc3_ = _loc4_.split(",");
      if(!_root.camera.scene.char.avatar.FunBrain_so.data.BL_muPriorLook)
      {
         _root.camera.scene.char.avatar.FunBrain_so.data.BL_muPriorLook = _loc4_;
      }
      currentMark = _loc3_[6];
      _root.trc(_loc3_);
      char.avatar.nextFrame();
      char.nextFrame();
      char.avatar.setLook(_loc3_);
      this.onEnterFrame = function() /*: 3 */
      {
         if(c >= 5)
         {
            delete this.onEnterFrame;
            com.greensock.TweenLite.to(screenBlock, 0.5, {_alpha: 0});
         }
         else
         {
            c++;
         }
      };
   }
};
look1.onRelease = function()
{
   changeLook(1);
};
look2.onRelease = function()
{
   changeLook(2);
};
look3.onRelease = function()
{
   changeLook(3);
};
lipstick1.onRelease = function()
{
   changeLipColor(1);
};
lipstick2.onRelease = function()
{
   changeLipColor(2);
};
lipstick3.onRelease = function()
{
   changeLipColor(3);
};
lipstick4.onRelease = function()
{
   changeLipColor(4);
};
markColor1.onRelease = function()
{
   changeMarkColor(1);
};
markColor2.onRelease = function()
{
   changeMarkColor(2);
};
markColor3.onRelease = function()
{
   changeMarkColor(3);
};
markColor4.onRelease = function()
{
   changeMarkColor(4);
};
markColor5.onRelease = function()
{
   changeMarkColor(5);
};
markColor6.onRelease = function()
{
   changeMarkColor(6);
};
makeupRemover.onRelease = resetLook;
gSubChoice = "Start";
init();
