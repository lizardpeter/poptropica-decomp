stop();
var instructionsArray = new Array();
instructionsArray[0] = {name: "Boulder Push", fileName: "BoulderPush", data: "Click rapidly to be the first player to push your boulder across the finish line!"};
instructionsArray[1] = {name: "Balanced Diet", fileName: "Balance", data: "Keep your pole balanced! Use your mouse to hold the dot steady in the middle of the circle as more and more food is added!"};
instructionsArray[2] = {name: "On the Line", fileName: "Fishing", data: "Be the first player to catch 5 fish! Click once to drop your line, then click again to reel it in."};
instructionsArray[3] = {name: "Totem Hop", fileName: "TotemHop", data: "Be the last one standing! Click on a totem to jump to it. Just don't get caught on a dropping totem!"};
instructionsArray[4] = {name: "Coconut Catch", fileName: "Catch", data: "Be the first player to catch 20 coconuts! Keep an eye out for bonus bunches of 3, but watch out for bombs!"};
instructionsArray[5] = {name: "Water Run", fileName: "Jars", data: "Be the first to fill your large jug by collecting water from the waterfall and bringing it back. Watch out for the boar or you'll spill your water!"};
instructionsArray[6] = {name: "Mountain Race", fileName: "Race", data: "Be the first player to reach the top of the mountain. Just watch out for falling rocks! Click above your player to jump and below to duck."};
instructionsArray[7] = {name: "Shuffleboard", fileName: "Shuffle", data: "Click and drag to aim your puck, then release to let it go. The player closest to the target at the end of 3 rounds wins!"};
instructionsArray[8] = {name: "Turtle Shell Toss", fileName: "Toss", data: "Score points by throwing your coconut into the turtle shells. The player with the most points after 3 rounds wins!"};
instructionsArray[9] = {name: "Pole Climb", fileName: "PoleClimb", data: "Be the first player to reach the top! Click to the left or right to change poles and avoid falling coconuts!"};
instructionsArray[10] = {name: "Shot Put", fileName: "ShotPut", data: "Who can throw their rock the furthest? Click once to select your angle, then click again to select your power."};
instructionsArray[11] = {name: "Geyser Guess", fileName: "Geyser", data: "Time to test your luck! Select a geyser and then cross your fingers. The last one standing wins."};
instructionsArray[12] = {name: "Hang Glider", fileName: "HangGlider", data: "Be the last player to stay airbound! You'll need to watch out for birds and erupting volcanoes!"};
instructionsArray[13] = {name: "Knockout", fileName: "Knockout", data: "Pull back and release the stone to shoot at your opponents' plates. The player with the most of their plate left after 3 rounds wins!"};
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
