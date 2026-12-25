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
   _root.trackCampaign(campaignName, "EnteredBuilding");
   setBooks();
}
function init2()
{
}
function setBooks()
{
   book1.bookName = "Dragon of the Red Dawn";
   book2.bookName = "High Time for Heroes";
   book3.bookName = "Heroes for All Times";
   book4.bookName = "Night of the Ninjas";
   book5.bookName = "Musical Soundtrack";
   book6.bookName = "Magic Tree House Sign";
   book1.bookLabel = "dragon";
   book2.bookLabel = "heroStory";
   book3.bookLabel = "heroFacts";
   book4.bookLabel = "ninjas";
   book5.bookLabel = "musical";
   book6.bookLabel = "sign";
   book1.urlLink = "http://www.amazon.com/gp/product/0375837280/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0375837280";
   book2.urlLink = "http://www.amazon.com/s/ref=nb_sb_noss?url=search-alias%3Daps&field-keywords=%22Magic%20Tree%20House%22%20high%20times%20for%20heroes";
   book3.urlLink = "http://www.amazon.com/s/ref=nb_sb_noss?url=search-alias%3Daps&field-keywords=%22Magic%20Tree%20House%22%20heroes%20for%20all%20times";
   book4.urlLink = "http://www.amazon.com/gp/product/0679863710/ref=as_li_tf_tl?ie=UTF8&tag=poptropica-20&linkCode=as2&camp=1789&creative=9325&creativeASIN=0679863710";
   book5.urlLink = "http://www.mthmusical.com/#/fun-stuff";
   book6.urlLink = "http://www.magictreehouse.com";
   for(i = 1; i <= 6; i++)
   {
      book = this["book" + i];
      book.onRollOver = _root.useArrow;
      book.num = i;
      book.onRelease = function()
      {
         if(this.num < 6)
         {
            _root.trackCampaign(campaignName, "OpenedPopup", this.bookName);
            bookName = this.bookName;
            bookLabel = this.bookLabel;
            urlLink = this.urlLink;
            _root.popup("Japan/storeDetails.swf", true, false, true);
         }
         else
         {
            _root.trackCampaign(campaignName, "ClickToSponsor", this.bookName);
            getURL(this.urlLink, "_blank");
         }
      };
   }
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Magic Tree House Store";
roomNo = 442;
var bookName;
var bookLabel;
var urlLink;
campaignName = "MagicTreeHouseStore";
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(0);
