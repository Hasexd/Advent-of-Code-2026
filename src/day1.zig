const std = @import("std");

pub fn Day1(allocator: std.mem.Allocator, io: std.Io) !void
{
    const cwd = std.Io.Dir.cwd();
    const inputs = try cwd.openFile(io, "inputs/day1.txt", .{});
    defer inputs.close(io);

    var hashMap: std.AutoHashMap(u32, u32) = .init(allocator); // number -> count
    defer hashMap.deinit();
    
    const buffer = try allocator.alloc(u8, 16);
    defer allocator.free(buffer);

    var fileReader = inputs.reader(io, buffer);

    while (try fileReader.interface.takeDelimiter('\n')) |raw|
    {
        const line = std.mem.trimEnd(u8, raw, "\r"); 
        const number = try std.fmt.parseInt(u32, line, 10);
        
        if (!hashMap.contains(number))
        {
            try hashMap.put(number, 1);
            continue;
        }

        const count = hashMap.get(number);
        try hashMap.put(number, count.? + 1);
    }
    
    var iterator = hashMap.iterator();

    var maxEntries = [3]Entry { .{}, .{}, .{} };
    var minEntries = [3]Entry { .{ .Number = 0, .Amount = 542542 }, .{ .Number = 0, .Amount = 543543 },
        .{ .Number = 0, .Amount = 54543 } };

    while (iterator.next()) |entry|
    {
        const minIndex = _GetMinAmountEntryIndex(maxEntries);
        const maxIndex = _GetMaxAmountEntryIndex(minEntries);

        const number = entry.key_ptr.*;
        const amount = entry.value_ptr.*;

        if (amount > maxEntries[minIndex].Amount)
        {
            var newEntry: Entry = .{};
            newEntry.Number = number;
            newEntry.Amount = amount;

            maxEntries[minIndex] = newEntry;
        }

        if (amount < minEntries[maxIndex].Amount)
        {
            var newEntry: Entry = .{};
            newEntry.Number = number;
            newEntry.Amount = amount;

            minEntries[maxIndex] = newEntry;
        }
    }

    std.debug.print("The three most common IDs are: \n", .{});
    for (maxEntries) |entry|
    {
        std.debug.print("Key: {d}, Value: {d}\n", .{ entry.Number, entry.Amount });
    }

    std.debug.print("Answer for part 1: {d}\n",
        .{ maxEntries[0].Number * maxEntries[1].Number * maxEntries[2].Number });

    std.debug.print("\nThe three least common IDs are: \n", .{});
    for (minEntries) |entry|
    {
        std.debug.print("Key: {d}, Value: {d}\n", .{ entry.Number, entry.Amount });
    }

    std.debug.print("Answer for part 2: {d}\n",
        .{ minEntries[0].Number * minEntries[1].Number * minEntries[2].Number }); 
}

fn _GetMaxAmountEntryIndex(entries: [3]Entry) u32
{
    var maxAmount: u32 = 0;
    var maxIndex: u32 = 0;

    for (entries, 0..) |entry, index|
    {
        if (entry.Amount > maxAmount)
        {
            maxAmount = entry.Amount;
            maxIndex = @as(u32, @intCast(index));
        }
    }

    return maxIndex; 
}

fn _GetMinAmountEntryIndex(entries: [3]Entry) u32
{
    var minAmount: u32 = 235243;
    var minIndex: u32 = 0;

    for (entries, 0..) |entry, index|
    {
        if (entry.Amount < minAmount)
        {
            minAmount = entry.Amount;
            minIndex = @as(u32, @intCast(index));
        }
    }

    return minIndex;
}

const Entry = struct
{
    Number: u32 = 0,
    Amount: u32 = 0,
};
