function loadLeftBackPage()
{
   pamphlet.leftBackPage.container.attachMovie("Page" + pageNum, "pageArt", 0);
   _root.convertToBitmap(pamphlet.leftBackPage.container.pageArt, false);
}
function loadRightBackPage()
{
   nextPageNum = pageNum + 1;
   pamphlet.rightBackPage.container.attachMovie("Page" + nextPageNum, "pageArt", 0);
   _root.convertToBitmap(pamphlet.rightBackPage.container.pageArt, false);
}
function loadLeftPage()
{
   pamphlet.leftPage.container.attachMovie("Page" + pageNum, "pageArt", 0);
   _root.convertToBitmap(pamphlet.leftPage.container.pageArt, false);
}
function loadRightPage()
{
   nextPageNum = pageNum + 1;
   pamphlet.rightPage.container.attachMovie("Page" + nextPageNum, "pageArt", 0);
   _root.convertToBitmap(pamphlet.rightPage.container.pageArt, false);
}
pageNum = 0;
loadLeftBackPage();
loadRightPage();
btnLeft._visible = false;
btnRight.onRelease = function()
{
   loadLeftBackPage();
   loadRightPage();
   pageNum += 2;
   loadRightBackPage();
   pamphlet.gotoAndPlay(2);
   btnLeft._visible = true;
   if(pageNum >= 4)
   {
      btnRight._visible = false;
   }
};
btnLeft.onRelease = function()
{
   loadRightBackPage();
   loadLeftPage();
   pageNum -= 2;
   loadLeftBackPage();
   pamphlet.gotoAndStop(pamphlet._totalframes - 1);
   onEnterFrame = function()
   {
      pamphlet.prevFrame();
      if(pamphlet._currentframe == 1)
      {
         delete onEnterFrame;
      }
   };
   btnRight._visible = true;
   if(pageNum <= 0)
   {
      btnLeft._visible = false;
   }
};
