function init()
{
   if(char.avatar.checkEvent("returnedVase"))
   {
      char1.a2 = "I prophesy. I can help\nyou know what to do.";
      char1.q3 = "Please help me!";
      if(char.avatar.checkItem(32))
      {
         char1.a3 = "I see a group of sea voyagers\nwho have lost an amulet.";
      }
      else if(char.avatar.checkItem(21))
      {
         char1.a3 = "I see a man on a mud\nbuilding who has lost\na bag of salt rocks.";
      }
      else if(char.avatar.checkItem(20))
      {
         char1.a3 = "I see an inventive artist\nwho mourns the loss\nof his notebook.";
      }
      else if(char.avatar.checkItem(25))
      {
         char1.a3 = "I see the king of a great empire\nstanding near a broken sun stone.";
      }
      else if(char.avatar.checkItem(27))
      {
         char1.a3 = "I see a guard on a great wall\nwho needs a smoke signal bowl.";
      }
      else if(char.avatar.checkItem(31))
      {
         char1.a3 = "I see a patriot who has\nlost an important document.";
      }
      else if(char.avatar.checkItem(28))
      {
         char1.a3 = "I see a company of explorers\nwho seek a silver medal.";
      }
      else if(char.avatar.checkItem(22))
      {
         char1.a3 = "I see an inventor in a\nwhite building who has\nlost a prized invention.";
      }
      else if(char.avatar.checkItem(26))
      {
         char1.a3 = "I see a sculptor who\nhas lost his statue.";
      }
      else if(char.avatar.checkItem(30))
      {
         char1.a3 = "I see a mountain climber\nwho needs his climbing goggles.";
      }
      else if(char.avatar.checkItem(1003))
      {
         char1.a3 = "The future is sound.\nThere is nothing more to be found.";
      }
      else if(!char.avatar.checkEvent("returnedAmulet") || !char.avatar.checkItem(24) && !char.avatar.checkEvent("openedCave"))
      {
         char1.a3 = "I see a great stone wall.\nI see a man wearing an amulet\nthat does not belong to him.";
      }
      else if(!char.avatar.checkEvent("returnedSalt"))
      {
         char1.a3 = "I see a red building near a\nfield of cows. I see a bag of white\nrocks on top of this building.";
      }
      else if(!char.avatar.checkEvent("returnedNotebook"))
      {
         char1.a3 = "I see the construction of a\ngreat statue. I see a leather book\non the ledge of a nearby building.";
      }
      else if(!char.avatar.checkEvent("returnedSunstone"))
      {
         char1.a3 = "I see a magical chariot with\nthree wheels. I see a colorful piece\nof stone atop a white building.";
      }
      else if(!char.avatar.checkEvent("returnedBowl"))
      {
         char1.a3 = "I see a company of explorers.\nI see a stone bowl at\nthe top of a dead tree.";
      }
      else if(!char.avatar.checkEvent("returnedDeclaration"))
      {
         char1.a3 = "I see a city made of mud.\nI see a man trading\nan important document.";
      }
      else if(!char.avatar.checkEvent("returnedMedal"))
      {
         char1.a3 = "I see an artist\'s workshop.\nI see a silver medal hanging\nfrom a wooden platform.";
      }
      else if(!char.avatar.checkEvent("returnedPhonograph"))
      {
         char1.a3 = "I see a strange device\non top of our treasury.";
      }
      else if(!char.avatar.checkEvent("returnedStatuette"))
      {
         char1.a3 = "I see the peak of the\ntallest mountain. I see a small\nstatue extending its arm.";
      }
      else if(!char.avatar.checkEvent("returnedGoggles"))
      {
         char1.a3 = "I see enormous temples. I\nsee you wearing a feathered\nmask. I see a man wearing\nglass circles over his eyes.";
      }
      else
      {
         char1.a3 = "I see a beautiful future.\nI see you going to the top\nof the highest building.";
      }
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",0,norm,15842911,0,"closed",10,1,1,"oracle","oracle",1,1,"oracle");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 782;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2320;
upLimit = 0;
downLimit = 830;
roomName = "Temple of Apollo";
roomNo = 55;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf",char1);
Chars.push(char1);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
