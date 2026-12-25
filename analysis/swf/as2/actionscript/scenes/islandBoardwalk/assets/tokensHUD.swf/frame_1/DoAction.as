function init()
{
   updateTokens();
   if(cookie.userData.boardwalkData.tokens > 0)
   {
      this._visible = true;
   }
}
function updateTokens()
{
   fldTokens.text = "x " + cookie.userData.boardwalkData.tokens;
}
function addToken()
{
   tokenAnimation.play();
}
function removeToken()
{
   updateTokens();
   tokenAnimation2.play();
}
cookie = _root.FunBrain_so.data;
this._visible = false;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      init();
   }
};
