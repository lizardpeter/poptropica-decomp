function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("WimpyLoadCheck",getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      var _loc2_ = 0;
      while(_loc2_ < charList.length)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this,this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar,"avatar",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth,"mouth",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes,"eyes",_loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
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
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   _root.trackCampaign(gCampaignName,"EnteredBuilding");
   i = 1;
   while(i <= 8)
   {
      book = this["book" + i];
      book.num = i;
      if(i == 7)
      {
         book.num = 3.5;
      }
      else if(i == 8)
      {
         book.num = 4.5;
      }
      book.onRollOver = _root.useArrow;
      book.onRelease = function()
      {
         _root.trackCampaign(gCampaignName,"ClickToSponsor","Book " + this.num);
         BuyBook(this.num);
      };
      i++;
   }
   i = 1;
   while(i <= 2)
   {
      poster = this["poster" + i];
      poster.num = i;
      poster.onRollOver = _root.useArrow;
      poster.onRelease = function()
      {
         getURL(gClickURL,"_blank");
         _root.trackCampaign(gCampaignName,"ClickToSponsor","Poster " + this.num);
      };
      i++;
   }
}
function init2()
{
}
function BuyBook(WhichBook)
{
   NumberOfBooksellers = 6;
   RandomBookSeller = random(NumberOfBooksellers) + 1;
   if(WhichBook == 1)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/0810993139/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810993139", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://search.barnesandnoble.com/Diary-of-a-Wimpy-Kid/Jeff-Kinney/e/9780810993136/?itm=1", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.powells.com/biblio/1-9780810993136-0", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://www.amazon.com/Diary-Wimpy-Kid-Jeff-Kinney/dp/0810993139/ref=pd_bbs_sr_2?ie=UTF8&s=books&qid=1205337605&sr=1-2", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/ncom/books?id=4053376528505&isbn=0810993139", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9780810993136", "_blank");
      }
   }
   else if(WhichBook == 2)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/0810994739/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810994739", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://search.barnesandnoble.com/Rodrick-Rules/Jeff-Kinney/e/9780810994737/?itm=1", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.powells.com/biblio/18-9780810994737-0", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://www.amazon.com/Diary-Wimpy-Kid-Rodrick-Rules/dp/0810994739/ref=pd_bbs_sr_1?ie=UTF8&s=books&qid=1205337605&sr=1-1", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/ncom/books?id=4053376528505&isbn=0810994739", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9780810994737", "_blank");
      }
   }
   else if(WhichBook == 3)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/0810970686/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810970686", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://search.barnesandnoble.com/Last-Straw/Jeff-Kinney/e/9780810970687/?itm=1", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.powells.com/biblio/62-9780810970687-0", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://www.amazon.com/Diary-Wimpy-Kid-Last-Straw/dp/0810970686/ref=pd_bbs_sr_3?ie=UTF8&s=books&qid=1220646684&sr=8-3", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/product/9780810970687?id=4206468816544", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9780810970687", "_blank");
      }
   }
   else if(WhichBook == 4)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/0810983915/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810983915", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://www.powells.com/biblio?isbn=9780810983915", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.amazon.com/gp/product/0810983915/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810983915", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://search.barnesandnoble.com/Dog-Days/Jeff-Kinney/e/9780810983915/?itm=1", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/wimpykid?id=4524185682274", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9780810983915", "_blank");
      }
   }
   else if(WhichBook == 5)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/0810984911/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810984911", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://www.powells.com/biblio/18-9780810984912-0", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.amazon.com/gp/product/0810984911/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810984911", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://search.barnesandnoble.com/The-Ugly-Truth/Jeff-Kinney/e/9780810984912/?cds2Pid=26259", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/p/Diary-Wimpy-Kid-Book-Ugly/Jeff-Kinney/9780810984912", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9780810984912", "_blank");
      }
   }
   else if(WhichBook == 4.5)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/1419700502/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=1419700502", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://www.powells.com/biblio?isbn=9780810996168", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.amazon.com/gp/product/1419700502/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=1419700502", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://www.barnesandnoble.com/u/Diary-of-a-Wimpy-Kid-Movie/379000558/", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/product/9780810996168", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9780810996168", "_blank");
      }
   }
   else if(WhichBook == 3.5)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/0810989956/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810989956", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://www.powells.com/biblio/1-9780810989955-0", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.amazon.com/gp/product/0810989956/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0810989956", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://www.barnesandnoble.com/w/the-wimpy-kid-do-it-yourself-book-jeff-kinney/1030679723?ean=9780810989955&itm=1&usri=the%2bwimpy%2bkid%2bdo%2bit%2byourself%2bbook", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/p/Wimpy-Kid-Yourself-Book/Jeff-Kinney/9780810989955?id=5082602944328", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9780810989955", "_blank");
      }
   }
   else if(WhichBook == 6)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/1419702238/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=1419702238", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://www.powells.com/biblio/18-9781419702235-42", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.amazon.com/gp/product/1419702238/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=1419702238", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://www.barnesandnoble.com/w/cabin-fever-jeff-kinney/1103768137?ean=9781419702235&itm=1&usri=wimpy%2bkid%2b6", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/p/Diary-Wimpy-Kid-Cabin-Fever/Jeff-Kinney/9781419702235?id=5082602944328", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9781419702235", "_blank");
      }
   }
}
baseGround = 602;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Wimpy Kid Store";
roomNo = 418;
addressBookNum = 280;
journalPageNum = 281;
comboPaperNum = 282;
carrotNum = 283;
gameGuideNum = 284;
wiperFluidNum = 285;
shovelNum = 286;
joshieCardNum = 287;
leafBlowerNum = 288;
bingoTrollNum = 289;
classicalMusicNum = 290;
liquidContainerNum = 291;
bigWheelNum = 292;
twistedGameNum = 293;
medallionNum = 1018;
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
gCampaignName = "WimpyWonderland";
gFile2 = "video/DOAWK_StoreTrailer.flv";
gClickURL = "http://www.diaryofawimpykidmovie.com";
setupVideo();
_root.makeBackground();
_root.loadSceneChars(0);
