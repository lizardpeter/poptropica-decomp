_characterDialog = new CharacterDialog(dContainer, "popups/LegendarySwords/dialog.swf");
var lookString = _root.char.avatar.getLook();
var look = lookString.split(",");
var playerLook = new entity.character.Look();
playerLook.__set__fullLook(look);
_characterDialog.show(playerLook, "3.. 2.. 1.. Lift Off!");
