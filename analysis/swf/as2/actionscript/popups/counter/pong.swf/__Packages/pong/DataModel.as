class pong.DataModel
{
   var balls;
   var dirArray;
   var sounds;
   var paused = true;
   var score = 0;
   var dispenseRate = 65;
   var dispenseCounter = 0;
   var bonusCount = 5;
   function DataModel()
   {
      this.sounds = new Array("snd1","snd2","snd3","snd4");
      this.balls = new Array();
      this.dirArray = new Array(-3,-2,-1,1,2,3);
   }
}
