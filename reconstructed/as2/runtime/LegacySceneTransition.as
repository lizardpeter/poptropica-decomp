// Reconstructed from the transition-era AVM1 loader embedded in
// scenes/islandEarly/sceneCity.swf.
//
// This is the client-side AS2/AS3 scene handoff contract. It intentionally
// preserves legacy server synchronization and SharedObject state ordering.

function loadScene(
    sceneName:String,
    xPos:Number,
    yPos:Number,
    islandName:String
):Void {
    trace(
        "hits.as AS3Embassy :: LoadScene : " +
        sceneName
    );

    if (_root.gWaitingOnServer) {
        _root.gServerOperationComplete =
            Delegate.create(
                this,
                loadScene,
                sceneName,
                xPos,
                yPos,
                islandName
            );
        return;
    }

    if (islandName == undefined) {
        islandName = _root.island;
    }

    if (avatar.isRegistred()) {
        var callback:Function =
            Delegate.create(
                this,
                loadSceneInternal,
                sceneName,
                xPos,
                yPos,
                islandName
            );

        avatar.updateIslandData(
            islandName,
            callback
        );
    } else {
        loadSceneInternal(
            sceneName,
            xPos,
            yPos,
            islandName
        );
    }
}

function loadSceneInternal(
    sceneName:String,
    xPos:Number,
    yPos:Number,
    islandName:String
):Void {
    var flushResult:Object =
        avatar.FunBrain_so.flush();

    avatar.checkLSOStoreResult(
        flushResult,
        "SceneLoad"
    );

    var method:String = "POST";
    var url:String = "base.php";

    var baseUrl:String = _root._url;

    if (
        baseUrl.substr(
            0,
            baseUrl.indexOf(":")
        ) == "file" ||
        baseUrl.substr(
            0,
            baseUrl.indexOf(".")
        ) == "http://feta" ||
        baseUrl.substr(
            0,
            baseUrl.indexOf(".")
        ) == "http://localhost/pop/base"
    ) {
        method = "GET";
        url = "base.html";
    }

    avatar.FunBrain_so.data[
        sceneName + "xPos"
    ] = xPos;
    avatar.FunBrain_so.data[
        sceneName + "yPos"
    ] = yPos;

    var loader_mc:MovieClip =
        createEmptyMovieClip(
            "loader_mc",
            getNextHighestDepth()
        );

    if (islandName == undefined) {
        islandName = _root.island;
    }

    loader_mc.room = sceneName;
    loader_mc.island = islandName;

    if (method == "POST") {
        if (
            flash.external.ExternalInterface.available
        ) {
            flash.external.ExternalInterface.call(
                "POSTToBase",
                sceneName,
                islandName,
                "gameplay"
            );
        }
    } else {
        loader_mc.getURL(
            url,
            "_self",
            method
        );
    }

    avatar.checkForNewIslandStart(
        islandName,
        sceneName
    );
}

function exitRoom(clip:MovieClip):Void {
    if (avatar.FunBrain_so.data.dontReturn == true) {
        avatar.FunBrain_so.data.dontReturn = false;
        avatar.FunBrain_so.flush();
    }

    if (_root.gWaitingOnServer) {
        _root.gServerOperationComplete =
            Delegate.create(
                this,
                exitRoom,
                clip
            );
        return;
    }

    if (avatar.isRegistred()) {
        var islandName:String = clip.island;

        if (islandName == undefined) {
            islandName = _root.island;
        }

        var callback:Function =
            Delegate.create(
                this,
                exitRoomInternal,
                clip
            );

        avatar.updateIslandData(
            islandName,
            callback
        );
    } else {
        exitRoomInternal(clip);
    }
}

function checkStatusBeforeLoad(
    method:String,
    url:String,
    room:String,
    island:String
):Void {
    var registered:Boolean =
        PopModel.getInstance().isRegistered;

    if (registered) {
        var statusManager:Object =
            StatusManager.getInstance();

        statusManager.checkStatus(
            Delegate.create(
                this,
                doNewSceneLoad,
                method,
                url,
                room,
                island
            )
        );
    } else {
        doNewSceneLoad(
            method,
            url,
            room,
            island
        );
    }
}

function doNewSceneLoad(
    method:String,
    url:String,
    room:String,
    island:String
):Void {
    var loader_mc:MovieClip =
        createEmptyMovieClip(
            "loader_mc",
            getNextHighestDepth()
        );

    var xPos:Number = undefined;
    var yPos:Number = undefined;
    var dir:String = undefined;
    var returning:Boolean = false;

    // "return" is a sentinel room value, not an HTTP method.
    if (room == "return") {
        if (transitToken.data.returnQuest) {
            returning = true;

            room =
                transitToken.data.returnQuest.scene;
            island =
                transitToken.data.returnQuest.island;
            xPos =
                transitToken.data.returnQuest.xPos;
            yPos =
                transitToken.data.returnQuest.yPos;
            dir =
                transitToken.data.returnQuest.dir;

            transitToken.data.returnQuest = undefined;
            delete transitToken.data.returnQuest;
            transitToken.flush();
        } else {
            room = _root.islandMain;
        }
    }

    if (island == undefined) {
        island = _root.island;
    }

    // Pop1/AS2 scene names contain no dot. A dotted room identifier is handed
    // to the AS3 loader.
    if (room.indexOf(".") == -1) {
        trace(
            "doNewSceneLoad() loading pop1 scene : " +
            room +
            " island : " +
            island
        );

        // Retail only overwrites these token fields when they already exist.
        if (transitToken.data.nextScene) {
            transitToken.data.nextScene = room;
        }
        if (transitToken.data.nextIsland) {
            transitToken.data.nextIsland = island;
        }

        loader_mc.room = room;
        loader_mc.island = island;

        if (method == "POST") {
            if (
                flash.external.ExternalInterface.available
            ) {
                flash.external.ExternalInterface.call(
                    "POSTToBase",
                    room,
                    island,
                    "gameplay"
                );
            }
        } else {
            loader_mc.getURL(
                url,
                "_self",
                method
            );
        }

        return;
    }

    if (!returning) {
        xPos =
            avatar.FunBrain_so.data[
                room + "xPos"
            ];
        yPos =
            avatar.FunBrain_so.data[
                room + "yPos"
            ];

        dir =
            _root.char._xscale < 0
                ? "left"
                : "right";
    }

    trace(
        "doNewSceneLoad()  loading as3 scene : " +
        room +
        " island : " +
        island +
        " method : " +
        _root.loadSceneAS3
    );

    _root.loadSceneAS3(
        room,
        xPos,
        yPos,
        dir
    );
}
