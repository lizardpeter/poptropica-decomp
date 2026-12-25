function playNote()
{
   delete this.onEnterFrame;
   this.snd.setVolume(100);
   this.snd.start();
   this.nextFrame();
}
function stopNote()
{
   this.vol = 100;
   this.onEnterFrame = fadeNote;
   this.prevFrame();
   if(playingSimon)
   {
      if(this.num == notes[curPos])
      {
         curPos++;
         if(curPos >= maxNotes)
         {
            takeClick._visible = true;
            wait = 0;
            onEnterFrame = function()
            {
               wait++;
               if(wait > 20)
               {
                  delete onEnterFrame;
                  _root.char.avatar.completeEvent("myth_wonSimon");
                  _root.camera.scene.setWin();
                  _root.camera.scene.statue6.onPress();
                  _root.popupBack.btnClose.onRelease();
               }
            };
         }
         else if(curPos >= notes.length)
         {
            startSimon();
         }
      }
      else
      {
         takeClick._visible = true;
         wait = 0;
         onEnterFrame = function()
         {
            wait++;
            if(wait > 20)
            {
               delete onEnterFrame;
               _root.camera.scene.statue6.onPress();
               _root.popupBack.btnClose.onRelease();
            }
         };
      }
   }
   else if(cerberus)
   {
      notes.push(this.num);
      if(notes.length >= 6)
      {
         checkNotes = notes.slice(-6);
         if(arrayCompare(checkNotes,correctNotes))
         {
            takeClick._visible = true;
            wait = 0;
            onEnterFrame = function()
            {
               wait++;
               if(wait > 20)
               {
                  delete onEnterFrame;
                  if(_root.desc == "Hydra")
                  {
                     _root.manualSay(_root.char,"The music has no\neffect on the Hydra!");
                  }
                  else
                  {
                     _root.camera.scene.sleepHeads();
                  }
                  _root.popupBack.btnClose.onRelease();
               }
            };
         }
      }
   }
   else if(sphinx)
   {
      notes.push(this.num);
      if(notes.length >= 8)
      {
         checkNotes = notes.slice(-8);
         if(arrayCompare(checkNotes,mazeNotes))
         {
            takeClick._visible = true;
            wait = 0;
            onEnterFrame = function()
            {
               wait++;
               if(wait > 20)
               {
                  delete onEnterFrame;
                  _root.camera.scene.openDoor();
                  _root.popupBack.btnClose.onRelease();
               }
            };
         }
      }
   }
}
function arrayCompare(array1, array2)
{
   var _loc1_ = array2.length - 1;
   while(_loc1_ >= 0)
   {
      if(array1[_loc1_] != array2[_loc1_])
      {
         return false;
      }
      _loc1_ = _loc1_ - 1;
   }
   return true;
}
function fadeNote()
{
   this.vol -= 5;
   this.snd.setVolume(this.vol);
   if(this.vol <= 0)
   {
      this.snd.stop();
   }
}
function startSimon()
{
   playingSimon = false;
   takeClick._visible = true;
   addNote();
   wait = 0;
   curPos = 0;
   onEnterFrame = npcPlay;
   trace(notes);
}
function addNote()
{
   notes.push(Math.ceil(Math.random() * 4));
}
function npcPlay()
{
   wait++;
   if(wait == 10)
   {
      lastNote = notes[curPos - 1];
      this["hole" + lastNote].onRelease();
      if(curPos >= notes.length)
      {
         delete onEnterFrame;
         curPos = 0;
         playingSimon = true;
         takeClick._visible = false;
         _root.useArrow();
      }
   }
   if(wait == 20)
   {
      wait = 0;
      curNote = notes[curPos];
      this["hole" + curNote].onPress();
      curPos++;
   }
}
notes = [];
correctNotes = [1,2,3,1,4,2];
mazeNotes = [1,1,2,3,3,4,1,2];
maxNotes = 8;
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
if(_root.camera.scene.doSimon)
{
   startSimon();
   _root.camera.scene.doSimon = false;
}
else
{
   takeClick._visible = false;
}
if(_root.desc == "Cerberus" || _root.desc == "Hydra")
{
   cerberus = true;
}
else if(_root.desc == "Sphinx")
{
   sphinx = true;
}
i = 1;
while(i <= 4)
{
   noteName = "Note" + i;
   hole = this["hole" + i];
   hole.num = i;
   hole.snd = new Sound(hole);
   hole.snd.attachSound(noteName);
   hole.onRollOver = _root.useArrow;
   hole.onPress = playNote;
   hole.onRelease = hole.onReleaseOutside = stopNote;
   i++;
}
