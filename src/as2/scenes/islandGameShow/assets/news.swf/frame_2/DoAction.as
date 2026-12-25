function showNewsFeed()
{
   newsFeed._x = newsWidth;
   newsFeed._visible = true;
   newsFeed.news._visible = false;
   newsFeed.onEnterFrame = slideInNewsFeed;
}
function slideInNewsFeed()
{
   this.dx = -this._x / 2;
   if(this.dx < -20)
   {
      this.dx = -20;
   }
   this._x += this.dx;
   if(Math.abs(this.dx) < 0.1)
   {
      delete this.onEnterFrame;
      showNewsMessage();
   }
}
function showNewsMessage()
{
   newsFeed.news._x = newsWidth;
   newsFeed.news._visible = true;
   newsFeed.news.fldNews.text = newsMessage;
   newsFeed.news.onEnterFrame = moveNewsMessage;
}
function moveNewsMessage()
{
   this._x -= 2;
   if(this._x < -this._width)
   {
      this._x = newsWidth;
   }
}
gameShowFrames = [];
gamesWon = 0;
newsMessage = "Robots rule!";
newsWidth = 350;
if(_parent == _root.camera.scene)
{
   positionClip = this;
}
else
{
   positionClip = _parent;
}
if(_root.avatar.checkEvent("gameshow_wonSpin"))
{
   gamesWon++;
   gameShowFrames.push(6, 7, 8);
}
if(_root.avatar.checkEvent("gameshow_passedYoshi"))
{
   gamesWon++;
   gameShowFrames.push(9, 10);
}
if(_root.avatar.checkEvent("gameshow_wonScaredy"))
{
   gamesWon++;
   gameShowFrames.push(4, 5);
}
if(_root.avatar.checkEvent("gameshow_wonBrainiacs"))
{
   gamesWon++;
   gameShowFrames.push(1);
}
if(_root.avatar.checkEvent("gameshow_wonKerplunk"))
{
   gamesWon++;
   gameShowFrames.push(2, 3);
}
if(_root.avatar.checkItem(1022))
{
   gamesWon = 6;
}
switch(gamesWon)
{
   case 1:
      newsMessage = "HUMAN WINS GAME SHOW - There's a first time for everything.";
      break;
   case 2:
      newsMessage = "MAN OR MACHINE? - Superhuman wins second game show.";
      break;
   case 3:
      newsMessage = "CIVIL UNREST - Robot police mobilized as game show scandal enters third day.";
      break;
   case 4:
      newsMessage = "HUMAN WINS FOURTH GAME SHOW - Holmes declares Threat Level Midnight.";
      break;
   case 5:
      newsMessage = "PUBLIC ENEMY NUMBER 1 - Game shows fall to human; robot civilization may be next.";
      break;
   case 6:
      newsMessage = "Game show champion reclaims human dignity. Robots and humans make amends.";
      break;
   default:
      newsMessage = "ROBOTS RULE! - Mechanical domination continues unchecked.";
      gameShowFrames = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
      break;
}
readyToLoadChars = true;
newsFeed.news.fldNews.autoSize = "left";
newsFeed._visible = false;
onEnterFrame = function()
{
   if(_root.char._x > positionClip._x && _root.char._x < positionClip._x + 330 && _root.char._y > positionClip._y)
   {
      delete onEnterFrame;
      showNewsFeed();
   }
};
