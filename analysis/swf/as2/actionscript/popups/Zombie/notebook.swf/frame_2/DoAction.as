function checkArrows()
{
   btnLeft._visible = btnRight._visible = true;
   if(notebook._currentframe == 1)
   {
      btnLeft._visible = false;
   }
   else if(notebook._currentframe == notebook._totalframes)
   {
      btnRight._visible = false;
   }
}
function setNoteBookShake()
{
   notebook.vr = 0;
   notebook.onEnterFrame = function()
   {
      this.ar = (- this._rotation) / 2;
      this.vr += this.ar;
      this.vr *= 0.7;
      this._rotation += this.vr;
   };
}
checkArrows();
setNoteBookShake();
btnRight.onRelease = function()
{
   notebook.pageTurnRight._visible = true;
   notebook.pageTurnRight.play();
   notebook.nextFrame();
   checkArrows();
   notebook.vr = 3;
};
btnLeft.onRelease = function()
{
   notebook.pageTurnLeft._visible = true;
   notebook.pageTurnLeft.play();
   notebook.prevFrame();
   checkArrows();
   notebook.vr = -3;
};
