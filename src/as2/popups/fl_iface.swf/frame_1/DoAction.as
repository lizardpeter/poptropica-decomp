function startTimer()
{
   intervalID = setInterval(timer, 1000);
}
function stopTimer()
{
   clearInterval(intervalID);
}
function timer()
{
   if(!_root.camera.scene.pausedGame)
   {
      seconds--;
      if(seconds > 9)
      {
         timeBox.fldTime.text = seconds;
      }
      else
      {
         timeBox.fldTime.text = "0" + seconds;
      }
      if(seconds == 0)
      {
         _root.camera.scene.timeOut = true;
         timeBox.nextFrame();
         stopTimer();
      }
   }
}
seconds = 60;
