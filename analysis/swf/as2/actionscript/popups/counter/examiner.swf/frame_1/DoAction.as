function showMessage(titleMsg, body, confirm, hideAction)
{
   messageBox.titleMsg.text = titleMsg;
   messageBox.body.text = body;
   messageBox.confirm.text = confirm;
   messageBox.btn.onRelease = hideMessage;
   hideMessageAction = hideAction;
   messageBox._visible = true;
}
function hideMessage()
{
   messageBox._visible = false;
   hideMessageAction();
}
var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      gotoAndStop(2);
      delete this.onEnterFrame;
   }
};
var hideMessageAction = null;
messageBox._visible = false;
