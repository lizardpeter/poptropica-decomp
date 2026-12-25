function init()
{
   bg.onRollOver = _root.useArrow;
   btnStart.onRelease = doStart;
   btnPractice.onRelease = doPractice;
   _root.camera.scene.sharedContent.doIntroPan();
}
function doStart()
{
   _root.camera.scene.sharedContent.endIntroPan();
   _root.camera.scene.sharedContent.poptropolis.instructionsDone(false);
}
function doPractice()
{
   _root.camera.scene.sharedContent.endIntroPan();
   _root.camera.scene.sharedContent.poptropolis.instructionsDone(true);
}
init();
