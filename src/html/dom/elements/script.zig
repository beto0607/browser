//! https://html.spec.whatwg.org/multipage/scripting.html#htmlscriptelement

const DOMString = @import("../types/dom-string.zig").DOMString;

pub const HTMLScriptElement = struct {
    //[HTMLConstructor] constructor();

    type: DOMString,
    src: []u21,
    noModule: bool,
    _async: bool,
    _defer: bool,
    // blocking,
    // [CEReactions] attribute DOMString type;
    // [CEReactions] attribute USVString src;
    // [CEReactions] attribute boolean noModule;
    // [CEReactions] attribute boolean async;
    // [CEReactions] attribute boolean defer;
    // [SameObject, PutForwards=value] readonly attribute DOMTokenList blocking;
    // [CEReactions] attribute DOMString? crossOrigin;
    // [CEReactions] attribute DOMString referrerPolicy;
    // [CEReactions] attribute DOMString integrity;
    // [CEReactions] attribute DOMString fetchPriority;
    //
    // [CEReactions] attribute DOMString text;
    //
    // static boolean supports(DOMString type);
};
