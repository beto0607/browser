// TODO: impplement this
//! https://html.spec.whatwg.org/multipage/nav-history-apis.html#the-location-interface
pub const Location = struct {
    href: []u21,
    origin: []u21,
    protocol: []u21,
    host: []u21,
    hostname: []u21,
    port: []u21,
    pathname: []u21,
    search: []u21,
    hash: []u21,
    ancestorOrigins: [][]u21,

    const Self = @This();
    pub fn assign(self: *Self, url: []u21) !void {
        _ = self; // autofix
        _ = url; // autofix
    }
    pub fn replace(self: *Self, url: []u21) !void {
        _ = self; // autofix
        _ = url; // autofix
    }
    pub fn reload(self: *Self) !void {
        _ = self; // autofix
    }
};
