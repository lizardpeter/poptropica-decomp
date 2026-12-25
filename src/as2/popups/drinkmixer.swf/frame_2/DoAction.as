function rgbToHex(r, g, b) /*: 4 2 3 1 */
{
   return r << 16 | g << 8 | b;
}
btnDrink._visible = false;
btnDrink._alpha = 0;
btnDrink.onPress = function()
{
   _root.camera.scene.char.avatar.newHairColor = rgbToHex(popup.drinkCT.redOffset, popup.drinkCT.greenOffset, popup.drinkCT.blueOffset);
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.camera.scene.char.action("drink");
   _root.popupClip.removeMovieClip();
};
