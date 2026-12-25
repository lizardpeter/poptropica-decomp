function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandBoardwalk/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandBoardwalk/assets/" + charList[_loc2_]._name + ".swf";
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
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   createEmptyMovieClip("panControl",getNextHighestDepth());
   panChar = panControl;
   _root.panMax = 30;
   panControl.onEnterFrame = function()
   {
      this._x = char._x;
      if(char._y > levelPlatform._y + 10)
      {
         this._y = char._y;
      }
      else
      {
         this._y = char._y - 105;
      }
   };
   _root.trackCampaign(gCampaignName,"EnteredBuilding");
   i = 1;
   while(i <= 7)
   {
      book = this["book" + i];
      book.num = i;
      book._alpha = 0;
      book.onRollOver = _root.useArrow;
      book.onRelease = function()
      {
         _root.trackCampaign(gCampaignName,"ClickToSponsor","Book " + this.num);
         BuyBook(this.num);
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
   if(WhichBook == 7)
   {
      if(RandomBookSeller == 1)
      {
         getURL("http://www.amazon.com/gp/product/1419705849/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=1419705849", "_blank");
      }
      if(RandomBookSeller == 2)
      {
         getURL("http://www.powells.com/biblio?isbn=9781419705847", "_blank");
      }
      if(RandomBookSeller == 3)
      {
         getURL("http://www.amazon.com/gp/product/1419705849/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=1419705849", "_blank");
      }
      if(RandomBookSeller == 4)
      {
         getURL("http://www.barnesandnoble.com/w/diary-of-a-wimpy-kid-book-7-jeff-kinney/1109541460", "_blank");
      }
      if(RandomBookSeller == 5)
      {
         getURL("http://www.booksamillion.com/p/Diary-Wimpy-Kid-Book/Jeff-Kinney/9781419705847", "_blank");
      }
      if(RandomBookSeller == 6)
      {
         getURL("http://www.indiebound.org/book/9781419705847", "_blank");
      }
   }
}
baseGround = 863;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Wimpy Boardwalk Store";
roomNo = 654;
sunblockNum = 450;
suntanLotionNum = 451;
keychainNum = 452;
popcornNum = 453;
keysNum = 454;
flipFlopsNum = 455;
frisbeeNum = 456;
fakeVomitNum = 457;
fishSticksNum = 458;
rabbitFootNum = 459;
prize1Num = 460;
prize2Num = 461;
prize3Num = 462;
prize4Num = 463;
prize5Num = 464;
jumboPrizeNum = 465;
helicopterNum = 466;
metalDetectorNum = 467;
medallionNum = 1028;
gCampaignName = "BoardwalkPromo";
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
