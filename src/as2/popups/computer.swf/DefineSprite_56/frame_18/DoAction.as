function talkWait()
{
   wait++;
   if(wait > maxWait)
   {
      wait = 0;
      delete onEnterFrame;
      play();
   }
}
stop();
bubble._visible = true;
wait = 0;
onEnterFrame = talkWait;
bubble._xscale = bubble._yscale = 0;
bubble.fld.text = talkyText;
bubble.onEnterFrame = grow;
char.avatar.head.mouth.gotoAndStop("talk");
mouthFrame = char.avatar.mouthFrame;
