function initCampaignVars(vendorCart, photoBooth)
{
   if(_root.camera.scene.vendorCartHolder && vendorCart)
   {
      gType = com.poptropica.models.AdCampaignType.VENDOR_CART;
   }
   if(_root.camera.scene.photoBoothHolder && photoBooth)
   {
      gType = com.poptropica.models.AdCampaignType.PHOTO_BOOTH;
   }
   var _loc2_ = com.poptropica.models.PopModel.getInstance().getCampaignInfo(gType,_root.island);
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
   videoListener = new LocalConnection();
   videoListener.allowDomain("*");
   videoListener.videoComplete = function(selectedVideo)
   {
      videoComplete(selectedVideo,true);
   };
   videoListener.videoSponsor = function(selectedVideo)
   {
      videoGoSponsorSite(selectedVideo);
   };
   videoListener.videoClose = function(selectedVideo)
   {
      videoComplete(selectedVideo,false);
   };
   try
   {
      videoListener.connect("_videoListenerConnection");
   }
   catch(e:Error)
   {
      trace("Video Listener Error: " + e.message);
   }
   if(gFile2.indexOf("VAST=") == 0)
   {
      vastEnabled = true;
      vastTagURL = gFile2.substr(5);
      getVastData();
   }
   var _loc3_;
   var _loc4_;
   if(_root.camera.scene.adArea && !gIsBillboard)
   {
      _loc3_ = _root.camera.scene.createEmptyMovieClip("adBuildingCameraControl",_root.camera.scene.getNextHighestDepth());
      _loc4_ = new MovieClipLoader();
      _loc4_.loadClip("externalAssets/adPanCam.swf",_loc3_);
      _loc3_._x = _root.camera.scene.char._x;
      _loc3_._y = _root.camera.scene.adArea._y - 125;
   }
   checkBranding(gCampaignName);
}
function getVastData()
{
   videoImpressionURLs = new Array();
   trackVideoStartURLs = new Array();
   trackVideoFirstQuartileURLs = new Array();
   trackVideoMidpointURLs = new Array();
   trackVideoThirdQuartileURLs = new Array();
   trackVideoCompleteURLs = new Array();
   videoClickTrackingURLs = new Array();
   videoClickThroughURL = new String("");
   videoFileURL = new String("");
   var _loc1_ = vastTagURL;
   if(_loc1_.indexOf("[RANDOM]") != -1)
   {
      _loc1_ = stringReplace(_loc1_,"[RANDOM]",String(random(1000000000)));
   }
   if(_loc1_.indexOf("[timestamp]") != -1)
   {
      _loc1_ = stringReplace(_loc1_,"[timestamp]",String(random(1000000000)));
   }
   var _loc2_ = new LoadVars();
   var _loc3_ = "";
   _loc2_.onData = vastDataLoaded;
   _loc2_.load(_loc1_);
}
function vastDataLoaded(data)
{
   delete vastLoader.onData;
   var _loc2_ = data.split("\n");
   var _loc1_ = 0;
   while(_loc1_ < _loc2_.length)
   {
      while(_loc2_[_loc1_].charAt(0) == " ")
      {
         _loc2_[_loc1_] = _loc2_[_loc1_].substr(1);
      }
      if(_loc2_[_loc1_].charCodeAt(_loc2_[_loc1_].length - 1) == 13)
      {
         _loc2_[_loc1_] = _loc2_[_loc1_].substr(0,_loc2_[_loc1_].length - 1);
      }
      _loc1_ = _loc1_ + 1;
   }
   vastData = _loc2_.join("");
   parseXML();
}
function parseXML()
{
   var _loc5_;
   var _loc3_;
   var _loc1_;
   var _loc2_ = new XML(vastData);
   var _loc4_;
   _loc5_ = 0;
   while(_loc5_ < _loc2_.firstChild.firstChild.firstChild.childNodes.length)
   {
      if(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].nodeName == "Impression")
      {
         videoImpressionURLs.push(stringReplace(String(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild),"&amp;","&"));
      }
      else if(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].nodeName == "Creatives")
      {
         _loc3_ = 0;
         while(_loc3_ < _loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes.length)
         {
            switch(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].nodeName)
            {
               case "TrackingEvents":
                  _loc1_ = 0;
                  while(_loc1_ < _loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].childNodes.length)
                  {
                     _loc4_ = stringReplace(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].childNodes[_loc1_].firstChild.toString(),"&amp;","&");
                     switch(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].childNodes[_loc1_].attributes.event)
                     {
                        case "start":
                           trackVideoStartURLs.push(_loc4_);
                           break;
                        case "firstQuartile":
                           trace(_loc4_);
                           trackVideoFirstQuartileURLs.push(_loc4_);
                           break;
                        case "midpoint":
                           trackVideoMidpointURLs.push(_loc4_);
                           break;
                        case "thirdQuartile":
                           trackVideoThirdQuartileURLs.push(_loc4_);
                           break;
                        case "complete":
                           trackVideoCompleteURLs.push(_loc4_);
                     }
                     _loc1_ = _loc1_ + 1;
                  }
                  break;
               case "VideoClicks":
                  _loc1_ = 0;
                  while(_loc1_ < _loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].childNodes.length)
                  {
                     if(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].childNodes[_loc1_].nodeName == "ClickThrough")
                     {
                        videoClickThroughURL = stringReplace(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].childNodes[_loc1_].firstChild.toString(),"&amp;","&");
                     }
                     else if(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].childNodes[_loc1_].nodeName == "ClickTracking")
                     {
                        videoClickTrackingURLs.push(stringReplace(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].childNodes[_loc1_].firstChild.toString(),"&amp;","&"));
                     }
                     _loc1_ = _loc1_ + 1;
                  }
                  break;
               case "MediaFiles":
                  videoFileURL = stringReplace(_loc2_.firstChild.firstChild.firstChild.childNodes[_loc5_].firstChild.firstChild.childNodes[_loc3_].firstChild.firstChild.toString(),"&amp;","&");
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      _loc5_ = _loc5_ + 1;
   }
   gFile2 = videoFileURL;
   _loc5_ = 0;
   while(_loc5_ < trackVideoStartURLs.length)
   {
      videoImpressionURLs.push(trackVideoStartURLs[_loc5_]);
      _loc5_ = _loc5_ + 1;
   }
   vastReady = true;
   if(vastReset)
   {
      vastReset = false;
      videoStarted(0,false);
   }
   else
   {
      setupVideo();
   }
}
function setupClickURLs(scope, symbolName, clickNames)
{
   var _loc2_;
   var _loc6_;
   var _loc3_ = new Array();
   for(var _loc9_ in scope)
   {
      _loc2_ = scope[_loc9_];
      if(typeof _loc2_ == "movieclip" || typeof _loc2_ == "object")
      {
         _loc6_ = _loc2_._name;
         if(_loc6_.slice(0,symbolName.length) == symbolName)
         {
            if(clickNames)
            {
               _loc3_.push(_loc2_);
            }
            else
            {
               setupClickURL(_loc2_,"Poster",symbolName);
            }
         }
      }
   }
   var _loc7_;
   var _loc1_;
   if(_loc3_.length > 0)
   {
      _loc3_.sort();
      _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         if(clickNames[_loc1_] != undefined)
         {
            _loc7_ = clickNames[_loc1_];
         }
         setupClickURL(_loc3_[_loc1_],"Poster",_loc7_);
         _loc1_ = _loc1_ + 1;
      }
   }
}
function setupClickURL(clickSymbol, category, clickName)
{
   clickSymbol.onRelease = function()
   {
      _root.trackCampaign(gCampaignName,"ClickToSponsor",category,clickName);
      processURL(gClickURL,category,clickName);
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
function sendTrackingPixel(trackingPixel)
{
   var _loc2_ = gTrackingPixel;
   if(!isNull(trackingPixel))
   {
      _loc2_ = trackingPixel;
   }
   if(!isNull(_loc2_))
   {
      _root.sendTrackingPixel(_loc2_,gCampaignName,"AdImpression");
   }
}
function sendTrackingPixels(trackingPixels)
{
   trace("sendTrackingPixels" + trackingPixels);
   if(trackingPixels.length == 1)
   {
      sendTrackingPixel(trackingPixels[0]);
      return undefined;
   }
   trace("sendTrackingPixels multiple");
   var _loc3_ = "";
   var _loc1_ = 0;
   while(_loc1_ < trackingPixels.length)
   {
      pixelURL = trackingPixels[_loc1_];
      if(pixelURL.indexOf("[RANDOM]") != -1)
      {
         pixelURL = stringReplace(pixelURL,"[RANDOM]",String(random(1000000000)));
      }
      if(pixelURL.indexOf("[timestamp]") != -1)
      {
         pixelURL = stringReplace(pixelURL,"[timestamp]",String(random(1000000000)));
      }
      if(_loc1_ != 0)
      {
         _loc3_ += ", ";
      }
      _loc3_ += "\'" + pixelURL + "\'";
      _loc1_ = _loc1_ + 1;
   }
   getURL("javascript: loadTrackingPixels(" + _loc3_ + ")","");
}
function setupVideo(multipleContainers, locked)
{
   trace("video setup");
   if(locked == undefined)
   {
      locked = false;
   }
   _locked = locked;
   if(vastEnabled && !vastReady)
   {
      for(var _loc10_ in videoContainer)
      {
         if(_loc10_ == "clickURLButton")
         {
            videoContainer[_loc10_]._visible = false;
         }
         if(_loc10_ == "clickURLButton" || _loc10_ == "playButton" || _loc10_ == "replayButton")
         {
            videoContainer[_loc10_].gotoAndStop(1);
         }
      }
      return undefined;
   }
   if(multipleContainers == undefined)
   {
      multipleContainers = false;
   }
   gVideoFiles = gFile2.split(",");
   var _loc3_;
   if(multipleContainers)
   {
      _loc3_ = 0;
      while(_loc3_ < gVideoFiles.length)
      {
         gVideos.push(this["videoContainer" + (_loc3_ + 1)]);
         _loc3_ = _loc3_ + 1;
      }
   }
   else
   {
      gVideos.push(videoContainer);
   }
   _loc3_ = 0;
   var _loc8_;
   var _loc4_;
   var _loc6_;
   var _loc5_;
   while(_loc3_ < gVideos.length)
   {
      gVideos[_loc3_].videoID = _loc3_;
      gVideos[_loc3_].gotoAndStop(1);
      gVideos[_loc3_].video.complete = function()
      {
         videoComplete(this._parent.videoID,true);
      };
      gVideos[_loc3_].progressBar._visible = false;
      gVideos[_loc3_].progressBar.bar._width = 0;
      _loc8_ = new Object();
      _loc8_.metadataReceived = function(eventObject)
      {
         trace("actual video width: " + eventObject.target.metadata.width);
         trace("actual video height: " + eventObject.target.metadata.height);
         eventObject.target.setSize(eventObject.target.preferredWidth,eventObject.target.preferredHeight);
         _videoDuration = eventObject.target.metadata.duration;
      };
      gVideos[_loc3_].video.addEventListener("metadataReceived",_loc8_);
      for(var _loc9_ in gVideos[_loc3_])
      {
         _loc4_ = gVideos[_loc3_][_loc9_];
         _loc6_ = false;
         if(_loc9_.indexOf("clickURLButton") != -1)
         {
            _loc4_.onRelease = function()
            {
               videoGoSponsorSite(this._parent.videoID);
            };
            _loc6_ = true;
         }
         else if(_loc9_.indexOf("playButton") != -1)
         {
            _loc5_ = Number(_loc9_.substr(_loc9_.length - 1));
            if(isNaN(_loc5_))
            {
               _loc5_ = _loc3_;
            }
            else
            {
               _loc5_ = _loc5_ - 1;
            }
            _loc4_.videoNum = _loc5_;
            _loc4_.onRelease = function()
            {
               gVideoNumber = this.videoNum;
               trace("video number: " + gVideoNumber);
               var _loc2_ = this._name.indexOf("replayButton") == -1;
               if(vastEnabled && !_loc2_)
               {
                  vastReset = true;
                  getVastData();
               }
               else
               {
                  videoStarted(this._parent.videoID,_loc2_);
               }
            };
            _loc6_ = true;
         }
         if(_loc6_)
         {
            _loc4_.onRollOver = function()
            {
               if(this._visible)
               {
                  _root.useArrow();
                  this.gotoAndStop(2);
               }
            };
            _loc4_.onRollOut = function()
            {
               if(this._visible)
               {
                  this.gotoAndStop(1);
               }
            };
            _loc4_.gotoAndStop(1);
         }
      }
      _loc3_ = _loc3_ + 1;
   }
}
function videoStarted(selectedVideo, playButton)
{
   if(_locked)
   {
      _root.takeClick._visible = true;
   }
   gScene.gSound.stop();
   interactWithCampaign();
   gVideoStatus = "playing";
   if(gUseTrackingPixelForVideo)
   {
      sendTrackingPixel(gTrackingPixelForVideo);
   }
   if(gVideoNumber > gVideoFiles.length - 1)
   {
      gVideoNumber = 0;
   }
   var _loc5_;
   if(gVideoFiles.length != 0)
   {
      _loc5_ = gVideoFiles[gVideoNumber];
   }
   trace("Playing video " + (gVideoNumber + 1) + " in container " + (selectedVideo + 1) + ": " + _loc5_);
   var _loc9_;
   var _loc7_;
   var _loc10_;
   var _loc6_;
   var _loc8_;
   var _loc2_;
   var _loc3_;
   if(_loc5_ && _loc5_.indexOf(".") != -1)
   {
      _loc9_ = "Video";
      _loc7_ = "VideoReplayed";
      if(playButton)
      {
         _loc7_ = "VideoClicked";
      }
      _loc10_ = _loc5_.split("/");
      _loc6_ = _loc10_[_loc10_.length - 1];
      _loc6_ = _loc6_.substr(0,_loc6_.indexOf("."));
      _loc8_ = gVideos[selectedVideo]._name;
      trace("video tracking: campaign: " + gCampaignName + ", event: " + _loc7_ + ", choice: " + _loc9_ + ", subchoice: " + _loc8_);
      _root.trackCampaign(gCampaignName,_loc7_,_loc9_,_loc8_);
      if(vastEnabled)
      {
         sendTrackingPixels(videoImpressionURLs);
         videoNextProgressEvent = 25;
         gVideos[0].onEnterFrame = videoPlaying;
      }
      flash.external.ExternalInterface.call("showVideoOverlay",_loc5_,_locked,selectedVideo);
   }
   else
   {
      for(j in gVideos[selectedVideo])
      {
         _loc2_ = gVideos[selectedVideo][j];
         _loc3_ = Number(_loc2_._name.substr(_loc2_._name.length - 1,1));
         if(isNaN(_loc3_) || _loc3_ == gVideoNumber + 1)
         {
            if(j.indexOf("playButton") != -1 && j.indexOf("replayButton") == -1)
            {
               _loc2_._visible = false;
            }
         }
      }
      videoComplete(selectedVideo,true);
   }
}
function videoPlaying()
{
   if(gVideos[0].video.playheadPercentage > videoNextProgressEvent)
   {
      switch(videoNextProgressEvent)
      {
         case 25:
            sendTrackingPixels(trackVideoFirstQuartileURLs);
            videoNextProgressEvent += 25;
            break;
         case 50:
            sendTrackingPixels(trackVideoMidpointURLs);
            videoNextProgressEvent += 25;
            break;
         case 75:
            sendTrackingPixels(trackVideoThirdQuartileURLs);
            delete gVideos[0].onEnterFrame;
         default:
            return;
      }
   }
}
function videoComplete(selectedVideo, completed)
{
   trace("video completed");
   gVideoStatus = "played";
   gScene.gSound.start();
   if(_locked)
   {
      _root.takeClick._visible = false;
   }
   var _loc2_;
   for(var _loc5_ in gVideos[selectedVideo])
   {
      if(_loc5_.indexOf("playButton") != -1 && _loc5_.indexOf("replayButton") == -1)
      {
         _loc2_ = gVideos[selectedVideo][_loc5_];
         _loc2_._visible = false;
      }
   }
   var _loc9_ = gVideos[selectedVideo].video.contentPath.split("/");
   var _loc7_ = _loc9_[_loc9_.length - 1];
   _loc7_ = _loc7_.substr(0,_loc7_.indexOf("."));
   var _loc4_ = gVideos[selectedVideo]._name;
   var _loc6_ = "Video";
   var _loc8_;
   if(completed)
   {
      _root.trackCampaign(gCampaignName,"VideoComplete",_loc6_,_loc4_);
      trace("video tracking: campaign: " + gCampaignName + ", event: VideoComplete, choice: " + _loc6_ + ", subchoice: " + _loc4_);
      if(vastEnabled)
      {
         sendTrackingPixels(trackVideoCompleteURLs);
      }
      if(gMegaVideo)
      {
         if(gItemCardID != null && gItemCardName != null)
         {
            getItemCard(gItemCardID,gItemCardName);
         }
         if(gItemCardIDs != null && gItemCardNames != null)
         {
            getItemCard(gItemCardIDs[gVideoNumber],gItemCardNames[gVideoNumber]);
         }
      }
      _loc8_ = gVideos[selectedVideo];
      _loc8_.onEnterFrame = null;
      delete _loc8_.onEnterFrame;
   }
   else
   {
      _root.trackCampaign(gCampaignName,"VideoClosed",_loc6_,_loc4_);
      trace("video tracking: campaign: " + gCampaignName + ", event: VideoClosed, choice: " + _loc6_ + ", subchoice: " + _loc4_);
   }
}
function videoGoSponsorSite(containerNumber)
{
   var _loc4_ = gVideos[containerNumber].video.contentPath.split("/");
   var _loc3_ = _loc4_[_loc4_.length - 1];
   _loc3_ = _loc3_.substr(0,_loc3_.indexOf("."));
   var _loc2_ = gVideos[containerNumber]._name;
   trace("video tracking: campaign: " + gCampaignName + ", event: ClickToSponsor, choice: Video, subchoice: " + _loc2_);
   _root.trackCampaign(gCampaignName,"ClickToSponsor","Video",_loc2_);
   if(vastEnabled)
   {
      sendTrackingPixels(videoClickTrackingURLs);
      processURL(videoClickThroughURL,"Video",_loc2_);
   }
   else
   {
      processURL(gClickURL,"Video",_loc2_);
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
   _root.trackCampaign(campaignName,"ObjectCollected","Card",cardName);
   if(gTrackingPixelCard)
   {
      trace("card tracking pixel: " + gTrackingPixelCard);
      sendTrackingPixel(gTrackingPixelCard);
   }
}
function processURL(clickURL, category, id)
{
   interactWithCampaign();
   var _loc7_;
   var _loc8_;
   var _loc3_;
   var _loc5_;
   var _loc10_;
   var _loc2_;
   var _loc4_;
   if(clickURL.substr(0,6) == "pop://")
   {
      _loc7_ = com.poptropica.models.PopModel.getInstance();
      _loc8_ = com.poptropica.controllers.PopController.getInstance(_loc7_);
      _loc8_.link(clickURL);
   }
   else
   {
      _loc3_ = "Standard";
      if(clickURL == "campaign.xml")
      {
         _loc5_ = SharedObject.getLocal("ActiveCampaigns","/");
         _loc10_ = convertCampaignName(gCampaignName);
         _loc2_ = _loc5_.data[_loc10_];
         _loc3_ = "NoCampaignData";
         if(_loc2_ != undefined)
         {
            if(_loc2_.clickUrls[id] != undefined)
            {
               clickURL = _loc2_.clickUrls[id];
               _loc3_ = id;
            }
            else if(_loc2_.clickUrls[category] != undefined)
            {
               clickURL = _loc2_.clickUrls[category];
               _loc3_ = category;
            }
            else if(_loc2_.clickUrls.Default != undefined)
            {
               clickURL = _loc2_.clickUrls.Default;
               _loc3_ = "Default";
            }
            else
            {
               _loc3_ = "NotFound";
            }
         }
      }
      if(clickURL.indexOf("[RANDOM]") != -1)
      {
         clickURL = clickURL.split("[RANDOM]").join(String(Math.round(Math.random() * 1000000000)));
      }
      if(clickURL.indexOf("[timestamp]") != -1)
      {
         clickURL = clickURL.split("[timestamp]").join(String(Math.round(Math.random() * 1000000000)));
      }
      _loc4_ = "AdManager.clickURL: using " + _loc3_ + " url: " + clickURL;
      trace(_loc4_);
      flash.external.ExternalInterface.call("dbug",_loc4_);
      getURL(clickURL,"_blank");
   }
}
function convertCampaignName(name)
{
   var _loc2_ = name.indexOf("|");
   if(_loc2_ != -1)
   {
      name = name.substr(0,_loc2_);
   }
   name = stringReplace(name,"MMSQ","Quest");
   return name;
}
function fnDoneXML(data)
{
   if(data)
   {
      pGotXML = true;
      pXML.parseXML(data);
   }
   else
   {
      trace("error loading xml");
   }
   checkData();
}
function fnGotTime(data)
{
   pTime = Number(data) * 1000;
   checkData();
}
function checkData()
{
   var _loc10_;
   var _loc9_;
   var _loc6_;
   var _loc2_;
   var _loc7_;
   var _loc5_;
   var _loc8_;
   var _loc4_;
   var _loc3_;
   if(pTime != 0 && pGotXML)
   {
      _loc10_ = 5;
      _loc6_ = 0;
      _loc2_ = pXML.firstChild.firstChild;
      while(_loc2_ != null)
      {
         _loc7_ = _loc2_.attributes.date;
         _loc5_ = String(_loc2_.attributes.layer);
         if(_loc7_ == null)
         {
            if(_loc6_ == 0)
            {
               _loc9_ = _loc5_;
            }
         }
         else
         {
            _loc8_ = String(_loc2_.attributes.date);
            _loc4_ = _loc8_.split("/");
            _loc3_ = Date.UTC(_loc4_[2],_loc4_[0] - 1,_loc4_[1],_loc10_);
            if(_loc3_ < pTime && _loc3_ > _loc6_)
            {
               _loc6_ = _loc3_;
               _loc9_ = _loc5_;
               if(!pShowMessage)
               {
                  trace("hours since last message change: " + (pTime - _loc3_) / 3600000);
               }
            }
         }
         _loc2_ = _loc2_.nextSibling;
      }
      this[_loc9_]._visible = true;
      if(!pShowMessage)
      {
         pShowMessage = true;
      }
      if(pAdvance)
      {
         this.bgVector.onEnterFrame = fnAdvance;
         pAdvance = false;
      }
   }
}
function fnAdvance()
{
   pTime += 557419;
   var _loc2_ = -16484;
   var _loc3_;
   while(_loc2_ != 0)
   {
      _loc3_ = this._parent.getInstanceAtDepth(_loc2_);
      if(_loc3_._name.substr(0,7) == "message")
      {
         this._parent.getInstanceAtDepth(_loc2_)._visible = false;
      }
      _loc2_ = _loc2_ + 1;
   }
   checkData();
}
function checkBranding()
{
   var _loc10_ = false;
   var _loc6_;
   var _loc4_;
   for(var _loc3_ in this)
   {
      _loc6_ = this[_loc3_];
      _loc4_ = _loc6_._name.toLowerCase();
      if(_loc4_ != undefined)
      {
         if(_loc4_.indexOf("branded") != -1)
         {
            _loc10_ = true;
            if(brandedClips == undefined)
            {
               brandedClips = [];
            }
            brandedClips.push(_loc6_);
            trace("Branding check: branded clip: " + _loc4_);
         }
         else if(_loc4_.indexOf("videocontainer") != -1)
         {
            videoClips.push(_loc6_);
         }
      }
   }
   var _loc7_;
   if(_loc10_ && videoClips.length > 0)
   {
      _loc7_ = videoClips.length - 1;
      while(_loc7_ != -1)
      {
         brandedClips.push(videoClips[_loc7_]);
         _loc7_ = _loc7_ - 1;
      }
   }
   var _loc8_ = SharedObject.getLocal("CampaignTimers","/");
   var _loc5_ = false;
   var _loc11_;
   var _loc9_;
   var _loc2_;
   if(_loc8_.data.timers)
   {
      _loc11_ = new Date();
      _loc9_ = new Date(_loc11_.getFullYear(),_loc11_.getMonth(),_loc11_.getDate(),0,0,0,0);
      _loc3_ = _loc8_.data.timers.length - 1;
      while(_loc3_ != -1)
      {
         _loc2_ = _loc8_.data.timers[_loc3_];
         if(_loc2_.campaign_name == gCampaignName)
         {
            if(_loc9_.getTime() > _loc2_.startTime)
            {
               trace("Branding check: reset for new day for " + gCampaignName);
               _loc8_.data.timers.splice(_loc3_,1);
               _loc5_ = true;
            }
            else if(_loc2_.remainingTime <= 0)
            {
               trace("Branding check: timer has expired so remove branding " + gCampaignName);
               removeBranding();
               if(_loc2_.active)
               {
                  _loc2_.active = false;
                  _loc5_ = true;
               }
            }
            else
            {
               trace("Branding check: timer is still active for " + gCampaignName);
               trace("Branding: remaining time for " + gCampaignName + ": " + _loc2_.remainingTime);
               startBrandingTimer();
               if(!_loc2_.active)
               {
                  _loc2_.active = true;
                  _loc5_ = true;
               }
            }
         }
         else if(_loc9_.getTime() > _loc2_.startTime)
         {
            trace("Branding check: reset for new day for " + _loc2_.campaign_name);
            _loc8_.data.timers.splice(_loc3_,1);
            _loc5_ = true;
         }
         else if(_loc2_.active)
         {
            trace("Branding check: turn off timer for " + _loc2_.campaign_name);
            _loc2_.active = false;
            _loc5_ = true;
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   if(_loc5_)
   {
      _loc8_.flush();
   }
}
function interactWithCampaign()
{
   var _loc8_;
   var _loc7_;
   var _loc3_;
   var _loc6_;
   var _loc5_;
   var _loc4_;
   var _loc1_;
   var _loc2_;
   if(brandedClips && !brandingRemoved)
   {
      _loc8_ = new Date();
      _loc7_ = _loc8_.getTime();
      _loc6_ = true;
      _loc5_ = false;
      _loc4_ = SharedObject.getLocal("CampaignTimers","/");
      if(_loc4_.data.timers)
      {
         _loc1_ = _loc4_.data.timers.length - 1;
         while(_loc1_ != -1)
         {
            _loc2_ = _loc4_.data.timers[_loc1_];
            if(_loc2_.campaign_name == gCampaignName)
            {
               trace("BrandingTimer init: found existing branding timer for " + gCampaignName);
               _loc3_ = _loc2_;
               break;
            }
            _loc1_ = _loc1_ - 1;
         }
      }
      else
      {
         _loc4_.data.timers = [];
         _loc5_ = true;
      }
      if(_loc3_ == undefined)
      {
         trace("BrandingTimer init: creating new branding timer for " + gCampaignName);
         _loc3_ = {};
         _loc3_.campaign_name = gCampaignName;
         _loc3_.startTime = _loc7_;
         _loc3_.active = true;
         _loc3_.remainingTime = BRANDING_TIMER_DURATION;
         _loc4_.data.timers.push(_loc3_);
         _loc5_ = true;
      }
      else
      {
         trace("BrandingTimer init: time left on existing timer " + _loc3_.remainingTime);
         if(_loc3_.remainingTime <= 0)
         {
            trace("BrandingTimer init: expired branding timer for " + gCampaignName);
            removeBranding();
            _loc6_ = false;
            if(_loc3_.active)
            {
               _loc3_.active = false;
               _loc5_ = true;
            }
         }
         else
         {
            trace("BrandingTimer init: ignoring branding timer for " + gCampaignName);
            if(!_loc3_.active)
            {
               _loc3_.active = true;
               _loc5_ = true;
            }
         }
      }
      if(_loc5_)
      {
         _loc4_.flush();
      }
      if(_loc6_)
      {
         trace("Branding: remaining: " + _loc3_.remainingTime);
         startBrandingTimer();
      }
   }
}
function startBrandingTimer()
{
   var _loc3_;
   if(_root.camera.scene.brandingTimerClip == undefined)
   {
      trace("BrandingTimer: start");
      _loc3_ = _root.camera.scene.createEmptyMovieClip("brandingTimerClip",_root.camera.scene.getNextHighestDepth());
      _loc3_.startTime = getTimer();
      _loc3_.onEnterFrame = Delegate.create(this,updateBrandingTimer,_loc3_);
   }
}
function updateBrandingTimer(clip)
{
   var _loc6_ = getTimer();
   var _loc4_;
   var _loc5_;
   var _loc3_;
   var _loc2_;
   if(_loc6_ - clip.startTime > BRANDING_INCREMENT * 1000)
   {
      clip.startTime = _loc6_;
      _loc4_ = SharedObject.getLocal("CampaignTimers","/");
      _loc5_ = false;
      if(_loc4_.data.timers)
      {
         _loc3_ = _loc4_.data.timers.length - 1;
         while(_loc3_ != -1)
         {
            _loc2_ = _loc4_.data.timers[_loc3_];
            if(_loc2_.active)
            {
               _loc2_.remainingTime -= BRANDING_INCREMENT;
               trace("Branding: remaining time for " + _loc2_.campaign_name + ": " + _loc2_.remainingTime);
               if(_loc2_.remainingTime <= 0)
               {
                  _root.trackCampaign(_loc2_.campaign_name,"RemovedBranding");
                  removeBranding();
                  _loc2_.active = false;
               }
               _loc5_ = true;
            }
            _loc3_ = _loc3_ - 1;
         }
         if(_loc5_)
         {
            _loc4_.flush();
         }
      }
   }
}
function removeBranding()
{
   var _loc3_;
   var _loc2_;
   if(!brandingRemoved)
   {
      brandingRemoved = true;
      _loc3_ = brandedClips.length - 1;
      while(_loc3_ != -1)
      {
         _loc2_ = brandedClips[_loc3_];
         trace("Branding: remove branding: " + _loc2_._name);
         _loc2_._visible = false;
         _loc2_._y += 99999;
         _loc3_ = _loc3_ - 1;
      }
      gCampaignName += "Unbranded";
      _root.camera.scene.gCampaignName = gCampaignName;
      _root.camera.scene.gScene.campaignData.campaign_name = gCampaignName;
      if(gType == com.poptropica.models.AdCampaignType.MAIN_STREET)
      {
         _level0.ads_mc._visible = false;
         _level0.expiredWrapper = true;
      }
   }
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
function gotoURL()
{
   _root.trackCampaign(gCampaignName,"ClickToSponsor",gChoice,gSubChoice);
   getURL(gClickURL,"_blank");
}
function clickedStartButton()
{
   if(gNonMemberDone)
   {
      showNonMemberPopup();
   }
   else
   {
      _root.trackCampaign(gCampaignName,"NextShift",_shift);
      _root.camera.scene.nextShift();
      _root.popupClipPromo.removeMovieClip();
   }
}
function showNonMemberPopup()
{
   gPopupClip = this.attachMovie("popup","popup",this.getNextHighestDepth());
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
   _root.trackCampaign(gCampaignName,"Get MemberShip Clicked");
   var _loc3_ = this.createEmptyMovieClip("send_mc",this.getNextHighestDepth());
   trace("learn more!" + _loc3_);
   _loc3_.login = _root.avatar.loadLogin();
   _loc3_.logged_in = !_root.avatar.isRegistred() ? 0 : 1;
   _loc3_.getURL("http://www.poptropica.com/about/membership-tour.html","_blank","POST");
}
var gStartedQuiz = false;
var gIsBillboard = false;
var gUseTrackingPixelForVideo = false;
var gTrackingPixelForVideo;
var gType = com.poptropica.models.AdCampaignType.MAIN_STREET;
var gMegaVideo = false;
var gItemCardID = null;
var gItemCardName = null;
var gCampaignName;
var gTrackingPixel;
var gClickURL;
var gFile2;
var gVideoFiles = new Array();
var gVideos = new Array();
var gVideoNumber;
var gVideoStatus = "";
var videoListener;
var vastEnabled = false;
var vastReady = false;
var vastReset = false;
var vastTagURL;
var videoNextProgressEvent;
var _videoDuration;
var videoImpressionURLs;
var trackVideoStartURLs;
var trackVideoFirstQuartileURLs;
var trackVideoMidpointURLs;
var trackVideoThirdQuartileURLs;
var trackVideoCompleteURLs;
var videoClickTrackingURLs;
var videoClickThroughURL;
var videoFileURL;
var _locked = false;
var pXML = new XML();
var pGotXML = false;
var pTime = 0;
var pAdvance = false;
var pShowMessage = false;
var pHasMessages = false;
var i = -16484;
while(i != 0)
{
   var clip = this.getInstanceAtDepth(i);
   if(clip._name.substr(0,7) == "message")
   {
      this.getInstanceAtDepth(i)._visible = false;
      pHasMessages = true;
   }
   i++;
}
if(pHasMessages)
{
   var vPathArray = unescape(this._url);
   var vPos = vPathArray.lastIndexOf(".");
   var vXMLPath = vPathArray.substr(0,vPos) + ".xml";
   pXML.ignoreWhite = true;
   pXML.load(vXMLPath);
   pXML.onData = fnDoneXML;
   var time = "/time.php";
   if(this._url.substr(0,4) == "file")
   {
      time = "http://ext2.poptropica.com" + time;
      pAdvance = true;
   }
   if(this._url.substr(0,11) == "http://feta")
   {
      time = "http://ext2.poptropica.com" + time;
   }
   var sender = new LoadVars();
   var receiver = new LoadVars();
   receiver.onData = fnGotTime;
   sender.sendAndLoad(time,receiver,"POST");
}
var brandedClips;
var brandingRemoved = false;
var videoClips = [];
var BRANDING_TIMER_DURATION = 900;
var BRANDING_INCREMENT = 5;
if(gChoice == undefined)
{
   var gChoice = "";
}
if(gSubChoice == undefined)
{
   var gSubChoice = "";
}
var gCardScale = 40;
var gLoader = new MovieClipLoader();
var gLoaderListener = new Object();
initCampaignVars();
setupClickURL();
var gCampaignName = "DCDiner";
var gClickURL = "http://www.poptropica.com/island-tour/mystery-train-island.html";
var gChoice = "Win";
var gNonMemberDone = false;
var gPopupClip;
var guestsServed = _root.camera.scene.totalGuestsServed();
startButton.onRelease = Delegate.create(this,clickedStartButton);
if(guestsServed == 1)
{
   totalGuests.text = "Shift 1 complete!\nYou\'ve served 1 guest so far!";
}
else
{
   totalGuests.text = "Shift " + _root.avatar.FunBrain_so.data.trainPromo_shift + " complete!\nYou\'ve served " + guestsServed + " guests so far!";
}
clickURL.onRelease = Delegate.create(this,gotoURL);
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
   _root.loadSceneAS3("game.scenes.hub.town.Town");
   return undefined;
};
quitButton.onRollOver = function()
{
   _root.useArrow();
};
_lso = SharedObject.getLocal("Char","/");
_shift = _lso.data.trainPromo_shift;
if(_shift == 6)
{
   itemFrame._alpha = 0;
   caurina.transitions.Tweener.addTween(itemFrame,{time:1,transition:"linear",_alpha:100});
   getCampaignItems([3582],["Magicians Hat"],35,true,["Store"]);
   _root.trackCampaign(gCampaignName,"Win");
   card0._alpha = 0;
   caurina.transitions.Tweener.addTween(card0,{time:1,transition:"linear",_alpha:100});
   startButton._visible = false;
   startButtonArt._visible = false;
}
else
{
   itemFrame._visible = false;
   card0._visible = false;
}
vipFrame._visible = false;
if(gNonMemberDone)
{
   _root.trackCampaign(gCampaignName,"NonMemberReachedEnd");
}
gNonMemberDone = false;
