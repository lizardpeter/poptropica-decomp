stop();
whichEvent = "freedDrone" + _root.droneNum;
_root.camera.scene.char.avatar.completeEvent(whichEvent);
_root.camera.scene.droneFunction();
_root.unPauseGame();
_root.popupBack._visible = false;
this._parent.removeMovieClip();
