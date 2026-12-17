/* Incoming-aircraft alerts require knowledge held by a friendly observer. */
params [["_aircraft", objNull, [objNull]], ["_targetPos", [0, 0, 0], [[0,0,0]], [3]], ["_detectingSide", sideUnknown]];
if (isNull _aircraft || {!alive _aircraft} || {!(_detectingSide in [east, west])}) exitWith { false };
private _groupMap = call FLO_fnc_virtualizationGetGroupMap;
private _detected = _groupMap findIf {
    (_x get "side") == _detectingSide &&
    (_x get "isActive") &&
    (private _leader = leader (_x get "realGroup"); !isNull _leader && {alive _leader} && {_leader knowsAbout _aircraft > 0})
} >= 0;
if (_detected) exitWith {true};
if (_detected) exitWith {true};

// Named function for clarity
private _canDetectAircraft = {
    params ["_x"];
    alive _x && {side group _x == _detectingSide} && {(leader group _x) knowsAbout _aircraft > 0}
};

([] call FLO_fnc_getConnectedHumanPlayers) findIf _canDetectAircraft >= 0
