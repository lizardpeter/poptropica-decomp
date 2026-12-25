function scrollPage(whatDirection)
{
   if(whatDirection == "up")
   {
      scroller.onEnterFrame = function()
      {
         if(dragBox_btn._y > topScroll && dragBox_btn._y <= bottomScroll)
         {
            dragBox_btn._y -= scrollAmount;
            delY = dragBox_btn._y - topScroll;
            webPage_mc._y = topPage - delY * (barPageFudge - barPageRatio);
         }
      };
   }
   else if(whatDirection == "down")
   {
      scroller.onEnterFrame = function()
      {
         if(dragBox_btn._y >= topScroll && dragBox_btn._y < bottomScroll)
         {
            dragBox_btn._y += scrollAmount;
            delY = dragBox_btn._y - topScroll;
            webPage_mc._y = topPage - delY * (barPageFudge - barPageRatio);
         }
      };
   }
   else if(whatDirection == "drag")
   {
      scroller.onEnterFrame = function()
      {
         if(dragBox_btn._y >= topScroll && dragBox_btn._y <= bottomScroll)
         {
            delY = dragBox_btn._y - topScroll;
            webPage_mc._y = topPage - delY * (barPageFudge - barPageRatio);
         }
      };
   }
}
function loadPage(whatPage)
{
   loadBar_mc.gotoAndPlay("load");
   loading_txt.text = "loading";
   waitFunction(whatPage);
}
function waitFunction(whatPage)
{
   scroller.onEnterFrame = function()
   {
      webPage_mc._alpha = 0;
      wait++;
      if(wait >= 21 * seconds)
      {
         wait = 0;
         webPage_mc.gotoAndStop(whatPage);
         webPage_mc._y = webPageY;
         dragBox_btn._y = dragBoxY;
         webPage_mc._alpha = 100;
         if(showButton == true)
         {
            button._enabled = true;
            button._alpha = 100;
         }
         else if(showButton == false)
         {
            button._enable = false;
            button._alpha = 30;
         }
         loading_txt.text = "done";
         delete scroller.onEnterFrame;
      }
   };
}
function controlButts(button, showButton)
{
   if(showButton == true)
   {
      button.enabled = true;
      button._alpha = 100;
   }
   else if(showButton == false)
   {
      button.enabled = false;
      button._alpha = 30;
   }
}
stop();
var seconds = 1.4;
var wait = 0;
var scrollAmount = 4;
var barPageRatio = webPage_mc._height / sideBar_mc._height;
var barPageFudge = 10.9;
var topScroll = -108;
var bottomScroll = 148;
var topPage = webPage_mc._y;
var webPageY = webPage_mc._y;
var dragBoxY = dragBox_btn._y;
var curPage = 0;
var prevPage = 0;
var nextPage = 0;
var visited = 1;
var allVisited = false;
createEmptyMovieClip("scroller", this.getNextHighestDepth());
createEmptyMovieClip("buttonControl", this.getNextHighestDepth());
controlButts(back_btn, false);
controlButts(next_btn, false);
home_btn.onRelease = function()
{
   loadPage(1);
};
reload_btn.onRelease = function()
{
   loadBar_mc.gotoAndPlay("load");
   loading_txt.text = "reloading";
   waitFunction(curPage);
};
stop_btn.onRelease = function()
{
   loadBar_mc.gotoAndStop("start");
   loading_txt.text = "stopped";
};
dragBox_btn.onPress = function()
{
   startDrag(this, 0, this._x, topScroll, this._x, bottomScroll);
   scrollPage("drag");
};
dragBox_btn.onRelease = dragBox_btn.onReleaseOutside = function()
{
   delete scroller.onEnterFrame;
   stopDrag();
};
up_btn.onPress = function()
{
   scrollPage("up");
};
up_btn.onRelease = up_btn.onReleaseOutside = function()
{
   delete scroller.onEnterFrame;
};
down_btn.onPress = function()
{
   scrollPage("down");
};
down_btn.onRelease = down_btn.onReleaseOutside = function()
{
   delete scroller.onEnterFrame;
};
buttonControl.onEnterFrame = function()
{
   if(visited == 2 && allVisited == false)
   {
      if(curPage == 2)
      {
         controlButts(back_btn, true);
         controlButts(next_btn, false);
      }
      else
      {
         controlButts(back_btn, false);
         controlButts(next_btn, true);
      }
      back_btn.onRelease = function()
      {
         loadPage(1);
      };
      next_btn.onRelease = function()
      {
         loadPage(2);
      };
   }
   else if(allVisited == true)
   {
      if(curPage == 1)
      {
         controlButts(back_btn, false);
         controlButts(next_btn, true);
      }
      else if(curPage == 2)
      {
         controlButts(back_btn, true);
         controlButts(next_btn, true);
      }
      else if(curPage == 3)
      {
         controlButts(next_btn, false);
      }
      back_btn.onRelease = function()
      {
         loadPage(curPage - 1);
      };
      next_btn.onRelease = function()
      {
         loadPage(curPage + 1);
      };
   }
};
