next_btn.onRelease = function()
{
   astro_txt.nextFrame();
   this.onRelease = function()
   {
      _root.camera.scene.char.loadScene("Castle3", 1123, 490);
   };
};
next_btn.onRollOver = _root.useArrow;
next_btn.onRelease();
