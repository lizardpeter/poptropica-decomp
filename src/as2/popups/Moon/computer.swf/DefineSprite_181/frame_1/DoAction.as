function FlashKnob()
{
   knob.flash.play();
}
function ResetButtons() /*: 6 */
{
   d = 0;
   enteredSequence = [];
   for(var _loc2_ = 1; _loc2_ <= 8; _loc2_++)
   {
      com.greensock.TweenMax.to(this["sym" + _loc2_], 0, {colorMatrixFilter: {}});
      this["sym" + _loc2_].symNum = _loc2_;
      this["sym" + _loc2_].onRollOver = function() /*: 5 */
      {
         com.greensock.TweenMax.to(this, 0.3, {colorMatrixFilter: {brightness: 1.3, contrast: 1.3}});
      };
      this["sym" + _loc2_].onRollOut = function() /*: 3 */
      {
         com.greensock.TweenMax.to(this, 0.3, {colorMatrixFilter: {}});
      };
      this["sym" + _loc2_].onRelease = function() /*: 5 */
      {
         com.greensock.TweenMax.to(this, 0, {colorMatrixFilter: {brightness: 1.8, contrast: 1.7}});
         com.greensock.TweenMax.to(this, 0.3, {colorMatrixFilter: {brightness: 1.5, contrast: 1.4}});
         enteredSequence.push(this.symNum);
         delete this.onRollOver;
         delete this.onRollOut;
         delete this.onRelease;
         CheckSequence();
      };
   }
}
function DisableButtons()
{
   for(var _loc2_ = 1; _loc2_ <= 8; _loc2_++)
   {
      delete this["sym" + _loc2_].onRollOver;
      delete this["sym" + _loc2_].onRollOut;
      delete this["sym" + _loc2_].onRelease;
   }
}
function CheckSequence() /*: 11 */
{
   function ExecFunction()
   {
      trace(">>>>>>>>: " + seqFound);
      cmdText = seqFound;
      screen.gotoAndPlay("cmd");
      ResetButtons();
   }
   d++;
   if(d >= 4)
   {
      var seqFound;
      for(_loc3_ = 0; _loc3_ < sequences.length; _loc3_++)
      {
         _loc4_ = true;
         for(_loc2_ = 0; _loc2_ < enteredSequence.length; _loc2_++)
         {
            if(enteredSequence[_loc2_] != sequences[_loc3_].seq[_loc2_])
            {
               _loc4_ = false;
            }
         }
         if(_loc4_ == true)
         {
            seqFound = sequences[_loc3_].func;
         }
      }
      if(seqFound == null)
      {
         ResetButtons();
      }
      else
      {
         DisableButtons();
         trace("*************** function: " + seqFound);
         _loc5_ = new com.greensock.TimelineMax({onComplete: ExecFunction});
         _loc5_.appendMultiple(com.greensock.TweenMax.allTo([this["sym" + enteredSequence[0]], this["sym" + enteredSequence[1]], this["sym" + enteredSequence[2]], this["sym" + enteredSequence[3]]], 0, {colorMatrixFilter: {}}));
         _loc5_.appendMultiple(com.greensock.TweenMax.allTo([this["sym" + enteredSequence[0]], this["sym" + enteredSequence[1]], this["sym" + enteredSequence[2]], this["sym" + enteredSequence[3]]], 0, {colorMatrixFilter: {brightness: 1.5, contrast: 1.4}, delay: 0.2}));
         _loc5_.appendMultiple(com.greensock.TweenMax.allTo([this["sym" + enteredSequence[0]], this["sym" + enteredSequence[1]], this["sym" + enteredSequence[2]], this["sym" + enteredSequence[3]]], 0, {colorMatrixFilter: {}, delay: 0.2}));
         _loc5_.appendMultiple(com.greensock.TweenMax.allTo([this["sym" + enteredSequence[0]], this["sym" + enteredSequence[1]], this["sym" + enteredSequence[2]], this["sym" + enteredSequence[3]]], 0, {colorMatrixFilter: {brightness: 1.5, contrast: 1.4}, delay: 0.2}));
         _loc5_.appendMultiple(com.greensock.TweenMax.allTo([this["sym" + enteredSequence[0]], this["sym" + enteredSequence[1]], this["sym" + enteredSequence[2]], this["sym" + enteredSequence[3]]], 0, {colorMatrixFilter: {}, delay: 0.2}));
      }
   }
}
var knobCenterY = 256;
var knobValue = 0;
knob.onPress = function()
{
   knob.startDrag(false, 59, 168, 59, 343);
   knob.flash.gotoAndStop(1);
};
knob.onRelease = function() /*: 2 */
{
   knob.stopDrag();
   com.greensock.TweenLite.to(knob, 0.5, {_y: knobCenterY});
};
knob.onReleaseOutside = function() /*: 2 */
{
   knob.stopDrag();
   com.greensock.TweenLite.to(knob, 0.5, {_y: knobCenterY});
};
this.onEnterFrame = function()
{
   knobValue = knobCenterY - knob._y;
};
var d = 0;
var enteredSequence;
var cmdText = "test";
var sequences = [{func: "scan", seq: [4, 1, 6, 2]}, {func: "calculate", seq: [3, 7, 2, 1]}, {func: "distribute", seq: [2, 3, 4, 6]}, {func: "array", seq: [3, 7, 5, 8]}, {func: "defragment", seq: [4, 5, 8, 3]}, {func: "reformat", seq: [6, 8, 5, 1]}, {func: "reboot", seq: [4, 5, 3, 8]}, {func: "concatenate", seq: [3, 6, 8, 1]}, {func: "delete", seq: [5, 1, 4, 6]}, {func: "ping", seq: [3, 8, 2, 5]}];
ResetButtons();
