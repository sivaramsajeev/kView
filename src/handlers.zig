const std = @import("std");
const httpz = @import("httpz");
const kafka = @import("kafka");

pub const App = struct {
    allocator: std.mem.Allocator,
    kafka_client: kafka.AdminApiClient,
};

pub fn getTopics(app: *App, _: *httpz.Request, res: *httpz.Response) !void {
    var meta = try app.kafka_client.getMetadata(app.allocator);
    defer meta.deinit();
    const topics = meta.listTopics();
    try res.json(.{ .topics = topics }, .{});
}

pub fn getBrokers(app: *App, _: *httpz.Request, res: *httpz.Response) !void {
    var meta = try app.kafka_client.getMetadata(app.allocator);
    defer meta.deinit();

    const brokers = meta.listBrokers();

    try res.json(.{
        .brokers = brokers,
    }, .{});
}
