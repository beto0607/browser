//! https://dom.spec.whatwg.org/#interface-domtokenlist
const DOMString = @import("../types/dom-string.zig").DOMString;

pub const DOMTokenList = struct {
    length: u32,
    const Self = @This();
    pub fn item(self: *Self, index: u32) ?DOMString {
        _ = self; // autofix
        _ = index; // autofix
        return null;
    }
    pub fn contains(self: *Self, token: DOMString) bool {
        _ = token; // autofix
        _ = self; // autofix
        return false;
    }
    pub fn add(self: *Self, tokens: []DOMString) !void {
        _ = self; // autofix
        _ = tokens; // autofix
    }
    pub fn remove(self: *Self, tokens: []DOMString) !void {
        _ = self; // autofix
        _ = tokens; // autofix
    }
    pub fn toggle(self: *Self, force: ?bool) bool {
        _ = self; // autofix
        _ = force; // autofix
        return false;
    }
    pub fn replace(self: *Self, token: DOMString, newToken: DOMString) bool {
        _ = self; // autofix
        _ = token; // autofix
        _ = newToken; // autofix
        return false;
    }
    pub fn supports(self: *Self, token: DOMString) bool {
        _ = self; // autofix
        _ = token; // autofix
        return false;
    }
    pub fn value(self: *Self) DOMString {
        _ = self; // autofix
        return .{};
    }
    //     readonly attribute unsigned long length;
    // getter DOMString? item(unsigned long index);
    // boolean contains(DOMString token);
    // [CEReactions] undefined add(DOMString... tokens);
    // [CEReactions] undefined remove(DOMString... tokens);
    // [CEReactions] boolean toggle(DOMString token, optional boolean force);
    // [CEReactions] boolean replace(DOMString token, DOMString newToken);
    // boolean supports(DOMString token);
    // [CEReactions] stringifier attribute DOMString value;
    // iterable<DOMString>;
};
