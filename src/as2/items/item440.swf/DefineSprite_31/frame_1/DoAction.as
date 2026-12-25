function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, 1, 1, a.hairFrame, jerseyFrame, jerseyFrame, 1, 1, 1, 1);
}
var poptropolis;
var selTribe;
poptropolis = _root.camera.scene.sharedContent.poptropolis;
jerseyFrame = 1;
if(_root.FunBrain_so.data.userData.Tribe != undefined && poptropolis != undefined)
{
   selTribe = poptropolis.getTribe(_root.FunBrain_so.data.userData.Tribe);
   jerseyFrame = selTribe.getJersey();
   tribeName = selTribe.getName();
   backVector.tribeName.text = tribeName + " Jersey";
}
btnUse.onRelease = function()
{
   _root.popupBack._visible = false;
   _root.isModel = true;
   _root.modelLook = outfit.model.avatar.getLook().split(",");
   _root.popup("wardrobe.swf", false);
};
interactive = true;
