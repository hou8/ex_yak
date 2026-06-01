# ExYak

Yaklang gRPC Elixir 客户端库。连接 Yaklang 安全测试引擎，通过 gRPC 调用其核心 API。

## 安装

```elixir
def deps do
  [
    {:ex_yak, "~> 0.1.0"}
  ]
end
```

## 配置

在 `config/config.exs` 中设置默认连接参数：

```elixir
config :ex_yak,
  host: "127.0.0.1",
  port: 9011,
  token: "your-bearer-token"
```

## 快速开始

```elixir
# 连接到 Yaklang 引擎
{:ok, channel} = ExYak.connect(token: "your-token")

# 查询 HTTP 流量
{:ok, flows} = ExYak.HTTPFlow.list(channel, pagination: [page: 1, limit: 10])
IO.inspect(flows.Total)   # 流量总数
IO.inspect(flows.Data)    # 当前页数据

# 获取单条流量
{:ok, flow} = ExYak.HTTPFlow.fetch(channel, flow_id)

# 查询漏洞
{:ok, risks} = ExYak.Risks.list(channel, severity: "high")

# 查询当前项目
{:ok, project} = ExYak.Projects.fetch_current(channel)
```

## API 模块

| 模块 | 说明 | 关键函数 |
|------|------|----------|
| `ExYak.HTTPFlow` | HTTP 流量历史 | `list/2`, `fetch/2`, `fetch_body/2`, `delete/2` |
| `ExYak.Risks` | 漏洞/安全发现 | `list/2`, `fetch/2`, `delete/2`, `set_tag/2` |
| `ExYak.Plugins` | 插件/脚本 | `debug/2`, `list/2`, `set_group/2`, `download_by_uuid/2` |
| `ExYak.Fuzzer` | HTTP Fuzzer | `run/2`, `list_history/2`, `delete_history/2` |
| `ExYak.MITM` | MITM/替换规则 | `list_replacer_rules/2`, `fetch_current_rules/1`, `put_current_rules/2` |
| `ExYak.WebSocket` | WebSocket 流量 | `list_by_hash/2` |
| `ExYak.Payloads` | Payload/文件管理 | `save_stream/2`, `read_file/2` |
| `ExYak.Projects` | 项目管理 | `list/2`, `set_current/2`, `fetch_current/2` |
| `ExYak.Sitemap` | 站点地图 | `generate/2` |
| `ExYak.Intercept` | MITM 拦截 | `start/1`, `set_hijack_filter/2` |
| `ExYak.Tools` | CVE/端口扫描/反弹Shell | `list_cves/2`, `fetch_cve/2`, `port_scan/2`, `generate_reverse_shell/2` |

## Streaming API

Server streaming RPC 返回 `{:ok, enumerable}`：

```elixir
# 流式读取文件内容
{:ok, stream} = ExYak.Payloads.read_file(channel, path: "/tmp/data.txt")
Enum.each(stream, fn {:ok, chunk} -> IO.binwrite(chunk.Data) end)

# Fuzzer 结果流式返回
{:ok, stream} = ExYak.Fuzzer.run(channel, request: "GET http://target HTTP/1.1\r\n\r\n")
Enum.each(stream, fn {:ok, resp} -> IO.inspect(resp) end)
```

Bidi streaming（MITM 拦截）：

```elixir
stream = ExYak.Intercept.start(channel)
GRPC.Stub.send_request(stream, %ExYak.Generated.Ypb.MITMV2Request{...}, end_stream: false)
{:ok, responses} = GRPC.Stub.recv(stream)
```

## 测试

集成测试需要运行中的 Yaklang 引擎：

```bash
YAK_HOST=127.0.0.1 YAK_PORT=9011 YAK_TOKEN=your-token mix test --include integration
```

或在 `config/test.exs` 中配置：

```elixir
config :ex_yak, :integration,
  host: "127.0.0.1",
  port: 9011,
  token: "your-token"
```

## 重新生成 Protobuf 代码

当 Yaklang proto 文件更新时：

```bash
protoc -I yaklang/common/yakgrpc/ \
  --elixir_out=plugins=grpc,package_prefix=ExYak.Generated:lib/ex_yak/generated/ \
  yaklang/common/yakgrpc/yakgrpc.proto
```

需要先安装 `protoc-gen-elixir`：

```bash
mix escript.install hex protobuf
```
