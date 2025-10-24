//! https://html.spec.whatwg.org/multipage/dom.html#the-document-object

const Location = @import("./location.zig").Location;
const HTMLElement = @import("./element.zig").HTMLElement;
const HTMLHeadElement = @import("./elements/head.zig").HTMLHeadElement;
const HTMLCollection = @import("./collection.zig").HTMLCollection;
const NodeList = @import("./node.zig").NodeLista;

pub const DocumentReadyState = enum {
    loading,
    interactive,
    complete,
};

pub const DocumentVisibilityState = enum {
    visible,
    hidden,
};

pub const Document = struct {
    location: *Location,
    domain: []u21,
    referrer: []const u21,
    cookie: []u21,
    lasModified: []const u21,
    readyState: DocumentReadyState,

    // DOM tree acccessors

    title: []u21,
    dir: []u21,
    body: ?HTMLElement,
    head: ?HTMLHeadElement,
    images: HTMLCollection,
    embeds: HTMLCollection,
    plugins: HTMLCollection,
    links: HTMLCollection,
    forms: HTMLCollection,
    scripts: HTMLCollection,

    const Self = @This();
    pub fn parseHTMLUnsafe(html: []u8) !*Self {
        // TODO: implement this
        _ = html;
        return null;
    }

    pub fn getElementByName(elementName: []u21) !NodeList {
        // TODO: implement this
        _ = elementName; // autofix
        return .{};
    }
};
