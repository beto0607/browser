const std = @import("std");
const io = std.io;
const mem = std.mem;
const print = std.debug.print;
const testing = std.testing;

const html_tokenizer = @import("html_tokenizer");
const tree_types = @import("./parser.tree.types.zig");
const InsertionMode = tree_types.InsertionMode;

const HTMLTreeContructor = struct {
    allocator: mem.Allocator,
    tokenizer: html_tokenizer.HTMLTokenizer,

    stack_open_elements: std.ArrayList(u8),
    insertion_mode: InsertionMode,
    original_insertion_mode: InsertionMode,

    const Self = @This();

    pub fn init(allocator: mem.Allocator, reader: io.AnyReader) !Self {
        return .{
            .allocator = allocator,
            .tokenizer = html_tokenizer.HTMLTokenizer.init(allocator, reader),
            .insertion_mode = .initial,
            .original_insertion_mode = .initial,
        };
    }
};
