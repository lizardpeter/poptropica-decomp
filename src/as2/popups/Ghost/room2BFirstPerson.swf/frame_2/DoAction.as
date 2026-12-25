function eyesOpened() /*: 5 */
{
   caurina.transitions.Tweener.addTween(scene, {_x: -791, time: 3, transition: "easeInOutQuad", onComplete: sequence2});
}
function sequence2() /*: 6 */
{
   caurina.transitions.Tweener.addTween(scene, {_x: -90, _y: -203, time: 2, transition: "easeInOutQuad", onComplete: sequence3});
}
function sequence3() /*: 7 */
{
   scene.chair.play();
   caurina.transitions.Tweener.addTween(scene, {_x: -210, _y: -181, time: 3, delay: 1, transition: "easeInOutQuad", onComplete: sequence4});
}
function sequence4() /*: 7 */
{
   _root.convertToBitmap(scene.bgVector, false);
   caurina.transitions.Tweener.addTween(scene, {_x: -934, _y: -211, time: 3, transition: "easeInOutQuad", onComplete: sequence5});
   scene.picture.play();
}
function sequence5() /*: 8 */
{
   caurina.transitions.Tweener.addTween(scene, {_x: -1600, _y: -460, _xscale: 300, _yscale: 300, time: 0.75, delay: 1.75, transition: "easeInOutQuad"});
   scene.shutters.play();
}
function shuttersOpened()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 45)
      {
         trace("done");
         endScene();
         delete this.onEnterFrame;
      }
   };
}
function endScene()
{
   _root.camera.scene.close1stPerson();
}
stop();
scene._alpha = 100;
_root.convertToBitmap(scene.chair.lighting, false);
char1.action("laugh");
scene.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
