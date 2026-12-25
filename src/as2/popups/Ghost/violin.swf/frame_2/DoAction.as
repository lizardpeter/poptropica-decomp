function violinEnterFrame()
{
   wait++;
   if(_xmouse > centerX)
   {
      mouseTargetX = _xmouse;
      mouseTargetY = _ymouse;
   }
   if(mouseTargetX > 640)
   {
      mouseTargetX = 640;
   }
   bowContainer.bow._x += (mouseTargetX - bowContainer.bow._x) / 2;
   bowContainer.bow._y += (mouseTargetY - bowContainer.bow._y) / 2;
   dx = bowContainer.bow._x - centerX;
   dy = bowContainer.bow._y - centerY;
   radians = Math.atan2(dy, dx);
   if(radians < -1.0471975511965976)
   {
      radians = -1.0471975511965976;
   }
   else if(radians > 1.0471975511965976)
   {
      radians = 1.0471975511965976;
   }
   bowContainer.bow._rotation += (180 * radians / 3.141592653589793 - bowContainer.bow._rotation) / 1.5;
   if(radians < -0.39269908169872414)
   {
      curString = string1;
      centerTargetX = baseX - 1.5 * stringSpacing;
   }
   else if(radians < 0)
   {
      curString = string2;
      centerTargetX = baseX - 0.5 * stringSpacing;
   }
   else if(radians < 0.39269908169872414)
   {
      curString = string3;
      centerTargetX = baseX + 0.5 * stringSpacing;
   }
   else
   {
      curString = string4;
      centerTargetX = baseX + 1.5 * stringSpacing;
   }
   centerX += (centerTargetX - centerX) / 2;
   centerY += (centerTargetY - centerY) / 2;
   note._x = centerX;
   note._y = centerY;
   strings.clear();
   bowDX = bowContainer.bow._x - lastBowX;
   if(Math.abs(bowDX) > 5)
   {
      centerX += Math.random() * 8 - 4;
      songIsPlaying = true;
      if(songVolume <= 0)
      {
         song.start(song.position / 1000);
      }
   }
   else
   {
      songIsPlaying = false;
   }
   if(songIsPlaying && wait > 5)
   {
      if(songVolume < 100)
      {
         songVolume += 20;
      }
      else
      {
         songVolume = 100;
      }
      song.setVolume(songVolume);
      time++;
      lineAlpha = 100;
   }
   else
   {
      if(songVolume > 0)
      {
         songVolume -= 10;
         song.setVolume(songVolume);
      }
      else
      {
         songVolume = 0;
         song.stop();
      }
      lineAlpha = 100;
   }
   strings.lineStyle(2, 15921614, lineAlpha);
   strings.moveTo(baseX + (centerTargetX - baseX) * 0.4, 50);
   strings.curveTo(note._x, note._y, baseX + (centerTargetX - baseX) * 1.1, 282 + Math.abs(centerTargetX - baseX) * 0.4);
   lastBowX = bowContainer.bow._x;
   curMeasure = Math.floor(time / totalNotesTime * notes.length);
   curMeasure %= notes.length;
   for(i = 1; i <= 4; i++)
   {
      string = this["string" + i];
      if(i == notes[curMeasure])
      {
         targetString = string;
         string._alpha = 100;
      }
      else
      {
         string._alpha = 100;
      }
   }
   if(progressBar._xscale < 100)
   {
      progressBar._xscale = 100 * (song.position / song.duration);
   }
   if(song.position > 16100)
   {
      bowContainer.bow.filters = [ghostGlow];
      ghostFXBMD.draw(bowContainer);
      ghostFXBMD.draw(strings);
      ghostFXBMD.applyFilter(ghostFXBMD, ghostFXBMD.rectangle, new Point(0, 0), ghostBlur);
      bowContainer.bow.filters = null;
   }
   if(song.position >= song.duration)
   {
      wait = 0;
      _root.pointer.gotoAndStop("loading");
      _root.popupBack.btnClose._visible = false;
      onEnterFrame = waitForFinish;
      song.stop();
   }
}
function waitForFinish()
{
   wait++;
   if(wait > 50)
   {
      delete onEnterFrame;
      if(_root.avatar.FunBrain_so.data.playingViolinToFiona)
      {
         _root.camera.scene.finishViolin();
      }
      else if(_root.avatar.checkEvent("ghost_playedViolin"))
      {
         _root.manualSay(_root.char, "That was fun, but I\ndon't think playing the violin\nwill help me anymore.");
      }
      else
      {
         _root.manualSay(_root.char, "That was good practice. Now I\nshould try summoning the woman in\nthe window at the abandoned house.");
      }
      _root.popupBack.btnClose._visible = true;
      _root.closePopup();
   }
}
baseX = note._x;
baseY = note._y;
centerX = baseX;
centerY = baseY;
centerTargetX = centerX;
centerTargetY = centerY;
stringSpacing = 14;
radians = 0;
songIsPlaying = false;
songVolume = 0;
mouseTargetX = 640;
mouseTargetY = centerY;
lastBowX = bowContainer.bow._x;
bowDX = 0;
wait = 0;
notes = [1, 1, 4, 3, 2, 1, 2, 2, 1, 1, 4, 3, 2, 1, 2, 2, 1, 4, 3, 3, 2, 1, 3, 2, 1, 2, 1];
time = 0;
measureTime = 30;
totalNotesTime = measureTime * notes.length;
curString = this["string" + notes[0]];
targetString = curString;
note._visible = false;
createEmptyMovieClip("strings", 1);
createEmptyMovieClip("ghostFX", 2);
ghostFXBMD = new flash.display.BitmapData(640, 480, true, 16777215);
ghostFX.attachBitmap(ghostFXBMD, 1);
ghostGlow = new flash.filters.GlowFilter(11132159, 1, 4, 4, 4, 1, false, true);
ghostInnerGlow = new flash.filters.GlowFilter(16777215, 1, 8, 8, 2, 1);
ghostBlur = new flash.filters.BlurFilter(18, 18, 1);
bowContainer.swapDepths(3);
progressBar._xscale = 0;
onEnterFrame = violinEnterFrame;
