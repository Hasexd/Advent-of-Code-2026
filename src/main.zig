const std = @import("std");

const Day1 = @import("day1.zig").Day1;

pub fn main(init: std.process.Init) !void 
{
    const allocator = init.gpa;

    std.debug.print("----------------- Day 1 -----------------\n", .{});
    Day1(allocator, init.io) catch @panic("Day 1 threw an error.");
}
