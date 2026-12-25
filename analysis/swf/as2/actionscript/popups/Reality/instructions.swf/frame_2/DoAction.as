function getGameData(index)
{
   return instructionsArray[index];
}
function setInstructions()
{
   for(var _loc2_ in instructionsArray)
   {
      if(instructionsArray[_loc2_].fileName == _root.desc)
      {
         fldTitle.text = instructionsArray[_loc2_].name;
         fldInstructions.text = instructionsArray[_loc2_].data;
      }
   }
}
btnStart.onRollOver = _root.useArrow;
btnStart.onRelease = function()
{
   _root.camera.scene.startGame();
   this._parent.unloadMovie();
};
setInstructions();
