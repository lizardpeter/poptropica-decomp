function diaryLog($num)
{
   switch($num)
   {
      case 1:
         _root.manualSay(char3,"The day we\'ve been\n fearing has arrived--\na zombie outbreak.");
         char3.sayFunction = function()
         {
            _root.manualSay(char3,"I must find a cure.");
            char3.sayFunction = function()
            {
               delete char3.sayFunction;
               _global.setTimeout(Delegate.create(this,endLog),600);
            };
         };
         break;
      case 2:
         _root.manualSay(char3,"The cause of the zombie\ntransformation is something the\npeople ingested, possibly a fruit.");
         char3.sayFunction = function()
         {
            char3.action("drink2");
            this.onEnterFrame = function()
            {
               if(char3.charState == null)
               {
                  delete this.onEnterFrame;
                  _root.manualSay(char3,"Geez Louise,\nthese Caribbean Madness\nsmoothies are delicious!");
                  char3.sayFunction = function()
                  {
                     delete char3.sayFunction;
                     _global.setTimeout(Delegate.create(this,endLog),600);
                  };
               }
            };
         };
         break;
      case 3:
         _root.manualSay(char3,"I\'ve discovered that the\ntrue cause is a pesticide...");
         char3.sayFunction = function()
         {
            _root.manualSay(char3,"but on which fruit\nwas the pesticide used?");
            char3.sayFunction = function()
            {
               _root.manualSay(char3,"To develop a cure, I must know.\nI\'m attempting to document which\ncitizens have ingested which foods.");
               char3.sayFunction = function()
               {
                  delete char3.sayFunction;
                  _global.setTimeout(Delegate.create(this,endLog),600);
               };
            };
         };
         break;
      case 4:
         _root.manualSay(char3,"I\'m now turning into\na zombie myself.");
         char3.sayFunction = function()
         {
            _root.manualSay(char3,"I\'m locking myself away\nin hopes that my research will help\nsomeone else find the cure...");
            char3.sayFunction = function()
            {
               _root.manualSay(char3,"which I hereby authorize them\nto test on me.");
               char3.sayFunction = function()
               {
                  delete char3.sayFunction;
                  _global.setTimeout(Delegate.create(this,endLog),600);
               };
            };
         };
      default:
         return;
   }
}
function endLog()
{
   _root.trc("END ENTRY");
   timeStamp.stopTime();
   gotoAndStop("reset");
   if(videoNum < 4)
   {
      videoNum++;
      entries.updateEntry();
   }
}
_root.closePopupFunction = function()
{
   _root["say" + _root.sayDepth].removeMovieClip();
   delete _root.closePopupFunction;
};
char3.coordinates.x = -5;
char3.coordinates.y = 0;
char3.localToGlobal(char3.coordinates);
char3.talkHeight = 130;
_root.sayDepth = _root.popupDepth + 10;
_root.camera.scene.pausedGame = false;
stop();
diaryLog(videoNum);
