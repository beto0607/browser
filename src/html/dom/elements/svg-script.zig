//! https://svgwg.org/svg2-draft/interact.html#InterfaceSVGScriptElement
const CrossOriginEnum = enum {
    anonymous,
    use_credentials,
};
pub const SVGScriptElement = struct {
    crossorigin: ?CrossOriginEnum,
    type: []u21,
    href: []u21, // This should be URL
};

