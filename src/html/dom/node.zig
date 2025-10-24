const DOMString = @import("./types/dom-string.zig").DOMString;
const Document = @import("./document.zig").Document;
const Element = @import("./element.zig").Element;
const USVString = @import("./types/usv-string.zig").USVString;

const NodeType = enum(u16) {
    ELEMENT_NODE = 1,
    ATTRIBUTE_NODE = 2,
    TEXT_NODE = 3,
    CDATA_SECTION_NODE = 4,
    ENTITY_REFERENCE_NODE = 5, // legacy
    ENTITY_NODE = 6, // legacy
    PROCESSING_INSTRUCTION_NODE = 7,
    COMMENT_NODE = 8,
    DOCUMENT_NODE = 9,
    DOCUMENT_TYPE_NODE = 10,
    DOCUMENT_FRAGMENT_NODE = 11,
    NOTATION_NODE = 12, // legacy
};

const NodeDocumentPostion = enum(u16) {
    DOCUMENT_POSITION_DISCONNECTED = 0x01,
    DOCUMENT_POSITION_PRECEDING = 0x02,
    DOCUMENT_POSITION_FOLLOWING = 0x04,
    DOCUMENT_POSITION_CONTAINS = 0x08,
    DOCUMENT_POSITION_CONTAINED_BY = 0x10,
    DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC = 0x20,
};

pub const Node = struct {
    type: NodeType,
    nodeName: DOMString,
    baseURI: USVString,
    isConnected: bool,
    ownerDocument: ?*Document,

    parentNode: ?*Self,
    parentElement: ?*Element,

    childNodes: NodeList,
    firstChild: ?*Self,
    lastChild: ?*Self,
    previousSibling: ?*Self,
    nextSibling: ?*Self,

    nodeValue: ?DOMString,
    textContent: ?DOMString,

    const Self = @This();
};

pub const NodeList = struct {
    // TODO: implement this
    items: []u21,
};
