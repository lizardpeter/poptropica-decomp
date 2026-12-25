function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandCharlie/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   _root.trackCampaign(gCampaignName, "EnteredBuilding");
   setClicks();
}
function init2()
{
}
function setClicks()
{
   for(i = 1; i <= 6; i++)
   {
      curClick = this["click" + i];
      curClick.num = i;
      curClick.onRollOver = _root.useArrow;
      curClick.onRelease = doClick;
      if(country == "GB")
      {
         curClick.urlLink = curClick.link2;
      }
      else
      {
         curClick.urlLink = curClick.link1;
      }
   }
}
function doClick()
{
   currentURL = this.urlLink;
   currentNum = this.num;
   currentTitle = this.itemName;
   _root.popup("Charlie/storePopup.swf", true, true);
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Roald Dahl Store";
roomNo = 717;
country = _root._popModel.rt_mc.country;
gCampaignName = "DahlStorePromo";
click1.link1 = "http://www.amazon.com/Charlie-Chocolate-Factory-Roald-Dahl/dp/0142410314/?_encoding=UTF8&camp=1789&creative=9325&linkCode=ur2&tag=poptropica-20";
click2.link1 = "http://www.amazon.com/Charlie-Great-Glass-Elevator-Roald/dp/0142410322/?_encoding=UTF8&camp=1789&creative=9325&keywords=charlie%20and%20the%20chocolate%20factory&linkCode=ur2&qid=1346875216&s=books&sr=1-4&tag=poptropica-20";
click3.link1 = "http://www.amazon.com/gp/product/0142417424/ref=as_li_tf_tl?ie=UTF8&camp=1789&creative=9325&creativeASIN=0142417424&linkCode=as2&tag=poptropica-20";
click4.link1 = "http://www.amazon.com/gp/product/0142417424/ref=as_li_tf_tl?ie=UTF8&camp=1789&creative=9325&creativeASIN=0142417424&linkCode=as2&tag=poptropica-20";
click5.link1 = "http://www.amazon.com/gp/product/B0021L9MO6/ref=as_li_tf_tl?ie=UTF8&camp=1789&creative=9325&creativeASIN=B0021L9MO6&linkCode=as2&tag=poptropica-20";
click6.link1 = "http://www.amazon.com/gp/product/B005DZ35RC/ref=as_li_tf_tl?ie=UTF8&camp=1789&creative=9325&creativeASIN=B005DZ35RC&linkCode=as2&tag=poptropica-20";
click1.link2 = "http://www.amazon.co.uk/Charlie-Chocolate-Factory-Roald-Dahl/dp/0141322713/?_encoding=UTF8&camp=1789&creative=9325&linkCode=ur2&qid=1347914285&sr=8-2&tag=poptropica-20";
click2.link2 = "http://www.amazon.co.uk/Charlie-Elevator-Puffin-Modern-Classics/dp/0141322691/?_encoding=UTF8&camp=1789&creative=9325&linkCode=ur2&tag=poptropica-20";
click3.link2 = "http://www.amazon.co.uk/Missing-Golden-Ticket-Splendiferous-Secrets/dp/0142417424/?_encoding=UTF8&camp=1789&creative=9325&linkCode=ur2&qid=1351603185&s=books&sr=1-1&tag=poptropica-20";
click4.link2 = "http://www.amazon.co.uk/Missing-Golden-Ticket-Splendiferous-Secrets/dp/0142417424/?_encoding=UTF8&camp=1789&creative=9325&linkCode=ur2&qid=1351603185&s=books&sr=1-1&tag=poptropica-20";
click5.link2 = "http://www.amazon.co.uk/Willy-Chocolate-Factory-Blu-ray-Region/dp/B002GJI758/?_encoding=UTF8&camp=1789&creative=9325&linkCode=ur2&qid=1347914373&s=dvd&sr=1-2&tag=poptropica-20";
click6.link2 = "http://www.amazon.co.uk/Charlie-Chocolate-Factory-Blu-ray-Region/dp/B001SHTWS0/?_encoding=UTF8&camp=1789&creative=9325&linkCode=ur2&qid=1347914373&s=dvd&sr=1-7&tag=poptropica-20";
click1.itemName = "CCF Book";
click2.itemName = "CGGE Book";
click3.itemName = "Dahl Started";
click4.itemName = "Spotty Powder";
click5.itemName = "WWCF Blu-ray";
click6.itemName = "CCF Blu-ray";
oompaScale = 60;
medalNum = 1031;
goldenTicketNum = 700;
silverCoinNum = 701;
wonkasCane = 702;
walnut = 703;
whippedCream = 704;
fizzyLiftDrink = 705;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
