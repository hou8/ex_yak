defmodule ExYak.Generated.Ypb.ShellType do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "ypb.ShellType",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Behinder, 0)
  field(:Godzilla, 1)
  field(:YakShell, 2)
end

defmodule ExYak.Generated.Ypb.ShellScript do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "ypb.ShellScript",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:JSP, 0)
  field(:JSPX, 1)
  field(:ASP, 2)
  field(:ASPX, 3)
  field(:PHP, 4)
end

defmodule ExYak.Generated.Ypb.EncMode do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "ypb.EncMode",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Raw, 0)
  field(:Base64, 1)
  field(:AesRaw, 2)
  field(:AesBase64, 3)
  field(:XorRaw, 4)
  field(:XorBase64, 5)
end

defmodule ExYak.Generated.Ypb.GenerateYakCodeByPacketRequest.Template do
  @moduledoc false

  use Protobuf,
    enum: true,
    full_name: "ypb.GenerateYakCodeByPacketRequest.Template",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ordinary, 0)
  field(:Batch, 1)
end

defmodule ExYak.Generated.Ypb.Empty do
  @moduledoc false

  use Protobuf, full_name: "ypb.Empty", protoc_gen_elixir_version: "0.16.0", syntax: :proto3
end

defmodule ExYak.Generated.Ypb.VersionResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.VersionResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Version, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GeneralResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GeneralResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ok, 1, type: :bool)
  field(:Reason, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteYakScriptRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteYakScriptRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 3, type: :int64)
  field(:Ids, 4, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.ExecBatchYakScriptRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecBatchYakScriptRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Target, 1, type: :string)
  field(:TargetFile, 11, type: :string)
  field(:ExtraParams, 7, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
  field(:Keyword, 2, type: :string)
  field(:ExcludedYakScript, 22, repeated: true, type: :string)
  field(:DisableNucleiWorkflow, 23, type: :bool)
  field(:Limit, 3, type: :int64)
  field(:TotalTimeoutSeconds, 4, type: :int64)
  field(:Type, 5, type: :string)
  field(:Concurrent, 6, type: :int64)
  field(:ScriptNames, 8, repeated: true, type: :string)
  field(:PluginFilter, 12, type: ExYak.Generated.Ypb.QueryYakScriptRequest)
  field(:EnablePluginFilter, 13, type: :bool)
  field(:Proxy, 14, type: :string)
  field(:ProgressTaskCount, 15, type: :int64)
  field(:BaseProgress, 16, type: :double)
  field(:FromRecover, 17, type: :bool)
  field(:YakScriptOnlineGroup, 18, type: :string)
  field(:TaskName, 19, type: :string)
end

defmodule ExYak.Generated.Ypb.ExecBatchYakScriptResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecBatchYakScriptResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :string)
  field(:Status, 2, type: :string)
  field(:Ok, 4, type: :bool)
  field(:Reason, 5, type: :string)
  field(:Exploitable, 6, type: :bool)
  field(:PoC, 7, type: ExYak.Generated.Ypb.YakScript)
  field(:Result, 8, type: ExYak.Generated.Ypb.ExecResult)
  field(:ProgressMessage, 9, type: :bool)
  field(:ProgressPercent, 10, type: :double)
  field(:ProgressTotal, 11, type: :int64)
  field(:ProgressCount, 12, type: :int64)
  field(:ProgressRunning, 17, type: :int64)
  field(:ScanTaskExecutingCount, 18, type: :int64)
  field(:Target, 13, type: :string)
  field(:ExtraParam, 14, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
  field(:TaskId, 15, type: :string)
  field(:Timestamp, 16, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetYakScriptByIdRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetYakScriptByIdRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetYakScriptByNameRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetYakScriptByNameRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:UUID, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetYakScriptByOnlineIDRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetYakScriptByOnlineIDRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:UUID, 1, type: :string)
  field(:OnlineID, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.VerifySystemCertificateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.VerifySystemCertificateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:valid, 1, type: :bool)
  field(:Reason, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadRAGsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadRAGsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RagName, 1, type: :string)
  field(:All, 2, type: :bool)
  field(:Force, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.CreateKnowledgeBaseV2Request do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateKnowledgeBaseV2Request",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Type, 3, type: :string)
  field(:Tags, 4, repeated: true, type: :string)
  field(:CreatedFromUI, 5, type: :bool)
  field(:IsDefault, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.CreateKnowledgeBaseV2Response do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateKnowledgeBaseV2Response",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBase, 1, type: ExYak.Generated.Ypb.KnowledgeBaseInfo)
  field(:IsSuccess, 2, type: :bool)
  field(:Message, 3, type: :string)
  field(:MessageType, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportKnowledgeBaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportKnowledgeBaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseId, 1, type: :int64)
  field(:Name, 3, type: :string)
  field(:TargetPath, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportKnowledgeBaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportKnowledgeBaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:NewKnowledgeBaseName, 1, type: :string)
  field(:InputPath, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GeneralProgress do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GeneralProgress",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:Message, 2, type: :string)
  field(:MessageType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.RAGCollectionSearchRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RAGCollectionSearchRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CollectionName, 1, type: :string)
  field(:Query, 2, type: :string)
  field(:Limit, 3, type: :uint64)
  field(:EnhancePlan, 4, repeated: true, type: :string)
  field(:DocumentType, 5, repeated: true, type: :string)
  field(:SimilarityThreshold, 6, type: :float)
  field(:Concurrency, 7, type: :int64)
end

defmodule ExYak.Generated.Ypb.RAGCollectionSearchResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RAGCollectionSearchResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Knowledge, 2, type: ExYak.Generated.Ypb.KnowledgeBaseEntry)
  field(:Entity, 3, type: ExYak.Generated.Ypb.Entity)
  field(:Relationship, 4, type: ExYak.Generated.Ypb.Relationship)
  field(:KhopPath, 5, type: :string)
  field(:Similarity, 6, type: :float)
  field(:EnhancePlan, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.AddMCPServerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AddMCPServerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:URL, 3, type: :string)
  field(:Command, 4, type: :string)
  field(:Enable, 5, type: :bool)
  field(:Envs, 6, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Headers, 7, repeated: true, type: ExYak.Generated.Ypb.KVPair)
end

defmodule ExYak.Generated.Ypb.DeleteMCPServerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteMCPServerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.UpdateMCPServerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateMCPServerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:Name, 2, type: :string)
  field(:Type, 3, type: :string)
  field(:URL, 4, type: :string)
  field(:Command, 5, type: :string)
  field(:Enable, 6, type: :bool)
  field(:Envs, 7, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Headers, 8, repeated: true, type: ExYak.Generated.Ypb.KVPair)
end

defmodule ExYak.Generated.Ypb.UpdateMCPServerToolConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateMCPServerToolConfigRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ServerName, 1, type: :string)
  field(:ToolName, 2, type: :string)
  field(:Enable, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.GetAllMCPServersRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllMCPServersRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Keyword, 1, type: :string)
  field(:ID, 2, type: :int64)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
  field(:IsEnable, 5, type: :bool)
  field(:IsShowToolList, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.MCPServerToolParamInfo do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MCPServerToolParamInfo",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Default, 3, type: :string)
  field(:Required, 4, type: :bool)
  field(:Name, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.MCPServerTool do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MCPServerTool",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Params, 3, repeated: true, type: ExYak.Generated.Ypb.MCPServerToolParamInfo)
  field(:Enable, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.MCPServer do
  @moduledoc false

  use Protobuf, full_name: "ypb.MCPServer", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:Name, 2, type: :string)
  field(:Type, 3, type: :string)
  field(:URL, 4, type: :string)
  field(:Command, 5, type: :string)
  field(:Enable, 7, type: :bool)
  field(:Tools, 6, repeated: true, type: ExYak.Generated.Ypb.MCPServerTool)
  field(:ErrorMsg, 8, type: :string)
  field(:Envs, 9, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Headers, 10, repeated: true, type: ExYak.Generated.Ypb.KVPair)
end

defmodule ExYak.Generated.Ypb.GetAllMCPServersResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllMCPServersResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:MCPServers, 1, repeated: true, type: ExYak.Generated.Ypb.MCPServer)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.EntityRepository do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.EntityRepository",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:Name, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:HiddenIndex, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.ListEntityRepositoryResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ListEntityRepositoryResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:EntityRepositories, 1, repeated: true, type: ExYak.Generated.Ypb.EntityRepository)
end

defmodule ExYak.Generated.Ypb.Entity do
  @moduledoc false

  use Protobuf, full_name: "ypb.Entity", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:ID, 1, type: :uint64)
  field(:Type, 2, type: :string)
  field(:Name, 3, type: :string)
  field(:Description, 4, type: :string)
  field(:BaseID, 5, type: :uint64)
  field(:BaseIndex, 9, type: :string)
  field(:Attributes, 6, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Rationale, 7, type: :string)
  field(:HiddenIndex, 8, type: :string)
end

defmodule ExYak.Generated.Ypb.EntityFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.EntityFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:BaseID, 1, type: :uint64)
  field(:BaseIndex, 6, type: :string)
  field(:ReposName, 8, type: :string)
  field(:IDs, 2, repeated: true, type: :uint64)
  field(:Types, 3, repeated: true, type: :string)
  field(:Names, 4, repeated: true, type: :string)
  field(:HiddenIndex, 5, repeated: true, type: :string)
  field(:RuntimeID, 7, repeated: true, type: :string)
  field(:Keywords, 9, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryEntityRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryEntityRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.EntityFilter)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryEntityResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryEntityResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Entities, 1, repeated: true, type: ExYak.Generated.Ypb.Entity)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :uint64)
end

defmodule ExYak.Generated.Ypb.DeleteEntityRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteEntityRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.EntityFilter)
end

defmodule ExYak.Generated.Ypb.Relationship do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.Relationship",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :uint64)
  field(:Type, 2, type: :string)
  field(:SourceEntityID, 3, type: :uint64)
  field(:TargetEntityID, 4, type: :uint64)
  field(:Attributes, 5, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Rationale, 6, type: :string)
  field(:SourceEntityIndex, 7, type: :string)
  field(:TargetEntityIndex, 8, type: :string)
  field(:UUID, 9, type: :string)
  field(:RepositoryUUID, 10, type: :string)
end

defmodule ExYak.Generated.Ypb.RelationshipFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RelationshipFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:BaseID, 1, type: :uint64)
  field(:BaseIndex, 10, type: :string)
  field(:IDs, 2, repeated: true, type: :uint64)
  field(:Types, 3, repeated: true, type: :string)
  field(:SourceEntityIDs, 4, repeated: true, type: :uint64)
  field(:TargetEntityIDs, 5, repeated: true, type: :uint64)
  field(:AboutEntityIDs, 6, repeated: true, type: :uint64)
  field(:SourceEntityIndex, 7, repeated: true, type: :string)
  field(:TargetEntityIndex, 8, repeated: true, type: :string)
  field(:AboutEntityIndex, 9, repeated: true, type: :string)
  field(:UUIDS, 11, repeated: true, type: :string)
  field(:RuntimeID, 12, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryRelationshipRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryRelationshipRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.RelationshipFilter)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryRelationshipResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryRelationshipResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Relationships, 1, repeated: true, type: ExYak.Generated.Ypb.Relationship)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :uint64)
end

defmodule ExYak.Generated.Ypb.DeleteRelationshipRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteRelationshipRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.RelationshipFilter)
end

defmodule ExYak.Generated.Ypb.QuerySubERMRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySubERMRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.EntityFilter)
  field(:Depth, 2, type: :uint64)
end

defmodule ExYak.Generated.Ypb.QuerySubERMResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySubERMResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Entities, 1, repeated: true, type: ExYak.Generated.Ypb.Entity)
  field(:Relationships, 2, repeated: true, type: ExYak.Generated.Ypb.Relationship)
end

defmodule ExYak.Generated.Ypb.GenerateERMDotRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateERMDotRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.EntityFilter)
  field(:Depth, 2, type: :uint64)
end

defmodule ExYak.Generated.Ypb.GenerateERMDotResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateERMDotResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Dot, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.StartedLocalModelInfo do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartedLocalModelInfo",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:ModelType, 2, type: :string)
  field(:Host, 3, type: :string)
  field(:Port, 4, type: :int32)
end

defmodule ExYak.Generated.Ypb.GetAllStartedLocalModelsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllStartedLocalModelsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Models, 1, repeated: true, type: ExYak.Generated.Ypb.StartedLocalModelInfo)
end

defmodule ExYak.Generated.Ypb.ClearAllModelsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ClearAllModelsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeleteSourceFile, 1, type: :bool)
end

defmodule ExYak.Generated.Ypb.UpdateLocalModelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateLocalModelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:ModelType, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:Path, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.AddLocalModelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AddLocalModelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:ModelType, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:Path, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteLocalModelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteLocalModelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:DeleteSourceFile, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.StopLocalModelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StopLocalModelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ModelName, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.LocalModelStatus do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.LocalModelStatus",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Status, 2, type: :string)
  field(:Host, 3, type: :string)
  field(:Port, 4, type: :int32)
  field(:Model, 5, type: :string)
  field(:ModelPath, 6, type: :string)
  field(:LlamaServerPath, 7, type: :string)
  field(:ContextSize, 8, type: :int32)
  field(:ContBatching, 9, type: :bool)
  field(:BatchSize, 10, type: :int32)
  field(:Threads, 11, type: :int32)
  field(:Detached, 12, type: :bool)
  field(:Debug, 13, type: :bool)
  field(:Pooling, 14, type: :string)
  field(:StartupTimeout, 15, type: :int32)
  field(:Args, 16, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.ThirdPartyBinary do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ThirdPartyBinary",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:SupportCurrentPlatform, 2, type: :bool)
  field(:Description, 3, type: :string)
  field(:InstallPath, 4, type: :string)
  field(:DownloadURL, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.ListThirdPartyBinaryResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ListThirdPartyBinaryResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Binaries, 1, repeated: true, type: ExYak.Generated.Ypb.ThirdPartyBinary)
end

defmodule ExYak.Generated.Ypb.InstallThirdPartyBinaryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.InstallThirdPartyBinaryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Proxy, 2, type: :string)
  field(:Force, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.UninstallThirdPartyBinaryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UninstallThirdPartyBinaryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.IsThirdPartyBinaryReadyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsThirdPartyBinaryReadyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.IsThirdPartyBinaryReadyResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsThirdPartyBinaryReadyResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsReady, 1, type: :bool)
  field(:Error, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.StartThirdPartyBinaryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartThirdPartyBinaryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Args, 2, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.GenerateQuestionIndexForKnowledgeBaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateQuestionIndexForKnowledgeBaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseId, 1, type: :int64)
  field(:KnowledgeBaseName, 2, type: :string)
  field(:Force, 3, type: :bool)
  field(:HiddenIndex, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.GenerateQuestionIndexForKnowledgeBaseResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateQuestionIndexForKnowledgeBaseResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:Message, 2, type: :string)
  field(:MessageType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.BuildVectorIndexForKnowledgeBaseEntryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.BuildVectorIndexForKnowledgeBaseEntryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseEntryId, 1, type: :int64)
  field(:KnowledgeBaseEntryHiddenIndex, 13, type: :string)
  field(:KnowledgeBaseId, 12, type: :int64)
  field(:BaseUrl, 2, type: :string)
  field(:ApiKey, 3, type: :string)
  field(:Proxy, 4, type: :string)
  field(:ModelName, 5, type: :string)
  field(:Dimension, 6, type: :int32)
  field(:M, 7, type: :int32)
  field(:Ml, 8, type: :float)
  field(:EfSearch, 9, type: :int32)
  field(:EfConstruct, 10, type: :int32)
  field(:DistanceFuncType, 11, type: :string)
  field(:RelatedEntityUUIDS, 14, type: :string)
end

defmodule ExYak.Generated.Ypb.BuildVectorIndexForKnowledgeBaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.BuildVectorIndexForKnowledgeBaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseId, 1, type: :int64)
  field(:BaseUrl, 2, type: :string)
  field(:ApiKey, 3, type: :string)
  field(:Proxy, 4, type: :string)
  field(:ModelName, 5, type: :string)
  field(:Dimension, 6, type: :int32)
  field(:M, 7, type: :int32)
  field(:Ml, 8, type: :float)
  field(:EfSearch, 9, type: :int32)
  field(:EfConstruct, 10, type: :int32)
  field(:DistanceFuncType, 11, type: :string)
end

defmodule ExYak.Generated.Ypb.GetKnowledgeBaseNameListResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetKnowledgeBaseNameListResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseNames, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.KnowledgeBaseType do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.KnowledgeBaseType",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Value, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GetKnowledgeBaseTypeListResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetKnowledgeBaseTypeListResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseTypes, 1, repeated: true, type: ExYak.Generated.Ypb.KnowledgeBaseType)
end

defmodule ExYak.Generated.Ypb.GetKnowledgeBaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetKnowledgeBaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseId, 1, type: :int64)
  field(:Keyword, 2, type: :string)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
  field(:OnlyCreatedFromUI, 4, type: :bool)
  field(:OnlyIsDefault, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.KnowledgeBaseInfo do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.KnowledgeBaseInfo",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:KnowledgeBaseName, 2, type: :string)
  field(:KnowledgeBaseDescription, 3, type: :string)
  field(:KnowledgeBaseType, 4, type: :string)
  field(:Tags, 5, repeated: true, type: :string)
  field(:IsImported, 6, type: :bool)
  field(:CreatedFromUI, 7, type: :bool)
  field(:IsDefault, 8, type: :bool)
  field(:SerialVersionID, 9, type: :string)
end

defmodule ExYak.Generated.Ypb.GetKnowledgeBaseResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetKnowledgeBaseResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBases, 1, repeated: true, type: ExYak.Generated.Ypb.KnowledgeBaseInfo)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.CreateKnowledgeBaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateKnowledgeBaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseName, 1, type: :string)
  field(:KnowledgeBaseDescription, 2, type: :string)
  field(:KnowledgeBaseType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateKnowledgeBaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateKnowledgeBaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseId, 1, type: :int64)
  field(:KnowledgeBaseName, 2, type: :string)
  field(:KnowledgeBaseDescription, 3, type: :string)
  field(:KnowledgeBaseType, 4, type: :string)
  field(:Tags, 5, repeated: true, type: :string)
  field(:IsDefault, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.DeleteKnowledgeBaseEntryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteKnowledgeBaseEntryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseEntryId, 1, type: :int64)
  field(:KnowledgeBaseEntryHiddenIndex, 3, type: :string)
  field(:KnowledgeBaseId, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.SearchKnowledgeBaseEntryFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SearchKnowledgeBaseEntryFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseId, 1, type: :int64)
  field(:Keyword, 2, type: :string)
  field(:HiddenIndex, 4, repeated: true, type: :string)
  field(:RelatedEntityUUIDS, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.SearchKnowledgeBaseEntryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SearchKnowledgeBaseEntryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseId, 1, type: :int64)
  field(:Keyword, 2, type: :string)
  field(:Filter, 4, type: ExYak.Generated.Ypb.SearchKnowledgeBaseEntryFilter)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryKnowledgeBaseByAIRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryKnowledgeBaseByAIRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Query, 1, type: :string)
  field(:EnhancePlan, 2, type: :string)
  field(:KnowledgeBaseID, 3, type: :int64)
  field(:QueryAllCollections, 4, type: :bool)
  field(:AIService, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryKnowledgeBaseByAIResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryKnowledgeBaseByAIResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: :string)
  field(:MessageType, 2, type: :string)
  field(:Data, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.SearchKnowledgeBaseEntryResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SearchKnowledgeBaseEntryResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseEntries, 1, repeated: true, type: ExYak.Generated.Ypb.KnowledgeBaseEntry)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.CreateKnowledgeBaseEntryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateKnowledgeBaseEntryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseID, 1, type: :int64)
  field(:KnowledgeTitle, 2, type: :string)
  field(:KnowledgeType, 3, type: :string)
  field(:ImportanceScore, 4, type: :int32)
  field(:Keywords, 5, repeated: true, type: :string)
  field(:KnowledgeDetails, 6, type: :string)
  field(:Summary, 7, type: :string)
  field(:SourcePage, 8, type: :int32)
  field(:PotentialQuestions, 9, repeated: true, type: :string)
  field(:PotentialQuestionsVector, 10, repeated: true, type: :float)
end

defmodule ExYak.Generated.Ypb.UpdateKnowledgeBaseEntryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateKnowledgeBaseEntryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseID, 1, type: :int64)
  field(:KnowledgeBaseEntryID, 2, type: :int64)
  field(:KnowledgeBaseEntryHiddenIndex, 11, type: :string)
  field(:KnowledgeTitle, 3, type: :string)
  field(:KnowledgeType, 4, type: :string)
  field(:ImportanceScore, 5, type: :int32)
  field(:Keywords, 6, repeated: true, type: :string)
  field(:KnowledgeDetails, 7, type: :string)
  field(:Summary, 8, type: :string)
  field(:SourcePage, 9, type: :int32)
  field(:PotentialQuestions, 10, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.KnowledgeBaseEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.KnowledgeBaseEntry",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:KnowledgeBaseId, 2, type: :int64)
  field(:KnowledgeTitle, 3, type: :string)
  field(:KnowledgeType, 4, type: :string)
  field(:ImportanceScore, 5, type: :int32)
  field(:Keywords, 6, repeated: true, type: :string)
  field(:KnowledgeDetails, 7, type: :string)
  field(:Summary, 8, type: :string)
  field(:SourcePage, 9, type: :int32)
  field(:PotentialQuestions, 10, repeated: true, type: :string)
  field(:PotentialQuestionsVector, 11, repeated: true, type: :float)
  field(:HiddenIndex, 12, type: :string)
  field(:RelatedEntityUUIDS, 13, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteKnowledgeBaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteKnowledgeBaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseId, 1, type: :int64)
  field(:Name, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteSearchVectorDatabaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSearchVectorDatabaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CollectionNames, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.VectorStoreCollection do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.VectorStoreCollection",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:ID, 3, type: :int64)
  field(:ModelName, 4, type: :string)
  field(:Dimension, 5, type: :int32)
  field(:M, 6, type: :int32)
  field(:Ml, 7, type: :float)
  field(:EfSearch, 8, type: :int32)
  field(:EfConstruct, 9, type: :int32)
  field(:DistanceFuncType, 10, type: :string)
end

defmodule ExYak.Generated.Ypb.ListVectorStoreEntriesFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ListVectorStoreEntriesFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CollectionID, 1, type: :int64)
  field(:Keyword, 2, type: :string)
  field(:CollectionName, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ListVectorStoreEntriesRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ListVectorStoreEntriesRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CollectionID, 1, type: :int64)
  field(:Keyword, 2, type: :string)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
  field(:CollectionName, 4, type: :string)
  field(:Filter, 5, type: ExYak.Generated.Ypb.ListVectorStoreEntriesFilter)
end

defmodule ExYak.Generated.Ypb.CreateVectorStoreEntryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateVectorStoreEntryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:UID, 1, type: :string)
  field(:Content, 2, type: :string)
  field(:Metadata, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.VectorStoreEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.VectorStoreEntry",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:UID, 2, type: :string)
  field(:Content, 3, type: :string)
  field(:Metadata, 4, type: :string)
  field(:Embedding, 5, repeated: true, type: :float)
  field(:DocumentType, 6, type: :string)
  field(:RelatedEntities, 7, repeated: true, type: :string)
  field(:EntityID, 8, type: :string)
end

defmodule ExYak.Generated.Ypb.ListVectorStoreEntriesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ListVectorStoreEntriesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Entries, 1, repeated: true, type: ExYak.Generated.Ypb.VectorStoreEntry)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetDocumentByVectorStoreEntryIDRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetDocumentByVectorStoreEntryIDRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetDocumentByVectorStoreEntryIDResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetDocumentByVectorStoreEntryIDResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Document, 1, type: ExYak.Generated.Ypb.KnowledgeBaseEntry)
end

defmodule ExYak.Generated.Ypb.UpdateVectorStoreCollectionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateVectorStoreCollectionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:ID, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetAllVectorStoreCollectionsWithFilterRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllVectorStoreCollectionsWithFilterRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Keyword, 1, type: :string)
  field(:ID, 2, type: :int64)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.GetAllVectorStoreCollectionsWithFilterResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllVectorStoreCollectionsWithFilterResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Collections, 1, repeated: true, type: ExYak.Generated.Ypb.VectorStoreCollection)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetAllVectorStoreCollectionsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllVectorStoreCollectionsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Collections, 1, repeated: true, type: ExYak.Generated.Ypb.VectorStoreCollection)
end

defmodule ExYak.Generated.Ypb.IsSearchVectorDatabaseReadyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsSearchVectorDatabaseReadyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CollectionNames, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.IsSearchVectorDatabaseReadyResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsSearchVectorDatabaseReadyResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsReady, 1, type: :bool)
  field(:NotReadyCollectionNames, 2, repeated: true, type: :string)
  field(:Message, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.InitSearchVectorDatabaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.InitSearchVectorDatabaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Proxy, 1, type: :string)
  field(:CollectionNames, 2, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.GetToolSetListResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetToolSetListResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ToolSetList, 1, repeated: true, type: ExYak.Generated.Ypb.ToolSetInfo)
  field(:ResourceSetList, 2, repeated: true, type: ExYak.Generated.Ypb.ResourceSetInfo)
end

defmodule ExYak.Generated.Ypb.ToolSetInfo do
  @moduledoc false

  use Protobuf, full_name: "ypb.ToolSetInfo", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ResourceSetInfo do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ResourceSetInfo",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.AIToolGenerateMetadataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIToolGenerateMetadataRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ToolName, 1, type: :string)
  field(:Content, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.AIToolGenerateMetadataResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIToolGenerateMetadataResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Keywords, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.SaveAIToolRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveAIToolRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Content, 3, type: :string)
  field(:ToolPath, 4, type: :string)
  field(:Keywords, 5, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.SaveAIToolV2Response do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveAIToolV2Response",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsSuccess, 1, type: :bool)
  field(:Message, 2, type: :string)
  field(:AITool, 3, type: ExYak.Generated.Ypb.AITool)
end

defmodule ExYak.Generated.Ypb.UpdateAIToolRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateAIToolRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:Name, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:Content, 4, type: :string)
  field(:ToolPath, 5, type: :string)
  field(:Keywords, 6, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteAIToolRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteAIToolRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ToolNames, 1, repeated: true, type: :string)
  field(:IDs, 2, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.ToggleAIToolFavoriteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ToggleAIToolFavoriteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ToolName, 1, type: :string)
  field(:ID, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.ToggleAIToolFavoriteResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ToggleAIToolFavoriteResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsFavorite, 1, type: :bool)
  field(:Message, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.AIToolFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIToolFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ToolName, 1, type: :string)
  field(:ToolNames, 2, repeated: true, type: :string)
  field(:Keyword, 3, type: :string)
  field(:OnlyFavorites, 4, type: :bool)
  field(:ID, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.AITool do
  @moduledoc false

  use Protobuf, full_name: "ypb.AITool", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Content, 3, type: :string)
  field(:ToolPath, 4, type: :string)
  field(:Keywords, 5, repeated: true, type: :string)
  field(:IsFavorite, 6, type: :bool)
  field(:ID, 7, type: :int64)
  field(:VerboseName, 8, type: :string)
  field(:Author, 9, type: :string)
  field(:CreatedAt, 10, type: :int64)
  field(:UpdatedAt, 11, type: :int64)
  field(:IsBuiltin, 12, type: :bool)
end

defmodule ExYak.Generated.Ypb.GetAIToolListResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAIToolListResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Tools, 1, repeated: true, type: ExYak.Generated.Ypb.AITool)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetAIToolListRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAIToolListRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Query, 1, type: :string)
  field(:ToolName, 2, type: :string)
  field(:ToolID, 5, type: :int64)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
  field(:OnlyFavorites, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExportAIToolRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportAIToolRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ToolNames, 1, repeated: true, type: :string)
  field(:TargetPath, 2, type: :string)
  field(:Password, 3, type: :string)
  field(:OutputName, 4, type: :string)
  field(:Filter, 5, type: ExYak.Generated.Ypb.AIToolFilter)
end

defmodule ExYak.Generated.Ypb.ImportAIToolRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportAIToolRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:InputPath, 1, type: :string)
  field(:Overwrite, 2, type: :bool)
  field(:NewToolName, 3, type: :string)
  field(:Password, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.AIOutputEvent do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIOutputEvent",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 24, type: :int64)
  field(:CoordinatorId, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:NodeId, 3, type: :string)
  field(:IsSystem, 4, type: :bool)
  field(:IsStream, 5, type: :bool)
  field(:IsReason, 6, type: :bool)
  field(:StreamDelta, 7, type: :bytes)
  field(:IsJson, 8, type: :bool)
  field(:IsResult, 15, type: :bool)
  field(:Content, 9, type: :bytes)
  field(:Timestamp, 10, type: :int64)
  field(:TaskIndex, 11, type: :string)
  field(:DisableMarkdown, 13, type: :bool)
  field(:IsSync, 12, type: :bool)
  field(:SyncID, 14, type: :string)
  field(:EventUUID, 16, type: :string)
  field(:NodeIdVerbose, 17, type: ExYak.Generated.Ypb.I18n)
  field(:ContentType, 18, type: :string)
  field(:CallToolID, 19, type: :string)
  field(:AIService, 20, type: :string)
  field(:AIModelName, 22, type: :string)
  field(:AIModelVerboseName, 23, type: :string)
  field(:TaskUUID, 21, type: :string)
end

defmodule ExYak.Generated.Ypb.I18n do
  @moduledoc false

  use Protobuf, full_name: "ypb.I18n", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Zh, 1, type: :string)
  field(:En, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.AIInputEvent do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIInputEvent",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsStart, 1, type: :bool)
  field(:IsConfigHotpatch, 8, type: :bool)
  field(:HotpatchType, 9, type: :string)
  field(:Params, 2, type: ExYak.Generated.Ypb.AIStartParams)
  field(:IsInteractiveMessage, 3, type: :bool)
  field(:InteractiveId, 4, type: :string)
  field(:InteractiveJSONInput, 5, type: :string)
  field(:IsSyncMessage, 6, type: :bool)
  field(:SyncType, 7, type: :string)
  field(:SyncJsonInput, 10, type: :string)
  field(:SyncID, 13, type: :string)
  field(:IsFreeInput, 11, type: :bool)
  field(:FreeInput, 12, type: :string)
  field(:AttachedFilePath, 14, repeated: true, type: :string)
  field(:AttachedResourceInfo, 15, repeated: true, type: ExYak.Generated.Ypb.AttachedResourceInfo)
  field(:FocusModeLoop, 16, type: :string)
end

defmodule ExYak.Generated.Ypb.AttachedResourceInfo do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AttachedResourceInfo",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Value, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.AITriageInputEvent do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AITriageInputEvent",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsStart, 1, type: :bool)
  field(:Params, 2, type: ExYak.Generated.Ypb.AIStartParams)
  field(:IsInteractiveMessage, 3, type: :bool)
  field(:InteractiveId, 4, type: :string)
  field(:InteractiveJSONInput, 5, type: :string)
  field(:IsFreeInput, 6, type: :bool)
  field(:FreeInput, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.McpConfig do
  @moduledoc false

  use Protobuf, full_name: "ypb.McpConfig", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Key, 2, type: :string)
  field(:Url, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.AIEnabledCapability do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIEnabledCapability",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Type, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.AIStartParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIStartParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CoordinatorId, 17, type: :string)
  field(:Sequence, 18, type: :int64)
  field(:McpServers, 1, repeated: true, type: ExYak.Generated.Ypb.McpConfig)
  field(:UserQuery, 2, type: :string)
  field(:EnableSystemFileSystemOperator, 3, type: :bool)
  field(:UseDefaultAIConfig, 4, type: :bool)
  field(:ForgeName, 5, type: :string)
  field(:ForgeParams, 6, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
  field(:DisallowRequireForUserPrompt, 7, type: :bool)
  field(:ReviewPolicy, 8, type: :string)
  field(:AIReviewRiskControlScore, 81, type: :double)
  field(:DisableToolUse, 9, type: :bool)
  field(:AICallAutoRetry, 10, type: :int64)
  field(:AITransactionRetry, 11, type: :int64)
  field(:EnableAISearchTool, 12, type: :bool)
  field(:DisableAISearchForge, 32, type: :bool)
  field(:EnableAISearchInternet, 13, type: :bool)
  field(:IncludeSuggestedToolNames, 14, repeated: true, type: :string)
  field(:IncludeSuggestedToolKeywords, 16, repeated: true, type: :string)
  field(:ExcludeToolNames, 15, repeated: true, type: :string)
  field(:EnableQwenNoThinkMode, 19, type: :bool)
  field(:AllowPlanUserInteract, 20, type: :bool)
  field(:PlanUserInteractMaxCount, 23, type: :int64)
  field(:AllowGenerateReport, 24, type: :bool)
  field(:TaskMaxContinueCount, 25, type: :int64)
  field(:AIService, 26, type: :string)
  field(:AIModelName, 33, type: :string)
  field(:ReActMaxIteration, 27, type: :int64)
  field(:TimelineItemLimit, 28, type: :int64)
  field(:TimelineContentSizeLimit, 29, type: :int64)
  field(:UserInteractLimit, 30, type: :int64)
  field(:TimelineSessionID, 31, type: :string)
  field(:AICallTokenLimit, 34, type: :int64)
  field(:UserPresetPrompt, 35, type: :string)
  field(:DisableToolIntervalReview, 36, type: :bool)
  field(:SyncPerceptionTrigger, 37, type: :bool)
  field(:EnablePlan, 38, type: :bool)
  field(:PreferSessionCachedConfig, 39, type: :bool)
  field(:UserPlanPrompt, 40, type: :string)
  field(:Source, 41, type: :string)
  field(:EnabledCapabilities, 42, repeated: true, type: ExYak.Generated.Ypb.AIEnabledCapability)
end

defmodule ExYak.Generated.Ypb.AITaskFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AITaskFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, repeated: true, type: :string)
  field(:Keyword, 2, repeated: true, type: :string)
  field(:ForgeName, 3, repeated: true, type: :string)
  field(:SessionID, 4, repeated: true, type: :string)
  field(:CoordinatorId, 5, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.AIEventFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIEventFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:EventUUIDS, 1, repeated: true, type: :string)
  field(:EventType, 2, repeated: true, type: :string)
  field(:CoordinatorId, 3, repeated: true, type: :string)
  field(:TaskIndex, 4, repeated: true, type: :string)
  field(:TaskUUID, 5, repeated: true, type: :string)
  field(:SessionID, 6, type: :string)
  field(:ProcessID, 7, type: :string)
  field(:NodeId, 8, repeated: true, type: :string)
  field(:UseOR, 9, type: :bool)
end

defmodule ExYak.Generated.Ypb.AIEventQueryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIEventQueryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.AIEventFilter)
  field(:ProcessID, 2, type: :string)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.AIEventQueryResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIEventQueryResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Events, 1, repeated: true, type: ExYak.Generated.Ypb.AIOutputEvent)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.AIEventDeleteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIEventDeleteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.AIEventFilter)
  field(:ClearAll, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.AITaskQueryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AITaskQueryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.AITaskFilter)
end

defmodule ExYak.Generated.Ypb.AITaskQueryResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AITaskQueryResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.AITask)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.AITaskDeleteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AITaskDeleteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.AITaskFilter)
end

defmodule ExYak.Generated.Ypb.GetRandomAIMaterialsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetRandomAIMaterialsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Limit, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetRandomAIMaterialsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetRandomAIMaterialsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KnowledgeBaseEntries, 1, repeated: true, type: ExYak.Generated.Ypb.KnowledgeBaseEntry)
  field(:AITools, 2, repeated: true, type: ExYak.Generated.Ypb.AITool)
  field(:AIForges, 3, repeated: true, type: ExYak.Generated.Ypb.AIForge)
end

defmodule ExYak.Generated.Ypb.AITask do
  @moduledoc false

  use Protobuf, full_name: "ypb.AITask", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:CoordinatorId, 1, type: :string)
  field(:Name, 2, type: :string)
  field(:Seq, 3, type: :int64)
  field(:UserInput, 4, type: :string)
  field(:ForgeName, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.AISessionFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AISessionFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SessionID, 1, repeated: true, type: :string)
  field(:Keyword, 2, type: :string)
  field(:Source, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.AISession do
  @moduledoc false

  use Protobuf, full_name: "ypb.AISession", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:SessionID, 2, type: :string)
  field(:Title, 3, type: :string)
  field(:TitleInitialized, 4, type: :bool)
  field(:CreatedAt, 5, type: :int64)
  field(:UpdatedAt, 6, type: :int64)
  field(:RelatedRuntimeIDs, 7, repeated: true, type: :string)
  field(:StartParams, 8, type: ExYak.Generated.Ypb.AIStartParams)
  field(:LastUsedAt, 9, type: :int64)
  field(:Source, 10, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryAISessionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAISessionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.AISessionFilter)
end

defmodule ExYak.Generated.Ypb.QueryAISessionResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAISessionResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.AISession)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.UpdateAISessionTitleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateAISessionTitleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SessionID, 1, type: :string)
  field(:Title, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteAISessionFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteAISessionFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SessionID, 1, repeated: true, type: :string)
  field(:AfterTimestamp, 2, type: :int64)
  field(:BeforeTimestamp, 3, type: :int64)
  field(:Source, 4, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteAISessionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteAISessionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.DeleteAISessionFilter)
  field(:DeleteAll, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.AIForgeFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIForgeFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ForgeName, 1, type: :string)
  field(:ForgeNames, 11, repeated: true, type: :string)
  field(:ForgeType, 2, type: :string)
  field(:Keyword, 3, type: :string)
  field(:Tag, 4, repeated: true, type: :string)
  field(:Id, 5, type: :int64)
  field(:ShowTemporary, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.AIForge do
  @moduledoc false

  use Protobuf, full_name: "ypb.AIForge", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:ForgeName, 2, type: :string)
  field(:ForgeContent, 3, type: :string)
  field(:ForgeType, 4, type: :string)
  field(:Description, 5, type: :string)
  field(:ParamsUIConfig, 6, type: :string)
  field(:Params, 7, type: :string)
  field(:UserPersistentData, 8, type: :string)
  field(:ToolNames, 9, repeated: true, type: :string)
  field(:ToolKeywords, 10, repeated: true, type: :string)
  field(:Action, 11, type: :string)
  field(:Tag, 12, repeated: true, type: :string)
  field(:InitPrompt, 13, type: :string)
  field(:PersistentPrompt, 14, type: :string)
  field(:PlanPrompt, 15, type: :string)
  field(:ResultPrompt, 16, type: :string)
  field(:ForgeVerboseName, 17, type: :string)
  field(:Author, 18, type: :string)
  field(:SkillPath, 19, type: :string)
  field(:CreatedAt, 20, type: :int64)
  field(:UpdatedAt, 21, type: :int64)
  field(:IsBuiltin, 22, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryAIForgeRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAIForgeRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.AIForgeFilter)
end

defmodule ExYak.Generated.Ypb.QueryAIForgeResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAIForgeResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.AIForge)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.ExportAIForgeRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportAIForgeRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ForgeNames, 1, repeated: true, type: :string)
  field(:TargetPath, 2, type: :string)
  field(:OutputName, 3, type: :string)
  field(:Password, 4, type: :string)
  field(:ToolNames, 5, repeated: true, type: :string)
  field(:Filter, 6, type: ExYak.Generated.Ypb.AIForgeFilter)
end

defmodule ExYak.Generated.Ypb.ImportAIForgeRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportAIForgeRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:InputPath, 1, type: :string)
  field(:Overwrite, 2, type: :bool)
  field(:NewForgeName, 3, type: :string)
  field(:Password, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.GetAIForgeRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAIForgeRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:ForgeName, 2, type: :string)
  field(:InflateSkillPath, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.AIFocus do
  @moduledoc false

  use Protobuf, full_name: "ypb.AIFocus", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:OutputExamplePrompt, 3, type: :string)
  field(:UsagePrompt, 4, type: :string)
  field(:VerboseName, 5, type: :string)
  field(:VerboseNameZh, 6, type: :string)
  field(:DescriptionZh, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryAIFocusRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAIFocusRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.QueryAIFocusResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAIFocusResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.AIFocus)
end

defmodule ExYak.Generated.Ypb.ExportAILogsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportAILogsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SessionID, 1, type: :string)
  field(:CoordinatorIDs, 2, repeated: true, type: :string)
  field(:ExportDataTypes, 3, repeated: true, type: :string)
  field(:OutputPath, 4, type: :string)
  field(:MemoryID, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportAILogsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportAILogsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FilePath, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.FloatRange do
  @moduledoc false

  use Protobuf, full_name: "ypb.FloatRange", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Enabled, 1, type: :bool)
  field(:Min, 2, type: :double)
  field(:Max, 3, type: :double)
end

defmodule ExYak.Generated.Ypb.Int64Range do
  @moduledoc false

  use Protobuf, full_name: "ypb.Int64Range", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Enabled, 1, type: :bool)
  field(:Min, 2, type: :int64)
  field(:Max, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.CreateAIMemoryEntityRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateAIMemoryEntityRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SessionID, 1, type: :string)
  field(:FreeInput, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.AIMemoryEntity do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIMemoryEntity",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:CreatedAt, 2, type: :int64)
  field(:UpdatedAt, 3, type: :int64)
  field(:MemoryID, 4, type: :string)
  field(:SessionID, 5, type: :string)
  field(:Content, 6, type: :string)
  field(:Tags, 7, repeated: true, type: :string)
  field(:PotentialQuestions, 8, repeated: true, type: :string)
  field(:CScore, 9, type: :double)
  field(:OScore, 10, type: :double)
  field(:RScore, 11, type: :double)
  field(:EScore, 12, type: :double)
  field(:PScore, 13, type: :double)
  field(:AScore, 14, type: :double)
  field(:TScore, 15, type: :double)
  field(:CorePactVector, 16, repeated: true, type: :float)
end

defmodule ExYak.Generated.Ypb.AIMemoryEntityFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIMemoryEntityFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SessionID, 1, type: :string)
  field(:MemoryID, 2, repeated: true, type: :string)
  field(:ContentKeyword, 3, type: :string)
  field(:Tags, 4, repeated: true, type: :string)
  field(:TagMatchAll, 5, type: :bool)
  field(:PotentialQuestionKeyword, 6, type: :string)
  field(:CScore, 7, type: ExYak.Generated.Ypb.FloatRange)
  field(:OScore, 8, type: ExYak.Generated.Ypb.FloatRange)
  field(:RScore, 9, type: ExYak.Generated.Ypb.FloatRange)
  field(:EScore, 10, type: ExYak.Generated.Ypb.FloatRange)
  field(:PScore, 11, type: ExYak.Generated.Ypb.FloatRange)
  field(:AScore, 12, type: ExYak.Generated.Ypb.FloatRange)
  field(:TScore, 13, type: ExYak.Generated.Ypb.FloatRange)
  field(:CreatedAt, 14, type: ExYak.Generated.Ypb.Int64Range)
  field(:UpdatedAt, 15, type: ExYak.Generated.Ypb.Int64Range)
  field(:SemanticQuery, 20, type: :string)
  field(:CorePactQueryVector, 21, repeated: true, type: :float)
  field(:VectorTopK, 22, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryAIMemoryEntityRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAIMemoryEntityRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.AIMemoryEntityFilter)
end

defmodule ExYak.Generated.Ypb.QueryAIMemoryEntityResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAIMemoryEntityResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.AIMemoryEntity)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetAIMemoryEntityRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAIMemoryEntityRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:MemoryID, 1, type: :string)
  field(:SessionID, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteAIMemoryEntityRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteAIMemoryEntityRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.AIMemoryEntityFilter)
end

defmodule ExYak.Generated.Ypb.CountAIMemoryEntityTagsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CountAIMemoryEntityTagsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SessionID, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.CountAIMemoryEntityTagsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CountAIMemoryEntityTagsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TagsCount, 1, repeated: true, type: ExYak.Generated.Ypb.TagsCode)
end

defmodule ExYak.Generated.Ypb.StartMcpServerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartMcpServerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Host, 1, type: :string)
  field(:Port, 2, type: :int32)
  field(:Tool, 3, repeated: true, type: :string)
  field(:DisableTool, 4, repeated: true, type: :string)
  field(:Resource, 5, repeated: true, type: :string)
  field(:DisableResource, 6, repeated: true, type: :string)
  field(:Script, 7, repeated: true, type: :string)
  field(:EnableAll, 8, type: :bool)
  field(:EnableYakAITool, 9, type: :bool)
end

defmodule ExYak.Generated.Ypb.StartMcpServerResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartMcpServerResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Status, 1, type: :string)
  field(:Message, 2, type: :string)
  field(:ServerUrl, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GetSpaceEngineAccountStatusRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetSpaceEngineAccountStatusRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Key, 2, type: :string)
  field(:Account, 3, type: :string)
  field(:Domain, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.GetSpaceEngineStatusRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetSpaceEngineStatusRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.SpaceEngineStatus do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SpaceEngineStatus",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Status, 2, type: :string)
  field(:Info, 3, type: :string)
  field(:Raw, 4, type: :bytes)
  field(:Used, 5, type: :int64)
  field(:Remain, 6, type: :int64)
end

defmodule ExYak.Generated.Ypb.FetchPortAssetFromSpaceEngineRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FetchPortAssetFromSpaceEngineRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Filter, 2, type: :string)
  field(:MaxPage, 3, type: :int64)
  field(:MaxRecord, 4, type: :int64)
  field(:PageSize, 5, type: :int64)
  field(:ScanBeforeSave, 6, type: :bool)
  field(:Proxy, 7, type: :string)
  field(:Concurrent, 8, type: :int64)
  field(:RandomDelay, 9, type: :uint32)
  field(:RetryTimes, 10, type: :uint32)
end

defmodule ExYak.Generated.Ypb.DeleteHybridScanTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteHybridScanTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TaskId, 1, type: :string)
  field(:DeleteAll, 2, type: :bool)
  field(:Filter, 3, type: ExYak.Generated.Ypb.HybridScanTaskFilter)
end

defmodule ExYak.Generated.Ypb.HybridScanTask do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HybridScanTask",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:CreatedAt, 2, type: :int64)
  field(:UpdatedAt, 3, type: :int64)
  field(:TaskId, 4, type: :string)
  field(:Status, 5, type: :string)
  field(:TotalTargets, 6, type: :int64)
  field(:TotalPlugins, 7, type: :int64)
  field(:TotalTasks, 8, type: :int64)
  field(:FinishedTasks, 9, type: :int64)
  field(:FinishedTargets, 10, type: :int64)
  field(:FirstTarget, 11, type: :string)
  field(:Reason, 12, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryHybridScanTaskResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHybridScanTaskResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.HybridScanTask)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryHybridScanTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHybridScanTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:FromId, 2, type: :int64)
  field(:UntilId, 3, type: :int64)
  field(:Status, 4, type: :string)
  field(:Filter, 5, type: ExYak.Generated.Ypb.HybridScanTaskFilter)
end

defmodule ExYak.Generated.Ypb.HybridScanTaskFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HybridScanTaskFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TaskId, 1, repeated: true, type: :string)
  field(:Status, 2, repeated: true, type: :string)
  field(:Target, 3, type: :string)
  field(:FromId, 4, type: :int64)
  field(:UntilId, 5, type: :int64)
  field(:HybridScanTaskSource, 6, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.HybridScanResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HybridScanResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TotalTargets, 1, type: :int64)
  field(:TotalPlugins, 2, type: :int64)
  field(:TotalTasks, 3, type: :int64)
  field(:FinishedTasks, 4, type: :int64)
  field(:FinishedTargets, 5, type: :int64)
  field(:ActiveTasks, 6, type: :int64)
  field(:ActiveTargets, 7, type: :int64)
  field(:HybridScanTaskId, 8, type: :string)
  field(:CurrentPluginName, 9, type: :string)
  field(:ExecResult, 10, type: ExYak.Generated.Ypb.ExecResult)
  field(:UpdateActiveTask, 11, type: ExYak.Generated.Ypb.HybridScanUpdateActiveTaskTable)
  field(:ScanConfig, 12, type: :string)
  field(:Status, 13, type: :string)
  field(:HybridScanConfig, 14, type: ExYak.Generated.Ypb.HybridScanRequest)
end

defmodule ExYak.Generated.Ypb.HybridScanUpdateActiveTaskTable do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HybridScanUpdateActiveTaskTable",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Operator, 1, type: :string)
  field(:Index, 2, type: :string)
  field(:IsHttps, 3, type: :bool)
  field(:HTTPRequest, 4, type: :bytes)
  field(:Url, 6, type: :string)
  field(:PluginName, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.HybridScanInputTarget do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HybridScanInputTarget",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Input, 1, type: :string)
  field(:InputFile, 2, repeated: true, type: :string)
  field(:HTTPRequestTemplate, 3, type: ExYak.Generated.Ypb.HTTPRequestBuilderParams)
end

defmodule ExYak.Generated.Ypb.HybridScanPluginConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HybridScanPluginConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:PluginNames, 1, repeated: true, type: :string)
  field(:Filter, 2, type: ExYak.Generated.Ypb.QueryYakScriptRequest)
end

defmodule ExYak.Generated.Ypb.HybridScanRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HybridScanRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Control, 9, type: :bool)
  field(:HybridScanMode, 8, type: :string)
  field(:ResumeTaskId, 1, type: :string)
  field(:Concurrent, 2, type: :int64)
  field(:TotalTimeoutSecond, 3, type: :float)
  field(:Proxy, 4, type: :string)
  field(:SingleTimeoutSecond, 5, type: :float)
  field(:Detach, 10, type: :bool)
  field(:Plugin, 6, type: ExYak.Generated.Ypb.HybridScanPluginConfig)
  field(:Targets, 7, type: ExYak.Generated.Ypb.HybridScanInputTarget)
  field(:HybridScanTaskSource, 11, type: :string)
end

defmodule ExYak.Generated.Ypb.DuplexConnectionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DuplexConnectionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
  field(:MessageType, 2, type: :string)
  field(:Timestamp, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.DuplexConnectionResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DuplexConnectionResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
  field(:MessageType, 2, type: :string)
  field(:Timestamp, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.PcapMetadataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PcapMetadataRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.PcapMetadata do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PcapMetadata",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:AvailablePcapDevices, 1, repeated: true, type: ExYak.Generated.Ypb.NetInterface)
  field(:AvailableSessionTypes, 2, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:AvailableLinkLayerTypes, 3, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:AvailableNetworkLayerTypes, 4, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:AvailableTransportLayerTypes, 5, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:DefaultPublicNetInterface, 6, type: ExYak.Generated.Ypb.NetInterface)
end

defmodule ExYak.Generated.Ypb.QueryTrafficPacketRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryTrafficPacketRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:TimestampNow, 2, type: :int64)
  field(:SessionId, 3, type: :string)
  field(:LinkLayerTypes, 4, type: :string)
  field(:NetworkLayerTypes, 5, type: :string)
  field(:TransportLayerTypes, 6, type: :string)
  field(:ApplicationLayerTypes, 7, type: :string)
  field(:SrcIP, 8, type: :string)
  field(:DstIP, 9, type: :string)
  field(:SrcPort, 10, type: :string)
  field(:DstPort, 11, type: :string)
  field(:FromId, 12, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryTrafficTCPReassembledRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryTrafficTCPReassembledRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:FromNow, 2, type: :bool)
  field(:SessionId, 3, type: :string)
  field(:FromId, 4, type: :int64)
  field(:UntilId, 5, type: :int64)
  field(:TimestampNow, 6, type: :int64)
end

defmodule ExYak.Generated.Ypb.TrafficSession do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.TrafficSession",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:SessionType, 2, type: :string)
  field(:Uuid, 3, type: :string)
  field(:DeviceName, 4, type: :string)
  field(:DeviceType, 5, type: :string)
  field(:IsLinkLayerEthernet, 6, type: :bool)
  field(:LinkLayerSrc, 7, type: :string)
  field(:LinkLayerDst, 8, type: :string)
  field(:IsIpv4, 9, type: :bool)
  field(:IsIpv6, 10, type: :bool)
  field(:NetworkSrcIP, 11, type: :string)
  field(:NetworkDstIP, 12, type: :string)
  field(:IsTcpIpStack, 13, type: :bool)
  field(:TransportLayerSrcPort, 14, type: :int64)
  field(:TransportLayerDstPort, 15, type: :int64)
  field(:IsTCPReassembled, 16, type: :bool)
  field(:IsHalfOpen, 17, type: :bool)
  field(:IsClosed, 18, type: :bool)
  field(:IsForceClosed, 19, type: :bool)
  field(:HaveClientHello, 20, type: :bool)
  field(:SNI, 21, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryTrafficSessionResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryTrafficSessionResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.TrafficSession)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.TrafficPacket do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.TrafficPacket",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LinkLayerType, 1, type: :string)
  field(:NetworkLayerType, 2, type: :string)
  field(:TransportLayerType, 3, type: :string)
  field(:ApplicationLayerType, 4, type: :string)
  field(:Payload, 5, type: :bytes)
  field(:Raw, 6, type: :bytes)
  field(:EthernetEndpointHardwareAddrSrc, 7, type: :string)
  field(:EthernetEndpointHardwareAddrDst, 8, type: :string)
  field(:IsIpv4, 9, type: :bool)
  field(:IsIpv6, 10, type: :bool)
  field(:NetworkEndpointIPSrc, 11, type: :string)
  field(:NetworkEndpointIPDst, 12, type: :string)
  field(:TransportEndpointPortSrc, 13, type: :int64)
  field(:TransportEndpointPortDst, 14, type: :int64)
  field(:SessionId, 15, type: :string)
  field(:Id, 16, type: :int64)
  field(:Protocol, 17, type: :string)
  field(:Info, 18, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryTrafficPacketResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryTrafficPacketResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.TrafficPacket)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.TrafficTCPReassembled do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.TrafficTCPReassembled",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:SessionUuid, 2, type: :string)
  field(:Raw, 3, type: :bytes)
  field(:Seq, 4, type: :int64)
  field(:Timestamp, 5, type: :int64)
  field(:Source, 6, type: :string)
  field(:Destination, 7, type: :string)
  field(:Protocol, 8, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryTrafficTCPReassembledResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryTrafficTCPReassembledResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.TrafficTCPReassembled)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryTrafficSessionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryTrafficSessionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:FromNow, 2, type: :bool)
  field(:FromId, 3, type: :int64)
  field(:UntilId, 4, type: :int64)
  field(:TimestampNow, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.PcapXRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PcapXRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:NetInterfaceList, 1, repeated: true, type: :string)
  field(:TimeoutFloat, 2, type: :double)
  field(:SuricataLoader, 3, type: ExYak.Generated.Ypb.SuricataConfig)
end

defmodule ExYak.Generated.Ypb.SuricataConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SuricataConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.PcapXResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PcapXResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:PacketFrameCounter, 1, type: :int64)
  field(:NetInterfaceTransferKBPerSeconds, 2, type: :int64)
  field(:TCPReassembledCount, 3, type: :int64)
  field(:TrafficSessionCount, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.RequestYakURLParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RequestYakURLParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Method, 1, type: :string)
  field(:Url, 2, type: ExYak.Generated.Ypb.YakURL)
  field(:Body, 3, type: :bytes)
  field(:Page, 4, type: :int64)
  field(:PageSize, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.YakURL do
  @moduledoc false

  use Protobuf, full_name: "ypb.YakURL", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:FromRaw, 1, type: :string)
  field(:Schema, 2, type: :string)
  field(:User, 3, type: :string)
  field(:Pass, 4, type: :string)
  field(:Location, 5, type: :string)
  field(:Path, 6, type: :string)
  field(:Query, 7, repeated: true, type: ExYak.Generated.Ypb.KVPair)
end

defmodule ExYak.Generated.Ypb.YakURLResource do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakURLResource",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ResourceType, 1, type: :string)
  field(:VerboseType, 2, type: :string)
  field(:ResourceName, 3, type: :string)
  field(:VerboseName, 4, type: :string)
  field(:Size, 5, type: :int64)
  field(:SizeVerbose, 6, type: :string)
  field(:ModifiedTimestamp, 8, type: :int64)
  field(:Path, 9, type: :string)
  field(:YakURLVerbose, 10, type: :string)
  field(:Url, 11, type: ExYak.Generated.Ypb.YakURL)
  field(:Extra, 12, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:HaveChildrenNodes, 13, type: :bool)
end

defmodule ExYak.Generated.Ypb.RequestYakURLResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RequestYakURLResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Page, 1, type: :int64)
  field(:PageSize, 2, type: :int64)
  field(:Total, 3, type: :int64)
  field(:Resources, 4, repeated: true, type: ExYak.Generated.Ypb.YakURLResource)
end

defmodule ExYak.Generated.Ypb.PacketPrettifyHelperRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PacketPrettifyHelperRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Packet, 1, type: :bytes)
  field(:SetReplaceBody, 2, type: :bool)
  field(:Body, 3, type: :bytes)
end

defmodule ExYak.Generated.Ypb.PacketPrettifyHelperResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PacketPrettifyHelperResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Packet, 1, type: :bytes)
  field(:ContentType, 2, type: :string)
  field(:IsImage, 3, type: :bool)
  field(:ImageHtmlTag, 4, type: :bytes)
  field(:Body, 5, type: :bytes)
end

defmodule ExYak.Generated.Ypb.DiagnoseNetworkDNSRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DiagnoseNetworkDNSRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Domain, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ResetGlobalNetworkConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ResetGlobalNetworkConfigRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.GetGlobalNetworkConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetGlobalNetworkConfigRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.ValidP12PassWordRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ValidP12PassWordRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pkcs12Bytes, 1, type: :bytes)
  field(:Pkcs12Password, 2, type: :bytes)
end

defmodule ExYak.Generated.Ypb.ValidP12PassWordResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ValidP12PassWordResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsSetPassWord, 1, type: :bool)
end

defmodule ExYak.Generated.Ypb.GlobalNetworkConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GlobalNetworkConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DisableSystemDNS, 1, type: :bool)
  field(:CustomDNSServers, 2, repeated: true, type: :string)
  field(:DNSFallbackTCP, 3, type: :bool)
  field(:DNSFallbackDoH, 4, type: :bool)
  field(:CustomDoHServers, 5, repeated: true, type: :string)
  field(:ClientCertificates, 6, repeated: true, type: ExYak.Generated.Ypb.Certificate)
  field(:DisallowIPAddress, 7, repeated: true, type: :string)
  field(:DisallowDomain, 8, repeated: true, type: :string)
  field(:GlobalProxy, 9, repeated: true, type: :string)
  field(:EnableSystemProxyFromEnv, 10, type: :bool)
  field(:SkipSaveHTTPFlow, 11, type: :bool)
  field(:AppConfigs, 12, repeated: true, type: ExYak.Generated.Ypb.ThirdPartyApplicationConfig)
  field(:AuthInfos, 13, repeated: true, type: ExYak.Generated.Ypb.AuthInfo)
  field(:SynScanNetInterface, 14, type: :string)
  field(:ExcludePluginScanURIs, 15, repeated: true, type: :string)
  field(:IncludePluginScanURIs, 16, repeated: true, type: :string)
  field(:PrimaryAIType, 17, type: :string)
  field(:AiApiPriority, 18, repeated: true, type: :string)
  field(:DbSaveSync, 19, type: :bool)
  field(:CallPluginTimeout, 20, type: :float)
  field(:MinTlsVersion, 21, type: :uint64)
  field(:MaxTlsVersion, 22, type: :uint64)
  field(:MaxContentLength, 23, type: :uint64)
  field(:LoadPluginTimeout, 24, type: :float)
  field(:EnableTieredAIModelConfig, 25, type: :bool)
  field(:TieredAIModelConfig, 225, type: ExYak.Generated.Ypb.TieredAIModelConfigDescriptor)

  field(:IntelligentAIModelConfig, 26,
    repeated: true,
    type: ExYak.Generated.Ypb.ThirdPartyApplicationConfig
  )

  field(:LightweightAIModelConfig, 27,
    repeated: true,
    type: ExYak.Generated.Ypb.ThirdPartyApplicationConfig
  )

  field(:DisableHTTPFlowSlowQueryNotification, 28, type: :bool)

  field(:VisionAIModelConfig, 29,
    repeated: true,
    type: ExYak.Generated.Ypb.ThirdPartyApplicationConfig
  )
end

defmodule ExYak.Generated.Ypb.TieredAIModelConfigDescriptor do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.TieredAIModelConfigDescriptor",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ModelRoutingPolicy, 1, type: :string)
  field(:DisableFallbackToLightweightModel, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.ProxyEndpoint do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ProxyEndpoint",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :string)
  field(:Name, 2, type: :string)
  field(:Url, 3, type: :string)
  field(:UserName, 4, type: :string)
  field(:Password, 5, type: :string)
  field(:Disabled, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.CheckProxyAliveRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CheckProxyAliveRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:EndpointId, 1, type: :string)
  field(:Proxy, 2, type: :string)
  field(:Target, 3, type: :string)
  field(:TimeoutSeconds, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.CheckProxyAliveResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CheckProxyAliveResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ok, 1, type: :bool)
  field(:Reason, 2, type: :string)
  field(:Proxy, 3, type: :string)
  field(:Target, 4, type: :string)
  field(:CostMs, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.ProxyRoute do
  @moduledoc false

  use Protobuf, full_name: "ypb.ProxyRoute", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :string)
  field(:Name, 2, type: :string)
  field(:Patterns, 3, repeated: true, type: :string)
  field(:EndpointIds, 4, repeated: true, type: :string)
  field(:Disabled, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.GlobalProxyRulesConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GlobalProxyRulesConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Endpoints, 1, repeated: true, type: ExYak.Generated.Ypb.ProxyEndpoint)
  field(:Routes, 2, repeated: true, type: ExYak.Generated.Ypb.ProxyRoute)
end

defmodule ExYak.Generated.Ypb.SetGlobalProxyRulesConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetGlobalProxyRulesConfigRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Config, 1, type: ExYak.Generated.Ypb.GlobalProxyRulesConfig)
end

defmodule ExYak.Generated.Ypb.AuthInfo do
  @moduledoc false

  use Protobuf, full_name: "ypb.AuthInfo", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:AuthUsername, 1, type: :string)
  field(:AuthPassword, 2, type: :string)
  field(:AuthType, 3, type: :string)
  field(:Host, 4, type: :string)
  field(:Forbidden, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.ThirdPartyApplicationConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ThirdPartyApplicationConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:APIKey, 2, type: :string)
  field(:UserIdentifier, 3, type: :string)
  field(:UserSecret, 4, type: :string)
  field(:Namespace, 5, type: :string)
  field(:Domain, 6, type: :string)
  field(:WebhookURL, 7, type: :string)
  field(:ExtraParams, 8, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Disabled, 9, type: :bool)
  field(:Proxy, 10, type: :string)
  field(:NoHttps, 11, type: :bool)
  field(:APIType, 12, type: :string)
  field(:BaseURL, 13, type: :string)
  field(:Endpoint, 14, type: :string)
  field(:EnableEndpoint, 15, type: :bool)
  field(:Headers, 16, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:EnableThinking, 17, type: :bool)
  field(:MaxTokens, 18, proto3_optional: true, type: :int64)
  field(:Temperature, 19, proto3_optional: true, type: :double)
  field(:TopP, 20, proto3_optional: true, type: :double)
  field(:TopK, 21, proto3_optional: true, type: :int64)
  field(:FrequencyPenalty, 22, proto3_optional: true, type: :double)
  field(:ReasoningEffort, 23, proto3_optional: true, type: :string)
  field(:EnableThinkingOpt, 24, proto3_optional: true, type: :bool)
end

defmodule ExYak.Generated.Ypb.DiagnoseNetworkRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DiagnoseNetworkRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:NetworkTimeout, 1, type: :double)
  field(:ConnectTarget, 2, type: :string)
  field(:Proxy, 3, type: :string)
  field(:ProxyAuthUsername, 4, type: :string)
  field(:ProxyAuthPassword, 5, type: :string)
  field(:ProxyToAddr, 8, type: :string)
  field(:Domain, 6, type: :string)
  field(:DNSServers, 7, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DiagnoseNetworkResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DiagnoseNetworkResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Title, 1, type: :string)
  field(:DiagnoseType, 2, type: :string)
  field(:DiagnoseResult, 3, type: :string)
  field(:LogLevel, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.DisconnectVulinboxAgentRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DisconnectVulinboxAgentRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Addr, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GetRegisteredAgentRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetRegisteredAgentRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.GetRegisteredAgentResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetRegisteredAgentResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Agents, 1, repeated: true, type: ExYak.Generated.Ypb.IsRemoteAddrAvailableResponse)
end

defmodule ExYak.Generated.Ypb.SmokingEvaluatePluginRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SmokingEvaluatePluginRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Requests, 1, repeated: true, type: ExYak.Generated.Ypb.HTTPRequestBuilderParams)
  field(:PluginName, 2, type: :string)
  field(:Code, 3, type: :string)
  field(:PluginType, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.SmokingEvaluateResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SmokingEvaluateResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Item, 1, type: :string)
  field(:Suggestion, 2, type: :string)
  field(:ExtraInfo, 3, type: :bytes)
  field(:Range, 4, type: ExYak.Generated.Ypb.Range)
  field(:Severity, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.SmokingEvaluatePluginResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SmokingEvaluatePluginResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Score, 1, type: :int64)
  field(:Results, 2, repeated: true, type: ExYak.Generated.Ypb.SmokingEvaluateResult)
end

defmodule ExYak.Generated.Ypb.IsVulinboxReadyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsVulinboxReadyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.IsVulinboxReadyResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsVulinboxReadyResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ok, 1, type: :bool)
  field(:Reason, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.InstallVulinboxRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.InstallVulinboxRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Proxy, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.StartVulinboxRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartVulinboxRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Host, 1, type: :string)
  field(:Port, 2, type: :string)
  field(:NoHttps, 3, type: :bool)
  field(:SafeMode, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.GenQualityInspectionReportRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenQualityInspectionReportRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptNames, 1, repeated: true, type: :string)
  field(:TaskName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DebugPluginRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DebugPluginRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Code, 1, type: :string)
  field(:PluginType, 2, type: :string)
  field(:Input, 3, type: :string)
  field(:HTTPRequestTemplate, 4, type: ExYak.Generated.Ypb.HTTPRequestBuilderParams)
  field(:ExecParams, 5, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:LinkPluginConfig, 6, type: ExYak.Generated.Ypb.HybridScanPluginConfig)
  field(:PluginName, 7, type: :string)
  field(:RuntimeId, 8, type: :string)
  field(:RenderFuzzTag, 9, type: :bool)
end

defmodule ExYak.Generated.Ypb.HTTPRequestBuilderResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPRequestBuilderResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsHttps, 1, type: :bool)
  field(:Url, 2, type: :string)
  field(:HTTPRequest, 3, type: :bytes)
end

defmodule ExYak.Generated.Ypb.HTTPRequestBuilderResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPRequestBuilderResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Results, 1, repeated: true, type: ExYak.Generated.Ypb.HTTPRequestBuilderResult)
  field(:Templates, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPRequestBuilderParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPRequestBuilderParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsRawHTTPRequest, 1, type: :bool)
  field(:IsHttps, 2, type: :bool)
  field(:RawHTTPRequest, 3, type: :bytes)
  field(:Method, 4, type: :string)
  field(:Path, 6, repeated: true, type: :string)
  field(:GetParams, 9, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Headers, 7, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Cookie, 8, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:Body, 10, type: :bytes)
  field(:PostParams, 11, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:MultipartParams, 12, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:MultipartFileParams, 13, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:IsHttpFlowId, 14, type: :bool)
  field(:HTTPFlowId, 15, repeated: true, type: :int64)
  field(:MockHTTPResponse, 16, type: :bytes)
end

defmodule ExYak.Generated.Ypb.ScreenRecorder do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ScreenRecorder",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Filename, 2, type: :string)
  field(:NoteInfo, 3, type: :string)
  field(:Project, 4, type: :string)
  field(:CreatedAt, 5, type: :int64)
  field(:UpdatedAt, 6, type: :int64)
  field(:VideoName, 7, type: :string)
  field(:Cover, 8, type: :string)
  field(:Duration, 9, type: :string)
  field(:Before, 10, type: :bool)
  field(:After, 11, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryScreenRecorderRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryScreenRecorderRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Project, 1, type: :string)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Keywords, 3, type: :string)
  field(:Ids, 4, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.UploadScreenRecorderRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UploadScreenRecorderRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Project, 1, type: :string)
  field(:Token, 2, type: :string)
  field(:Keywords, 3, type: :string)
  field(:Ids, 4, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetOneScreenRecorderRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetOneScreenRecorderRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Order, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateScreenRecorderRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateScreenRecorderRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:VideoName, 2, type: :string)
  field(:NoteInfo, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryScreenRecorderResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryScreenRecorderResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.ScreenRecorder)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.StartScrecorderRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartScrecorderRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Framerate, 1, type: :int64)
  field(:ResolutionSize, 2, type: :string)
  field(:CoefficientPTS, 3, type: :double)
  field(:DisableMouse, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.InstallScrecorderRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.InstallScrecorderRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Proxy, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.IsScrecorderReadyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsScrecorderReadyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.IsScrecorderReadyResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsScrecorderReadyResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ok, 1, type: :bool)
  field(:Reason, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetCVERequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetCVERequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CVE, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryCVERequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryCVERequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:AccessVector, 2, type: :string)
  field(:AccessComplexity, 3, type: :string)
  field(:CWE, 4, type: :string)
  field(:Year, 5, type: :string)
  field(:Severity, 6, type: :string)
  field(:Score, 7, type: :double)
  field(:Product, 8, type: :string)
  field(:AfterYear, 9, type: :string)
  field(:ChineseTranslationFirst, 10, type: :bool)
  field(:Keywords, 11, type: :string)
end

defmodule ExYak.Generated.Ypb.CWEDetail do
  @moduledoc false

  use Protobuf, full_name: "ypb.CWEDetail", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:CWE, 1, type: :string)
  field(:Name, 2, type: :string)
  field(:NameZh, 3, type: :string)
  field(:Status, 5, type: :string)
  field(:Stable, 6, type: :bool)
  field(:Incomplete, 7, type: :bool)
  field(:Description, 8, type: :string)
  field(:DescriptionZh, 9, type: :string)
  field(:LongDescription, 10, type: :string)
  field(:LongDescriptionZh, 11, type: :string)
  field(:RelativeLanguage, 12, repeated: true, type: :string)
  field(:Solution, 13, type: :string)
  field(:RelativeCVE, 14, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.CVEDetailEx do
  @moduledoc false

  use Protobuf, full_name: "ypb.CVEDetailEx", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:CVE, 1, type: ExYak.Generated.Ypb.CVEDetail)
  field(:CWE, 2, repeated: true, type: ExYak.Generated.Ypb.CWEDetail)
end

defmodule ExYak.Generated.Ypb.CVEDetail do
  @moduledoc false

  use Protobuf, full_name: "ypb.CVEDetail", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:CVE, 1, type: :string)
  field(:DescriptionZh, 2, type: :string)
  field(:DescriptionOrigin, 3, type: :string)
  field(:Title, 4, type: :string)
  field(:Solution, 5, type: :string)
  field(:References, 6, type: :string)
  field(:AccessVector, 7, type: :string)
  field(:AccessComplexity, 8, type: :string)
  field(:Authentication, 9, type: :string)
  field(:ConfidentialityImpact, 10, type: :string)
  field(:IntegrityImpact, 11, type: :string)
  field(:AvailabilityImpact, 12, type: :string)
  field(:Severity, 14, type: :string)
  field(:PublishedAt, 15, type: :int64)
  field(:CWE, 16, type: :string)
  field(:CVSSVersion, 17, type: :string)
  field(:CVSSVectorString, 18, type: :string)
  field(:BaseCVSSv2Score, 19, type: :double)
  field(:ExploitabilityScore, 20, type: :double)
  field(:ObtainAllPrivileged, 21, type: :bool)
  field(:ObtainUserPrivileged, 22, type: :bool)
  field(:ObtainOtherPrivileged, 23, type: :bool)
  field(:UserInteractionRequired, 24, type: :bool)
  field(:Product, 25, type: :string)
  field(:UpdatedAt, 26, type: :int64)
  field(:LastModifiedData, 27, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryCVEResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryCVEResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.CVEDetail)
end

defmodule ExYak.Generated.Ypb.SaveTextToTemporalFileRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveTextToTemporalFileRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Text, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.SaveTextToTemporalFileResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveTextToTemporalFileResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FileName, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportChaosMakerRulesRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportChaosMakerRulesRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Content, 1, type: :string)
  field(:RuleType, 2, type: :string)
  field(:AIDecoration, 3, type: :bool)
  field(:Domain, 4, type: :string)
  field(:Proxy, 5, type: :string)
  field(:Key, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.ChaosMakerRuleGroup do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ChaosMakerRuleGroup",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Title, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Keywords, 3, type: :string)
  field(:Protocols, 4, repeated: true, type: :string)
  field(:Solution, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.IsRemoteAddrAvailableRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsRemoteAddrAvailableRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Addr, 1, type: :string)
  field(:Timeout, 2, type: :int64)
  field(:Probe, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.IsRemoteAddrAvailableResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsRemoteAddrAvailableResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Addr, 1, type: :string)
  field(:IsAvailable, 2, type: :bool)
  field(:Reason, 3, type: :string)
  field(:Status, 4, type: :string)
  field(:PingCount, 5, type: :int64)
  field(:RequestCount, 6, type: :int64)
  field(:LastActiveAt, 7, type: :int64)
end

defmodule ExYak.Generated.Ypb.ExecuteChaosMakerRuleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecuteChaosMakerRuleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Groups, 1, repeated: true, type: ExYak.Generated.Ypb.ChaosMakerRuleGroup)
  field(:ExtraOverrideDestinationAddress, 2, repeated: true, type: :string)
  field(:Concurrent, 3, type: :int64)
  field(:TrafficDelayMinSeconds, 4, type: :int32)
  field(:TrafficDelayMaxSeconds, 5, type: :int32)
  field(:ExtraRepeat, 6, type: :int64)
  field(:GroupGapSeconds, 7, type: :int64)
end

defmodule ExYak.Generated.Ypb.ChaosMakerRule do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ChaosMakerRule",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:RawTrafficBeyondIpPacketBase64, 2, type: :string)
  field(:RawTrafficBeyondLinkLayerBase64, 3, type: :string)
  field(:RawTrafficBeyondHttpBase64, 4, type: :string)
  field(:RuleType, 5, type: :string)
  field(:SuricataRaw, 6, type: :string)
  field(:Protocol, 7, type: :string)
  field(:Action, 8, type: :string)
  field(:Name, 9, type: :string)
  field(:NameZh, 10, type: :string)
  field(:ClassType, 11, type: :string)
  field(:ClassTypeZh, 12, type: :string)
  field(:Group, 13, type: :string)
  field(:Keywords, 15, type: :string)
  field(:KeywordsZh, 16, type: :string)
  field(:Description, 17, type: :string)
  field(:DescriptionZh, 18, type: :string)
  field(:CVE, 19, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryChaosMakerRuleResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryChaosMakerRuleResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.ChaosMakerRule)
end

defmodule ExYak.Generated.Ypb.DeleteChaosMakerRuleByIDRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteChaosMakerRuleByIDRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryChaosMakerRuleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryChaosMakerRuleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:RuleType, 2, type: :string)
  field(:Keywords, 3, repeated: true, type: :string)
  field(:FromId, 4, type: :int64)
  field(:UntilId, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.ImportsProfileDatabaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportsProfileDatabaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LocalProfileFile, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportsProfileDatabaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportsProfileDatabaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LocalProfileFile, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateCVEDatabaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateCVEDatabaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Proxy, 1, type: :string)
  field(:JustUpdateLatestCVE, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.IsCVEDatabaseReadyResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsCVEDatabaseReadyResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ok, 1, type: :bool)
  field(:Reason, 2, type: :string)
  field(:ShouldUpdate, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.IsCVEDatabaseReadyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsCVEDatabaseReadyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.MITMRuleExtractedData do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMRuleExtractedData",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:CreatedAt, 2, type: :int64)
  field(:SourceType, 3, type: :string)
  field(:TraceId, 4, type: :string)
  field(:Regexp, 5, type: :string)
  field(:RuleName, 6, type: :string)
  field(:Data, 7, type: :string)
  field(:Index, 8, type: :int64)
  field(:Length, 9, type: :int64)
  field(:IsMatchRequest, 10, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryMITMRuleExtractedDataResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryMITMRuleExtractedDataResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.MITMRuleExtractedData)
  field(:Total, 2, type: :int64)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryMITMRuleExtractedDataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryMITMRuleExtractedDataRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:HTTPFlowHash, 2, type: :string)
  field(:HTTPFlowHiddenIndex, 3, type: :string)
  field(:Filter, 4, type: ExYak.Generated.Ypb.ExtractedDataFilter)
  field(:OnlyName, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExtractedDataFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractedDataFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TraceID, 1, repeated: true, type: :string)
  field(:RuleVerbose, 2, repeated: true, type: :string)
  field(:AnalyzedIds, 3, repeated: true, type: :int64)
  field(:Keyword, 4, type: :string)
  field(:Ids, 5, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.ExportMITMRuleExtractedDataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportMITMRuleExtractedDataRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.ExtractedDataFilter)
  field(:ExportFilePath, 2, type: :string)
  field(:Type, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportMITMRuleExtractedDataResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportMITMRuleExtractedDataResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ExportFilePath, 1, type: :string)
  field(:Percent, 2, type: :double)
  field(:Verbose, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteMITMRuleExtractedDataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteMITMRuleExtractedDataRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.ExtractedDataFilter)
end

defmodule ExYak.Generated.Ypb.DeduplicateMITMRuleExtractedDataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeduplicateMITMRuleExtractedDataRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.ExtractedDataFilter)
end

defmodule ExYak.Generated.Ypb.DeduplicateMITMRuleExtractedDataResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeduplicateMITMRuleExtractedDataResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeletedCount, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryMITMExtractedAggregateRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryMITMExtractedAggregateRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:HostContains, 2, type: :string)
  field(:RuntimeId, 3, type: :string)
  field(:RuleVerbose, 4, repeated: true, type: :string)
  field(:RuleVerboseKeyword, 5, type: :string)
  field(:UpdatedAtSince, 6, type: :int64)
  field(:RuleGroup, 7, type: :string)
  field(:OnlyUncategorizedRules, 8, type: :bool)
  field(:IncludeDistinctRuleGroups, 9, type: :bool)
  field(:HttpFlowFilter, 10, type: ExYak.Generated.Ypb.QueryHTTPFlowRequest)
  field(:RuleGroupKeyword, 11, type: :string)
end

defmodule ExYak.Generated.Ypb.MITMExtractedAggregateRow do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMExtractedAggregateRow",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuleVerbose, 1, type: :string)
  field(:DisplayData, 2, type: :string)
  field(:HitCount, 3, type: :int64)
  field(:LatestUpdatedAt, 4, type: :int64)
  field(:SampleTraceIds, 5, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryMITMExtractedAggregateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryMITMExtractedAggregateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.MITMExtractedAggregateRow)
  field(:Total, 2, type: :int64)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
  field(:DistinctRuleGroups, 4, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProjectName, 1, type: :string)
  field(:Password, 2, type: :string)
  field(:Id, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.ProjectIOProgress do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ProjectIOProgress",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TargetPath, 1, type: :string)
  field(:Percent, 2, type: :double)
  field(:Verbose, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LocalProjectName, 1, type: :string)
  field(:ProjectFilePath, 2, type: :string)
  field(:Password, 3, type: :string)
  field(:FolderId, 4, type: :int64)
  field(:ChildFolderId, 5, type: :int64)
  field(:Type, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.IsPrivilegedForNetRawResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsPrivilegedForNetRawResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsPrivileged, 1, type: :bool)
  field(:Advice, 2, type: :string)
  field(:AdviceVerbose, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.RemoveProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RemoveProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProjectName, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.IsProjectNameValidRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsProjectNameValidRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProjectName, 1, type: :string)
  field(:FolderId, 2, type: :int64)
  field(:ChildFolderId, 3, type: :int64)
  field(:Type, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.NewProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.NewProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProjectName, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:FolderId, 3, type: :int64)
  field(:ChildFolderId, 4, type: :int64)
  field(:Type, 5, type: :string)
  field(:Id, 6, type: :int64)
  field(:Database, 7, type: :string)
  field(:ExternalModule, 8, type: :string)
  field(:ExternalProjectCode, 9, type: :string)
  field(:OnlineSubTaskID, 10, type: :string)
end

defmodule ExYak.Generated.Ypb.NewProjectResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.NewProjectResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:ProjectName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetProjectsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetProjectsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProjectName, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
  field(:FolderId, 4, type: :int64)
  field(:ChildFolderId, 5, type: :int64)
  field(:Type, 6, type: :string)
  field(:FrontendType, 7, type: :string)
  field(:AfterUpdatedAt, 8, type: :int64)
  field(:ExternalModule, 9, type: :string)
  field(:ExternalProjectCode, 10, type: :string)
end

defmodule ExYak.Generated.Ypb.ProjectDescription do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ProjectDescription",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProjectName, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:Id, 3, type: :int64)
  field(:DatabasePath, 4, type: :string)
  field(:CreatedAt, 5, type: :int64)
  field(:FolderId, 6, type: :int64)
  field(:ChildFolderId, 7, type: :int64)
  field(:Type, 8, type: :string)
  field(:UpdateAt, 9, type: :int64)
  field(:FolderName, 10, type: :string)
  field(:ChildFolderName, 11, type: :string)
  field(:FileSize, 12, type: :string)
  field(:ExternalModule, 13, type: :string)
  field(:ExternalProjectCode, 14, type: :string)
  field(:OnlineSubTaskID, 15, type: :string)
end

defmodule ExYak.Generated.Ypb.GetProjectsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetProjectsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Projects, 1, repeated: true, type: ExYak.Generated.Ypb.ProjectDescription)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
  field(:TotalPage, 4, type: :int64)
  field(:ProjectToTal, 9, type: :int64)
end

defmodule ExYak.Generated.Ypb.SetCurrentProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetCurrentProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProjectName, 1, type: :string)
  field(:Id, 2, type: :int64)
  field(:Type, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GetCurrentProjectExRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetCurrentProjectExRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:IsDeleteLocal, 2, type: :bool)
  field(:Type, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GetDefaultProjectExRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetDefaultProjectExRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryProjectDetailRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryProjectDetailRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetTemporaryProjectExRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetTemporaryProjectExRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.AttachCombinedOutputRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AttachCombinedOutputRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.YaklangShellRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangShellRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Input, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.YaklangShellKVPair do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangShellKVPair",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :bytes)
  field(:ValueVerbose, 3, type: :string)
  field(:SymbolId, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.YaklangShellResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangShellResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RawResult, 1, type: ExYak.Generated.Ypb.ExecResult)
  field(:Scope, 2, repeated: true, type: ExYak.Generated.Ypb.YaklangShellKVPair)
end

defmodule ExYak.Generated.Ypb.ResetAndInvalidUserDataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ResetAndInvalidUserDataRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OnlyClearCache, 1, type: :bool)
end

defmodule ExYak.Generated.Ypb.RegisterFacadesHTTPRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RegisterFacadesHTTPRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:HTTPFlowID, 1, type: :int64)
  field(:HTTPResponse, 2, type: :bytes)
  field(:Url, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.RegisterFacadesHTTPResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RegisterFacadesHTTPResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FacadesUrl, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GetHTTPPacketBodyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetHTTPPacketBodyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Packet, 1, type: :string)
  field(:PacketRaw, 2, type: :bytes)
  field(:ForceRenderFuzztag, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.DownloadBodyByHTTPFlowIDRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadBodyByHTTPFlowIDRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.Bytes do
  @moduledoc false

  use Protobuf, full_name: "ypb.Bytes", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Raw, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.ExtractDataResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractDataResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:Extracted, 2, type: :bytes)
end

defmodule ExYak.Generated.Ypb.SaveFuzzerLabelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveFuzzerLabelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.FuzzerLabel)
end

defmodule ExYak.Generated.Ypb.QueryFuzzerLabelResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryFuzzerLabelResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.FuzzerLabel)
end

defmodule ExYak.Generated.Ypb.FuzzerLabel do
  @moduledoc false

  use Protobuf, full_name: "ypb.FuzzerLabel", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Label, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:DefaultDescription, 4, type: :string)
  field(:Hash, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteFuzzerLabelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteFuzzerLabelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Hash, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.SaveFuzzerConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveFuzzerConfigRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.FuzzerConfig)
end

defmodule ExYak.Generated.Ypb.QueryFuzzerConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryFuzzerConfigRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:PageId, 2, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryFuzzerConfigResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryFuzzerConfigResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.FuzzerConfig)
end

defmodule ExYak.Generated.Ypb.FuzzerConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzerConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:PageId, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Config, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteFuzzerConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteFuzzerConfigRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:PageId, 1, repeated: true, type: :string)
  field(:DeleteAll, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExtractDataRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractDataRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
  field(:Mode, 2, type: :string)
  field(:PrefixRegexp, 3, type: :string)
  field(:SuffixRegexp, 4, type: :string)
  field(:MatchRegexp, 5, type: :string)
  field(:Token, 6, type: :string)
  field(:End, 7, type: :bool)
end

defmodule ExYak.Generated.Ypb.GenerateExtractRuleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateExtractRuleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
  field(:Selected, 2, type: :bytes)
  field(:OffsetSize, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GenerateExtractRuleResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateExtractRuleResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:PrefixRegexp, 1, type: :string)
  field(:SuffixRegexp, 2, type: :string)
  field(:SelectedRegexp, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GetMachineIDResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetMachineIDResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:MachineID, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryHTTPFuzzerResponseByTaskIdRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHTTPFuzzerResponseByTaskIdRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TaskId, 1, type: :int64)
  field(:FuzzRequestToken, 2, type: :string)
  field(:LastResponseTimestamp, 3, type: :int64)
  field(:Pagination, 4, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryHTTPFuzzerResponseByTaskIdResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHTTPFuzzerResponseByTaskIdResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.FuzzerResponse)
  field(:Total, 3, type: :int64)
  field(:TotalPage, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryWebsocketFlowByHTTPFlowWebsocketHashRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryWebsocketFlowByHTTPFlowWebsocketHashRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:WebsocketRequestHash, 1, type: :string)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.DeleteWebsocketFlowByHTTPFlowWebsocketHashRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteWebsocketFlowByHTTPFlowWebsocketHashRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:WebsocketRequestHash, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ClientWebsocketRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ClientWebsocketRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsTLS, 1, type: :bool)
  field(:UpgradeRequest, 2, type: :bytes)
  field(:ToServer, 3, type: :bytes)
  field(:Encode, 4, repeated: true, type: :string)
  field(:AllowToFuzz, 5, type: :bool)
  field(:TotalTimeoutSeconds, 6, type: :int64)
  field(:Proxy, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.ClientWebsocketResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ClientWebsocketResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SwitchProtocolSucceeded, 2, type: :bool)
  field(:IsDataFrame, 1, type: :bool)
  field(:FromServer, 4, type: :bool)
  field(:GuessEncode, 5, repeated: true, type: :string)
  field(:StatusVerbose, 6, type: :string)
  field(:ReasonVerbose, 7, type: :string)
  field(:DataLength, 8, type: :int64)
  field(:Data, 9, type: :bytes)
  field(:IsJson, 10, type: :bool)
  field(:IsProtobuf, 11, type: :bool)
  field(:DataFrameIndex, 12, type: :int64)
  field(:WebsocketHash, 13, type: :string)
  field(:DataSizeVerbose, 14, type: :string)
  field(:DataVerbose, 15, type: :string)
  field(:IsUpgradeResponse, 16, type: :bool)
  field(:UpgradeResponse, 17, type: :bytes)
end

defmodule ExYak.Generated.Ypb.DefaultProxyResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DefaultProxyResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Proxy, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ExecPacketScanRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecPacketScanRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:HTTPFlow, 1, repeated: true, type: :int64)
  field(:HTTPRequest, 2, type: :bytes)
  field(:HTTPS, 3, type: :bool)
  field(:AllowFuzzTag, 5, type: :bool)
  field(:TotalTimeoutSeconds, 6, type: :int64)
  field(:Timeout, 7, type: :int64)
  field(:PluginConcurrent, 8, type: :int64)
  field(:PacketConcurrent, 9, type: :int64)
  field(:PluginList, 10, repeated: true, type: :string)
  field(:Proxy, 11, type: :string)
end

defmodule ExYak.Generated.Ypb.Range do
  @moduledoc false

  use Protobuf, full_name: "ypb.Range", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Code, 1, type: :string)
  field(:StartLine, 2, type: :int64)
  field(:StartColumn, 3, type: :int64)
  field(:EndLine, 4, type: :int64)
  field(:EndColumn, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.YaklangInspectInformationRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangInspectInformationRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptType, 1, type: :string)
  field(:YakScriptCode, 2, type: :string)
  field(:Range, 3, type: ExYak.Generated.Ypb.Range)
end

defmodule ExYak.Generated.Ypb.YaklangLanguageSuggestionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangLanguageSuggestionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:InspectType, 1, type: :string)
  field(:YakScriptType, 2, type: :string)
  field(:YakScriptCode, 3, type: :string)
  field(:Range, 4, type: ExYak.Generated.Ypb.Range)
  field(:ModelID, 5, type: :string)
  field(:ProgramName, 6, type: :string)
  field(:FileName, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.YaklangInformationKV do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangInformationKV",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :bytes)
  field(:Extern, 3, repeated: true, type: ExYak.Generated.Ypb.YaklangInformationKV)
end

defmodule ExYak.Generated.Ypb.YaklangInformation do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangInformation",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.YaklangInformationKV)
end

defmodule ExYak.Generated.Ypb.YaklangLanguageSuggestionResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangLanguageSuggestionResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SuggestionMessage, 1, repeated: true, type: ExYak.Generated.Ypb.SuggestionDescription)
end

defmodule ExYak.Generated.Ypb.YaklangLanguageFindResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangLanguageFindResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:URI, 1, type: :string)
  field(:Ranges, 2, repeated: true, type: ExYak.Generated.Ypb.Range)
end

defmodule ExYak.Generated.Ypb.YaklangInspectInformationResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangInspectInformationResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Information, 1, repeated: true, type: ExYak.Generated.Ypb.YaklangInformation)
  field(:CliParameter, 2, repeated: true, type: ExYak.Generated.Ypb.YakScriptParam)
  field(:RiskInfo, 3, repeated: true, type: ExYak.Generated.Ypb.YakRiskInfo)
  field(:UIInfo, 4, repeated: true, type: ExYak.Generated.Ypb.YakUIInfo)
  field(:Tags, 5, repeated: true, type: :string)
  field(:PluginEnvKey, 6, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.YakUIInfo do
  @moduledoc false

  use Protobuf, full_name: "ypb.YakUIInfo", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Typ, 1, type: :string)
  field(:Effected, 2, repeated: true, type: :string)
  field(:WhenExpression, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.YakRiskInfo do
  @moduledoc false

  use Protobuf, full_name: "ypb.YakRiskInfo", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Level, 1, type: :string)
  field(:TypeVerbose, 2, type: :string)
  field(:CVE, 3, type: :string)
  field(:Description, 4, type: :string)
  field(:Solution, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.YaklangGetCliCodeFromDatabaseResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangGetCliCodeFromDatabaseResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Code, 1, type: :string)
  field(:NeedHandle, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.YaklangGetCliCodeFromDatabaseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangGetCliCodeFromDatabaseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptName, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.StaticAnalyzeErrorRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StaticAnalyzeErrorRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Code, 1, type: :bytes)
  field(:PluginType, 2, type: :string)
  field(:SessionID, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.YaklangCompileAndFormatRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangCompileAndFormatRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Code, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.YaklangCompileAndFormatResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YaklangCompileAndFormatResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Code, 1, type: :string)
  field(:Errors, 2, repeated: true, type: ExYak.Generated.Ypb.StaticAnalyzeErrorResult)
end

defmodule ExYak.Generated.Ypb.StaticAnalyzeErrorResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StaticAnalyzeErrorResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: :bytes)
  field(:StartLineNumber, 2, type: :int64)
  field(:EndLineNumber, 3, type: :int64)
  field(:StartColumn, 4, type: :int64)
  field(:EndColumn, 5, type: :int64)
  field(:RawMessage, 6, type: :bytes)
  field(:Severity, 7, type: :string)
  field(:Tag, 8, type: :string)
end

defmodule ExYak.Generated.Ypb.StaticAnalyzeErrorResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StaticAnalyzeErrorResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Result, 1, repeated: true, type: ExYak.Generated.Ypb.StaticAnalyzeErrorResult)
end

defmodule ExYak.Generated.Ypb.SavePayloadProgress do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SavePayloadProgress",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:HandledBytes, 2, type: :int64)
  field(:HandledBytesVerbose, 3, type: :string)
  field(:TotalBytes, 4, type: :int64)
  field(:TotalBytesVerbose, 5, type: :string)
  field(:CostDuration, 6, type: :double)
  field(:CostDurationVerbose, 7, type: :string)
  field(:Speed, 8, type: :string)
  field(:RestDurationVerbose, 9, type: :string)
  field(:Message, 10, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportPayloadBatchRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportPayloadBatchRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
  field(:SavePath, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.UploadPayloadToOnlineRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UploadPayloadToOnlineRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:Group, 2, type: :string)
  field(:Folder, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadPayloadRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadPayloadRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:Group, 2, type: :string)
  field(:Folder, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadProgress do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadProgress",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Message, 2, type: :string)
  field(:MessageType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DeletePluginByUserIDRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeletePluginByUserIDRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:UserID, 1, type: :int64)
  field(:OnlineBaseUrl, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportPayloadDBAndFileRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportPayloadDBAndFileRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Groups, 1, repeated: true, type: :string)
  field(:SavePath, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteLocalPluginsByWhereRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteLocalPluginsByWhereRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Keywords, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:UserId, 3, type: :int64)
  field(:UserName, 4, type: :string)
  field(:Ids, 5, repeated: true, type: :int64)
  field(:Tags, 6, type: :string)
  field(:Groups, 7, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginProgress do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginProgress",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Log, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginByTokenRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginByTokenRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:BindMe, 2, type: :bool)
  field(:Keywords, 3, type: :string)
  field(:PluginType, 4, type: :string)
  field(:Status, 5, type: :string)
  field(:IsPrivate, 6, type: :string)
  field(:Tags, 7, type: :string)
  field(:UserName, 8, type: :string)
  field(:UserId, 9, type: :int64)
  field(:TimeSearch, 10, type: :string)
  field(:Group, 11, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginByIdRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginByIdRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OnlineID, 1, type: :int64)
  field(:Token, 2, type: :string)
  field(:UUID, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginByIdsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginByIdsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OnlineIDs, 1, repeated: true, type: :int64)
  field(:Token, 2, type: :string)
  field(:UUID, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:IsPrivate, 2, repeated: true, type: :bool)
  field(:Keywords, 3, type: :string)
  field(:PluginType, 4, repeated: true, type: :string)
  field(:Tags, 5, repeated: true, type: :string)
  field(:UserName, 6, type: :string)
  field(:UserId, 7, type: :int64)
  field(:TimeSearch, 8, type: :string)
  field(:Group, 9, repeated: true, type: :string)
  field(:ListType, 10, type: :string)
  field(:Status, 11, repeated: true, type: :int64)
  field(:UUID, 12, repeated: true, type: :string)
  field(:ScriptName, 13, repeated: true, type: :string)
  field(:ExcludeTypes, 14, repeated: true, type: :string)
  field(:FieldKeywords, 15, type: :string)
  field(:Official, 16, repeated: true, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryPluginGroup do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPluginGroup",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:UnSetGroup, 1, type: :bool)
  field(:Group, 2, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginByScriptNamesRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginByScriptNamesRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptNames, 1, repeated: true, type: :string)
  field(:Token, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginByScriptNamesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginByScriptNamesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.DownloadOnlinePluginByScriptName)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginByScriptName do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginByScriptName",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptName, 1, type: :string)
  field(:Id, 2, type: :int64)
  field(:HeadImg, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadOnlinePluginByUUIDRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadOnlinePluginByUUIDRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:UUID, 1, type: :string)
  field(:Token, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryOnlinePluginsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryOnlinePluginsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, type: ExYak.Generated.Ypb.DownloadOnlinePluginsRequest)
end

defmodule ExYak.Generated.Ypb.QueryOnlinePluginsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryOnlinePluginsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.OnlinePlugin)
end

defmodule ExYak.Generated.Ypb.OnlinePlugin do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.OnlinePlugin",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:UpdatedAt, 2, type: :int64)
  field(:CreatedAt, 3, type: :int64)
  field(:Content, 4, type: :string)
  field(:Type, 5, type: :string)
  field(:Params, 6, repeated: true, type: ExYak.Generated.Ypb.YakScriptParam)
  field(:IsPrivate, 7, type: :bool)
  field(:ScriptName, 8, type: :string)
  field(:Help, 9, type: :string)
  field(:Author, 10, type: :string)
  field(:Tags, 11, type: :string)
  field(:EnablePluginSelector, 12, type: :bool)
  field(:PluginSelectorTypes, 13, type: :string)
  field(:UUID, 14, type: :string)
  field(:HeadImg, 15, type: :string)
  field(:Official, 16, type: :bool)
  field(:Group, 17, type: :string)
  field(:IsCorePlugin, 18, type: :bool)
  field(:CollaboratorInfo, 19, repeated: true, type: ExYak.Generated.Ypb.Collaborator)
  field(:RiskInfo, 20, repeated: true, type: ExYak.Generated.Ypb.YakRiskInfo)
  field(:PluginEnvKey, 21, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.OnlineProfile do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.OnlineProfile",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:BaseUrl, 1, type: :string)
  field(:Password, 2, type: :string)
  field(:Proxy, 3, type: :string)
  field(:IsCompany, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.SetKeyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetKeyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :string)
  field(:TTL, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetKeyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetKeyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GetKeyResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetKeyResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Value, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GeneralStorage do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GeneralStorage",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :string)
  field(:ExpiredAt, 3, type: :int64)
  field(:ProcessEnv, 4, type: :bool)
  field(:Verbose, 5, type: :string)
  field(:Group, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.GetProcessEnvKeyResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetProcessEnvKeyResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Results, 1, repeated: true, type: ExYak.Generated.Ypb.GeneralStorage)
end

defmodule ExYak.Generated.Ypb.SetSystemProxyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetSystemProxyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:HttpProxy, 1, type: :string)
  field(:Enable, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.GetSystemProxyResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetSystemProxyResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CurrentProxy, 1, type: :string)
  field(:Enable, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.GetExecBatchYakScriptUnfinishedTaskByUidRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetExecBatchYakScriptUnfinishedTaskByUidRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Uid, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.RecoverExecBatchYakScriptUnfinishedTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RecoverExecBatchYakScriptUnfinishedTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Uid, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ExecBatchYakScriptUnfinishedTask do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecBatchYakScriptUnfinishedTask",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:CreatedAt, 2, type: :int64)
  field(:Uid, 3, type: :string)
  field(:YakScriptOnlineGroup, 4, type: :string)
  field(:TaskName, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.SimpleDetectUnfinishedTask do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SimpleDetectUnfinishedTask",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:CreatedAt, 2, type: :int64)
  field(:Uid, 3, type: :string)
  field(:YakScriptOnlineGroup, 4, type: :string)
  field(:TaskName, 5, type: :string)
  field(:LastRecordPtr, 6, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetExecBatchYakScriptUnfinishedTaskResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetExecBatchYakScriptUnfinishedTaskResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Tasks, 1, repeated: true, type: ExYak.Generated.Ypb.ExecBatchYakScriptUnfinishedTask)
end

defmodule ExYak.Generated.Ypb.GetSimpleDetectUnfinishedTaskResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetSimpleDetectUnfinishedTaskResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Tasks, 1, repeated: true, type: ExYak.Generated.Ypb.SimpleDetectUnfinishedTask)
end

defmodule ExYak.Generated.Ypb.UnfinishedTaskFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UnfinishedTaskFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuntimeId, 1, repeated: true, type: :string)
  field(:ProgressSource, 2, repeated: true, type: :string)
  field(:TaskName, 3, type: :string)
  field(:Target, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryUnfinishedTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryUnfinishedTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.UnfinishedTaskFilter)
end

defmodule ExYak.Generated.Ypb.DeleteUnfinishedTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteUnfinishedTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.UnfinishedTaskFilter)
end

defmodule ExYak.Generated.Ypb.UnfinishedTask do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UnfinishedTask",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:CreatedAt, 2, type: :int64)
  field(:RuntimeId, 3, type: :string)
  field(:YakScriptOnlineGroup, 4, type: :string)
  field(:TaskName, 5, type: :string)
  field(:LastRecordPtr, 6, type: :int64)
  field(:Target, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryUnfinishedTaskResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryUnfinishedTaskResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Tasks, 1, repeated: true, type: ExYak.Generated.Ypb.UnfinishedTask)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetUnfinishedTaskDetailByIdRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetUnfinishedTaskDetailByIdRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuntimeId, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.RecoverUnfinishedTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RecoverUnfinishedTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuntimeId, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.FixUploadPacketRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FixUploadPacketRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Request, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.FixUploadPacketResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FixUploadPacketResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Request, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.IsMultipartFormDataRequestResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsMultipartFormDataRequestResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsMultipartFormData, 1, type: :bool)
end

defmodule ExYak.Generated.Ypb.AutoDecodeRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AutoDecodeRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :string)
  field(:ModifyResult, 2, repeated: true, type: ExYak.Generated.Ypb.AutoDecodeResult)
end

defmodule ExYak.Generated.Ypb.AutoDecodeResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AutoDecodeResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:TypeVerbose, 2, type: :string)
  field(:Origin, 3, type: :bytes)
  field(:Result, 4, type: :bytes)
  field(:Modify, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.AutoDecodeResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AutoDecodeResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Results, 1, repeated: true, type: ExYak.Generated.Ypb.AutoDecodeResult)
end

defmodule ExYak.Generated.Ypb.ExtractDataToFileResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractDataToFileResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FilePath, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GetYakScriptTagsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetYakScriptTagsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Tag, 1, repeated: true, type: ExYak.Generated.Ypb.Tags)
end

defmodule ExYak.Generated.Ypb.Tags do
  @moduledoc false

  use Protobuf, full_name: "ypb.Tags", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Value, 1, type: :string)
  field(:Total, 2, type: :int32)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptLocalAndUserRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptLocalAndUserRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OnlineBaseUrl, 1, type: :string)
  field(:UserId, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptLocalAndUserResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptLocalAndUserResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.YakScript)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptByOnlineGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptByOnlineGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OnlineGroup, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptByNamesRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptByNamesRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptName, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptByIsCoreRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptByIsCoreRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsCorePlugin, 1, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptByNamesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptByNamesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.YakScript)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptByIsCoreResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptByIsCoreResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.YakScript)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptRiskDetailByCWERequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptRiskDetailByCWERequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CWEId, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptRiskDetailByCWEResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptRiskDetailByCWEResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CWEId, 1, type: :string)
  field(:RiskType, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:CWESolution, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.YakScriptRiskTypeListResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakScriptRiskTypeListResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.RiskTypeLists)
end

defmodule ExYak.Generated.Ypb.RiskTypeLists do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RiskTypeLists",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RiskType, 1, type: :string)
  field(:CWEId, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ExtractDataToFileRequest.DataEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractDataToFileRequest.DataEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: ExYak.Generated.Ypb.ExtractableData)
end

defmodule ExYak.Generated.Ypb.ExtractDataToFileRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractDataToFileRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:JsonOutput, 1, type: :bool)
  field(:CSVOutput, 2, type: :bool)
  field(:DirName, 3, type: :string)

  field(:Data, 4,
    repeated: true,
    type: ExYak.Generated.Ypb.ExtractDataToFileRequest.DataEntry,
    map: true
  )

  field(:FileNamePattern, 5, type: :string)
  field(:Finished, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExtractableData do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractableData",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:StringValue, 1, type: :string)
  field(:BytesValue, 2, type: :bytes)
end

defmodule ExYak.Generated.Ypb.MITMContentReplacers do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMContentReplacers",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Rules, 1, repeated: true, type: ExYak.Generated.Ypb.MITMContentReplacer)
end

defmodule ExYak.Generated.Ypb.ImportMITMReplacerRulesRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportMITMReplacerRulesRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:JsonRaw, 1, type: :bytes)
  field(:ReplaceAll, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExportMITMReplacerRulesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportMITMReplacerRulesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:JsonRaw, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.ExecYakitPluginsByYakScriptFilterRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecYakitPluginsByYakScriptFilterRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.QueryYakScriptRequest)
  field(:Target, 2, type: :string)
  field(:Ports, 3, type: :string)
  field(:TargetFile, 5, type: :string)
  field(:ExtraParams, 4, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
end

defmodule ExYak.Generated.Ypb.GenerateYakCodeByPacketRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateYakCodeByPacketRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsHttps, 1, type: :bool)
  field(:Request, 2, type: :bytes)

  field(:CodeTemplate, 3,
    type: ExYak.Generated.Ypb.GenerateYakCodeByPacketRequest.Template,
    enum: true
  )
end

defmodule ExYak.Generated.Ypb.GenerateCSRFPocByPacketRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateCSRFPocByPacketRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsHttps, 1, type: :bool)
  field(:Request, 2, type: :bytes)
  field(:AutoSubmit, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.GenerateCSRFPocByPacketResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateCSRFPocByPacketResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Code, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.GenerateYakCodeByPacketResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateYakCodeByPacketResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Code, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.QueryReportRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryReportRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Hash, 2, type: :string)
  field(:Type, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteReportRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteReportRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Hash, 2, type: :string)
  field(:Filter, 3, type: ExYak.Generated.Ypb.QueryReportsRequest)
  field(:IDs, 4, repeated: true, type: :int64)
  field(:DeleteAll, 5, type: :bool)
  field(:Type, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryReportsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryReportsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.Report)
  field(:Total, 2, type: :int64)
  field(:Pagination, 3, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryReportsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryReportsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Owner, 2, type: :string)
  field(:From, 3, type: :string)
  field(:Keyword, 4, type: :string)
  field(:Title, 5, type: :string)
  field(:Type, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.Report do
  @moduledoc false

  use Protobuf, full_name: "ypb.Report", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Title, 1, type: :string)
  field(:PublishedAt, 2, type: :uint64)
  field(:Hash, 3, type: :string)
  field(:Id, 4, type: :uint64)
  field(:Owner, 5, type: :string)
  field(:From, 6, type: :string)
  field(:JsonRaw, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.SetTagForHTTPFlowRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetTagForHTTPFlowRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Hash, 2, type: :string)
  field(:Tags, 3, repeated: true, type: :string)
  field(:CheckTags, 4, repeated: true, type: ExYak.Generated.Ypb.CheckSetTagsHTTPFlow)
end

defmodule ExYak.Generated.Ypb.CheckSetTagsHTTPFlow do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CheckSetTagsHTTPFlow",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Hash, 2, type: :string)
  field(:Tags, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.RequireICMPRandomLengthResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RequireICMPRandomLengthResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Length, 1, type: :int32)
  field(:ExternalHost, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.RandomPortTriggerNotification do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RandomPortTriggerNotification",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RemoteAddr, 1, type: :string)
  field(:RemoteIP, 2, type: :string)
  field(:RemotePort, 3, type: :int32)
  field(:LocalPort, 4, type: :int32)
  field(:History, 5, repeated: true, type: :string)
  field(:CurrentRemoteCachedConnectionCount, 6, type: :int32)
  field(:LocalPortCachedHistoryConnectionCount, 7, type: :int32)
  field(:TriggerTimestamp, 8, type: :int64)
  field(:Timestamp, 9, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryRandomPortTriggerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryRandomPortTriggerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.RandomPortInfo do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RandomPortInfo",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:Addr, 2, type: :string)
  field(:Port, 3, type: :int32)
end

defmodule ExYak.Generated.Ypb.DeleteHistoryHTTPFuzzerTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteHistoryHTTPFuzzerTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int32)
  field(:WebFuzzerIndex, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.RiskTableStats do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RiskTableStats",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LatestCreatedAtTimestamp, 1, type: :int64)
  field(:RiskTypeStats, 2, type: ExYak.Generated.Ypb.Fields)
  field(:RiskLevelStats, 3, type: ExYak.Generated.Ypb.Fields)
end

defmodule ExYak.Generated.Ypb.MITMCert do
  @moduledoc false

  use Protobuf, full_name: "ypb.MITMCert", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:CaCerts, 1, type: :bytes)
  field(:LocalFile, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.FieldName do
  @moduledoc false

  use Protobuf, full_name: "ypb.FieldName", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Verbose, 2, type: :string)
  field(:Total, 3, type: :int32)
  field(:Delta, 4, type: :int32)
end

defmodule ExYak.Generated.Ypb.Fields do
  @moduledoc false

  use Protobuf, full_name: "ypb.Fields", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Values, 1, repeated: true, type: ExYak.Generated.Ypb.FieldName)
end

defmodule ExYak.Generated.Ypb.YsoOption do
  @moduledoc false

  use Protobuf, full_name: "ypb.YsoOption", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
  field(:NameVerbose, 2, type: :string)
  field(:Help, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.YsoOptionsWithVerbose do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoOptionsWithVerbose",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Options, 1, repeated: true, type: ExYak.Generated.Ypb.YsoOption)
end

defmodule ExYak.Generated.Ypb.YsoOptions do
  @moduledoc false

  use Protobuf, full_name: "ypb.YsoOptions", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Names, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.YsoClassGeneraterOptionsWithVerbose.BindOptionsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoClassGeneraterOptionsWithVerbose.BindOptionsEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: ExYak.Generated.Ypb.YsoClassOptionsResponseWithVerbose)
end

defmodule ExYak.Generated.Ypb.YsoClassGeneraterOptionsWithVerbose do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoClassGeneraterOptionsWithVerbose",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:KeyVerbose, 2, type: :string)
  field(:Help, 3, type: :string)
  field(:Value, 4, type: :string)
  field(:Type, 5, type: :string)

  field(:BindOptions, 6,
    repeated: true,
    type: ExYak.Generated.Ypb.YsoClassGeneraterOptionsWithVerbose.BindOptionsEntry,
    map: true
  )
end

defmodule ExYak.Generated.Ypb.YsoClassOptionsResponseWithVerbose do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoClassOptionsResponseWithVerbose",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Options, 1,
    repeated: true,
    type: ExYak.Generated.Ypb.YsoClassGeneraterOptionsWithVerbose
  )
end

defmodule ExYak.Generated.Ypb.YsoClassGeneraterOptions do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoClassGeneraterOptions",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :string)
  field(:Type, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.YsoClassOptionsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoClassOptionsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Options, 1, repeated: true, type: ExYak.Generated.Ypb.YsoClassGeneraterOptions)
end

defmodule ExYak.Generated.Ypb.YsoOptionsRequerstWithVerbose do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoOptionsRequerstWithVerbose",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Gadget, 1, type: :string)
  field(:Class, 2, type: :string)

  field(:Options, 3,
    repeated: true,
    type: ExYak.Generated.Ypb.YsoClassGeneraterOptionsWithVerbose
  )
end

defmodule ExYak.Generated.Ypb.YsoOptionsRequerst do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoOptionsRequerst",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Gadget, 1, type: :string)
  field(:Class, 2, type: :string)
  field(:Options, 3, repeated: true, type: ExYak.Generated.Ypb.YsoClassGeneraterOptions)
end

defmodule ExYak.Generated.Ypb.YsoBytesObject do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoBytesObject",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.YsoDumpResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoDumpResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.YsoCodeResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoCodeResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Code, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.YsoBytesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YsoBytesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FileName, 1, type: :string)
  field(:Bytes, 2, type: :bytes)
end

defmodule ExYak.Generated.Ypb.BytesToBase64Request do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.BytesToBase64Request",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Bytes, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.BytesToBase64Response do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.BytesToBase64Response",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Base64, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryICMPTriggerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryICMPTriggerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Length, 1, type: :int32)
end

defmodule ExYak.Generated.Ypb.QueryICMPTriggerResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryICMPTriggerResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Notification, 1, repeated: true, type: ExYak.Generated.Ypb.ICMPTriggerNotification)
end

defmodule ExYak.Generated.Ypb.QuerySupportedDnsLogPlatformsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySupportedDnsLogPlatformsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Platforms, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.ICMPTriggerNotification do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ICMPTriggerNotification",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Size, 1, type: :int32)
  field(:CurrentRemoteAddr, 2, type: :string)
  field(:Histories, 3, repeated: true, type: :string)
  field(:CurrentRemoteCachedConnectionCount, 4, type: :int32)
  field(:SizedCachedHistoryConnectionCount, 5, type: :int32)
  field(:TriggerTimestamp, 7, type: :int64)
  field(:Timestamp, 8, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetHistoryHTTPFuzzerTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetHistoryHTTPFuzzerTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int32)
end

defmodule ExYak.Generated.Ypb.HistoryHTTPFuzzerTaskDetail do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HistoryHTTPFuzzerTaskDetail",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:BasicInfo, 1, type: ExYak.Generated.Ypb.HistoryHTTPFuzzerTask)
  field(:OriginRequest, 2, type: ExYak.Generated.Ypb.FuzzerRequest)
end

defmodule ExYak.Generated.Ypb.HistoryHTTPFuzzerTask do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HistoryHTTPFuzzerTask",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int32)
  field(:CreatedAt, 2, type: :int64)
  field(:HTTPFlowTotal, 3, type: :int32)
  field(:HTTPFlowSuccessCount, 4, type: :int32)
  field(:HTTPFlowFailedCount, 5, type: :int32)
  field(:Host, 6, type: :string)
  field(:Port, 7, type: :int32)
end

defmodule ExYak.Generated.Ypb.HistoryHTTPFuzzerTasks do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HistoryHTTPFuzzerTasks",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Tasks, 1, repeated: true, type: ExYak.Generated.Ypb.HistoryHTTPFuzzerTask)
end

defmodule ExYak.Generated.Ypb.HistoryHTTPFuzzerTasksResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HistoryHTTPFuzzerTasksResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.HistoryHTTPFuzzerTaskDetail)
  field(:Total, 2, type: :int64)
  field(:TotalPage, 3, type: :int64)
  field(:Pagination, 4, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryHistoryHTTPFuzzerTaskExParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHistoryHTTPFuzzerTaskExParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Keyword, 2, type: :string)
  field(:FuzzerTabIndex, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ExecutePacketYakScriptParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecutePacketYakScriptParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptName, 1, type: :string)
  field(:IsHttps, 2, type: :bool)
  field(:Request, 3, type: :bytes)
  field(:Response, 4, type: :bytes)
end

defmodule ExYak.Generated.Ypb.ExecuteBatchPacketYakScriptParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecuteBatchPacketYakScriptParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptName, 1, repeated: true, type: :string)
  field(:IsHttps, 2, type: :bool)
  field(:Request, 3, type: :bytes)
  field(:Response, 4, type: :bytes)
  field(:Concurrent, 5, type: :int32)
  field(:PerTaskTimeout, 6, type: :double)
end

defmodule ExYak.Generated.Ypb.WebShell.HeadersEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WebShell.HeadersEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.WebShell.PostsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WebShell.PostsEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.WebShell do
  @moduledoc false

  use Protobuf, full_name: "ypb.WebShell", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Url, 2, type: :string)
  field(:Pass, 3, type: :string)
  field(:SecretKey, 4, type: :string)
  field(:EncMode, 5, type: :string)
  field(:Charset, 6, type: :string)
  field(:ShellType, 7, type: :string)
  field(:ShellScript, 8, type: :string)
  field(:Status, 9, type: :bool)
  field(:Tag, 10, type: :string)
  field(:Proxy, 11, type: :string)
  field(:Headers, 12, repeated: true, type: ExYak.Generated.Ypb.WebShell.HeadersEntry, map: true)
  field(:Remark, 13, type: :string)
  field(:CreatedAt, 14, type: :int64)
  field(:UpdatedAt, 15, type: :int64)
  field(:PacketCodecName, 16, type: :string)
  field(:PayloadCodecName, 17, type: :string)
  field(:Posts, 18, repeated: true, type: ExYak.Generated.Ypb.WebShell.PostsEntry, map: true)
  field(:ShellOptions, 19, type: ExYak.Generated.Ypb.ShellOptions)
  field(:Os, 20, type: :string)
  field(:ResDecMOde, 21, type: :string)
end

defmodule ExYak.Generated.Ypb.ShellGenerate do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ShellGenerate",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:EncMode, 1, type: ExYak.Generated.Ypb.EncMode, enum: true)
  field(:Script, 2, type: ExYak.Generated.Ypb.ShellScript, enum: true)
  field(:Pass, 3, type: :string)
  field(:Confuse, 4, type: :bool)
  field(:IsSession, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.ShellOptions do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ShellOptions",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RetryCount, 1, type: :int64)
  field(:Timeout, 2, type: :int64)
  field(:BlockSize, 3, type: :int64)
  field(:MaxSize, 4, type: :int64)
  field(:UpdateTime, 5, type: :int64)
  field(:IsSession, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.WebShellRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WebShellRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.WebShellResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WebShellResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:State, 1, type: :bool)
  field(:Data, 2, type: :bytes)
end

defmodule ExYak.Generated.Ypb.QueryWebShellsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryWebShellsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Tag, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryWebShellsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryWebShellsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.WebShell)
end

defmodule ExYak.Generated.Ypb.UpdateWebShellRequest.HeadersEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateWebShellRequest.HeadersEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateWebShellRequest.PostsEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateWebShellRequest.PostsEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateWebShellRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateWebShellRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Url, 2, type: :string)
  field(:Pass, 3, type: :string)
  field(:SecretKey, 4, type: :string)
  field(:EncMode, 5, type: :string)
  field(:Charset, 6, type: :string)
  field(:ShellType, 7, type: :string)
  field(:ShellScript, 8, type: :string)
  field(:Tag, 10, type: :string)
  field(:ShellOptions, 11, type: ExYak.Generated.Ypb.ShellOptions)
  field(:Os, 12, type: :string)
  field(:ResDataMOde, 13, type: :string)

  field(:Headers, 14,
    repeated: true,
    type: ExYak.Generated.Ypb.UpdateWebShellRequest.HeadersEntry,
    map: true
  )

  field(:Posts, 15,
    repeated: true,
    type: ExYak.Generated.Ypb.UpdateWebShellRequest.PostsEntry,
    map: true
  )
end

defmodule ExYak.Generated.Ypb.DeleteWebShellRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteWebShellRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Ids, 2, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.YakDNSLogBridgeAddr do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakDNSLogBridgeAddr",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DNSLogAddr, 1, type: :string)
  field(:DNSLogAddrSecret, 2, type: :string)
  field(:DNSMode, 3, type: :string)
  field(:UseLocal, 4, type: :bool)
  field(:UseRemote, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.RequireDNSLogDomainByScriptRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RequireDNSLogDomainByScriptRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:ScriptName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryDNSLogByTokenRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryDNSLogByTokenRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:DNSLogAddr, 2, type: :string)
  field(:DNSMode, 3, type: :string)
  field(:UseLocal, 4, type: :bool)
  field(:UseRemote, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryDNSLogByTokenResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryDNSLogByTokenResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Events, 1, repeated: true, type: ExYak.Generated.Ypb.DNSLogEvent)
end

defmodule ExYak.Generated.Ypb.DNSLogEvent do
  @moduledoc false

  use Protobuf, full_name: "ypb.DNSLogEvent", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:DNSType, 1, type: :string)
  field(:Token, 2, type: :string)
  field(:Domain, 3, type: :string)
  field(:RemoteAddr, 4, type: :string)
  field(:RemoteIP, 5, type: :string)
  field(:RemotePort, 6, type: :int32)
  field(:Raw, 7, type: :bytes)
  field(:Timestamp, 8, type: :int64)
end

defmodule ExYak.Generated.Ypb.DNSLogRootDomain do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DNSLogRootDomain",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Domain, 1, type: :string)
  field(:Token, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetGlobalReverseServerResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetGlobalReverseServerResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:PublicReverseIP, 1, type: :string)
  field(:PublicReversePort, 2, type: :int32)
  field(:LocalReverseAddr, 3, type: :string)
  field(:LocalReversePort, 4, type: :int32)
end

defmodule ExYak.Generated.Ypb.AvailableLocalAddrResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AvailableLocalAddrResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Interfaces, 1, repeated: true, type: ExYak.Generated.Ypb.NetInterface)
end

defmodule ExYak.Generated.Ypb.NetInterface do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.NetInterface",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Addr, 2, type: :string)
  field(:IP, 3, type: :string)
  field(:Description, 4, type: :string)
  field(:IsIpv4, 5, type: :bool)
  field(:IsIpv6, 6, type: :bool)
  field(:NetInterfaceName, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.ConfigGlobalReverseParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ConfigGlobalReverseParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ConnectParams, 1, type: ExYak.Generated.Ypb.GetTunnelServerExternalIPParams)
  field(:LocalAddr, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteRiskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteRiskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Hash, 2, type: :string)
  field(:Ids, 4, repeated: true, type: :int64)
  field(:Filter, 3, type: ExYak.Generated.Ypb.QueryRisksRequest)
  field(:DeleteAll, 5, type: :bool)
  field(:DeleteRepetition, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryRiskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryRiskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Hash, 2, type: :string)
  field(:Ids, 4, repeated: true, type: :int64)
  field(:Filter, 3, type: ExYak.Generated.Ypb.QueryRisksRequest)
end

defmodule ExYak.Generated.Ypb.PacketPair do
  @moduledoc false

  use Protobuf, full_name: "ypb.PacketPair", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:HttpflowId, 1, type: :int64)
  field(:Url, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.Risk do
  @moduledoc false

  use Protobuf, full_name: "ypb.Risk", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Hash, 1, type: :string)
  field(:IP, 2, type: :string)
  field(:Url, 3, type: :string)
  field(:Port, 4, type: :int32)
  field(:Host, 5, type: :string)
  field(:Title, 6, type: :string)
  field(:TitleVerbose, 7, type: :string)
  field(:RiskType, 8, type: :string)
  field(:RiskTypeVerbose, 9, type: :string)
  field(:Parameter, 10, type: :string)
  field(:Payload, 11, type: :string)
  field(:Details, 12, type: :string)
  field(:FromYakScript, 13, type: :string)
  field(:YakScriptUUID, 29, type: :string)
  field(:WaitingVerified, 14, type: :bool)
  field(:ReverseToken, 15, type: :string)
  field(:Id, 18, type: :int64)
  field(:CreatedAt, 16, type: :int64)
  field(:UpdatedAt, 17, type: :int64)
  field(:Severity, 19, type: :string)
  field(:Request, 20, type: :bytes)
  field(:Response, 21, type: :bytes)
  field(:RuntimeId, 22, type: :string)
  field(:CVE, 23, type: :string)
  field(:Description, 24, type: :string)
  field(:Solution, 25, type: :string)
  field(:TaskName, 26, type: :string)
  field(:Tags, 27, type: :string)
  field(:IsRead, 28, type: :bool)
  field(:ResultID, 30, type: :uint64)
  field(:SyntaxFlowVariable, 31, type: :string)
  field(:ProgramName, 32, type: :string)
  field(:IsPotential, 33, type: :bool)
  field(:PacketPairs, 34, repeated: true, type: ExYak.Generated.Ypb.PacketPair)
end

defmodule ExYak.Generated.Ypb.QueryRisksRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryRisksRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Search, 2, type: :string)
  field(:Network, 3, type: :string)
  field(:Ports, 4, type: :string)
  field(:RiskType, 5, type: :string)
  field(:Token, 6, type: :string)
  field(:WaitingVerified, 7, type: :bool)
  field(:Severity, 8, type: :string)
  field(:FromId, 9, type: :int64)
  field(:BeforeCreatedAt, 17, type: :int64)
  field(:AfterCreatedAt, 18, type: :int64)
  field(:UntilId, 10, type: :int64)
  field(:Tags, 11, type: :string)
  field(:IsRead, 12, type: :string)
  field(:Title, 13, type: :string)
  field(:Ids, 14, repeated: true, type: :int64)
  field(:RuntimeId, 15, type: :string)
  field(:RuntimeIds, 19, repeated: true, type: :string)
  field(:SSAProgramNames, 16, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryRisksResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryRisksResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.Risk)
end

defmodule ExYak.Generated.Ypb.QueryNewRiskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryNewRiskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:AfterId, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryNewRiskResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryNewRiskResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.NewRisk)
  field(:NewRiskTotal, 2, type: :int64)
  field(:Total, 3, type: :int64)
  field(:Unread, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryRiskTagsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryRiskTagsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RiskTags, 1, repeated: true, type: ExYak.Generated.Ypb.FieldGroup)
end

defmodule ExYak.Generated.Ypb.RiskFieldGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RiskFieldGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RiskIPGroup, 1, repeated: true, type: ExYak.Generated.Ypb.FieldGroup)
  field(:RiskLevelGroup, 2, repeated: true, type: ExYak.Generated.Ypb.FieldName)
  field(:RiskTypeGroup, 3, repeated: true, type: ExYak.Generated.Ypb.FieldName)
end

defmodule ExYak.Generated.Ypb.FieldGroup do
  @moduledoc false

  use Protobuf, full_name: "ypb.FieldGroup", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Total, 2, type: :int32)
end

defmodule ExYak.Generated.Ypb.NewRisk do
  @moduledoc false

  use Protobuf, full_name: "ypb.NewRisk", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Title, 1, type: :string)
  field(:Id, 2, type: :int64)
  field(:CreatedAt, 3, type: :int64)
  field(:UpdatedAt, 4, type: :int64)
  field(:Verbose, 5, type: :string)
  field(:TitleVerbose, 6, type: :string)
  field(:IsRead, 7, type: :bool)
end

defmodule ExYak.Generated.Ypb.NewRiskReadRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.NewRiskReadRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:AfterId, 1, type: :int64)
  field(:Ids, 2, repeated: true, type: :int64)
  field(:Filter, 3, type: ExYak.Generated.Ypb.QueryRisksRequest)
end

defmodule ExYak.Generated.Ypb.UploadRiskToOnlineRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UploadRiskToOnlineRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:ProjectName, 2, type: :string)
  field(:Hash, 3, repeated: true, type: :string)
  field(:ExternalModule, 4, type: :string)
  field(:ExternalProjectCode, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.SetTagForRiskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetTagForRiskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Hash, 2, type: :string)
  field(:Tags, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.VerifyTunnelServerDomainParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.VerifyTunnelServerDomainParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ConnectParams, 1, type: ExYak.Generated.Ypb.GetTunnelServerExternalIPParams)
  field(:Domain, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.VerifyTunnelServerDomainResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.VerifyTunnelServerDomainResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Domain, 1, type: :string)
  field(:Ok, 2, type: :bool)
  field(:Reason, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GetTunnelServerExternalIPParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetTunnelServerExternalIPParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Addr, 1, type: :string)
  field(:Secret, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetTunnelServerExternalIPResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetTunnelServerExternalIPResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IP, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.StartFacadesParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartFacadesParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LocalFacadeHost, 41, type: :string)
  field(:LocalFacadePort, 42, type: :int32)
  field(:EnableDNSLogServer, 3, type: :bool)
  field(:DNSLogLocalPort, 4, type: :int32)
  field(:ConnectParam, 5, type: ExYak.Generated.Ypb.GetTunnelServerExternalIPParams)
  field(:FacadeRemotePort, 16, type: :int32)
  field(:DNSLogRemotePort, 7, type: :int32)
  field(:ExternalDomain, 8, type: :string)
  field(:Verify, 9, type: :bool)
end

defmodule ExYak.Generated.Ypb.ApplyClassToFacadesParamsWithVerbose do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ApplyClassToFacadesParamsWithVerbose",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GenerateClassParams, 1, type: ExYak.Generated.Ypb.YsoOptionsRequerstWithVerbose)
  field(:Token, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ApplyClassToFacadesParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ApplyClassToFacadesParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GenerateClassParams, 1, type: ExYak.Generated.Ypb.YsoOptionsRequerst)
  field(:Token, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.StartFacadesWithYsoParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartFacadesWithYsoParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsRemote, 1, type: :bool)
  field(:ReversePort, 2, type: :int32)
  field(:ReverseHost, 4, type: :string)
  field(:Token, 5, type: :string)
  field(:BridgeParam, 6, type: ExYak.Generated.Ypb.GetTunnelServerExternalIPParams)
  field(:GenerateClassParams, 7, type: ExYak.Generated.Ypb.YsoOptionsRequerst)
end

defmodule ExYak.Generated.Ypb.Tree do
  @moduledoc false

  use Protobuf, full_name: "ypb.Tree", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Data, 2, type: :string)
  field(:Children, 3, repeated: true, type: ExYak.Generated.Ypb.Tree)
end

defmodule ExYak.Generated.Ypb.GetAvailableBruteTypesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAvailableBruteTypesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Types, 1, repeated: true, type: :string)
  field(:TypesWithChild, 2, repeated: true, type: ExYak.Generated.Ypb.Tree)
end

defmodule ExYak.Generated.Ypb.StartBruteParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartBruteParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Targets, 2, type: :string)
  field(:TargetFile, 3, type: :string)
  field(:ReplaceDefaultUsernameDict, 28, type: :bool)
  field(:ReplaceDefaultPasswordDict, 29, type: :bool)
  field(:Usernames, 4, repeated: true, type: :string)
  field(:UsernameFile, 24, type: :string)
  field(:Passwords, 5, repeated: true, type: :string)
  field(:PasswordFile, 25, type: :string)
  field(:Prefix, 6, repeated: true, type: :string)
  field(:Timeout, 7, type: :float)
  field(:Concurrent, 8, type: :int64)
  field(:Retry, 9, type: :int64)
  field(:TargetTaskConcurrent, 10, type: :int64)
  field(:OkToStop, 11, type: :bool)
  field(:DelayMin, 12, type: :int64)
  field(:DelayMax, 13, type: :int64)
  field(:PluginScriptName, 14, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPRequestMutateParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPRequestMutateParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Request, 1, type: :bytes)
  field(:FuzzMethods, 2, repeated: true, type: :string)
  field(:ChunkEncode, 3, type: :bool)
  field(:UploadEncode, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.HTTPResponseMutateParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPResponseMutateParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Response, 2, type: :bytes)
end

defmodule ExYak.Generated.Ypb.MutateResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MutateResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Result, 1, type: :bytes)
  field(:ExtraResults, 2, repeated: true, type: :bytes)
end

defmodule ExYak.Generated.Ypb.QueryHostsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHostsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:DomainKeyword, 2, type: :string)
  field(:Network, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteHostsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteHostsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeleteAll, 1, type: :bool)
  field(:DomainKeyword, 2, type: :string)
  field(:Network, 3, type: :string)
  field(:ID, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryHostsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHostsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.Host)
end

defmodule ExYak.Generated.Ypb.QueryDomainsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryDomainsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Network, 2, type: :string)
  field(:DomainKeyword, 3, type: :string)
  field(:Title, 4, type: :string)
  field(:All, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.DeleteDomainsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteDomainsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeleteAll, 1, type: :bool)
  field(:DomainKeyword, 2, type: :string)
  field(:Network, 3, type: :string)
  field(:ID, 4, type: :int64)
  field(:Filter, 5, type: ExYak.Generated.Ypb.QueryDomainsRequest)
  field(:IDs, 6, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryDomainsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryDomainsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.Domain)
end

defmodule ExYak.Generated.Ypb.Domain do
  @moduledoc false

  use Protobuf, full_name: "ypb.Domain", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:DomainName, 2, type: :string)
  field(:IPAddr, 3, type: :string)
  field(:HTTPTitle, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryPortsGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPortsGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:PortsGroupList, 1, repeated: true, type: ExYak.Generated.Ypb.PortsGroup)
end

defmodule ExYak.Generated.Ypb.PortsGroup do
  @moduledoc false

  use Protobuf, full_name: "ypb.PortsGroup", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:GroupName, 1, type: :string)
  field(:GroupLists, 2, repeated: true, type: ExYak.Generated.Ypb.GroupList)
end

defmodule ExYak.Generated.Ypb.GroupList do
  @moduledoc false

  use Protobuf, full_name: "ypb.GroupList", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:ServiceType, 1, type: :string)
  field(:ShowServiceType, 2, type: :string)
  field(:Total, 3, type: :int32)
end

defmodule ExYak.Generated.Ypb.Host do
  @moduledoc false

  use Protobuf, full_name: "ypb.Host", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:IP, 2, type: :string)
  field(:IPInteger, 3, type: :int64)
  field(:IsInPublicNet, 4, type: :bool)
  field(:Domains, 5, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadReportRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadReportRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FileData, 1, type: :string)
  field(:FileName, 2, type: :string)
  field(:FileDir, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteYakScriptExecResultRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteYakScriptExecResultRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, repeated: true, type: :int64)
  field(:YakScriptName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.YakScriptNames do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakScriptNames",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptNames, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptExecResultRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptExecResultRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:YakScriptName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptExecResultResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptExecResultResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.ExecResult)
end

defmodule ExYak.Generated.Ypb.GenerateWebsiteTreeResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateWebsiteTreeResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TreeDataJson, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.GenerateWebsiteTreeRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateWebsiteTreeRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Targets, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.StartBasicCrawlerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartBasicCrawlerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Targets, 1, type: :string)
  field(:TargetsFile, 2, type: :string)
  field(:MaxDepth, 3, type: :string)
  field(:MaxCountOfLinks, 4, type: :string)
  field(:MaxCountOfRequest, 5, type: :string)
  field(:DisallowSuffix, 6, type: :string)
  field(:StartFromParentPath, 7, type: :string)
  field(:MaxRetryTimes, 8, type: :string)
  field(:AllowMethods, 9, type: :string)
  field(:AllowDomains, 10, type: :string)
  field(:ForbiddenDomain, 11, type: :string)
  field(:AllowUrlRegexp, 12, type: :string)
  field(:ForbiddenUrlRegexp, 13, type: :string)
  field(:UserAgent, 14, type: :string)
  field(:BasicAuth, 15, type: :string)
  field(:BasicAuthUsername, 16, type: :string)
  field(:BasicAuthPassword, 17, type: :string)
  field(:Proxies, 18, repeated: true, type: :string)
  field(:Concurrent, 19, type: :int64)
  field(:MaxRedirectTimes, 20, type: :int64)
  field(:ConnectTimeoutSeconds, 21, type: :int64)
  field(:ResponseTimeoutSeconds, 22, type: :int64)
  field(:Headers, 23, repeated: true, type: ExYak.Generated.Ypb.HTTPHeader)
  field(:Cookies, 24, repeated: true, type: ExYak.Generated.Ypb.HTTPCookie)
end

defmodule ExYak.Generated.Ypb.HTTPCookieSetting do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPCookieSetting",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :string)
  field(:Path, 3, type: :string)
  field(:Domain, 4, type: :string)
  field(:Expires, 5, type: :int64)
  field(:MaxAge, 6, type: :int64)
  field(:Secure, 7, type: :bool)
  field(:HttpOnly, 8, type: :bool)
  field(:SameSiteMode, 9, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPCookie do
  @moduledoc false

  use Protobuf, full_name: "ypb.HTTPCookie", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :string)
  field(:AllowOverride, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExportYakScriptRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportYakScriptRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptId, 1, type: :int64)
  field(:OutputDir, 2, type: :string)
  field(:OutputPluginDir, 3, type: :string)
  field(:YakScriptIds, 4, repeated: true, type: :int64)
  field(:All, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExportYakScriptStreamRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportYakScriptStreamRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.QueryYakScriptRequest)
  field(:OutputFilename, 2, type: :string)
  field(:Password, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportYakScriptStreamRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportYakScriptStreamRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
  field(:Password, 2, type: :string)
  field(:Filename, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportYakScriptResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportYakScriptResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OutputDir, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetMarkdownDocumentResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetMarkdownDocumentResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Script, 1, type: ExYak.Generated.Ypb.YakScript)
  field(:Markdown, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetMarkdownDocumentRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetMarkdownDocumentRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptName, 1, type: :string)
  field(:YakScriptId, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.SaveMarkdownDocumentRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveMarkdownDocumentRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptName, 1, type: :string)
  field(:YakScriptId, 2, type: :int64)
  field(:Markdown, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GroupNames do
  @moduledoc false

  use Protobuf, full_name: "ypb.GroupNames", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Groups, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryGroupsByYakScriptIdRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryGroupsByYakScriptIdRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptId, 1, type: :int64)
  field(:Mode, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.MenuItem do
  @moduledoc false

  use Protobuf, full_name: "ypb.MenuItem", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Group, 1, type: :string)
  field(:Verbose, 2, type: :string)
  field(:YakScriptId, 3, type: :int64)
  field(:Query, 4, type: ExYak.Generated.Ypb.BatchExecutionPluginFilter)
  field(:MenuItemId, 5, type: :uint64)
  field(:GroupSort, 6, type: :int64)
  field(:YakScriptName, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.BatchExecutionPluginFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.BatchExecutionPluginFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:type, 1, type: :string)
  field(:tags, 2, type: :string)
  field(:include, 3, repeated: true, type: :string)
  field(:exclude, 4, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.MenuItemGroup do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MenuItemGroup",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
  field(:Items, 2, repeated: true, type: ExYak.Generated.Ypb.MenuItem)
  field(:MenuSort, 3, type: :int64)
  field(:Mode, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.GetMenuItemByIdRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetMenuItemByIdRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :uint64)
end

defmodule ExYak.Generated.Ypb.MenuByGroup do
  @moduledoc false

  use Protobuf, full_name: "ypb.MenuByGroup", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Groups, 1, repeated: true, type: ExYak.Generated.Ypb.MenuItemGroup)
end

defmodule ExYak.Generated.Ypb.YakScriptIsInMenuRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakScriptIsInMenuRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
  field(:YakScriptId, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.RemoveFromMenuRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RemoveFromMenuRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptId, 1, type: :int64)
  field(:Group, 2, type: :string)
  field(:Mode, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.AddToMenuRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AddToMenuRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptId, 1, type: :int64)
  field(:Group, 2, type: :string)
  field(:Verbose, 3, type: :string)
  field(:Mode, 4, type: :string)
  field(:MenuSort, 5, type: :int64)
  field(:GroupSort, 6, type: :int64)
end

defmodule ExYak.Generated.Ypb.AddMenuRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AddMenuRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.MenuItemGroup)
end

defmodule ExYak.Generated.Ypb.QueryAllMenuItemRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAllMenuItemRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Mode, 1, type: :string)
  field(:Group, 2, type: :string)
  field(:Verbose, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportMenuItemRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportMenuItemRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RawJson, 1, type: :string)
  field(:JsonFileName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportMenuItemResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportMenuItemResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RawJson, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.AddToNavigationRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AddToNavigationRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.NavigationList)
end

defmodule ExYak.Generated.Ypb.NavigationList do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.NavigationList",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
  field(:Items, 2, repeated: true, type: ExYak.Generated.Ypb.NavigationItem)
  field(:GroupSort, 3, type: :int64)
  field(:Mode, 4, type: :string)
  field(:GroupLabel, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.NavigationItem do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.NavigationItem",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptId, 1, type: :int64)
  field(:Group, 2, type: :string)
  field(:Mode, 3, type: :string)
  field(:VerboseSort, 4, type: :int64)
  field(:GroupSort, 5, type: :int64)
  field(:Route, 6, type: :string)
  field(:YakScriptName, 7, type: :string)
  field(:Verbose, 8, type: :string)
  field(:VerboseLabel, 9, type: :string)
  field(:GroupLabel, 10, type: :string)
  field(:HeadImg, 11, type: :string)
end

defmodule ExYak.Generated.Ypb.GetAllNavigationRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllNavigationRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Mode, 1, type: :string)
  field(:Group, 2, type: :string)
  field(:YakScriptName, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GetAllNavigationItemResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllNavigationItemResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.NavigationList)
end

defmodule ExYak.Generated.Ypb.AddOneNavigationRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AddOneNavigationRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptName, 1, type: :string)
  field(:Group, 2, type: :string)
  field(:Verbose, 3, type: :string)
  field(:Mode, 4, type: :string)
  field(:VerboseSort, 5, type: :int64)
  field(:GroupSort, 6, type: :int64)
  field(:GroupLabel, 7, type: :string)
  field(:VerboseLabel, 8, type: :string)
  field(:Route, 9, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryNavigationGroupsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryNavigationGroupsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptName, 1, type: :string)
  field(:Mode, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateFromYakitResourceRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateFromYakitResourceRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Proxy, 1, type: :string)
  field(:BaseSourceUrl, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateFromGithubRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateFromGithubRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Proxy, 1, type: :string)
  field(:GithubUrl, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.SimpleScript do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SimpleScript",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Content, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.LastRecord do
  @moduledoc false

  use Protobuf, full_name: "ypb.LastRecord", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:LastRecordPtr, 1, type: :int64)
  field(:Percent, 2, type: :double)
  field(:YakScriptOnlineGroup, 3, type: :string)
  field(:ExtraInfo, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.RecordPortScanRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RecordPortScanRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LastRecord, 1, type: ExYak.Generated.Ypb.LastRecord)
  field(:StartBruteParams, 3, type: ExYak.Generated.Ypb.StartBruteParams)
  field(:PortScanRequest, 2, type: ExYak.Generated.Ypb.PortScanRequest)
  field(:RuntimeId, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.CreatReportRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreatReportRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ReportName, 1, type: :string)
  field(:RuntimeId, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.PortScanRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PortScanRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Targets, 1, type: :string)
  field(:Ports, 2, type: :string)
  field(:Mode, 3, type: :string)
  field(:Proto, 4, repeated: true, type: :string)
  field(:Concurrent, 5, type: :int64)
  field(:Active, 6, type: :bool)
  field(:FingerprintMode, 7, type: :string)
  field(:SaveToDB, 8, type: :bool)
  field(:SaveClosedPorts, 9, type: :bool)
  field(:TargetsFile, 10, type: :string)
  field(:ScriptNames, 11, repeated: true, type: :string)
  field(:Proxy, 12, repeated: true, type: :string)
  field(:ProbeTimeout, 13, type: :double)
  field(:ProbeMax, 14, type: :int32)
  field(:EnableCClassScan, 15, type: :bool)
  field(:SkippedHostAliveScan, 16, type: :bool)
  field(:HostAliveTimeout, 17, type: :double)
  field(:HostAliveConcurrent, 18, type: :int32)
  field(:HostAlivePorts, 19, type: :string)
  field(:ExcludeHosts, 20, type: :string)
  field(:ExcludePorts, 21, type: :string)
  field(:EnableBasicCrawler, 22, type: :bool)
  field(:BasicCrawlerRequestMax, 23, type: :int64)
  field(:SynConcurrent, 24, type: :int64)
  field(:TaskName, 25, type: :string)
  field(:EnableBrute, 26, type: :bool)
  field(:SynScanNetInterface, 27, type: :string)
  field(:LinkPluginConfig, 28, type: ExYak.Generated.Ypb.HybridScanPluginConfig)
  field(:BasicCrawlerEnableJSParser, 29, type: :bool)
  field(:UserFingerprintFiles, 30, repeated: true, type: :string)
  field(:SkipCveBaseLine, 31, type: :bool)
  field(:EnableFingerprintGroup, 32, type: :bool)
  field(:FingerprintGroup, 33, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DeletePortsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeletePortsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Hosts, 1, type: :string)
  field(:Ports, 2, type: :string)
  field(:Id, 3, repeated: true, type: :int64)
  field(:All, 4, type: :bool)
  field(:Ids, 5, repeated: true, type: :int64)
  field(:DeleteAll, 6, type: :bool)
  field(:Filter, 7, type: ExYak.Generated.Ypb.QueryPortsRequest)
end

defmodule ExYak.Generated.Ypb.QueryPortsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPortsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Hosts, 2, type: :string)
  field(:Ports, 3, type: :string)
  field(:Service, 4, type: :string)
  field(:State, 5, type: :string)
  field(:Title, 6, type: :string)
  field(:All, 7, type: :bool)
  field(:Keywords, 8, type: :string)
  field(:TitleEffective, 9, type: :bool)
  field(:ComplexSelect, 10, type: :string)
  field(:Proto, 11, type: :string)
  field(:RuntimeId, 12, type: :string)
  field(:BeforeUpdatedAt, 13, type: :int64)
  field(:AfterUpdatedAt, 14, type: :int64)
  field(:AfterId, 15, type: :int64)
  field(:BeforeId, 16, type: :int64)
  field(:OrderBy, 17, type: :string)
  field(:Order, 18, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryPortsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPortsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.Port)
end

defmodule ExYak.Generated.Ypb.Port do
  @moduledoc false

  use Protobuf, full_name: "ypb.Port", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Host, 1, type: :string)
  field(:IPInteger, 2, type: :int64)
  field(:Port, 3, type: :int64)
  field(:Proto, 4, type: :string)
  field(:ServiceType, 5, type: :string)
  field(:State, 6, type: :string)
  field(:Reason, 7, type: :string)
  field(:Fingerprint, 8, type: :string)
  field(:CPE, 9, repeated: true, type: :string)
  field(:HtmlTitle, 10, type: :string)
  field(:Id, 11, type: :int64)
  field(:CreatedAt, 12, type: :int64)
  field(:UpdatedAt, 13, type: :int64)
  field(:TaskName, 14, type: :string)
end

defmodule ExYak.Generated.Ypb.YakitCompletionRawResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakitCompletionRawResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RawJson, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.GetYakVMBuildInMethodCompletionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetYakVMBuildInMethodCompletionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.SuggestionDescription do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SuggestionDescription",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Label, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:InsertText, 3, type: :string)
  field(:JustAppend, 4, type: :bool)
  field(:DefinitionVerbose, 5, type: :string)
  field(:Kind, 6, type: :string)
  field(:Command, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.MethodSuggestion do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MethodSuggestion",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ExactKeywords, 1, repeated: true, type: :string)
  field(:FuzzKeywords, 2, repeated: true, type: :string)
  field(:Regexp, 3, repeated: true, type: :string)
  field(:Suggestions, 4, repeated: true, type: ExYak.Generated.Ypb.SuggestionDescription)
  field(:Verbose, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.GetYakVMBuildInMethodCompletionResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetYakVMBuildInMethodCompletionResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Suggestions, 1, repeated: true, type: ExYak.Generated.Ypb.MethodSuggestion)
end

defmodule ExYak.Generated.Ypb.RenameRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RenameRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:NewName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.NameRequest do
  @moduledoc false

  use Protobuf, full_name: "ypb.NameRequest", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.PayloadGroupNode do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PayloadGroupNode",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Name, 2, type: :string)
  field(:Number, 3, type: :int64)
  field(:Nodes, 4, repeated: true, type: ExYak.Generated.Ypb.PayloadGroupNode)
end

defmodule ExYak.Generated.Ypb.GetAllPayloadGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllPayloadGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Groups, 1, repeated: true, type: :string)
  field(:Nodes, 2, repeated: true, type: ExYak.Generated.Ypb.PayloadGroupNode)
end

defmodule ExYak.Generated.Ypb.UpdateAllPayloadGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateAllPayloadGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Nodes, 1, repeated: true, type: ExYak.Generated.Ypb.PayloadGroupNode)
end

defmodule ExYak.Generated.Ypb.SavePayloadRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SavePayloadRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsFile, 1, type: :bool)
  field(:Group, 2, type: :string)
  field(:Content, 3, type: :string)
  field(:FileName, 4, repeated: true, type: :string)
  field(:Folder, 5, type: :string)
  field(:IsNew, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.UpdatePayloadRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdatePayloadRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
  field(:OldGroup, 2, type: :string)
  field(:Id, 3, type: :int64)
  field(:Data, 4, type: ExYak.Generated.Ypb.Payload)
end

defmodule ExYak.Generated.Ypb.UpdatePayloadToFileRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdatePayloadToFileRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GroupName, 1, type: :string)
  field(:Content, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.BackUpOrCopyPayloadsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.BackUpOrCopyPayloadsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ids, 1, repeated: true, type: :int64)
  field(:Group, 2, type: :string)
  field(:Folder, 3, type: :string)
  field(:Copy, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.DeletePayloadByGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeletePayloadByGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.DeletePayloadRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeletePayloadRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Ids, 2, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryPayloadFromFileRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPayloadFromFileRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
  field(:Folder, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryPayloadFromFileResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPayloadFromFileResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
  field(:IsBigFile, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryPayloadRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPayloadRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Group, 2, type: :string)
  field(:Keyword, 3, type: :string)
  field(:Folder, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryPayloadResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPayloadResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.Payload)
end

defmodule ExYak.Generated.Ypb.Payload do
  @moduledoc false

  use Protobuf, full_name: "ypb.Payload", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Group, 2, type: :string)
  field(:ContentBytes, 3, type: :bytes)
  field(:Content, 4, type: :string)
  field(:Folder, 5, type: :string)
  field(:HitCount, 6, type: :int64)
  field(:IsFile, 7, type: :bool)
end

defmodule ExYak.Generated.Ypb.GetAllPayloadRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllPayloadRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
  field(:Folder, 2, type: :string)
  field(:SavePath, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GetAllPayloadResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllPayloadResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.Payload)
  field(:Progress, 2, type: :double)
end

defmodule ExYak.Generated.Ypb.GetAllPayloadFromFileResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllPayloadFromFileResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Data, 2, type: :bytes)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Type, 2, type: :string)
  field(:Keyword, 3, type: :string)
  field(:IsHistory, 4, type: :bool)
  field(:IsIgnore, 5, type: :bool)
  field(:IsGeneralModule, 6, type: :bool)
  field(:IsBatch, 7, type: :bool)
  field(:ExcludeNucleiWorkflow, 8, type: :bool)
  field(:ExcludeScriptNames, 9, repeated: true, type: :string)
  field(:IncludedScriptNames, 10, repeated: true, type: :string)
  field(:Tag, 11, repeated: true, type: :string)
  field(:NoResultReturn, 12, type: :bool)
  field(:UserId, 13, type: :int64)
  field(:UserName, 14, type: :string)
  field(:IgnoreGeneralModuleOrder, 15, type: :bool)
  field(:Family, 16, repeated: true, type: :string)
  field(:UUID, 17, type: :string)
  field(:Group, 18, type: ExYak.Generated.Ypb.PluginGroup)
  field(:ExcludeTypes, 19, repeated: true, type: :string)
  field(:IsMITMParamPlugins, 20, type: :int64)
  field(:FieldKeywords, 21, type: :string)
  field(:VectorSearchContent, 22, type: :string)
end

defmodule ExYak.Generated.Ypb.PluginGroup do
  @moduledoc false

  use Protobuf, full_name: "ypb.PluginGroup", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:UnSetGroup, 1, type: :bool)
  field(:Group, 2, repeated: true, type: :string)
  field(:IsPocBuiltIn, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 2, type: :int64)
  field(:Data, 3, repeated: true, type: ExYak.Generated.Ypb.YakScript)
end

defmodule ExYak.Generated.Ypb.YakScriptParam do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakScriptParam",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Field, 1, type: :string)
  field(:DefaultValue, 2, type: :string)
  field(:TypeVerbose, 3, type: :string)
  field(:FieldVerbose, 4, type: :string)
  field(:Help, 5, type: :string)
  field(:Required, 6, type: :bool)
  field(:Group, 7, type: :string)
  field(:ExtraSetting, 8, type: :string)
  field(:MethodType, 9, type: :string)
  field(:JsonSchema, 10, type: :string)
  field(:SuggestionDataExpression, 11, type: :string)
  field(:UISchema, 12, type: :string)
end

defmodule ExYak.Generated.Ypb.YakScript do
  @moduledoc false

  use Protobuf, full_name: "ypb.YakScript", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Content, 2, type: :string)
  field(:Type, 3, type: :string)
  field(:Params, 4, repeated: true, type: ExYak.Generated.Ypb.YakScriptParam)
  field(:CreatedAt, 5, type: :int64)
  field(:ScriptName, 6, type: :string)
  field(:Help, 7, type: :string)
  field(:Level, 8, type: :string)
  field(:Author, 9, type: :string)
  field(:Tags, 10, type: :string)
  field(:IsHistory, 11, type: :bool)
  field(:IsIgnore, 12, type: :bool)
  field(:IsGeneralModule, 13, type: :bool)
  field(:GeneralModuleVerbose, 14, type: :string)
  field(:GeneralModuleKey, 15, type: :string)
  field(:FromGit, 16, type: :string)
  field(:EnablePluginSelector, 17, type: :bool)
  field(:PluginSelectorTypes, 18, type: :string)
  field(:OnlineId, 19, type: :int64)
  field(:UserId, 20, type: :int64)
  field(:OnlineScriptName, 21, type: :string)
  field(:OnlineContributors, 22, type: :string)
  field(:UUID, 23, type: :string)
  field(:OnlineIsPrivate, 24, type: :bool)
  field(:HeadImg, 25, type: :string)
  field(:OnlineBaseUrl, 26, type: :string)
  field(:BaseOnlineId, 27, type: :int64)
  field(:OnlineOfficial, 28, type: :bool)
  field(:OnlineGroup, 29, type: :string)
  field(:IsCorePlugin, 30, type: :bool)
  field(:UpdatedAt, 31, type: :int64)
  field(:RiskType, 32, type: :string)
  field(:RiskDetail, 33, type: ExYak.Generated.Ypb.QueryYakScriptRiskDetailByCWEResponse)
  field(:RiskAnnotation, 34, type: :string)
  field(:CollaboratorInfo, 35, repeated: true, type: ExYak.Generated.Ypb.Collaborator)
  field(:RiskInfo, 36, repeated: true, type: ExYak.Generated.Ypb.YakRiskInfo)
  field(:IsUpdate, 37, type: :bool)
  field(:PluginEnvKey, 38, repeated: true, type: :string)
  field(:SkipUpdate, 39, type: :bool)
  field(:EnableForAI, 40, type: :bool)
  field(:AIDesc, 41, type: :string)
  field(:AIKeywords, 42, type: :string)
  field(:AIUsage, 43, type: :string)
end

defmodule ExYak.Generated.Ypb.Collaborator do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.Collaborator",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:HeadImg, 1, type: :string)
  field(:UserName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.SaveNewYakScriptRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveNewYakScriptRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Content, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Params, 3, repeated: true, type: ExYak.Generated.Ypb.YakScriptParam)
  field(:ScriptName, 4, type: :string)
  field(:Help, 5, type: :string)
  field(:Level, 6, type: :string)
  field(:Tags, 7, type: :string)
  field(:IsHistory, 8, type: :bool)
  field(:IsIgnore, 9, type: :bool)
  field(:IsGeneralModule, 10, type: :bool)
  field(:GeneralModuleVerbose, 11, type: :string)
  field(:GeneralModuleKey, 12, type: :string)
  field(:FromGit, 13, type: :string)
  field(:EnablePluginSelector, 14, type: :bool)
  field(:PluginSelectorTypes, 15, type: :string)
  field(:IsCorePlugin, 16, type: :bool)
  field(:RiskType, 17, type: :string)
  field(:RiskDetail, 18, type: ExYak.Generated.Ypb.QueryYakScriptRiskDetailByCWEResponse)
  field(:RiskAnnotation, 19, type: :string)
  field(:Id, 20, type: :int64)
  field(:RiskInfo, 21, repeated: true, type: ExYak.Generated.Ypb.YakRiskInfo)
  field(:PluginEnvKey, 22, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.SaveYakScriptToOnlineRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveYakScriptToOnlineRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptNames, 1, repeated: true, type: :string)
  field(:Token, 2, type: :string)
  field(:IsPrivate, 3, type: :bool)
  field(:All, 4, type: :bool)
  field(:PluginSupplement, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.SaveYakScriptToOnlineResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveYakScriptToOnlineResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Message, 2, type: :string)
  field(:MessageType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ToOnlineResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ToOnlineResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptName, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportLocalYakScriptRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportLocalYakScriptRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OutputDir, 1, type: :string)
  field(:OutputPluginDir, 2, type: :string)
  field(:YakScriptIds, 3, repeated: true, type: :int64)
  field(:Keywords, 4, type: :string)
  field(:Type, 5, type: :string)
  field(:UserName, 6, type: :string)
  field(:Tags, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportLocalYakScriptResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportLocalYakScriptResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OutputDir, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportYakScriptLocalResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportYakScriptLocalResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OutputDir, 1, type: :string)
  field(:Progress, 2, type: :double)
  field(:Message, 3, type: :string)
  field(:MessageType, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportYakScriptRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportYakScriptRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Dirs, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportYakScriptResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportYakScriptResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Message, 2, type: :string)
  field(:MessageType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.SetYakScriptSkipUpdateRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetYakScriptSkipUpdateRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SkipUpdate, 1, type: :bool)
  field(:Field, 2, type: ExYak.Generated.Ypb.QueryYakScriptRequest)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptSkipUpdateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptSkipUpdateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SkipUpdate, 1, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:All, 1, type: :bool)
  field(:PageId, 2, type: :string)
  field(:IsPocBuiltIn, 3, type: :bool)
  field(:ExcludeType, 4, repeated: true, type: :string)
  field(:IsMITMParamPlugins, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryYakScriptGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryYakScriptGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, repeated: true, type: ExYak.Generated.Ypb.GroupCount)
end

defmodule ExYak.Generated.Ypb.GroupCount do
  @moduledoc false

  use Protobuf, full_name: "ypb.GroupCount", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Value, 1, type: :string)
  field(:Total, 2, type: :int32)
  field(:Default, 3, type: :bool)
  field(:TemporaryId, 5, type: :string)
  field(:IsPocBuiltIn, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.SaveYakScriptGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SaveYakScriptGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.QueryYakScriptRequest)
  field(:SaveGroup, 2, repeated: true, type: :string)
  field(:RemoveGroup, 3, repeated: true, type: :string)
  field(:PageId, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.RenameYakScriptGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RenameYakScriptGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
  field(:NewGroup, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteYakScriptGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteYakScriptGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GetYakScriptGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetYakScriptGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SetGroup, 1, repeated: true, type: :string)
  field(:AllGroup, 2, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.ResetYakScriptGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ResetYakScriptGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.SetGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GroupName, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GetYakScriptTagsAndTypeResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetYakScriptTagsAndTypeResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, repeated: true, type: ExYak.Generated.Ypb.TagsAndType)
  field(:Tag, 2, repeated: true, type: ExYak.Generated.Ypb.TagsAndType)
  field(:Group, 3, repeated: true, type: ExYak.Generated.Ypb.TagsAndType)
end

defmodule ExYak.Generated.Ypb.TagsAndType do
  @moduledoc false

  use Protobuf, full_name: "ypb.TagsAndType", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Value, 1, type: :string)
  field(:Total, 2, type: :int32)
end

defmodule ExYak.Generated.Ypb.SnippetsFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SnippetsFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.SnippetsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SnippetsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Code, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:State, 4, type: :string)
  field(:Level, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.EditSnippetsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.EditSnippetsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Target, 1, type: :string)
  field(:Name, 2, type: :string)
  field(:Code, 3, type: :string)
  field(:Description, 4, type: :string)
  field(:State, 5, type: :string)
  field(:Level, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.QuerySnippetsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySnippetsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SnippetsFilter)
end

defmodule ExYak.Generated.Ypb.SnippetsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SnippetsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Names, 1, repeated: true, type: :string)
  field(:Codes, 2, repeated: true, type: :string)
  field(:Descriptions, 3, repeated: true, type: :string)
  field(:States, 4, repeated: true, type: :string)
  field(:Levels, 5, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.CodecRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CodecRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Text, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Auto, 3, type: :bool)
  field(:Params, 4, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
  field(:ScriptName, 5, type: :string)
  field(:InputBytes, 6, type: :bytes)
end

defmodule ExYak.Generated.Ypb.CodecWork do
  @moduledoc false

  use Protobuf, full_name: "ypb.CodecWork", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:CodecType, 1, type: :string)
  field(:Script, 2, type: :string)
  field(:PluginName, 3, type: :string)
  field(:Params, 5, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
end

defmodule ExYak.Generated.Ypb.CodecRequestFlow do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CodecRequestFlow",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Text, 1, type: :string)
  field(:Auto, 2, type: :bool)
  field(:WorkFlow, 3, repeated: true, type: ExYak.Generated.Ypb.CodecWork)
  field(:InputBytes, 6, type: :bytes)
end

defmodule ExYak.Generated.Ypb.CustomizeCodecFlow do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CustomizeCodecFlow",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FlowName, 1, type: :string)
  field(:WorkFlow, 2, repeated: true, type: ExYak.Generated.Ypb.CodecWork)
  field(:WorkFlowUI, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateCodecFlowRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateCodecFlowRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FlowId, 1, type: :string)
  field(:FlowName, 2, type: :string)
  field(:WorkFlow, 3, repeated: true, type: ExYak.Generated.Ypb.CodecWork)
  field(:WorkFlowUI, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteCodecFlowRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteCodecFlowRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeleteAll, 1, type: :bool)
  field(:FlowName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetCodecFlowResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetCodecFlowResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Flows, 1, repeated: true, type: ExYak.Generated.Ypb.CustomizeCodecFlow)
end

defmodule ExYak.Generated.Ypb.CodecResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CodecResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Result, 1, type: :string)
  field(:RawResult, 2, type: :bytes)
  field(:ResultVerbose, 3, type: :string)
  field(:IsFalseAppearance, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.CodecMethods do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CodecMethods",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Methods, 1, repeated: true, type: ExYak.Generated.Ypb.CodecMethod)
end

defmodule ExYak.Generated.Ypb.CodecMethod do
  @moduledoc false

  use Protobuf, full_name: "ypb.CodecMethod", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Tag, 1, type: :string)
  field(:CodecName, 2, type: :string)
  field(:CodecMethod, 3, type: :string)
  field(:Desc, 4, type: :string)
  field(:Params, 5, repeated: true, type: ExYak.Generated.Ypb.CodecParam)
end

defmodule ExYak.Generated.Ypb.CodecParam do
  @moduledoc false

  use Protobuf, full_name: "ypb.CodecParam", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Options, 3, repeated: true, type: :string)
  field(:Required, 4, type: :bool)
  field(:Desc, 5, type: :string)
  field(:Regex, 6, type: :string)
  field(:Label, 7, type: :string)
  field(:DefaultValue, 8, type: :string)
  field(:Connector, 9, type: ExYak.Generated.Ypb.CodecParam)
end

defmodule ExYak.Generated.Ypb.ExecHistoryRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecHistoryRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:YakScriptId, 3, type: :int64)
  field(:YakScriptName, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.ExecHistoryRecordResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecHistoryRecordResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.ExecHistoryRecord)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.ExecHistoryRecord do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecHistoryRecord",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Script, 1, type: :string)
  field(:ScriptId, 2, type: :string)
  field(:Timestamp, 3, type: :int64)
  field(:DurationMs, 4, type: :int64)
  field(:Params, 5, type: :string)
  field(:Ok, 7, type: :bool)
  field(:Reason, 8, type: :string)
  field(:Id, 9, type: :string)
  field(:Stdout, 10, type: :bytes)
  field(:Stderr, 11, type: :bytes)
  field(:RuntimeId, 12, type: :string)
  field(:FromYakModule, 13, type: :string)
  field(:StdoutLen, 14, type: :int64)
  field(:StderrLen, 15, type: :int64)
  field(:Messages, 16, type: :bytes)
end

defmodule ExYak.Generated.Ypb.StringFuzzerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StringFuzzerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Template, 1, type: :string)
  field(:HotPatchCode, 2, type: :string)
  field(:HotPatchCodeWithParamGetter, 3, type: :string)
  field(:Limit, 4, type: :int64)
  field(:TimeoutSeconds, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.StringFuzzerResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StringFuzzerResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Results, 1, repeated: true, type: :bytes)
end

defmodule ExYak.Generated.Ypb.HTTPRequestAnalysisMaterial do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPRequestAnalysisMaterial",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Request, 1, type: :string)
  field(:IsHTTPS, 2, type: :bool)
  field(:Response, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPRequestParamItem do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPRequestParamItem",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TypePosition, 1, type: :string)
  field(:ParamOriginValue, 2, type: :string)
  field(:ParamName, 3, type: :string)
  field(:TypePositionVerbose, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPRequestAnalysis do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPRequestAnalysis",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Params, 1, repeated: true, type: ExYak.Generated.Ypb.HTTPRequestParamItem)
  field(:Requests, 2, repeated: true, type: :string)
  field(:IsHTTPS, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.HTTPResponseMatcher do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPResponseMatcher",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SubMatchers, 1, repeated: true, type: ExYak.Generated.Ypb.HTTPResponseMatcher)
  field(:SubMatcherCondition, 2, type: :string)
  field(:MatcherType, 3, type: :string)
  field(:Scope, 4, type: :string)
  field(:Condition, 5, type: :string)
  field(:Group, 6, repeated: true, type: :string)
  field(:GroupEncoding, 7, type: :string)
  field(:Negative, 8, type: :bool)
  field(:ExprType, 9, type: :string)
  field(:HitColor, 10, type: :string)
  field(:Action, 11, type: :string)
end

defmodule ExYak.Generated.Ypb.RenderVariablesRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RenderVariablesRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Params, 1, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:IsHTTPS, 2, type: :bool)
  field(:IsGmTLS, 3, type: :bool)
  field(:HTTPRequest, 5, type: :bytes)
  field(:HTTPResponse, 4, type: :bytes)
end

defmodule ExYak.Generated.Ypb.RenderVariablesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RenderVariablesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Results, 1, repeated: true, type: ExYak.Generated.Ypb.KVPair)
end

defmodule ExYak.Generated.Ypb.MatchHTTPResponseParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MatchHTTPResponseParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Matchers, 1, repeated: true, type: ExYak.Generated.Ypb.HTTPResponseMatcher)
  field(:MatcherCondition, 2, type: :string)
  field(:IsHTTPS, 3, type: :bool)
  field(:HTTPResponse, 4, type: :string)
  field(:HTTPRequest, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.MatchHTTPResponseResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MatchHTTPResponseResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Matched, 1, type: :bool)
end

defmodule ExYak.Generated.Ypb.HTTPResponseExtractor do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPResponseExtractor",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Scope, 3, type: :string)
  field(:Groups, 4, repeated: true, type: :string)
  field(:RegexpMatchGroup, 5, repeated: true, type: :int64)
  field(:XPathAttribute, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.ExtractHTTPResponseResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractHTTPResponseResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Values, 1, repeated: true, type: ExYak.Generated.Ypb.FuzzerParamItem)
end

defmodule ExYak.Generated.Ypb.ExtractHTTPResponseParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractHTTPResponseParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Extractors, 1, repeated: true, type: ExYak.Generated.Ypb.HTTPResponseExtractor)
  field(:HTTPResponse, 2, type: :string)
  field(:HTTPRequest, 3, type: :string)
  field(:IsHTTPS, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.PreloadHTTPFuzzerParamsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PreloadHTTPFuzzerParamsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Params, 1, repeated: true, type: ExYak.Generated.Ypb.FuzzerParamItem)
end

defmodule ExYak.Generated.Ypb.PreloadHTTPFuzzerParamsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PreloadHTTPFuzzerParamsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Values, 2, repeated: true, type: ExYak.Generated.Ypb.FuzzerParamItem)
end

defmodule ExYak.Generated.Ypb.FuzzerParamItem do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzerParamItem",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :string)
  field(:Type, 3, type: :string)
  field(:MarshalValue, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.FuzzerRequests do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzerRequests",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Requests, 1, repeated: true, type: ExYak.Generated.Ypb.FuzzerRequest)
  field(:Concurrent, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.GroupHTTPFuzzerOverrides do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GroupHTTPFuzzerOverrides",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RepeatTimes, 1, type: :int64)
  field(:Concurrent, 2, type: :int64)
  field(:DelayMinSeconds, 3, type: :double)
  field(:DelayMaxSeconds, 4, type: :double)
  field(:DisableUseConnPool, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.GroupHTTPFuzzerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GroupHTTPFuzzerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Requests, 1, repeated: true, type: ExYak.Generated.Ypb.FuzzerRequest)
  field(:Concurrent, 2, type: :int64)
  field(:Overrides, 3, type: ExYak.Generated.Ypb.GroupHTTPFuzzerOverrides)
end

defmodule ExYak.Generated.Ypb.GroupHTTPFuzzerResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GroupHTTPFuzzerResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Request, 1, type: ExYak.Generated.Ypb.FuzzerRequest)
  field(:Response, 2, type: ExYak.Generated.Ypb.FuzzerResponse)
end

defmodule ExYak.Generated.Ypb.FuzzerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Request, 1, type: :string)
  field(:RequestRaw, 16, type: :bytes)
  field(:Params, 2, repeated: true, type: ExYak.Generated.Ypb.FuzzerParamItem)
  field(:Concurrent, 3, type: :int64)
  field(:IsHTTPS, 4, type: :bool)
  field(:IsGmTLS, 35, type: :bool)
  field(:RandomJA3, 63, type: :bool)
  field(:ForceFuzz, 5, type: :bool)
  field(:FuzzTagMode, 50, type: :string)
  field(:FuzzTagSyncIndex, 51, type: :bool)
  field(:Proxy, 6, type: :string)
  field(:ProxyRuleId, 70, type: :string)
  field(:PerRequestTimeoutSeconds, 7, type: :double)
  field(:DialTimeoutSeconds, 61, type: :double)
  field(:ActualAddr, 8, type: :string)
  field(:NoFollowRedirect, 9, type: :bool)
  field(:NoFollowMetaRedirect, 10, type: :bool)
  field(:FollowJSRedirect, 11, type: :bool)
  field(:RedirectTimes, 27, type: :double)
  field(:HistoryWebFuzzerId, 12, type: :int32)
  field(:NoFixContentLength, 13, type: :bool)
  field(:HotPatchCode, 14, type: :string)
  field(:Filter, 15, type: ExYak.Generated.Ypb.FuzzerResponseFilter)
  field(:DelayMinSeconds, 17, type: :double)
  field(:DelayMaxSeconds, 18, type: :double)
  field(:HotPatchCodeWithParamGetter, 19, type: :string)
  field(:MaxRetryTimes, 20, type: :int64)
  field(:RetryInStatusCode, 21, type: :string)
  field(:RetryNotInStatusCode, 22, type: :string)
  field(:RetryWaitSeconds, 25, type: :double)
  field(:RetryMaxWaitSeconds, 26, type: :double)
  field(:ResponseCharset, 23, type: :string)
  field(:Verbose, 24, type: :string)
  field(:DNSServers, 28, repeated: true, type: :string)
  field(:EtcHosts, 29, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:NoSystemProxy, 30, type: :bool)
  field(:RepeatTimes, 31, type: :int64)
  field(:Extractors, 32, repeated: true, type: ExYak.Generated.Ypb.HTTPResponseExtractor)
  field(:Matchers, 33, repeated: true, type: ExYak.Generated.Ypb.HTTPResponseMatcher)
  field(:MatchersCondition, 34, type: :string)
  field(:HitColor, 36, type: :string)
  field(:YamlPoCNames, 37, repeated: true, type: :string)
  field(:InheritVariables, 38, type: :bool)
  field(:ForceOnlyOneResponse, 39, type: :bool)
  field(:InheritCookies, 40, type: :bool)
  field(:FuzzerIndex, 41, type: :string)
  field(:FuzzerTabIndex, 42, type: :string)
  field(:FuzzerSequenceIndex, 62, type: :string)
  field(:BatchTargetFile, 43, type: :bool)
  field(:BatchTarget, 44, type: :bytes)
  field(:AfterRequested, 45, type: :bool)
  field(:StopAtFirstMatch, 46, type: :bool)
  field(:RetryTaskID, 47, type: :int64)
  field(:ReMatch, 48, type: :bool)
  field(:MaxBodySize, 49, type: :int64)
  field(:PauseTaskID, 52, type: :int64)
  field(:IsPause, 53, type: :bool)
  field(:MutateMethods, 54, repeated: true, type: ExYak.Generated.Ypb.MutateMethod)
  field(:SetPauseStatus, 55, type: :bool)
  field(:SNI, 56, type: :string)
  field(:OverwriteSNI, 57, type: :bool)
  field(:DisableUseConnPool, 58, type: :bool)
  field(:DisableHotPatch, 59, type: :bool)
  field(:EngineDropPacket, 60, type: :bool)
  field(:EnableRandomChunked, 64, type: :bool)
  field(:RandomChunkedMinLength, 65, type: :int64)
  field(:RandomChunkedMaxLength, 66, type: :int64)
  field(:RandomChunkedMinDelay, 67, type: :int64)
  field(:RandomChunkedMaxDelay, 68, type: :int64)
  field(:NoReadMultiResponse, 69, type: :bool)
end

defmodule ExYak.Generated.Ypb.MutateMethod do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MutateMethod",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
  field(:Value, 2, repeated: true, type: ExYak.Generated.Ypb.KVPair)
end

defmodule ExYak.Generated.Ypb.KVPair do
  @moduledoc false

  use Protobuf, full_name: "ypb.KVPair", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :string)
  field(:MarshalValue, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.FuzzerResponseFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzerResponseFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:MinBodySize, 1, type: :int64)
  field(:MaxBodySize, 2, type: :int64)
  field(:Regexps, 3, repeated: true, type: :string)
  field(:Keywords, 4, repeated: true, type: :string)
  field(:StatusCode, 6, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.RedirectRequestParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RedirectRequestParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Request, 1, type: :string)
  field(:Response, 2, type: :string)
  field(:IsHttps, 3, type: :bool)
  field(:PerRequestTimeoutSeconds, 4, type: :double)
  field(:Proxy, 5, type: :string)
  field(:Extractors, 6, repeated: true, type: ExYak.Generated.Ypb.HTTPResponseExtractor)
  field(:Matchers, 7, repeated: true, type: ExYak.Generated.Ypb.HTTPResponseMatcher)
  field(:MatchersCondition, 8, type: :string)
  field(:HitColor, 9, type: :string)
  field(:Params, 10, repeated: true, type: ExYak.Generated.Ypb.FuzzerParamItem)
  field(:IsGmTLS, 11, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExtractedUrl do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExtractedUrl",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Url, 1, type: :string)
  field(:UrlWithoutQuery, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.FuzzerSequenceResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzerSequenceResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Request, 1, type: ExYak.Generated.Ypb.FuzzerRequest)
  field(:Response, 2, type: ExYak.Generated.Ypb.FuzzerResponse)
end

defmodule ExYak.Generated.Ypb.FuzzerResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzerResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Method, 1, type: :string)
  field(:StatusCode, 2, type: :int32)
  field(:Host, 3, type: :string)
  field(:ContentType, 4, type: :string)
  field(:Headers, 5, repeated: true, type: ExYak.Generated.Ypb.HTTPHeader)
  field(:ResponseRaw, 6, type: :bytes)
  field(:BodyLength, 7, type: :int64)
  field(:DurationMs, 8, type: :int64)
  field(:DNSDurationMs, 40, type: :int64)
  field(:FirstByteDurationMs, 41, type: :int64)
  field(:TotalDurationMs, 42, type: :int64)
  field(:TLSHandshakeDurationMs, 56, type: :int64)
  field(:TCPDurationMs, 57, type: :int64)
  field(:ConnectDurationMs, 58, type: :int64)
  field(:UUID, 9, type: :string)
  field(:Timestamp, 10, type: :int64)
  field(:RequestRaw, 11, type: :bytes)
  field(:GuessResponseEncoding, 12, type: :string)
  field(:Ok, 31, type: :bool)
  field(:Reason, 32, type: :string)
  field(:IsHTTPS, 33, type: :bool)
  field(:Payloads, 34, repeated: true, type: :string)
  field(:BodySimilarity, 35, type: :double)
  field(:HeaderSimilarity, 36, type: :double)
  field(:MatchedByFilter, 37, type: :bool)
  field(:Url, 38, type: :string)
  field(:TaskId, 39, type: :int64)
  field(:Proxy, 43, type: :string)
  field(:RemoteAddr, 44, type: :string)
  field(:ExtractedResults, 45, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:MatchedByMatcher, 46, type: :bool)
  field(:HitColor, 47, type: :string)
  field(:RedirectFlows, 48, repeated: true, type: ExYak.Generated.Ypb.RedirectHTTPFlow)
  field(:IsTooLargeResponse, 49, type: :bool)
  field(:TooLargeResponseHeaderFile, 50, type: :string)
  field(:TooLargeResponseBodyFile, 51, type: :string)
  field(:DisableRenderStyles, 52, type: :bool)
  field(:RuntimeID, 53, type: :string)
  field(:Discard, 54, type: :bool)
  field(:IsAutoFixContentType, 55, type: :bool)
  field(:OriginalContentType, 59, type: :string)
  field(:FixContentType, 60, type: :string)
  field(:IsSetContentTypeOptions, 61, type: :bool)
  field(:RandomChunkedData, 62, repeated: true, type: ExYak.Generated.Ypb.RandomChunkedResponse)
end

defmodule ExYak.Generated.Ypb.RandomChunkedResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RandomChunkedResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Index, 1, type: :int64)
  field(:Data, 2, type: :bytes)
  field(:ChunkedLength, 3, type: :int64)
  field(:CurrentChunkedDelayTime, 4, type: :int64)
  field(:TotalDelayTime, 5, type: :int64)
  field(:IsFinal, 6, type: :bool)
end

defmodule ExYak.Generated.Ypb.RedirectHTTPFlow do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RedirectHTTPFlow",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IsHttps, 1, type: :bool)
  field(:Request, 2, type: :bytes)
  field(:Response, 3, type: :bytes)
end

defmodule ExYak.Generated.Ypb.Paging do
  @moduledoc false

  use Protobuf, full_name: "ypb.Paging", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Page, 51, type: :int64)
  field(:Limit, 52, type: :int64)
  field(:OrderBy, 53, type: :string)
  field(:Order, 54, type: :string)
  field(:RawOrder, 55, type: :string)
  field(:BeforeId, 56, type: :int64)
  field(:AfterId, 57, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetHTTPFlowByHashRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetHTTPFlowByHashRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Hash, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GetHTTPFlowByIdRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetHTTPFlowByIdRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetHTTPFlowByIdsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetHTTPFlowByIdsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ids, 2, repeated: true, type: :int64)
end

defmodule ExYak.Generated.Ypb.GetHTTPFlowBodyByIdRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetHTTPFlowBodyByIdRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:IsRequest, 2, type: :bool)
  field(:BufSize, 3, type: :int64)
  field(:RuntimeId, 4, type: :string)
  field(:IsRisk, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.MITMExtractAggregateFlowFilterRow do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMExtractAggregateFlowFilterRow",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuleVerbose, 1, type: :string)
  field(:DisplayData, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryHTTPFlowRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHTTPFlowRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:SourceType, 2, type: :string)
  field(:Methods, 3, type: :string)
  field(:SearchURL, 4, type: :string)
  field(:StatusCode, 5, type: :string)
  field(:HaveCommonParams, 6, type: :bool)
  field(:HaveBody, 7, type: :bool)
  field(:SearchContentType, 9, type: :string)
  field(:BeforeUpdatedAt, 10, type: :int64)
  field(:AfterUpdatedAt, 11, type: :int64)
  field(:AfterId, 12, type: :int64)
  field(:BeforeId, 13, type: :int64)
  field(:Keyword, 14, type: :string)
  field(:OnlyWebsocket, 15, type: :bool)
  field(:IncludeInUrl, 16, repeated: true, type: :string)
  field(:ExcludeInUrl, 17, repeated: true, type: :string)
  field(:IncludeInIP, 18, repeated: true, type: :string)
  field(:ExcludeInIP, 19, repeated: true, type: :string)
  field(:ExcludeId, 20, repeated: true, type: :int64)
  field(:IncludeInWhere, 21, repeated: true, type: :string)
  field(:IncludeId, 22, repeated: true, type: :int64)
  field(:Tags, 23, repeated: true, type: :string)
  field(:HaveParamsTotal, 24, type: :string)
  field(:Color, 25, repeated: true, type: :string)
  field(:OffsetId, 26, type: :int64)
  field(:AfterBodyLength, 27, type: :int64)
  field(:BeforeBodyLength, 28, type: :int64)
  field(:IsWebsocket, 29, type: :string)
  field(:RuntimeId, 31, type: :string)
  field(:FromPlugin, 32, type: :string)
  field(:Full, 33, type: :bool)
  field(:IncludePath, 34, repeated: true, type: :string)
  field(:ExcludePath, 35, repeated: true, type: :string)
  field(:IncludeSuffix, 36, repeated: true, type: :string)
  field(:ExcludeSuffix, 37, repeated: true, type: :string)
  field(:ExcludeContentType, 38, repeated: true, type: :string)
  field(:WithPayload, 39, type: :bool)
  field(:RuntimeIDs, 40, repeated: true, type: :string)
  field(:IncludeHash, 41, repeated: true, type: :string)
  field(:HiddenIndex, 42, repeated: true, type: :string)
  field(:ProcessName, 43, repeated: true, type: :string)
  field(:ExcludeKeywords, 44, repeated: true, type: :string)
  field(:KeywordType, 45, type: :string)
  field(:AnalyzedIds, 46, repeated: true, type: :int64)
  field(:PayloadKeyword, 47, type: :string)
  field(:ExcludeStatusCode, 48, type: :string)
  field(:HostnameFilter, 49, repeated: true, type: :string)

  field(:MitmExtractAggregateFilterRows, 50,
    repeated: true,
    type: ExYak.Generated.Ypb.MITMExtractAggregateFlowFilterRow
  )
end

defmodule ExYak.Generated.Ypb.HTTPFlowsToOnlineRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowsToOnlineRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:ProjectName, 2, type: :string)
  field(:ProjectDescription, 3, type: :string)
  field(:ExternalModule, 4, type: :string)
  field(:ExternalProjectCode, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPFlowsToOnlineBatchRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowsToOnlineBatchRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ToOnlineWhere, 1, type: ExYak.Generated.Ypb.HTTPFlowsToOnlineRequest)
  field(:UploadHTTPFlowsWhere, 2, type: ExYak.Generated.Ypb.QueryHTTPFlowRequest)
end

defmodule ExYak.Generated.Ypb.HTTPFlowsToOnlineBatchResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowsToOnlineBatchResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SuccessCount, 1, type: :int64)
  field(:FailedCount, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.AnalyzeHTTPFlowRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AnalyzeHTTPFlowRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:HotPatchCode, 1, type: :string)
  field(:Replacers, 2, repeated: true, type: ExYak.Generated.Ypb.MITMContentReplacer)
  field(:Config, 3, type: ExYak.Generated.Ypb.AnalyzeHTTPFlowConfig)
  field(:Source, 4, type: ExYak.Generated.Ypb.AnalyzedDataSource)
  field(:Matchers, 5, repeated: true, type: ExYak.Generated.Ypb.HTTPResponseMatcher)
end

defmodule ExYak.Generated.Ypb.AnalyzedDataSource do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AnalyzedDataSource",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SourceType, 1, type: :string)
  field(:HTTPFlowFilter, 2, type: ExYak.Generated.Ypb.QueryHTTPFlowRequest)
  field(:RawRequest, 3, type: :string)
  field(:RawResponse, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.AnalyzeHTTPFlowConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AnalyzeHTTPFlowConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Concurrency, 1, type: :int64)
  field(:EnableDeduplicate, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.AnalyzeHTTPFlowResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AnalyzeHTTPFlowResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ExecResult, 1, type: ExYak.Generated.Ypb.ExecResult)
  field(:RuleData, 2, type: ExYak.Generated.Ypb.HTTPFlowRuleData)
  field(:ExtractedContent, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.AnalyzedHTTPFlowFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AnalyzedHTTPFlowFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ResultIds, 1, repeated: true, type: :string)
  field(:RuleVerboseNames, 2, repeated: true, type: :string)
  field(:Rule, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPFlowRuleData do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowRuleData",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:HTTPFlowId, 2, type: :int64)
  field(:RuleVerboseName, 3, type: :string)
  field(:Rule, 4, type: :string)
  field(:StatusCode, 5, type: :int64)
  field(:Url, 6, type: :string)
  field(:Method, 7, type: :string)
  field(:IPAddress, 8, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportHTTPFlowsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportHTTPFlowsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ExportWhere, 1, type: ExYak.Generated.Ypb.QueryHTTPFlowRequest)
  field(:Ids, 2, repeated: true, type: :int64)
  field(:FieldName, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryHTTPFlowsProcessNamesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHTTPFlowsProcessNamesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProcessNames, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteHTTPFlowRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteHTTPFlowRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeleteAll, 1, type: :bool)
  field(:Id, 4, repeated: true, type: :int64)
  field(:ItemHash, 2, repeated: true, type: :string)
  field(:URLPrefix, 3, type: :string)
  field(:Filter, 5, type: ExYak.Generated.Ypb.QueryHTTPFlowRequest)
  field(:URLPrefixBatch, 6, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryHTTPFlowsIdsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHTTPFlowsIdsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IncludeInWhere, 1, repeated: true, type: :string)
  field(:SourceType, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryHTTPFlowsIdsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHTTPFlowsIdsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.HTTPFlow)
end

defmodule ExYak.Generated.Ypb.HTTPHeader do
  @moduledoc false

  use Protobuf, full_name: "ypb.HTTPHeader", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Header, 1, type: :string)
  field(:Value, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPFlows do
  @moduledoc false

  use Protobuf, full_name: "ypb.HTTPFlows", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.HTTPFlow)
end

defmodule ExYak.Generated.Ypb.HTTPFlow do
  @moduledoc false

  use Protobuf, full_name: "ypb.HTTPFlow", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:IsHTTPS, 2, type: :bool)
  field(:Url, 3, type: :string)
  field(:RequestHeader, 4, repeated: true, type: ExYak.Generated.Ypb.HTTPHeader)
  field(:Request, 5, type: :bytes)
  field(:ResponseHeader, 6, repeated: true, type: ExYak.Generated.Ypb.HTTPHeader)
  field(:Response, 7, type: :bytes)
  field(:SourceType, 8, type: :string)
  field(:Path, 9, type: :string)
  field(:Method, 10, type: :string)
  field(:BodyLength, 11, type: :int64)
  field(:BodySizeVerbose, 19, type: :string)
  field(:RequestLength, 31, type: :int64)
  field(:RequestSizeVerbose, 32, type: :string)
  field(:ContentType, 12, type: :string)
  field(:StatusCode, 13, type: :int64)
  field(:GetParamsTotal, 14, type: :int64)
  field(:PostParamsTotal, 15, type: :int64)
  field(:CookieParamsTotal, 22, type: :int64)
  field(:UpdatedAt, 16, type: :int64)
  field(:CreatedAt, 17, type: :int64)
  field(:Hash, 18, type: :string)
  field(:GetParams, 20, repeated: true, type: ExYak.Generated.Ypb.FuzzableParam)
  field(:PostParams, 21, repeated: true, type: ExYak.Generated.Ypb.FuzzableParam)
  field(:CookieParams, 23, repeated: true, type: ExYak.Generated.Ypb.FuzzableParam)
  field(:HostPort, 24, type: :string)
  field(:IPAddress, 25, type: :string)
  field(:HtmlTitle, 26, type: :string)
  field(:Tags, 27, type: :string)
  field(:NoFixContentLength, 28, type: :bool)
  field(:Id, 29, type: :uint64)
  field(:IsWebsocket, 30, type: :bool)
  field(:WebsocketHash, 33, type: :string)
  field(:InvalidForUTF8Request, 34, type: :bool)
  field(:InvalidForUTF8Response, 35, type: :bool)
  field(:RawRequestBodyBase64, 36, type: :string)
  field(:RawResponseBodyBase64, 37, type: :string)
  field(:SafeHTTPRequest, 38, type: :string)
  field(:Domains, 40, repeated: true, type: :string)
  field(:RootDomains, 41, repeated: true, type: :string)
  field(:JsonObjects, 42, repeated: true, type: :string)
  field(:IsReadTooSlowResponse, 51, type: :bool)
  field(:IsTooLargeResponse, 43, type: :bool)
  field(:TooLargeResponseHeaderFile, 44, type: :string)
  field(:TooLargeResponseBodyFile, 45, type: :string)
  field(:DisableRenderStyles, 46, type: :bool)
  field(:Payloads, 47, repeated: true, type: :string)
  field(:DurationMs, 48, type: :int64)
  field(:HiddenIndex, 49, type: :string)
  field(:FromPlugin, 50, type: :string)
  field(:Host, 52, type: :string)
  field(:PathSuffix, 53, type: :string)
end

defmodule ExYak.Generated.Ypb.FuzzableParam do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzableParam",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Position, 1, type: :string)
  field(:ParamName, 2, type: :string)
  field(:OriginValue, 3, type: :bytes)
  field(:AutoTemplate, 4, type: :bytes)
  field(:IsHTTPS, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.GetHTTPFlowBodyByIdResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetHTTPFlowBodyByIdResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
  field(:Filename, 2, type: :string)
  field(:EOF, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.QueryHTTPFlowResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHTTPFlowResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.HTTPFlow)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.HTTPFlowsFieldGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowsFieldGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RefreshRequest, 1, type: :bool)
  field(:IsAll, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.HTTPFlowsFieldGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowsFieldGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Tags, 1, repeated: true, type: ExYak.Generated.Ypb.TagsCode)
  field(:StatusCode, 2, repeated: true, type: ExYak.Generated.Ypb.TagsCode)
  field(:Suffixes, 3, repeated: true, type: ExYak.Generated.Ypb.TagsCode)
end

defmodule ExYak.Generated.Ypb.HTTPFlowsShareRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowsShareRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ids, 1, repeated: true, type: :int64)
  field(:LimitNum, 2, type: :int64)
  field(:ExpiredTime, 3, type: :int64)
  field(:Pwd, 4, type: :bool)
  field(:ShareId, 5, type: :string)
  field(:Token, 6, type: :string)
  field(:Module, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPFlowsShareResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowsShareResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ShareId, 1, type: :string)
  field(:ExtractCode, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPFlowsExtractRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowsExtractRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ShareExtractContent, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.TagsCode do
  @moduledoc false

  use Protobuf, full_name: "ypb.TagsCode", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Value, 1, type: :string)
  field(:Total, 2, type: :int32)
end

defmodule ExYak.Generated.Ypb.WebsocketFlows do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WebsocketFlows",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.WebsocketFlow)
  field(:Total, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.WebsocketFlow do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WebsocketFlow",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:CreatedAt, 2, type: :int64)
  field(:WebsocketRequestHash, 3, type: :string)
  field(:FrameIndex, 4, type: :int64)
  field(:FromServer, 5, type: :bool)
  field(:MessageType, 6, type: :string)
  field(:Data, 7, type: :bytes)
  field(:DataSizeVerbose, 8, type: :string)
  field(:DataLength, 9, type: :int64)
  field(:DataVerbose, 10, type: :string)
  field(:IsJson, 11, type: :bool)
  field(:IsProtobuf, 12, type: :bool)
  field(:Tags, 13, type: :string)
end

defmodule ExYak.Generated.Ypb.SetMITMFilterRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetMITMFilterRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:includeHostname, 7, repeated: true, type: :string)
  field(:excludeHostname, 8, repeated: true, type: :string)
  field(:excludeSuffix, 9, repeated: true, type: :string)
  field(:includeSuffix, 10, repeated: true, type: :string)
  field(:excludeMethod, 11, repeated: true, type: :string)
  field(:excludeContentTypes, 40, repeated: true, type: :string)
  field(:excludeUri, 43, repeated: true, type: :string)
  field(:includeUri, 44, repeated: true, type: :string)
  field(:FilterData, 1, type: ExYak.Generated.Ypb.MITMFilterData)
end

defmodule ExYak.Generated.Ypb.SetMITMFilterResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetMITMFilterResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.MITMRequest do
  @moduledoc false

  use Protobuf, full_name: "ypb.MITMRequest", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:request, 1, type: :bytes)
  field(:response, 111, type: :bytes)
  field(:host, 2, type: :string)
  field(:port, 3, type: :uint32)
  field(:downstreamProxy, 4, type: :string)
  field(:id, 5, type: :int64)
  field(:responseId, 16, type: :int64)
  field(:recover, 6, type: :bool)
  field(:includeHostname, 7, repeated: true, type: :string)
  field(:excludeHostname, 8, repeated: true, type: :string)
  field(:excludeSuffix, 9, repeated: true, type: :string)
  field(:includeSuffix, 10, repeated: true, type: :string)
  field(:excludeMethod, 11, repeated: true, type: :string)
  field(:excludeContentTypes, 40, repeated: true, type: :string)
  field(:excludeUri, 43, repeated: true, type: :string)
  field(:includeUri, 44, repeated: true, type: :string)
  field(:FilterData, 63, type: ExYak.Generated.Ypb.MITMFilterData)
  field(:updateFilter, 12, type: :bool)
  field(:hijackResponse, 13, type: :bool)
  field(:cancelhijackResponse, 54, type: :bool)
  field(:drop, 14, type: :bool)
  field(:forward, 15, type: :bool)
  field(:setYakScript, 21, type: :bool)
  field(:yakScriptParams, 22, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
  field(:yakScriptID, 23, type: :int64)
  field(:yakScriptContent, 25, type: :string)
  field(:getCurrentHook, 30, type: :bool)
  field(:removeHook, 31, type: :bool)
  field(:removeHookParams, 32, type: ExYak.Generated.Ypb.RemoveHookParams)
  field(:setAutoForward, 33, type: :bool)
  field(:autoForwardValue, 34, type: :bool)
  field(:setClearMITMPluginContext, 35, type: :bool)
  field(:setPluginMode, 36, type: :bool)
  field(:initPluginNames, 37, repeated: true, type: :string)
  field(:setContentReplacers, 38, type: :bool)
  field(:replacers, 39, repeated: true, type: ExYak.Generated.Ypb.MITMContentReplacer)
  field(:setResetFilter, 41, type: :bool)
  field(:enableHttp2, 42, type: :bool)
  field(:certificates, 45, repeated: true, type: ExYak.Generated.Ypb.Certificate)
  field(:enableGMTLS, 46, type: :bool)
  field(:onlyEnableGMTLS, 47, type: :bool)
  field(:preferGMTLS, 48, type: :bool)
  field(:proxyUsername, 49, type: :string)
  field(:proxyPassword, 50, type: :string)
  field(:enableProxyAuth, 51, type: :bool)
  field(:dnsServers, 52, repeated: true, type: :string)
  field(:hosts, 53, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:EnableHostsMappingBeforeDownstreamProxy, 68, type: :bool)
  field(:maxContentLength, 55, type: :int64)
  field(:MaxReadWaitTime, 67, type: :int64)
  field(:Tags, 56, repeated: true, type: :string)
  field(:filterWebsocket, 57, type: :bool)
  field(:updateFilterWebsocket, 58, type: :bool)
  field(:ForceDisableKeepAlive, 59, type: :bool)
  field(:SetDownstreamProxy, 60, type: :bool)
  field(:DisableCACertPage, 61, type: :bool)
  field(:RandomJA3, 62, type: :bool)
  field(:DisableWebsocketCompression, 64, type: :bool)
  field(:HijackFilterData, 65, type: ExYak.Generated.Ypb.MITMFilterData)
  field(:updateHijackFilter, 66, type: :bool)
end

defmodule ExYak.Generated.Ypb.FilterDataItem do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FilterDataItem",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:MatcherType, 1, type: :string)
  field(:Group, 2, repeated: true, type: :string)
  field(:RuleName, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.MITMFilterData do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMFilterData",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IncludeHostnames, 1, repeated: true, type: ExYak.Generated.Ypb.FilterDataItem)
  field(:ExcludeHostnames, 2, repeated: true, type: ExYak.Generated.Ypb.FilterDataItem)
  field(:IncludeSuffix, 3, repeated: true, type: ExYak.Generated.Ypb.FilterDataItem)
  field(:ExcludeSuffix, 4, repeated: true, type: ExYak.Generated.Ypb.FilterDataItem)
  field(:IncludeUri, 5, repeated: true, type: ExYak.Generated.Ypb.FilterDataItem)
  field(:ExcludeUri, 6, repeated: true, type: ExYak.Generated.Ypb.FilterDataItem)
  field(:ExcludeMethods, 7, repeated: true, type: ExYak.Generated.Ypb.FilterDataItem)
  field(:ExcludeMIME, 8, repeated: true, type: ExYak.Generated.Ypb.FilterDataItem)
  field(:FilterBundledStaticJS, 9, type: :bool)
end

defmodule ExYak.Generated.Ypb.Certificate do
  @moduledoc false

  use Protobuf, full_name: "ypb.Certificate", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:CrtPem, 1, type: :bytes)
  field(:KeyPem, 2, type: :bytes)
  field(:CaCertificates, 3, repeated: true, type: :bytes)
  field(:Pkcs12Bytes, 4, type: :bytes)
  field(:Pkcs12Password, 5, type: :bytes)
  field(:Host, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.RegexOutputStage do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RegexOutputStage",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Regexp, 1, type: :string)
  field(:ResultTemplate, 2, type: :string)
  field(:Joiner, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.MITMContentReplacer do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMContentReplacer",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Rule, 1, type: :string)
  field(:NoReplace, 2, type: :bool)
  field(:Result, 3, type: :string)
  field(:Color, 4, type: :string)
  field(:EnableForRequest, 5, type: :bool)
  field(:EnableForResponse, 6, type: :bool)
  field(:EnableForHeader, 9, type: :bool)
  field(:EnableForBody, 10, type: :bool)
  field(:EnableForURI, 15, type: :bool)
  field(:Index, 7, type: :int32)
  field(:ExtraTag, 8, repeated: true, type: :string)
  field(:Disabled, 11, type: :bool)
  field(:VerboseName, 12, type: :string)
  field(:ExtraHeaders, 13, repeated: true, type: ExYak.Generated.Ypb.HTTPHeader)
  field(:ExtraCookies, 14, repeated: true, type: ExYak.Generated.Ypb.HTTPCookieSetting)
  field(:ExtraRepeat, 16, type: :bool)
  field(:Drop, 17, type: :bool)
  field(:EffectiveURL, 18, type: :string)
  field(:RegexpGroups, 19, repeated: true, type: :int64)
  field(:ExcludeSuffix, 20, repeated: true, type: :string)
  field(:RegexpResultTemplate, 21, type: :string)
  field(:SecondaryStages, 22, repeated: true, type: ExYak.Generated.Ypb.RegexOutputStage)
  field(:ExactMatch, 23, type: :bool)
end

defmodule ExYak.Generated.Ypb.RemoveHookParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RemoveHookParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ClearAll, 1, type: :bool)
  field(:HookName, 2, repeated: true, type: :string)
  field(:RemoveHookID, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.MITMResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:request, 1, type: :bytes)
  field(:isHttps, 3, type: :bool)
  field(:url, 4, type: :string)
  field(:id, 5, type: :int64)
  field(:justFilter, 16, type: :bool)
  field(:includeHostname, 17, repeated: true, type: :string)
  field(:excludeHostname, 18, repeated: true, type: :string)
  field(:excludeSuffix, 19, repeated: true, type: :string)
  field(:includeSuffix, 110, repeated: true, type: :string)
  field(:excludeMethod, 111, repeated: true, type: :string)
  field(:excludeContentTypes, 113, repeated: true, type: :string)
  field(:excludeUri, 114, repeated: true, type: :string)
  field(:includeUri, 115, repeated: true, type: :string)
  field(:FilterData, 116, type: ExYak.Generated.Ypb.MITMFilterData)
  field(:justContentReplacer, 120, type: :bool)
  field(:replacers, 121, repeated: true, type: ExYak.Generated.Ypb.MITMContentReplacer)
  field(:refresh, 2, type: :bool)
  field(:historyHTTPFlow, 22, type: ExYak.Generated.Ypb.HTTPFlow)
  field(:forResponse, 23, type: :bool)
  field(:response, 24, type: :bytes)
  field(:responseId, 26, type: :int64)
  field(:haveMessage, 27, type: :bool)
  field(:message, 28, type: ExYak.Generated.Ypb.ExecResult)
  field(:getCurrentHook, 30, type: :bool)
  field(:hooks, 31, repeated: true, type: ExYak.Generated.Ypb.YakScriptHooks)
  field(:RemoteAddr, 32, type: :string)
  field(:haveNotification, 34, type: :bool)
  field(:notificationContent, 33, type: :bytes)
  field(:haveLoadingSetter, 35, type: :bool)
  field(:loadingFlag, 36, type: :bool)
  field(:isWebsocket, 37, type: :bool)
  field(:websocketEncode, 38, repeated: true, type: :string)
  field(:Payload, 39, type: :bytes)
  field(:traceInfo, 40, type: ExYak.Generated.Ypb.TraceInfo)
end

defmodule ExYak.Generated.Ypb.TraceInfo do
  @moduledoc false

  use Protobuf, full_name: "ypb.TraceInfo", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:AvailableDNSServers, 1, repeated: true, type: :string)
  field(:DurationMs, 2, type: :int64)
  field(:DNSDurationMs, 3, type: :int64)
  field(:ConnDurationMs, 4, type: :int64)
  field(:TotalDurationMs, 5, type: :int64)
  field(:TLSHandshakeDurationMs, 6, type: :int64)
  field(:TCPDurationMs, 7, type: :int64)
  field(:ConnectDurationMs, 8, type: :int64)
end

defmodule ExYak.Generated.Ypb.YakScriptHooks do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakScriptHooks",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:HookName, 1, type: :string)
  field(:Hooks, 2, repeated: true, type: ExYak.Generated.Ypb.YakScriptHookItem)
end

defmodule ExYak.Generated.Ypb.YakScriptHookItem do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakScriptHookItem",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YakScriptId, 1, type: :int64)
  field(:YakScriptName, 2, type: :string)
  field(:Verbose, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.EchoRequest do
  @moduledoc false

  use Protobuf, full_name: "ypb.EchoRequest", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:text, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.EchoResposne do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.EchoResposne",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:result, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.HandshakeRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HandshakeRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.HandshakeResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HandshakeResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Success, 1, type: :bool)
end

defmodule ExYak.Generated.Ypb.Input do
  @moduledoc false

  use Protobuf, full_name: "ypb.Input", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:raw, 1, type: :bytes)
  field(:host, 2, type: :string)
  field(:port, 3, type: :uint32)
  field(:path, 4, type: :string)
  field(:width, 5, type: :uint32)
  field(:height, 6, type: :uint32)
end

defmodule ExYak.Generated.Ypb.Output do
  @moduledoc false

  use Protobuf, full_name: "ypb.Output", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:raw, 1, type: :bytes)
  field(:remoteAddr, 11, type: :string)
  field(:localAddr, 12, type: :string)
  field(:control, 2, type: :bool)
  field(:closed, 3, type: :bool)
  field(:waiting, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExecParamItem do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExecParamItem",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:Value, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ExecRequest do
  @moduledoc false

  use Protobuf, full_name: "ypb.ExecRequest", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Params, 1, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
  field(:Script, 2, type: :string)
  field(:ScriptId, 3, type: :string)
  field(:YakScriptId, 5, type: :int64)
  field(:RunnerParamRaw, 6, type: :string)
  field(:NoDividedEngine, 7, type: :bool)
  field(:WorkDir, 8, type: :string)
  field(:ScriptPath, 9, type: :string)
end

defmodule ExYak.Generated.Ypb.ExecResult do
  @moduledoc false

  use Protobuf, full_name: "ypb.ExecResult", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Hash, 1, type: :string)
  field(:OutputJson, 2, type: :string)
  field(:Raw, 3, type: :bytes)
  field(:IsMessage, 4, type: :bool)
  field(:Message, 5, type: :bytes)
  field(:Id, 6, type: :int64)
  field(:RuntimeID, 7, type: :string)
  field(:Progress, 8, type: :float)
  field(:PluginName, 9, type: :string)
end

defmodule ExYak.Generated.Ypb.GetLicenseResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetLicenseResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:License, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.CheckLicenseRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CheckLicenseRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LicenseActivation, 1, type: :string)
  field(:CompanyVersion, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DefaultDnsServerResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DefaultDnsServerResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DefaultDnsServer, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPFlowBareRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowBareRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:BareType, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.HTTPFlowBareResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HTTPFlowBareResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Data, 2, type: :bytes)
end

defmodule ExYak.Generated.Ypb.ImportHTTPFuzzerTaskFromYamlRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportHTTPFuzzerTaskFromYamlRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:YamlContent, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportHTTPFuzzerTaskFromYamlResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportHTTPFuzzerTaskFromYamlResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Status, 1, type: ExYak.Generated.Ypb.GeneralResponse)
  field(:Requests, 2, type: ExYak.Generated.Ypb.FuzzerRequests)
end

defmodule ExYak.Generated.Ypb.ExportHTTPFuzzerTaskToYamlRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportHTTPFuzzerTaskToYamlRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Requests, 1, type: ExYak.Generated.Ypb.FuzzerRequests)
  field(:TemplateType, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportHTTPFuzzerTaskToYamlResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportHTTPFuzzerTaskToYamlResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Status, 1, type: ExYak.Generated.Ypb.GeneralResponse)
  field(:YamlContent, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.RenderHTTPFuzzerPacketRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RenderHTTPFuzzerPacketRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Packet, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.RenderHTTPFuzzerPacketResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RenderHTTPFuzzerPacketResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Packet, 1, type: :bytes)
end

defmodule ExYak.Generated.Ypb.SmokingEvaluatePluginBatchRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SmokingEvaluatePluginBatchRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ScriptNames, 1, repeated: true, type: :string)
  field(:PluginType, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.SmokingEvaluatePluginBatchResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SmokingEvaluatePluginBatchResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Message, 2, type: :string)
  field(:MessageType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GenerateURLRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateURLRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Scheme, 1, type: :string)
  field(:Host, 2, type: :string)
  field(:Port, 3, type: :int32)
  field(:Username, 4, type: :string)
  field(:Password, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.GenerateURLResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateURLResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:URL, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.YakVersionAtLeastRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.YakVersionAtLeastRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:AtLeastVersion, 1, type: :string)
  field(:YakVersion, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ParseTrafficRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ParseTrafficRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Type, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ParseTrafficResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ParseTrafficResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OK, 1, type: :bool)
  field(:Result, 2, type: :string)
  field(:Message, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.TraceRouteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.TraceRouteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Host, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.TraceRouteResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.TraceRouteResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ip, 1, type: :string)
  field(:Rtt, 2, type: :int64)
  field(:Reason, 3, type: :string)
  field(:Hop, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.EvaluateExpressionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.EvaluateExpressionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Expression, 1, type: :string)
  field(:Variables, 2, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:ImportYaklangLibs, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.EvaluateExpressionResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.EvaluateExpressionResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Result, 1, type: :string)
  field(:BoolResult, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.EvaluateMultiExpressionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.EvaluateMultiExpressionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Expressions, 1, repeated: true, type: :string)
  field(:Variables, 2, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:ImportYaklangLibs, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.EvaluateMultiExpressionResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.EvaluateMultiExpressionResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Results, 1, repeated: true, type: ExYak.Generated.Ypb.EvaluateExpressionResponse)
end

defmodule ExYak.Generated.Ypb.ThirdPartyAppConfigItemTemplate do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ThirdPartyAppConfigItemTemplate",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Required, 2, type: :bool)
  field(:Name, 1, type: :string)
  field(:Verbose, 7, type: :string)
  field(:Type, 3, type: :string)
  field(:DefaultValue, 4, type: :string)
  field(:Desc, 5, type: :string)
  field(:Extra, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.GetThirdPartyAppConfigTemplate do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetThirdPartyAppConfigTemplate",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Verbose, 2, type: :string)
  field(:Type, 4, type: :string)
  field(:Items, 3, repeated: true, type: ExYak.Generated.Ypb.ThirdPartyAppConfigItemTemplate)
end

defmodule ExYak.Generated.Ypb.GetThirdPartyAppConfigTemplateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetThirdPartyAppConfigTemplateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Templates, 2, repeated: true, type: ExYak.Generated.Ypb.GetThirdPartyAppConfigTemplate)
end

defmodule ExYak.Generated.Ypb.GetFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.GetFingerprintResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetFingerprintResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.AddFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AddFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Fingerprint, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.AddFingerprintResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AddFingerprintResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.ModifyFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ModifyFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.ModifyFingerprintResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ModifyFingerprintResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.ReadFileRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ReadFileRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FilePath, 1, type: :string)
  field(:BufSize, 2, type: :int64)
  field(:FileSystem, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ReadFileResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ReadFileResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, type: :bytes)
  field(:EOF, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.GetReverseShellProgramListRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetReverseShellProgramListRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:System, 1, type: :string)
  field(:CmdType, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetReverseShellProgramListResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetReverseShellProgramListResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProgramList, 1, repeated: true, type: :string)
  field(:ShellList, 2, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.GenerateReverseShellCommandRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateReverseShellCommandRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:System, 1, type: :string)
  field(:CmdType, 2, type: :string)
  field(:ShellType, 4, type: :string)
  field(:Encode, 5, type: :string)
  field(:Program, 6, type: :string)
  field(:IP, 7, type: :string)
  field(:port, 8, type: :int32)
end

defmodule ExYak.Generated.Ypb.GenerateReverseShellCommandResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateReverseShellCommandResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Status, 1, type: ExYak.Generated.Ypb.GeneralResponse)
  field(:Result, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DbOperateMessage do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DbOperateMessage",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TableName, 1, type: :string)
  field(:Operation, 2, type: :string)
  field(:EffectRows, 3, type: :int64)
  field(:ExtraMessage, 4, type: :string)
  field(:CreateID, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.CPE do
  @moduledoc false

  use Protobuf, full_name: "ypb.CPE", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Part, 1, type: :string)
  field(:Vendor, 2, type: :string)
  field(:Product, 3, type: :string)
  field(:Version, 4, type: :string)
  field(:Update, 5, type: :string)
  field(:Edition, 6, type: :string)
  field(:Language, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.FingerprintRule do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FingerprintRule",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:RuleName, 2, type: :string)
  field(:CPE, 3, type: ExYak.Generated.Ypb.CPE)
  field(:WebPath, 4, type: :string)
  field(:ExtInfo, 5, type: :string)
  field(:MatchExpression, 6, type: :string)
  field(:GroupName, 7, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.FingerprintFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FingerprintFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Vendor, 1, repeated: true, type: :string)
  field(:Product, 2, repeated: true, type: :string)
  field(:IncludeId, 3, repeated: true, type: :int64)
  field(:GroupName, 4, repeated: true, type: :string)
  field(:RuleName, 5, repeated: true, type: :string)
  field(:Keyword, 6, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.FingerprintFilter)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryFingerprintResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryFingerprintResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.FingerprintRule)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.DeleteFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.FingerprintFilter)
end

defmodule ExYak.Generated.Ypb.CreateFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Rule, 1, type: ExYak.Generated.Ypb.FingerprintRule)
end

defmodule ExYak.Generated.Ypb.UpdateFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:RuleName, 2, type: :string)
  field(:Rule, 3, type: ExYak.Generated.Ypb.FingerprintRule)
end

defmodule ExYak.Generated.Ypb.FingerprintGroup do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FingerprintGroup",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GroupName, 1, type: :string)
  field(:Count, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.FingerprintGroups do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FingerprintGroups",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.FingerprintGroup)
end

defmodule ExYak.Generated.Ypb.RenameFingerprintGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.RenameFingerprintGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GroupName, 1, type: :string)
  field(:NewGroupName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteFingerprintGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteFingerprintGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GroupNames, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.BatchUpdateFingerprintToGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.BatchUpdateFingerprintToGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:AppendGroupName, 1, repeated: true, type: :string)
  field(:DeleteGroupName, 2, repeated: true, type: :string)
  field(:Filter, 3, type: ExYak.Generated.Ypb.FingerprintFilter)
end

defmodule ExYak.Generated.Ypb.GetFingerprintGroupSetRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetFingerprintGroupSetRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.FingerprintFilter)
  field(:Union, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExportFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.FingerprintFilter)
  field(:Password, 2, type: :string)
  field(:TargetPath, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportFingerprintRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportFingerprintRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:InputPath, 1, type: :string)
  field(:Password, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.DataTransferProgress do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DataTransferProgress",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Verbose, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowRuleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowRuleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowRule.AlertMsgEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowRule.AlertMsgEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: ExYak.Generated.Ypb.AlertMessage)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowRule do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowRule",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 18, type: :int64)
  field(:RuleName, 1, type: :string)
  field(:Content, 2, type: :string)
  field(:Language, 3, type: :string)
  field(:Type, 4, type: :string)
  field(:Severity, 5, type: :string)
  field(:Purpose, 6, type: :string)
  field(:IsBuildInRule, 7, type: :bool)
  field(:Title, 8, type: :string)
  field(:TitleZh, 9, type: :string)
  field(:Description, 10, type: :string)
  field(:Verified, 11, type: :bool)
  field(:AllowIncluded, 12, type: :bool)
  field(:IncludedName, 13, type: :string)
  field(:Tag, 14, type: :string)
  field(:AlertDesc, 15, type: :string)
  field(:Hash, 16, type: :string)
  field(:GroupName, 17, repeated: true, type: :string)

  field(:AlertMsg, 19,
    repeated: true,
    type: ExYak.Generated.Ypb.SyntaxFlowRule.AlertMsgEntry,
    map: true
  )
end

defmodule ExYak.Generated.Ypb.AlertMessage.ExtraEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AlertMessage.ExtraEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.AlertMessage do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AlertMessage",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Title, 1, type: :string)
  field(:TitleZh, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:Solution, 4, type: :string)
  field(:Severity, 5, type: :string)
  field(:Purpose, 6, type: :string)
  field(:Msg, 7, type: :string)
  field(:Cve, 8, type: :string)
  field(:RiskType, 9, type: :string)
  field(:Tag, 10, type: :string)
  field(:Extra, 11, repeated: true, type: ExYak.Generated.Ypb.AlertMessage.ExtraEntry, map: true)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowRuleInput.AlertMsgEntry do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowRuleInput.AlertMsgEntry",
    map: true,
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:key, 1, type: :string)
  field(:value, 2, type: ExYak.Generated.Ypb.AlertMessage)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowRuleInput do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowRuleInput",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuleName, 1, type: :string)
  field(:Content, 2, type: :string)
  field(:Language, 3, type: :string)
  field(:Tags, 4, repeated: true, type: :string)
  field(:GroupNames, 5, repeated: true, type: :string)
  field(:Description, 6, type: :string)

  field(:AlertMsg, 7,
    repeated: true,
    type: ExYak.Generated.Ypb.SyntaxFlowRuleInput.AlertMsgEntry,
    map: true
  )
end

defmodule ExYak.Generated.Ypb.SyntaxFlowRuleFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowRuleFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuleNames, 1, repeated: true, type: :string)
  field(:Language, 2, repeated: true, type: :string)
  field(:GroupNames, 3, repeated: true, type: :string)
  field(:Severity, 4, repeated: true, type: :string)
  field(:Purpose, 5, repeated: true, type: :string)
  field(:Tag, 6, repeated: true, type: :string)
  field(:Keyword, 7, type: :string)
  field(:includeLibraryRule, 8, type: :bool)
  field(:FromId, 9, type: :int64)
  field(:UntilId, 10, type: :int64)
  field(:AfterId, 11, type: :int64)
  field(:BeforeId, 12, type: :int64)
  field(:FilterRuleKind, 13, type: :string)
  field(:FilterLibRuleKind, 14, type: :string)
  field(:RuleIds, 15, repeated: true, type: :string)
  field(:Ids, 16, repeated: true, type: :uint64)
end

defmodule ExYak.Generated.Ypb.SSAProgram do
  @moduledoc false

  use Protobuf, full_name: "ypb.SSAProgram", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:CreateAt, 1, type: :int64)
  field(:UpdateAt, 2, type: :int64)
  field(:Name, 3, type: :string)
  field(:Description, 4, type: :string)
  field(:Dbpath, 5, type: :string)
  field(:Language, 6, type: :string)
  field(:EngineVersion, 7, type: :string)
  field(:Recompile, 8, type: :bool)
  field(:Id, 13, type: :uint32)
  field(:CriticalRiskNumber, 10, type: :int64)
  field(:HighRiskNumber, 9, type: :int64)
  field(:WarnRiskNumber, 11, type: :int64)
  field(:LowRiskNumber, 12, type: :int64)
  field(:InfoRiskNumber, 14, type: :int64)
  field(:SSAProjectID, 15, type: :uint64)
  field(:IsIncrementalCompile, 16, type: :bool)
  field(:IncrementalGroupId, 17, type: :string)
  field(:HeadProgramName, 18, type: :string)
  field(:OverlayLayers, 19, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.SSARiskDiffItem do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSARiskDiffItem",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProgramName, 1, type: :string)
  field(:RuleName, 2, type: :string)
  field(:Variable, 3, type: :string)
  field(:RiskRuntimeId, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.SSARiskDiffRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSARiskDiffRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:BaseLine, 1, type: ExYak.Generated.Ypb.SSARiskDiffItem)
  field(:Compare, 2, type: ExYak.Generated.Ypb.SSARiskDiffItem)
  field(:DefaultCompare, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.SSARiskDiffResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSARiskDiffResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:BaseRisk, 1, type: ExYak.Generated.Ypb.SSARisk)
  field(:CompareRisk, 2, type: ExYak.Generated.Ypb.SSARisk)
  field(:RuleName, 3, type: :string)
  field(:Status, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.SSAProgramInput do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSAProgramInput",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.SSAProgramFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSAProgramFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProgramNames, 1, repeated: true, type: :string)
  field(:Languages, 2, repeated: true, type: :string)
  field(:Ids, 3, repeated: true, type: :int64)
  field(:BeforeUpdatedAt, 5, type: :int64)
  field(:AfterUpdatedAt, 6, type: :int64)
  field(:Keyword, 7, type: :string)
  field(:AfterID, 8, type: :int64)
  field(:BeforeID, 9, type: :int64)
  field(:ProjectIds, 10, repeated: true, type: :uint64)
end

defmodule ExYak.Generated.Ypb.QuerySSAProgramRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySSAProgramRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Paging, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 3, type: ExYak.Generated.Ypb.SSAProgramFilter)
end

defmodule ExYak.Generated.Ypb.UpdateSSAProgramRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSSAProgramRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProgramInput, 1, type: ExYak.Generated.Ypb.SSAProgramInput)
end

defmodule ExYak.Generated.Ypb.DeleteSSAProgramRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSSAProgramRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeleteAll, 1, type: :bool)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SSAProgramFilter)
end

defmodule ExYak.Generated.Ypb.QuerySSAProgramResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySSAProgramResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Paging, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Pagination, 5, type: ExYak.Generated.Ypb.Paging)
  field(:Programs, 2, repeated: true, type: ExYak.Generated.Ypb.SSAProgram)
  field(:Data, 4, repeated: true, type: ExYak.Generated.Ypb.SSAProgram)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.CreateSyntaxFlowRuleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateSyntaxFlowRuleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SyntaxFlowInput, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleInput)
end

defmodule ExYak.Generated.Ypb.CreateSyntaxFlowRuleResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateSyntaxFlowRuleResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
  field(:Rule, 2, type: ExYak.Generated.Ypb.SyntaxFlowRule)
end

defmodule ExYak.Generated.Ypb.UpdateSyntaxFlowRuleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSyntaxFlowRuleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:SyntaxFlowInput, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleInput)
end

defmodule ExYak.Generated.Ypb.UpdateSyntaxFlowRuleResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSyntaxFlowRuleResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
  field(:Rule, 2, type: ExYak.Generated.Ypb.SyntaxFlowRule)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowRuleResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowRuleResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:DbMessage, 2, type: ExYak.Generated.Ypb.DbOperateMessage)
  field(:Rule, 3, repeated: true, type: ExYak.Generated.Ypb.SyntaxFlowRule)
  field(:Total, 4, type: :uint64)
end

defmodule ExYak.Generated.Ypb.DeleteSyntaxFlowRuleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSyntaxFlowRuleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
end

defmodule ExYak.Generated.Ypb.CheckSyntaxFlowRuleUpdateRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CheckSyntaxFlowRuleUpdateRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.CheckSyntaxFlowRuleUpdateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CheckSyntaxFlowRuleUpdateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:NeedUpdate, 1, type: :bool)
  field(:State, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ApplySyntaxFlowRuleUpdateRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ApplySyntaxFlowRuleUpdateRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.ApplySyntaxFlowRuleUpdateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ApplySyntaxFlowRuleUpdateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:Message, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowRuleGroupFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowRuleGroupFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GroupNames, 2, repeated: true, type: :string)
  field(:KeyWord, 1, type: :string)
  field(:FilterGroupKind, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowGroup do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowGroup",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GroupName, 1, type: :string)
  field(:Count, 2, type: :int32)
  field(:IsBuildIn, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowRuleGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowRuleGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleGroupFilter)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowRuleGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowRuleGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, repeated: true, type: ExYak.Generated.Ypb.SyntaxFlowGroup)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.CreateSyntaxFlowGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateSyntaxFlowGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:GroupName, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateSyntaxFlowRuleGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSyntaxFlowRuleGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:OldGroupName, 1, type: :string)
  field(:NewGroupName, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateSyntaxFlowRuleAndGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSyntaxFlowRuleAndGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
  field(:AddGroups, 2, repeated: true, type: :string)
  field(:RemoveGroups, 3, repeated: true, type: :string)
  field(:All, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowSameGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowSameGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowSameGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowSameGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Group, 1, repeated: true, type: ExYak.Generated.Ypb.SyntaxFlowGroup)
end

defmodule ExYak.Generated.Ypb.DeleteSyntaxFlowRuleGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSyntaxFlowRuleGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleGroupFilter)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowRuleToOnlineRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowRuleToOnlineRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
  field(:Token, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowRuleOnlineProgress do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowRuleOnlineProgress",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Message, 2, type: :string)
  field(:MessageType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadSyntaxFlowRuleRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadSyntaxFlowRuleRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowScanRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowScanRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ControlMode, 1, type: :string)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
  field(:ProgramName, 3, repeated: true, type: :string)
  field(:ResumeTaskId, 5, type: :string)
  field(:IgnoreLanguage, 4, type: :bool)
  field(:RuleInput, 6, type: ExYak.Generated.Ypb.SyntaxFlowRuleInput)
  field(:Concurrency, 7, type: :uint32)
  field(:Memory, 8, type: :bool)
  field(:SSAProjectId, 9, type: :uint64)
  field(:ProjectName, 10, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowScanTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowScanTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SyntaxFlowScanTaskFilter)
  field(:ShowDiffRisk, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowScanTaskFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowScanTaskFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Programs, 1, repeated: true, type: :string)
  field(:Status, 2, repeated: true, type: :string)
  field(:TaskIds, 3, repeated: true, type: :string)
  field(:FromId, 4, type: :int64)
  field(:UntilId, 5, type: :int64)
  field(:Keyword, 6, type: :string)
  field(:Kind, 7, repeated: true, type: :string)
  field(:ProjectIds, 8, repeated: true, type: :uint64)
  field(:HaveRisk, 17, type: :bool)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowScanTaskResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowScanTaskResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.SyntaxFlowScanTask)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowScanTask do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowScanTask",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :uint64)
  field(:CreatedAt, 2, type: :int64)
  field(:UpdatedAt, 3, type: :int64)
  field(:TaskId, 4, type: :string)
  field(:Programs, 5, repeated: true, type: :string)
  field(:RuleCount, 6, type: :int64)
  field(:Status, 7, type: :string)
  field(:Reason, 8, type: :string)
  field(:FailedQuery, 9, type: :int64)
  field(:SkipQuery, 10, type: :int64)
  field(:SuccessQuery, 11, type: :int64)
  field(:RiskCount, 12, type: :int64)
  field(:TotalQuery, 13, type: :int64)
  field(:Config, 14, type: ExYak.Generated.Ypb.SyntaxFlowScanRequest)
  field(:Kind, 15, type: :string)
  field(:NewRiskCount, 16, type: :int64)
  field(:InfoCount, 17, type: :int64)
  field(:LowCount, 18, type: :int64)
  field(:WarningCount, 19, type: :int64)
  field(:CriticalCount, 20, type: :int64)
  field(:HighCount, 21, type: :int64)
  field(:NewInfoCount, 22, type: :int64)
  field(:NewLowCount, 23, type: :int64)
  field(:NewWarningCount, 24, type: :int64)
  field(:NewCriticalCount, 25, type: :int64)
  field(:NewHighCount, 26, type: :int64)
end

defmodule ExYak.Generated.Ypb.DeleteSyntaxFlowScanTaskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSyntaxFlowScanTaskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeleteAll, 1, type: :bool)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SyntaxFlowScanTaskFilter)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowScanResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowScanResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TaskID, 1, type: :string)
  field(:Status, 2, type: :string)
  field(:ExecResult, 3, type: ExYak.Generated.Ypb.ExecResult)
  field(:Result, 4, type: ExYak.Generated.Ypb.SyntaxFlowResult)
  field(:risks, 5, repeated: true, type: ExYak.Generated.Ypb.Risk)
  field(:SSARisks, 6, repeated: true, type: ExYak.Generated.Ypb.SSARisk)
  field(:ActiveTask, 7, repeated: true, type: ExYak.Generated.Ypb.SyntaxFlowScanActiveTask)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowScanActiveTask do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowScanActiveTask",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuleName, 3, type: :string)
  field(:ProgramName, 4, type: :string)
  field(:Progress, 5, type: :double)
  field(:RunningTime, 6, type: :int64)
  field(:Info, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowResultFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowResultFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TaskIDs, 1, repeated: true, type: :string)
  field(:ResultIDs, 2, repeated: true, type: :string)
  field(:RuleNames, 3, repeated: true, type: :string)
  field(:ProgramNames, 4, repeated: true, type: :string)
  field(:Keyword, 5, type: :string)
  field(:OnlyRisk, 6, type: :bool)
  field(:AfterID, 7, type: :int64)
  field(:BeforeID, 8, type: :int64)
  field(:Severity, 9, repeated: true, type: :string)
  field(:Kind, 10, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowResultRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowResultRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 1, type: ExYak.Generated.Ypb.SyntaxFlowResultFilter)
end

defmodule ExYak.Generated.Ypb.QuerySyntaxFlowResultResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySyntaxFlowResultResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:DbMessage, 2, type: ExYak.Generated.Ypb.DbOperateMessage)
  field(:Results, 3, repeated: true, type: ExYak.Generated.Ypb.SyntaxFlowResult)
  field(:Total, 4, type: :uint64)
end

defmodule ExYak.Generated.Ypb.SyntaxFlowResult do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxFlowResult",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ResultID, 1, type: :uint64)
  field(:TaskID, 2, type: :string)
  field(:RuleName, 3, type: :string)
  field(:Title, 4, type: :string)
  field(:TitleZh, 5, type: :string)
  field(:Description, 6, type: :string)
  field(:Severity, 7, type: :string)
  field(:Purpose, 8, type: :string)
  field(:ProgramName, 9, type: :string)
  field(:Language, 10, type: :string)
  field(:RiskCount, 11, type: :uint64)
  field(:RuleContent, 12, type: :string)
  field(:Kind, 13, type: :string)
  field(:SaveKind, 14, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteSyntaxFlowResultRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSyntaxFlowResultRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DeleteContainRisk, 1, type: :bool)
  field(:DeleteAll, 2, type: :bool)
  field(:Filter, 3, type: ExYak.Generated.Ypb.SyntaxFlowResultFilter)
end

defmodule ExYak.Generated.Ypb.DeleteSyntaxFlowResultResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSyntaxFlowResultResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
end

defmodule ExYak.Generated.Ypb.QueryPluginEnvRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryPluginEnvRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.PluginEnvData do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PluginEnvData",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Env, 1, repeated: true, type: ExYak.Generated.Ypb.KVPair)
end

defmodule ExYak.Generated.Ypb.DeletePluginEnvRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeletePluginEnvRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
  field(:All, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.GetAllFuzztagInfoRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllFuzztagInfoRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Key, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.GetAllFuzztagInfoResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetAllFuzztagInfoResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.FuzztagInfo)
end

defmodule ExYak.Generated.Ypb.FuzztagArgumentType do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzztagArgumentType",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:DefaultValue, 2, type: :string)
  field(:Description, 3, type: :string)
  field(:IsOptional, 4, type: :bool)
  field(:IsList, 5, type: :bool)
  field(:Separators, 6, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.FuzztagInfo do
  @moduledoc false

  use Protobuf, full_name: "ypb.FuzztagInfo", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Description, 2, type: :string)
  field(:VerboseName, 3, type: :string)
  field(:Examples, 4, repeated: true, type: :string)
  field(:ArgumentTypes, 5, repeated: true, type: ExYak.Generated.Ypb.FuzztagArgumentType)
end

defmodule ExYak.Generated.Ypb.GenerateFuzztagRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateFuzztagRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Range, 3, type: ExYak.Generated.Ypb.Range)
end

defmodule ExYak.Generated.Ypb.GenerateFuzztagResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateFuzztagResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Status, 1, type: ExYak.Generated.Ypb.GeneralResponse)
  field(:Result, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.FuzzTagSuggestionRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.FuzzTagSuggestionRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:HotPatchCode, 1, type: :string)
  field(:FuzztagCode, 2, type: :string)
  field(:InspectType, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.SSARisk do
  @moduledoc false

  use Protobuf, full_name: "ypb.SSARisk", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:CreatedAt, 2, type: :int64)
  field(:UpdatedAt, 3, type: :int64)
  field(:Hash, 4, type: :string)
  field(:ProgramName, 5, type: :string)
  field(:CodeSourceUrl, 6, type: :string)
  field(:CodeRange, 7, type: :string)
  field(:CodeFragment, 8, type: :string)
  field(:Title, 9, type: :string)
  field(:TitleVerbose, 10, type: :string)
  field(:RiskType, 11, type: :string)
  field(:RiskTypeVerbose, 12, type: :string)
  field(:Details, 13, type: :string)
  field(:Severity, 14, type: :string)
  field(:FromRule, 15, type: :string)
  field(:RuntimeID, 16, type: :string)
  field(:IsPotential, 17, type: :bool)
  field(:CVE, 18, type: :string)
  field(:CWE, 31, repeated: true, type: :string)
  field(:CveAccessVector, 19, type: :string)
  field(:CveAccessComplexity, 20, type: :string)
  field(:Tags, 21, type: :string)
  field(:IsRead, 23, type: :bool)
  field(:ResultID, 22, type: :uint64)
  field(:Variable, 24, type: :string)
  field(:Index, 25, type: :int64)
  field(:FunctionName, 26, type: :string)
  field(:Line, 27, type: :int64)
  field(:Solution, 28, type: :string)
  field(:Description, 29, type: :string)
  field(:LatestDisposalStatus, 30, type: :string)
end

defmodule ExYak.Generated.Ypb.SSARisksFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSARisksFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, repeated: true, type: :int64)
  field(:Search, 2, type: :string)
  field(:ProgramName, 3, repeated: true, type: :string)
  field(:CodeSourceUrl, 4, repeated: true, type: :string)
  field(:RiskType, 5, repeated: true, type: :string)
  field(:Severity, 6, repeated: true, type: :string)
  field(:FromRule, 7, repeated: true, type: :string)
  field(:RuntimeID, 8, repeated: true, type: :string)
  field(:ResultID, 9, repeated: true, type: :uint64)
  field(:Tags, 10, repeated: true, type: :string)
  field(:IsRead, 11, type: :int64)
  field(:Title, 12, type: :string)
  field(:Hash, 13, repeated: true, type: :string)
  field(:FunctionName, 14, repeated: true, type: :string)
  field(:BeforeCreatedAt, 15, type: :int64)
  field(:AfterCreatedAt, 16, type: :int64)
  field(:LatestDisposalStatus, 17, repeated: true, type: :string)
  field(:SSARiskDiffRequest, 18, type: ExYak.Generated.Ypb.SSARiskDiffRequest)
  field(:Incremental, 19, type: :bool)
end

defmodule ExYak.Generated.Ypb.QuerySSARisksRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySSARisksRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SSARisksFilter)
end

defmodule ExYak.Generated.Ypb.QuerySSARisksResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySSARisksResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.SSARisk)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryNewSSARisksRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryNewSSARisksRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:AfterID, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.QueryNewSSARisksResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryNewSSARisksResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.SSARisk)
  field(:NewRiskTotal, 2, type: :int64)
  field(:Total, 3, type: :int64)
  field(:Unread, 4, type: :int64)
end

defmodule ExYak.Generated.Ypb.DeleteSSARisksRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSSARisksRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SSARisksFilter)
end

defmodule ExYak.Generated.Ypb.UpdateSSARiskTagsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSSARiskTagsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:Tags, 2, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.GetSSARiskFieldGroupRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetSSARiskFieldGroupRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SSARisksFilter)
end

defmodule ExYak.Generated.Ypb.SSARiskFieldGroupResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSARiskFieldGroupResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FileField, 1, repeated: true, type: ExYak.Generated.Ypb.FieldGroup)
  field(:SeverityField, 2, repeated: true, type: ExYak.Generated.Ypb.FieldName)
  field(:RiskTypeField, 3, repeated: true, type: ExYak.Generated.Ypb.FieldName)
end

defmodule ExYak.Generated.Ypb.NewSSARiskReadRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.NewSSARiskReadRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SSARisksFilter)
end

defmodule ExYak.Generated.Ypb.NewSSARiskReadResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.NewSSARiskReadResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.ExportSSARiskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportSSARiskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SSARisksFilter)
  field(:TargetPath, 2, type: :string)
  field(:WithDataFlowPath, 3, type: :bool)
  field(:WithFileContent, 4, type: :bool)
end

defmodule ExYak.Generated.Ypb.ExportSSARiskResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportSSARiskResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Process, 1, type: :double)
  field(:Verbose, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportSSARiskRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportSSARiskRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:InputPath, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportSSARiskResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportSSARiskResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Process, 1, type: :double)
  field(:Verbose, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.SSARiskFeedbackToOnlineRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSARiskFeedbackToOnlineRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SSARisksFilter)
end

defmodule ExYak.Generated.Ypb.SSARiskDisposalData do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSARiskDisposalData",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:CreatedAt, 2, type: :int64)
  field(:UpdatedAt, 3, type: :int64)
  field(:Status, 4, type: :string)
  field(:Comment, 5, type: :string)
  field(:RiskId, 6, type: :int64)
  field(:TaskName, 7, type: :string)
end

defmodule ExYak.Generated.Ypb.SSARiskDisposalsFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSARiskDisposalsFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ID, 1, repeated: true, type: :int64)
  field(:Status, 2, repeated: true, type: :string)
  field(:RiskId, 3, repeated: true, type: :int64)
  field(:Search, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.CreateSSARiskDisposalsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateSSARiskDisposalsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RiskIds, 1, repeated: true, type: :int64)
  field(:Status, 2, type: :string)
  field(:Comment, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.CreateSSARiskDisposalsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateSSARiskDisposalsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.SSARiskDisposalData)
end

defmodule ExYak.Generated.Ypb.QuerySSARiskDisposalsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySSARiskDisposalsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Filter, 2, type: ExYak.Generated.Ypb.SSARiskDisposalsFilter)
end

defmodule ExYak.Generated.Ypb.QuerySSARiskDisposalsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySSARiskDisposalsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.SSARiskDisposalData)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.UpdateSSARiskDisposalsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSSARiskDisposalsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SSARiskDisposalsFilter)
  field(:User, 2, type: :string)
  field(:Status, 3, type: :string)
  field(:Comment, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateSSARiskDisposalsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSSARiskDisposalsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.SSARiskDisposalData)
end

defmodule ExYak.Generated.Ypb.DeleteSSARiskDisposalsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSSARiskDisposalsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SSARiskDisposalsFilter)
end

defmodule ExYak.Generated.Ypb.DeleteSSARiskDisposalsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSSARiskDisposalsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
end

defmodule ExYak.Generated.Ypb.GetSSARiskDisposalRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetSSARiskDisposalRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RiskId, 1, type: :int64)
  field(:RiskHash, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.GetSSARiskDisposalResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetSSARiskDisposalResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: ExYak.Generated.Ypb.SSARiskDisposalData)
end

defmodule ExYak.Generated.Ypb.ExportSyntaxFlowsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportSyntaxFlowsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
  field(:Password, 2, type: :string)
  field(:TargetPath, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportSyntaxFlowsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportSyntaxFlowsRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:InputPath, 1, type: :string)
  field(:Password, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.SyntaxflowsProgress do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SyntaxflowsProgress",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Progress, 1, type: :double)
  field(:Verbose, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.HotPatchTemplate do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HotPatchTemplate",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Content, 2, type: :string)
  field(:Type, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.HotPatchTemplateRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.HotPatchTemplateRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, repeated: true, type: :int64)
  field(:Name, 2, repeated: true, type: :string)
  field(:ContentKeyword, 3, repeated: true, type: :string)
  field(:Type, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.UpdateHotPatchTemplateRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateHotPatchTemplateRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Condition, 1, type: ExYak.Generated.Ypb.HotPatchTemplateRequest)
  field(:Data, 2, type: ExYak.Generated.Ypb.HotPatchTemplate)
end

defmodule ExYak.Generated.Ypb.DeleteHotPatchTemplateRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteHotPatchTemplateRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Condition, 1, type: ExYak.Generated.Ypb.HotPatchTemplateRequest)
  field(:All, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.CreateHotPatchTemplateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateHotPatchTemplateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
end

defmodule ExYak.Generated.Ypb.DeleteHotPatchTemplateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteHotPatchTemplateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
end

defmodule ExYak.Generated.Ypb.UpdateHotPatchTemplateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateHotPatchTemplateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
end

defmodule ExYak.Generated.Ypb.QueryHotPatchTemplateResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHotPatchTemplateResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.HotPatchTemplate)
end

defmodule ExYak.Generated.Ypb.QueryHotPatchTemplateListRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHotPatchTemplateListRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Type, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryHotPatchTemplateListResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryHotPatchTemplateListResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Name, 2, repeated: true, type: :string)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.GlobalHotPatchTemplateRef do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GlobalHotPatchTemplateRef",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Enabled, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.GlobalHotPatchConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GlobalHotPatchConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Enabled, 1, type: :bool)
  field(:Version, 2, type: :int64)
  field(:Items, 3, repeated: true, type: ExYak.Generated.Ypb.GlobalHotPatchTemplateRef)
end

defmodule ExYak.Generated.Ypb.SetGlobalHotPatchConfigRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SetGlobalHotPatchConfigRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Config, 1, type: ExYak.Generated.Ypb.GlobalHotPatchConfig)
  field(:ExpectedVersion, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.GroupTableColumnRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GroupTableColumnRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:DatabaseName, 1, type: :string)
  field(:TableName, 2, type: :string)
  field(:ColumnName, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.GroupTableColumnResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GroupTableColumnResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Data, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.UploadHotPatchTemplateToOnlineRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UploadHotPatchTemplateToOnlineRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Token, 1, type: :string)
  field(:Name, 2, type: :string)
  field(:Type, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadHotPatchTemplateRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadHotPatchTemplateRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:Token, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportHTTPFlowStreamRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportHTTPFlowStreamRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.QueryHTTPFlowRequest)
  field(:FieldName, 2, repeated: true, type: :string)
  field(:ExportType, 3, type: :string)
  field(:TargetPath, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportHTTPFlowStreamResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportHTTPFlowStreamResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:Verbose, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportHTTPFlowStreamRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportHTTPFlowStreamRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:InputPath, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportHTTPFlowStreamResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportHTTPFlowStreamResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:Verbose, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.Note do
  @moduledoc false

  use Protobuf, full_name: "ypb.Note", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :uint64)
  field(:Title, 2, type: :string)
  field(:Content, 3, type: :string)
  field(:CreateAt, 4, type: :int64)
  field(:UpdateAt, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.NoteContent do
  @moduledoc false

  use Protobuf, full_name: "ypb.NoteContent", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Note, 1, type: ExYak.Generated.Ypb.Note)
  field(:Index, 2, type: :uint64)
  field(:Line, 3, type: :uint64)
  field(:LineContent, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.NoteFilter do
  @moduledoc false

  use Protobuf, full_name: "ypb.NoteFilter", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, repeated: true, type: :uint64)
  field(:Title, 2, repeated: true, type: :string)
  field(:Keyword, 3, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.CreateNoteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateNoteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Title, 1, type: :string)
  field(:Content, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.CreateNoteResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateNoteResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
  field(:NoteId, 2, type: :int64)
end

defmodule ExYak.Generated.Ypb.UpdateNoteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateNoteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.NoteFilter)
  field(:UpdateTitle, 2, type: :bool)
  field(:Title, 3, type: :string)
  field(:UpdateContent, 4, type: :bool)
  field(:Content, 5, type: :string)
end

defmodule ExYak.Generated.Ypb.DeleteNoteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteNoteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.NoteFilter)
end

defmodule ExYak.Generated.Ypb.QueryNoteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryNoteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.NoteFilter)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryNoteResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryNoteResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.Note)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.SearchNoteContentRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SearchNoteContentRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Keyword, 1, type: :string)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.SearchNoteContentResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SearchNoteContentResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Data, 2, repeated: true, type: ExYak.Generated.Ypb.NoteContent)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.ImportNoteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportNoteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TargetPath, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ImportNoteResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ImportNoteResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:Verbose, 2, type: :string)
  field(:NoteId, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.ExportNoteRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportNoteRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.NoteFilter)
  field(:TargetPath, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ExportNoteResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ExportNoteResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:Verbose, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.ListAiModelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ListAiModelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Config, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.ListAiModelResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ListAiModelResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ModelName, 1, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.AIConfigHealthCheckRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIConfigHealthCheckRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Config, 1, type: ExYak.Generated.Ypb.ThirdPartyApplicationConfig)
  field(:Content, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.AIConfigHealthCheckResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIConfigHealthCheckResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:FirstByteCostMs, 1, type: :int64)
  field(:TotalCostMs, 2, type: :int64)
  field(:RawRequest, 3, type: :string)
  field(:ResponseStatusCode, 4, type: :int32)
  field(:ResponseContent, 5, type: :string)
  field(:ErrorMessage, 6, type: :string)
  field(:RawResponse, 7, type: :string)
  field(:RecommendConfig, 8, type: ExYak.Generated.Ypb.ThirdPartyApplicationConfig)
  field(:Success, 9, type: :bool)
end

defmodule ExYak.Generated.Ypb.AIProvider do
  @moduledoc false

  use Protobuf, full_name: "ypb.AIProvider", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Id, 1, type: :int64)
  field(:Config, 2, type: ExYak.Generated.Ypb.ThirdPartyApplicationConfig)
end

defmodule ExYak.Generated.Ypb.AIProviderFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIProviderFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ids, 1, repeated: true, type: :int64)
  field(:AIType, 2, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryAIProvidersRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAIProvidersRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.AIProviderFilter)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QueryAIProvidersResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryAIProvidersResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Pagination, 1, type: ExYak.Generated.Ypb.Paging)
  field(:Providers, 2, repeated: true, type: ExYak.Generated.Ypb.AIProvider)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.ListAIProvidersResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ListAIProvidersResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Providers, 1, repeated: true, type: ExYak.Generated.Ypb.AIProvider)
end

defmodule ExYak.Generated.Ypb.UpsertAIProviderRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpsertAIProviderRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Provider, 1, type: ExYak.Generated.Ypb.AIProvider)
end

defmodule ExYak.Generated.Ypb.UpsertAIProviderResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpsertAIProviderResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Provider, 1, type: ExYak.Generated.Ypb.AIProvider)
end

defmodule ExYak.Generated.Ypb.DeleteAIProviderRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteAIProviderRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Id, 1, type: :int64)
end

defmodule ExYak.Generated.Ypb.AIModelConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIModelConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ProviderId, 1, type: :int64)
  field(:Provider, 2, type: ExYak.Generated.Ypb.ThirdPartyApplicationConfig)
  field(:ModelName, 3, type: :string)
  field(:ExtraParams, 4, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:IsOnline, 5, type: :bool)
end

defmodule ExYak.Generated.Ypb.AIGlobalConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.AIGlobalConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Enabled, 1, type: :bool)
  field(:RoutingPolicy, 2, type: :string)
  field(:DisableFallback, 3, type: :bool)
  field(:DefaultModelId, 4, type: :string)
  field(:GlobalWeight, 5, type: :double)
  field(:IntelligentModels, 6, repeated: true, type: ExYak.Generated.Ypb.AIModelConfig)
  field(:LightweightModels, 7, repeated: true, type: ExYak.Generated.Ypb.AIModelConfig)
  field(:VisionModels, 8, repeated: true, type: ExYak.Generated.Ypb.AIModelConfig)
  field(:AIPresetPrompt, 9, type: :string)
  field(:AIPlanPrompt, 10, type: :string)
end

defmodule ExYak.Generated.Ypb.IsLlamaServerReadyResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsLlamaServerReadyResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ok, 1, type: :bool)
  field(:Reason, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.IsLocalModelReadyRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsLocalModelReadyRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ModelName, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.IsLocalModelReadyResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.IsLocalModelReadyResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Ok, 1, type: :bool)
  field(:Reason, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.InstallLlamaServerRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.InstallLlamaServerRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Proxy, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.StartLocalModelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.StartLocalModelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ModelName, 1, type: :string)
  field(:Host, 2, type: :string)
  field(:Port, 3, type: :int32)
  field(:ContextSize, 4, type: :int32)
  field(:BatchSize, 5, type: :int32)
  field(:Threads, 6, type: :int32)
  field(:Debug, 8, type: :bool)
  field(:Pooling, 9, type: :string)
  field(:StartupTimeoutMs, 10, type: :int64)
  field(:Args, 11, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.DownloadLocalModelRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DownloadLocalModelRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ModelName, 1, type: :string)
  field(:Proxy, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.LocalModelConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.LocalModelConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Name, 1, type: :string)
  field(:Type, 2, type: :string)
  field(:FileName, 3, type: :string)
  field(:DownloadURL, 4, type: :string)
  field(:Description, 5, type: :string)
  field(:DefaultPort, 6, type: :int32)
  field(:IsLocal, 7, type: :bool)
  field(:IsReady, 8, type: :bool)
  field(:Path, 9, type: :string)
  field(:Status, 10, type: ExYak.Generated.Ypb.LocalModelStatus)
end

defmodule ExYak.Generated.Ypb.GetSupportedLocalModelsResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GetSupportedLocalModelsResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Models, 1, repeated: true, type: ExYak.Generated.Ypb.LocalModelConfig)
end

defmodule ExYak.Generated.Ypb.WatchProcessStartParams do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WatchProcessStartParams",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:CheckIntervalSeconds, 1, type: :int64)
  field(:DisableReserveDNS, 2, type: :bool)
end

defmodule ExYak.Generated.Ypb.WatchProcessRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WatchProcessRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:StartParams, 1, type: ExYak.Generated.Ypb.WatchProcessStartParams)
  field(:QueryPid, 2, type: :int32)
end

defmodule ExYak.Generated.Ypb.ProcessInfo do
  @moduledoc false

  use Protobuf, full_name: "ypb.ProcessInfo", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:Pid, 1, type: :int32)
  field(:Name, 2, type: :string)
  field(:Exe, 3, type: :string)
  field(:Cmdline, 4, type: :string)
end

defmodule ExYak.Generated.Ypb.ConnectionInfo do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.ConnectionInfo",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:LocalAddress, 1, type: :string)
  field(:RemoteAddress, 2, type: :string)
  field(:Status, 3, type: :string)
  field(:Domain, 4, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.WatchProcessResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.WatchProcessResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Action, 1, type: :string)
  field(:Process, 2, type: ExYak.Generated.Ypb.ProcessInfo)
  field(:Connections, 3, repeated: true, type: ExYak.Generated.Ypb.ConnectionInfo)
end

defmodule ExYak.Generated.Ypb.MITMV2Request do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMV2Request",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Host, 1, type: :string)
  field(:Port, 2, type: :uint32)
  field(:DownstreamProxy, 3, type: :string)
  field(:SetDownstreamProxy, 4, type: :bool)
  field(:EnableHttp2, 5, type: :bool)
  field(:EnableGMTLS, 6, type: :bool)
  field(:OnlyEnableGMTLS, 7, type: :bool)
  field(:PreferGMTLS, 8, type: :bool)
  field(:Certificates, 9, repeated: true, type: ExYak.Generated.Ypb.Certificate)
  field(:ProxyUsername, 10, type: :string)
  field(:ProxyPassword, 11, type: :string)
  field(:EnableProxyAuth, 12, type: :bool)
  field(:DnsServers, 13, repeated: true, type: :string)
  field(:hosts, 14, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:HostsMapping, 46, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:EnableHostsMappingBeforeDownstreamProxy, 56, type: :bool)
  field(:MaxContentLength, 15, type: :int64)
  field(:MaxReadWaitTime, 16, type: :int64)
  field(:FilterWebsocket, 17, type: :bool)
  field(:UpdateFilterWebsocket, 18, type: :bool)
  field(:ForceDisableKeepAlive, 19, type: :bool)
  field(:DisableCACertPage, 20, type: :bool)
  field(:RandomJA3, 21, type: :bool)
  field(:DisableWebsocketCompression, 22, type: :bool)
  field(:FilterData, 23, type: ExYak.Generated.Ypb.MITMFilterData)
  field(:UpdateFilter, 24, type: :bool)
  field(:ResetFilter, 25, type: :bool)
  field(:HijackFilterData, 26, type: ExYak.Generated.Ypb.MITMFilterData)
  field(:UpdateHijackFilter, 27, type: :bool)
  field(:SetContentReplacers, 28, type: :bool)
  field(:Replacers, 29, repeated: true, type: ExYak.Generated.Ypb.MITMContentReplacer)
  field(:SetYakScript, 30, type: :bool)
  field(:YakScriptParams, 31, repeated: true, type: ExYak.Generated.Ypb.ExecParamItem)
  field(:YakScriptID, 32, type: :int64)
  field(:YakScriptContent, 33, type: :string)
  field(:GetCurrentHook, 34, type: :bool)
  field(:RemoveHook, 35, type: :bool)
  field(:RemoveHookParams, 36, type: ExYak.Generated.Ypb.RemoveHookParams)
  field(:SetClearMITMPluginContext, 37, type: :bool)
  field(:SetPluginMode, 38, type: :bool)
  field(:InitPluginNames, 39, repeated: true, type: :string)
  field(:SetAutoForward, 40, type: :bool)
  field(:AutoForwardValue, 41, type: :bool)
  field(:AutoUnzipValue, 54, type: :bool)
  field(:SetAutoUnzip, 55, type: :bool)
  field(:RecoverManualHijack, 42, type: :bool)
  field(:ManualHijackControl, 43, type: :bool)
  field(:ManualHijackMessage, 44, type: ExYak.Generated.Ypb.SingleManualHijackControlMessage)
  field(:RecoverContext, 45, type: :bool)
  field(:PluginConcurrency, 47, type: :int64)
  field(:DownstreamProxyRuleId, 48, type: :string)
  field(:DisableSystemProxy, 49, type: :bool)
  field(:SetDisableSystemProxy, 50, type: :bool)
  field(:SNI, 51, type: :string)
  field(:OverwriteSNI, 52, type: :bool)
  field(:SNIMapping, 53, repeated: true, type: ExYak.Generated.Ypb.KVPair)
  field(:ExtraPorts, 57, repeated: true, type: :uint32)
end

defmodule ExYak.Generated.Ypb.MITMV2Response do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MITMV2Response",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:JustFilter, 1, type: :bool)
  field(:FilterData, 2, type: ExYak.Generated.Ypb.MITMFilterData)
  field(:JustContentReplacer, 3, type: :bool)
  field(:Replacers, 4, repeated: true, type: ExYak.Generated.Ypb.MITMContentReplacer)
  field(:HaveMessage, 7, type: :bool)
  field(:Message, 8, type: ExYak.Generated.Ypb.ExecResult)
  field(:GetCurrentHook, 9, type: :bool)
  field(:Hooks, 10, repeated: true, type: ExYak.Generated.Ypb.YakScriptHooks)
  field(:HaveNotification, 11, type: :bool)
  field(:NotificationContent, 12, type: :bytes)
  field(:HaveLoadingSetter, 13, type: :bool)
  field(:LoadingFlag, 14, type: :bool)
  field(:ManualHijackListAction, 15, type: :string)

  field(:ManualHijackList, 16,
    repeated: true,
    type: ExYak.Generated.Ypb.SingleManualHijackInfoMessage
  )
end

defmodule ExYak.Generated.Ypb.SingleManualHijackControlMessage do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SingleManualHijackControlMessage",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TaskID, 1, type: :string)
  field(:HijackResponse, 2, type: :bool)
  field(:CancelHijackResponse, 3, type: :bool)
  field(:UpdateTags, 4, type: :bool)
  field(:Tags, 5, repeated: true, type: :string)
  field(:Drop, 6, type: :bool)
  field(:Forward, 7, type: :bool)
  field(:SendPacket, 8, type: :bool)
  field(:Request, 9, type: :bytes)
  field(:Response, 10, type: :bytes)
  field(:Payload, 11, type: :bytes)
end

defmodule ExYak.Generated.Ypb.SingleManualHijackInfoMessage do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SingleManualHijackInfoMessage",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TaskID, 1, type: :string)
  field(:Request, 2, type: :bytes)
  field(:Response, 3, type: :bytes)
  field(:Status, 4, type: :string)
  field(:HijackResponse, 5, type: :bool)
  field(:Tags, 6, repeated: true, type: :string)
  field(:IsHttps, 7, type: :bool)
  field(:URL, 8, type: :string)
  field(:RemoteAddr, 9, type: :string)
  field(:IsWebsocket, 10, type: :bool)
  field(:Payload, 11, type: :bytes)
  field(:WebsocketEncode, 12, repeated: true, type: :string)
  field(:TraceInfo, 15, type: ExYak.Generated.Ypb.TraceInfo)
  field(:Method, 16, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryMITMReplacerRulesRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryMITMReplacerRulesRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:KeyWord, 1, type: :string)
end

defmodule ExYak.Generated.Ypb.QueryMITMReplacerRulesResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QueryMITMReplacerRulesResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Rules, 1, type: ExYak.Generated.Ypb.MITMContentReplacers)
end

defmodule ExYak.Generated.Ypb.PluginExecutionTrace do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PluginExecutionTrace",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TraceID, 1, type: :string)
  field(:PluginID, 2, type: :string)
  field(:HookName, 3, type: :string)
  field(:Status, 4, type: :string)
  field(:StartTime, 5, type: :int64)
  field(:EndTime, 6, type: :int64)
  field(:ExecutionArgs, 7, type: :bytes)
  field(:ErrorMessage, 8, type: :string)
  field(:DurationMs, 9, type: :int64)
  field(:RuntimeId, 10, type: :string)
end

defmodule ExYak.Generated.Ypb.PluginTraceRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PluginTraceRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ControlMode, 1, type: :string)
  field(:TraceID, 2, type: :string)
  field(:EnableTracing, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.PluginTraceResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PluginTraceResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:ResponseType, 1, type: :string)
  field(:Traces, 2, repeated: true, type: ExYak.Generated.Ypb.PluginExecutionTrace)
  field(:Success, 3, type: :bool)
  field(:Message, 4, type: :string)
  field(:Stats, 5, type: ExYak.Generated.Ypb.PluginTraceStats)
end

defmodule ExYak.Generated.Ypb.PluginTraceStats do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.PluginTraceStats",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TotalTraces, 1, type: :int64)
  field(:RunningTraces, 2, type: :int64)
  field(:CompletedTraces, 3, type: :int64)
  field(:FailedTraces, 4, type: :int64)
  field(:CancelledTraces, 5, type: :int64)
end

defmodule ExYak.Generated.Ypb.GenerateSSAReportRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateSSAReportRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:TaskID, 1, type: :string)
  field(:ReportName, 2, type: :string)
  field(:Filter, 3, type: ExYak.Generated.Ypb.SSARisksFilter)
end

defmodule ExYak.Generated.Ypb.GenerateSSAReportResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.GenerateSSAReportResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Success, 1, type: :bool)
  field(:Message, 2, type: :string)
  field(:ReportData, 3, type: :string)
end

defmodule ExYak.Generated.Ypb.SSAProject do
  @moduledoc false

  use Protobuf, full_name: "ypb.SSAProject", protoc_gen_elixir_version: "0.16.0", syntax: :proto3

  field(:ID, 1, type: :int64)
  field(:CreatedAt, 2, type: :int64)
  field(:UpdatedAt, 3, type: :int64)
  field(:ProjectName, 4, type: :string)
  field(:Language, 5, type: :string)
  field(:Description, 6, type: :string)
  field(:Tags, 7, repeated: true, type: :string)
  field(:CodeSourceConfig, 8, type: :string)
  field(:CompileConfig, 9, type: ExYak.Generated.Ypb.SSAProjectCompileConfig)
  field(:ScanConfig, 10, type: ExYak.Generated.Ypb.SSAProjectScanConfig)
  field(:RuleConfig, 11, type: ExYak.Generated.Ypb.SSAProjectScanRuleConfig)
  field(:JSONStringConfig, 12, type: :string)
  field(:RiskNumber, 13, type: :int64)
  field(:CompileTimes, 14, type: :int64)
  field(:URL, 15, type: :string)
end

defmodule ExYak.Generated.Ypb.SSAProjectCompileConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSAProjectCompileConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:StrictMode, 1, type: :bool)
  field(:PeepholeSize, 2, type: :int64)
  field(:ExcludeFiles, 3, repeated: true, type: :string)
  field(:ReCompile, 4, type: :bool)
  field(:Memory, 5, type: :bool)
  field(:Concurrency, 6, type: :uint32)
end

defmodule ExYak.Generated.Ypb.SSAProjectScanConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSAProjectScanConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Concurrency, 1, type: :uint32)
  field(:Memory, 2, type: :bool)
  field(:IgnoreLanguage, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.SSAProjectScanRuleConfig do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSAProjectScanRuleConfig",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:RuleFilter, 1, type: ExYak.Generated.Ypb.SyntaxFlowRuleFilter)
end

defmodule ExYak.Generated.Ypb.SSAProjectFilter do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.SSAProjectFilter",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:IDs, 1, repeated: true, type: :int64)
  field(:ProjectNames, 2, repeated: true, type: :string)
  field(:SearchKeyword, 3, type: :string)
  field(:Languages, 4, repeated: true, type: :string)
end

defmodule ExYak.Generated.Ypb.CreateSSAProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateSSAProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Project, 1, type: ExYak.Generated.Ypb.SSAProject)
  field(:JSONStringConfig, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.CreateSSAProjectResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.CreateSSAProjectResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Project, 1, type: ExYak.Generated.Ypb.SSAProject)
  field(:Message, 2, type: ExYak.Generated.Ypb.DbOperateMessage)
end

defmodule ExYak.Generated.Ypb.UpdateSSAProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSSAProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Project, 1, type: ExYak.Generated.Ypb.SSAProject)
end

defmodule ExYak.Generated.Ypb.UpdateSSAProjectResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.UpdateSSAProjectResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Project, 1, type: ExYak.Generated.Ypb.SSAProject)
  field(:Message, 2, type: ExYak.Generated.Ypb.DbOperateMessage)
end

defmodule ExYak.Generated.Ypb.DeleteSSAProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSSAProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SSAProjectFilter)
  field(:DeleteMode, 2, type: :string)
  field(:DeleteAllProject, 3, type: :bool)
end

defmodule ExYak.Generated.Ypb.DeleteSSAProjectResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.DeleteSSAProjectResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Message, 1, type: ExYak.Generated.Ypb.DbOperateMessage)
end

defmodule ExYak.Generated.Ypb.QuerySSAProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySSAProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Filter, 1, type: ExYak.Generated.Ypb.SSAProjectFilter)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
end

defmodule ExYak.Generated.Ypb.QuerySSAProjectResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.QuerySSAProjectResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Projects, 1, repeated: true, type: ExYak.Generated.Ypb.SSAProject)
  field(:Pagination, 2, type: ExYak.Generated.Ypb.Paging)
  field(:Total, 3, type: :int64)
end

defmodule ExYak.Generated.Ypb.MigrateSSAProjectRequest do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MigrateSSAProjectRequest",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3
end

defmodule ExYak.Generated.Ypb.MigrateSSAProjectResponse do
  @moduledoc false

  use Protobuf,
    full_name: "ypb.MigrateSSAProjectResponse",
    protoc_gen_elixir_version: "0.16.0",
    syntax: :proto3

  field(:Percent, 1, type: :double)
  field(:Message, 2, type: :string)
end

defmodule ExYak.Generated.Ypb.Yak.Service do
  @moduledoc false

  use GRPC.Service, name: "ypb.Yak", protoc_gen_elixir_version: "0.16.0"

  rpc(:Version, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.VersionResponse)

  rpc(
    :YakVersionAtLeast,
    ExYak.Generated.Ypb.YakVersionAtLeastRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(:Echo, ExYak.Generated.Ypb.EchoRequest, ExYak.Generated.Ypb.EchoResposne)

  rpc(:Handshake, ExYak.Generated.Ypb.HandshakeRequest, ExYak.Generated.Ypb.HandshakeResponse)

  rpc(
    :VerifySystemCertificate,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.VerifySystemCertificateResponse
  )

  rpc(:InstallMITMCertificate, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GeneralResponse)

  rpc(:MITM, stream(ExYak.Generated.Ypb.MITMRequest), stream(ExYak.Generated.Ypb.MITMResponse))

  rpc(
    :SetMITMFilter,
    ExYak.Generated.Ypb.SetMITMFilterRequest,
    ExYak.Generated.Ypb.SetMITMFilterResponse
  )

  rpc(:GetMITMFilter, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.SetMITMFilterRequest)

  rpc(:ResetMITMFilter, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.SetMITMFilterRequest)

  rpc(:DownloadMITMCert, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.MITMCert)

  rpc(:DownloadMITMGMCert, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.MITMCert)

  rpc(
    :WatchProcessConnection,
    stream(ExYak.Generated.Ypb.WatchProcessRequest),
    stream(ExYak.Generated.Ypb.WatchProcessResponse)
  )

  rpc(
    :MITMV2,
    stream(ExYak.Generated.Ypb.MITMV2Request),
    stream(ExYak.Generated.Ypb.MITMV2Response)
  )

  rpc(:OpenPort, stream(ExYak.Generated.Ypb.Input), stream(ExYak.Generated.Ypb.Output))

  rpc(:Exec, ExYak.Generated.Ypb.ExecRequest, stream(ExYak.Generated.Ypb.ExecResult))

  rpc(
    :QueryExecHistory,
    ExYak.Generated.Ypb.ExecHistoryRequest,
    ExYak.Generated.Ypb.ExecHistoryRecordResponse
  )

  rpc(:RemoveExecHistory, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(:LoadNucleiTemplates, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(:AutoUpdateYakModule, ExYak.Generated.Ypb.Empty, stream(ExYak.Generated.Ypb.ExecResult))

  rpc(:ExecYakScript, ExYak.Generated.Ypb.ExecRequest, stream(ExYak.Generated.Ypb.ExecResult))

  rpc(
    :ExecBatchYakScript,
    ExYak.Generated.Ypb.ExecBatchYakScriptRequest,
    stream(ExYak.Generated.Ypb.ExecBatchYakScriptResult)
  )

  rpc(
    :GetExecBatchYakScriptUnfinishedTask,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetExecBatchYakScriptUnfinishedTaskResponse
  )

  rpc(
    :GetExecBatchYakScriptUnfinishedTaskByUid,
    ExYak.Generated.Ypb.GetExecBatchYakScriptUnfinishedTaskByUidRequest,
    ExYak.Generated.Ypb.ExecBatchYakScriptRequest
  )

  rpc(
    :PopExecBatchYakScriptUnfinishedTaskByUid,
    ExYak.Generated.Ypb.GetExecBatchYakScriptUnfinishedTaskByUidRequest,
    ExYak.Generated.Ypb.ExecBatchYakScriptRequest
  )

  rpc(
    :RecoverExecBatchYakScriptUnfinishedTask,
    ExYak.Generated.Ypb.RecoverExecBatchYakScriptUnfinishedTaskRequest,
    stream(ExYak.Generated.Ypb.ExecBatchYakScriptResult)
  )

  rpc(
    :QueryYakScript,
    ExYak.Generated.Ypb.QueryYakScriptRequest,
    ExYak.Generated.Ypb.QueryYakScriptResponse
  )

  rpc(
    :QueryYakScriptByYakScriptName,
    ExYak.Generated.Ypb.QueryYakScriptRequest,
    stream(ExYak.Generated.Ypb.YakScript)
  )

  rpc(:SaveYakScript, ExYak.Generated.Ypb.YakScript, ExYak.Generated.Ypb.YakScript)

  rpc(:DeleteYakScript, ExYak.Generated.Ypb.DeleteYakScriptRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetYakScriptById,
    ExYak.Generated.Ypb.GetYakScriptByIdRequest,
    ExYak.Generated.Ypb.YakScript
  )

  rpc(
    :GetYakScriptByName,
    ExYak.Generated.Ypb.GetYakScriptByNameRequest,
    ExYak.Generated.Ypb.YakScript
  )

  rpc(
    :GetYakScriptByOnlineID,
    ExYak.Generated.Ypb.GetYakScriptByOnlineIDRequest,
    ExYak.Generated.Ypb.YakScript
  )

  rpc(:IgnoreYakScript, ExYak.Generated.Ypb.DeleteYakScriptRequest, ExYak.Generated.Ypb.Empty)

  rpc(:UnIgnoreYakScript, ExYak.Generated.Ypb.DeleteYakScriptRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :ExportYakScript,
    ExYak.Generated.Ypb.ExportYakScriptRequest,
    ExYak.Generated.Ypb.ExportYakScriptResponse
  )

  rpc(
    :ExportYakScriptStream,
    ExYak.Generated.Ypb.ExportYakScriptStreamRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :ImportYakScriptStream,
    ExYak.Generated.Ypb.ImportYakScriptStreamRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :ExecutePacketYakScript,
    ExYak.Generated.Ypb.ExecutePacketYakScriptParams,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :ExecuteBatchPacketYakScript,
    ExYak.Generated.Ypb.ExecuteBatchPacketYakScriptParams,
    stream(ExYak.Generated.Ypb.ExecBatchYakScriptResult)
  )

  rpc(:GetYakScriptTags, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GetYakScriptTagsResponse)

  rpc(
    :QueryYakScriptLocalAndUser,
    ExYak.Generated.Ypb.QueryYakScriptLocalAndUserRequest,
    ExYak.Generated.Ypb.QueryYakScriptLocalAndUserResponse
  )

  rpc(
    :QueryYakScriptByOnlineGroup,
    ExYak.Generated.Ypb.QueryYakScriptByOnlineGroupRequest,
    ExYak.Generated.Ypb.QueryYakScriptLocalAndUserResponse
  )

  rpc(
    :QueryYakScriptLocalAll,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.QueryYakScriptLocalAndUserResponse
  )

  rpc(
    :QueryYakScriptByNames,
    ExYak.Generated.Ypb.QueryYakScriptByNamesRequest,
    ExYak.Generated.Ypb.QueryYakScriptByNamesResponse
  )

  rpc(
    :QueryYakScriptByIsCore,
    ExYak.Generated.Ypb.QueryYakScriptByIsCoreRequest,
    ExYak.Generated.Ypb.QueryYakScriptByIsCoreResponse
  )

  rpc(
    :QueryYakScriptRiskDetailByCWE,
    ExYak.Generated.Ypb.QueryYakScriptRiskDetailByCWERequest,
    ExYak.Generated.Ypb.QueryYakScriptRiskDetailByCWEResponse
  )

  rpc(
    :YakScriptRiskTypeList,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.YakScriptRiskTypeListResponse
  )

  rpc(
    :SaveNewYakScript,
    ExYak.Generated.Ypb.SaveNewYakScriptRequest,
    ExYak.Generated.Ypb.YakScript
  )

  rpc(
    :SaveYakScriptToOnline,
    ExYak.Generated.Ypb.SaveYakScriptToOnlineRequest,
    stream(ExYak.Generated.Ypb.SaveYakScriptToOnlineResponse)
  )

  rpc(
    :ExportLocalYakScript,
    ExYak.Generated.Ypb.ExportLocalYakScriptRequest,
    ExYak.Generated.Ypb.ExportLocalYakScriptResponse
  )

  rpc(
    :ExportLocalYakScriptStream,
    ExYak.Generated.Ypb.ExportLocalYakScriptRequest,
    stream(ExYak.Generated.Ypb.ExportYakScriptLocalResponse)
  )

  rpc(
    :ImportYakScript,
    ExYak.Generated.Ypb.ImportYakScriptRequest,
    stream(ExYak.Generated.Ypb.ImportYakScriptResult)
  )

  rpc(
    :SetYakScriptSkipUpdate,
    ExYak.Generated.Ypb.SetYakScriptSkipUpdateRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :QueryYakScriptSkipUpdate,
    ExYak.Generated.Ypb.QueryYakScriptRequest,
    ExYak.Generated.Ypb.QueryYakScriptSkipUpdateResponse
  )

  rpc(
    :QueryYakScriptGroup,
    ExYak.Generated.Ypb.QueryYakScriptGroupRequest,
    ExYak.Generated.Ypb.QueryYakScriptGroupResponse
  )

  rpc(
    :SaveYakScriptGroup,
    ExYak.Generated.Ypb.SaveYakScriptGroupRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :RenameYakScriptGroup,
    ExYak.Generated.Ypb.RenameYakScriptGroupRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :DeleteYakScriptGroup,
    ExYak.Generated.Ypb.DeleteYakScriptGroupRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :GetYakScriptGroup,
    ExYak.Generated.Ypb.QueryYakScriptRequest,
    ExYak.Generated.Ypb.GetYakScriptGroupResponse
  )

  rpc(
    :ResetYakScriptGroup,
    ExYak.Generated.Ypb.ResetYakScriptGroupRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:SetGroup, ExYak.Generated.Ypb.SetGroupRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetHTTPFlowByHash,
    ExYak.Generated.Ypb.GetHTTPFlowByHashRequest,
    ExYak.Generated.Ypb.HTTPFlow
  )

  rpc(:GetHTTPFlowById, ExYak.Generated.Ypb.GetHTTPFlowByIdRequest, ExYak.Generated.Ypb.HTTPFlow)

  rpc(
    :GetHTTPFlowBodyById,
    ExYak.Generated.Ypb.GetHTTPFlowBodyByIdRequest,
    stream(ExYak.Generated.Ypb.GetHTTPFlowBodyByIdResponse)
  )

  rpc(
    :GetHTTPFlowByIds,
    ExYak.Generated.Ypb.GetHTTPFlowByIdsRequest,
    ExYak.Generated.Ypb.HTTPFlows
  )

  rpc(
    :QueryHTTPFlows,
    ExYak.Generated.Ypb.QueryHTTPFlowRequest,
    ExYak.Generated.Ypb.QueryHTTPFlowResponse
  )

  rpc(:DeleteHTTPFlows, ExYak.Generated.Ypb.DeleteHTTPFlowRequest, ExYak.Generated.Ypb.Empty)

  rpc(:SetTagForHTTPFlow, ExYak.Generated.Ypb.SetTagForHTTPFlowRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :QueryHTTPFlowsIds,
    ExYak.Generated.Ypb.QueryHTTPFlowsIdsRequest,
    ExYak.Generated.Ypb.QueryHTTPFlowsIdsResponse
  )

  rpc(
    :HTTPFlowsFieldGroup,
    ExYak.Generated.Ypb.HTTPFlowsFieldGroupRequest,
    ExYak.Generated.Ypb.HTTPFlowsFieldGroupResponse
  )

  rpc(
    :HTTPFlowsShare,
    ExYak.Generated.Ypb.HTTPFlowsShareRequest,
    ExYak.Generated.Ypb.HTTPFlowsShareResponse
  )

  rpc(:HTTPFlowsExtract, ExYak.Generated.Ypb.HTTPFlowsExtractRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetHTTPFlowBare,
    ExYak.Generated.Ypb.HTTPFlowBareRequest,
    ExYak.Generated.Ypb.HTTPFlowBareResponse
  )

  rpc(
    :ExportHTTPFlows,
    ExYak.Generated.Ypb.ExportHTTPFlowsRequest,
    ExYak.Generated.Ypb.QueryHTTPFlowResponse
  )

  rpc(:HTTPFlowsToOnline, ExYak.Generated.Ypb.HTTPFlowsToOnlineRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :QueryHTTPFlowsProcessNames,
    ExYak.Generated.Ypb.QueryHTTPFlowRequest,
    ExYak.Generated.Ypb.QueryHTTPFlowsProcessNamesResponse
  )

  rpc(
    :HTTPFlowsToOnlineBatch,
    ExYak.Generated.Ypb.HTTPFlowsToOnlineBatchRequest,
    ExYak.Generated.Ypb.HTTPFlowsToOnlineBatchResponse
  )

  rpc(
    :AnalyzeHTTPFlow,
    ExYak.Generated.Ypb.AnalyzeHTTPFlowRequest,
    stream(ExYak.Generated.Ypb.AnalyzeHTTPFlowResponse)
  )

  rpc(:ExtractUrl, ExYak.Generated.Ypb.FuzzerRequest, ExYak.Generated.Ypb.ExtractedUrl)

  rpc(
    :GetHistoryHTTPFuzzerTask,
    ExYak.Generated.Ypb.GetHistoryHTTPFuzzerTaskRequest,
    ExYak.Generated.Ypb.HistoryHTTPFuzzerTaskDetail
  )

  rpc(
    :QueryHistoryHTTPFuzzerTask,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.HistoryHTTPFuzzerTasks
  )

  rpc(
    :QueryHistoryHTTPFuzzerTaskEx,
    ExYak.Generated.Ypb.QueryHistoryHTTPFuzzerTaskExParams,
    ExYak.Generated.Ypb.HistoryHTTPFuzzerTasksResponse
  )

  rpc(
    :DeleteHistoryHTTPFuzzerTask,
    ExYak.Generated.Ypb.DeleteHistoryHTTPFuzzerTaskRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:HTTPFuzzer, ExYak.Generated.Ypb.FuzzerRequest, stream(ExYak.Generated.Ypb.FuzzerResponse))

  rpc(
    :HTTPFuzzerSequence,
    ExYak.Generated.Ypb.FuzzerRequests,
    stream(ExYak.Generated.Ypb.FuzzerSequenceResponse)
  )

  rpc(
    :HTTPFuzzerGroup,
    ExYak.Generated.Ypb.GroupHTTPFuzzerRequest,
    stream(ExYak.Generated.Ypb.GroupHTTPFuzzerResponse)
  )

  rpc(
    :PreloadHTTPFuzzerParams,
    ExYak.Generated.Ypb.PreloadHTTPFuzzerParamsRequest,
    ExYak.Generated.Ypb.PreloadHTTPFuzzerParamsResponse
  )

  rpc(
    :RenderVariables,
    ExYak.Generated.Ypb.RenderVariablesRequest,
    ExYak.Generated.Ypb.RenderVariablesResponse
  )

  rpc(
    :MatchHTTPResponse,
    ExYak.Generated.Ypb.MatchHTTPResponseParams,
    ExYak.Generated.Ypb.MatchHTTPResponseResult
  )

  rpc(
    :ExtractHTTPResponse,
    ExYak.Generated.Ypb.ExtractHTTPResponseParams,
    ExYak.Generated.Ypb.ExtractHTTPResponseResult
  )

  rpc(
    :RedirectRequest,
    ExYak.Generated.Ypb.RedirectRequestParams,
    ExYak.Generated.Ypb.FuzzerResponse
  )

  rpc(
    :HTTPRequestMutate,
    ExYak.Generated.Ypb.HTTPRequestMutateParams,
    ExYak.Generated.Ypb.MutateResult
  )

  rpc(
    :HTTPResponseMutate,
    ExYak.Generated.Ypb.HTTPResponseMutateParams,
    ExYak.Generated.Ypb.MutateResult
  )

  rpc(
    :FixUploadPacket,
    ExYak.Generated.Ypb.FixUploadPacketRequest,
    ExYak.Generated.Ypb.FixUploadPacketResponse
  )

  rpc(
    :IsMultipartFormDataRequest,
    ExYak.Generated.Ypb.FixUploadPacketRequest,
    ExYak.Generated.Ypb.IsMultipartFormDataRequestResult
  )

  rpc(
    :GenerateExtractRule,
    ExYak.Generated.Ypb.GenerateExtractRuleRequest,
    ExYak.Generated.Ypb.GenerateExtractRuleResponse
  )

  rpc(
    :ExtractData,
    stream(ExYak.Generated.Ypb.ExtractDataRequest),
    stream(ExYak.Generated.Ypb.ExtractDataResponse)
  )

  rpc(
    :ImportHTTPFuzzerTaskFromYaml,
    ExYak.Generated.Ypb.ImportHTTPFuzzerTaskFromYamlRequest,
    ExYak.Generated.Ypb.ImportHTTPFuzzerTaskFromYamlResponse
  )

  rpc(
    :ExportHTTPFuzzerTaskToYaml,
    ExYak.Generated.Ypb.ExportHTTPFuzzerTaskToYamlRequest,
    ExYak.Generated.Ypb.ExportHTTPFuzzerTaskToYamlResponse
  )

  rpc(
    :RenderHTTPFuzzerPacket,
    ExYak.Generated.Ypb.RenderHTTPFuzzerPacketRequest,
    ExYak.Generated.Ypb.RenderHTTPFuzzerPacketResponse
  )

  rpc(:SaveFuzzerLabel, ExYak.Generated.Ypb.SaveFuzzerLabelRequest, ExYak.Generated.Ypb.Empty)

  rpc(:QueryFuzzerLabel, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.QueryFuzzerLabelResponse)

  rpc(:DeleteFuzzerLabel, ExYak.Generated.Ypb.DeleteFuzzerLabelRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :SaveFuzzerConfig,
    ExYak.Generated.Ypb.SaveFuzzerConfigRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QueryFuzzerConfig,
    ExYak.Generated.Ypb.QueryFuzzerConfigRequest,
    ExYak.Generated.Ypb.QueryFuzzerConfigResponse
  )

  rpc(
    :DeleteFuzzerConfig,
    ExYak.Generated.Ypb.DeleteFuzzerConfigRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QueryHTTPFuzzerResponseByTaskId,
    ExYak.Generated.Ypb.QueryHTTPFuzzerResponseByTaskIdRequest,
    ExYak.Generated.Ypb.QueryHTTPFuzzerResponseByTaskIdResponse
  )

  rpc(
    :CreateWebsocketFuzzer,
    stream(ExYak.Generated.Ypb.ClientWebsocketRequest),
    stream(ExYak.Generated.Ypb.ClientWebsocketResponse)
  )

  rpc(
    :QueryWebsocketFlowByHTTPFlowWebsocketHash,
    ExYak.Generated.Ypb.QueryWebsocketFlowByHTTPFlowWebsocketHashRequest,
    ExYak.Generated.Ypb.WebsocketFlows
  )

  rpc(
    :DeleteWebsocketFlowByHTTPFlowWebsocketHash,
    ExYak.Generated.Ypb.DeleteWebsocketFlowByHTTPFlowWebsocketHashRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:DeleteWebsocketFlowAll, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(
    :ConvertFuzzerResponseToHTTPFlow,
    ExYak.Generated.Ypb.FuzzerResponse,
    ExYak.Generated.Ypb.HTTPFlow
  )

  rpc(
    :StringFuzzer,
    ExYak.Generated.Ypb.StringFuzzerRequest,
    ExYak.Generated.Ypb.StringFuzzerResponse
  )

  rpc(
    :HTTPRequestAnalyzer,
    ExYak.Generated.Ypb.HTTPRequestAnalysisMaterial,
    ExYak.Generated.Ypb.HTTPRequestAnalysis
  )

  rpc(:CreateSnippet, ExYak.Generated.Ypb.SnippetsRequest, ExYak.Generated.Ypb.Empty)

  rpc(:UpdateSnippet, ExYak.Generated.Ypb.EditSnippetsRequest, ExYak.Generated.Ypb.Empty)

  rpc(:DeleteSnippets, ExYak.Generated.Ypb.QuerySnippetsRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :QuerySnippets,
    ExYak.Generated.Ypb.QuerySnippetsRequest,
    ExYak.Generated.Ypb.SnippetsResponse
  )

  rpc(:Codec, ExYak.Generated.Ypb.CodecRequest, ExYak.Generated.Ypb.CodecResponse)

  rpc(:NewCodec, ExYak.Generated.Ypb.CodecRequestFlow, ExYak.Generated.Ypb.CodecResponse)

  rpc(:GetAllCodecMethods, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.CodecMethods)

  rpc(:SaveCodecFlow, ExYak.Generated.Ypb.CustomizeCodecFlow, ExYak.Generated.Ypb.Empty)

  rpc(:UpdateCodecFlow, ExYak.Generated.Ypb.UpdateCodecFlowRequest, ExYak.Generated.Ypb.Empty)

  rpc(:DeleteCodecFlow, ExYak.Generated.Ypb.DeleteCodecFlowRequest, ExYak.Generated.Ypb.Empty)

  rpc(:GetAllCodecFlow, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GetCodecFlowResponse)

  rpc(
    :PacketPrettifyHelper,
    ExYak.Generated.Ypb.PacketPrettifyHelperRequest,
    ExYak.Generated.Ypb.PacketPrettifyHelperResponse
  )

  rpc(
    :QueryPayload,
    ExYak.Generated.Ypb.QueryPayloadRequest,
    ExYak.Generated.Ypb.QueryPayloadResponse
  )

  rpc(
    :QueryPayloadFromFile,
    ExYak.Generated.Ypb.QueryPayloadFromFileRequest,
    ExYak.Generated.Ypb.QueryPayloadFromFileResponse
  )

  rpc(:DeletePayloadByFolder, ExYak.Generated.Ypb.NameRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :DeletePayloadByGroup,
    ExYak.Generated.Ypb.DeletePayloadByGroupRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:DeletePayload, ExYak.Generated.Ypb.DeletePayloadRequest, ExYak.Generated.Ypb.Empty)

  rpc(:SavePayload, ExYak.Generated.Ypb.SavePayloadRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :SavePayloadStream,
    ExYak.Generated.Ypb.SavePayloadRequest,
    stream(ExYak.Generated.Ypb.SavePayloadProgress)
  )

  rpc(
    :SavePayloadToFileStream,
    ExYak.Generated.Ypb.SavePayloadRequest,
    stream(ExYak.Generated.Ypb.SavePayloadProgress)
  )

  rpc(
    :SaveLargePayloadToFileStream,
    ExYak.Generated.Ypb.SavePayloadRequest,
    stream(ExYak.Generated.Ypb.SavePayloadProgress)
  )

  rpc(:RenamePayloadFolder, ExYak.Generated.Ypb.RenameRequest, ExYak.Generated.Ypb.Empty)

  rpc(:RenamePayloadGroup, ExYak.Generated.Ypb.RenameRequest, ExYak.Generated.Ypb.Empty)

  rpc(:UpdatePayload, ExYak.Generated.Ypb.UpdatePayloadRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :UpdatePayloadToFile,
    ExYak.Generated.Ypb.UpdatePayloadToFileRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :BackUpOrCopyPayloads,
    ExYak.Generated.Ypb.BackUpOrCopyPayloadsRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :GetAllPayloadGroup,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetAllPayloadGroupResponse
  )

  rpc(
    :UpdateAllPayloadGroup,
    ExYak.Generated.Ypb.UpdateAllPayloadGroupRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :GetAllPayload,
    ExYak.Generated.Ypb.GetAllPayloadRequest,
    ExYak.Generated.Ypb.GetAllPayloadResponse
  )

  rpc(
    :GetAllPayloadFromFile,
    ExYak.Generated.Ypb.GetAllPayloadRequest,
    stream(ExYak.Generated.Ypb.GetAllPayloadFromFileResponse)
  )

  rpc(
    :ExportAllPayload,
    ExYak.Generated.Ypb.GetAllPayloadRequest,
    stream(ExYak.Generated.Ypb.GetAllPayloadResponse)
  )

  rpc(
    :ExportAllPayloadFromFile,
    ExYak.Generated.Ypb.GetAllPayloadRequest,
    stream(ExYak.Generated.Ypb.GetAllPayloadResponse)
  )

  rpc(:CreatePayloadFolder, ExYak.Generated.Ypb.NameRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :RemoveDuplicatePayloads,
    ExYak.Generated.Ypb.NameRequest,
    stream(ExYak.Generated.Ypb.SavePayloadProgress)
  )

  rpc(
    :CoverPayloadGroupToDatabase,
    ExYak.Generated.Ypb.NameRequest,
    stream(ExYak.Generated.Ypb.SavePayloadProgress)
  )

  rpc(
    :ConvertPayloadGroupToDatabase,
    ExYak.Generated.Ypb.NameRequest,
    stream(ExYak.Generated.Ypb.SavePayloadProgress)
  )

  rpc(
    :MigratePayloads,
    ExYak.Generated.Ypb.Empty,
    stream(ExYak.Generated.Ypb.SavePayloadProgress)
  )

  rpc(
    :ExportPayloadBatch,
    ExYak.Generated.Ypb.ExportPayloadBatchRequest,
    stream(ExYak.Generated.Ypb.GetAllPayloadResponse)
  )

  rpc(
    :UploadPayloadToOnline,
    ExYak.Generated.Ypb.UploadPayloadToOnlineRequest,
    stream(ExYak.Generated.Ypb.DownloadProgress)
  )

  rpc(
    :DownloadPayload,
    ExYak.Generated.Ypb.DownloadPayloadRequest,
    stream(ExYak.Generated.Ypb.DownloadProgress)
  )

  rpc(
    :ExportPayloadDBAndFile,
    ExYak.Generated.Ypb.ExportPayloadDBAndFileRequest,
    stream(ExYak.Generated.Ypb.GetAllPayloadResponse)
  )

  rpc(
    :GetYakitCompletionRaw,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.YakitCompletionRawResponse
  )

  rpc(
    :GetYakVMBuildInMethodCompletion,
    ExYak.Generated.Ypb.GetYakVMBuildInMethodCompletionRequest,
    ExYak.Generated.Ypb.GetYakVMBuildInMethodCompletionResponse
  )

  rpc(
    :StaticAnalyzeError,
    ExYak.Generated.Ypb.StaticAnalyzeErrorRequest,
    ExYak.Generated.Ypb.StaticAnalyzeErrorResponse
  )

  rpc(
    :YaklangCompileAndFormat,
    ExYak.Generated.Ypb.YaklangCompileAndFormatRequest,
    ExYak.Generated.Ypb.YaklangCompileAndFormatResponse
  )

  rpc(
    :YaklangLanguageSuggestion,
    ExYak.Generated.Ypb.YaklangLanguageSuggestionRequest,
    ExYak.Generated.Ypb.YaklangLanguageSuggestionResponse
  )

  rpc(
    :YaklangLanguageFind,
    ExYak.Generated.Ypb.YaklangLanguageSuggestionRequest,
    ExYak.Generated.Ypb.YaklangLanguageFindResponse
  )

  rpc(
    :FuzzTagSuggestion,
    ExYak.Generated.Ypb.FuzzTagSuggestionRequest,
    ExYak.Generated.Ypb.YaklangLanguageSuggestionResponse
  )

  rpc(
    :YaklangInspectInformation,
    ExYak.Generated.Ypb.YaklangInspectInformationRequest,
    ExYak.Generated.Ypb.YaklangInspectInformationResponse
  )

  rpc(
    :YaklangGetCliCodeFromDatabase,
    ExYak.Generated.Ypb.YaklangGetCliCodeFromDatabaseRequest,
    ExYak.Generated.Ypb.YaklangGetCliCodeFromDatabaseResponse
  )

  rpc(:YaklangTerminal, stream(ExYak.Generated.Ypb.Input), stream(ExYak.Generated.Ypb.Output))

  rpc(:PortScan, ExYak.Generated.Ypb.PortScanRequest, stream(ExYak.Generated.Ypb.ExecResult))

  rpc(:ViewPortScanCode, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.SimpleScript)

  rpc(
    :SimpleDetect,
    ExYak.Generated.Ypb.RecordPortScanRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :SaveCancelSimpleDetect,
    ExYak.Generated.Ypb.RecordPortScanRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :SimpleDetectCreatReport,
    ExYak.Generated.Ypb.CreatReportRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :QuerySimpleDetectUnfinishedTask,
    ExYak.Generated.Ypb.QueryUnfinishedTaskRequest,
    ExYak.Generated.Ypb.QueryUnfinishedTaskResponse
  )

  rpc(
    :GetSimpleDetectRecordRequestById,
    ExYak.Generated.Ypb.GetUnfinishedTaskDetailByIdRequest,
    ExYak.Generated.Ypb.RecordPortScanRequest
  )

  rpc(
    :DeleteSimpleDetectUnfinishedTask,
    ExYak.Generated.Ypb.DeleteUnfinishedTaskRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :RecoverSimpleDetectTask,
    ExYak.Generated.Ypb.RecoverUnfinishedTaskRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :GetSimpleDetectUnfinishedTask,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetSimpleDetectUnfinishedTaskResponse
  )

  rpc(
    :GetSimpleDetectUnfinishedTaskByUid,
    ExYak.Generated.Ypb.GetExecBatchYakScriptUnfinishedTaskByUidRequest,
    ExYak.Generated.Ypb.RecordPortScanRequest
  )

  rpc(
    :PopSimpleDetectUnfinishedTaskByUid,
    ExYak.Generated.Ypb.GetExecBatchYakScriptUnfinishedTaskByUidRequest,
    ExYak.Generated.Ypb.RecordPortScanRequest
  )

  rpc(
    :RecoverSimpleDetectUnfinishedTask,
    ExYak.Generated.Ypb.RecoverExecBatchYakScriptUnfinishedTaskRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(:QueryPorts, ExYak.Generated.Ypb.QueryPortsRequest, ExYak.Generated.Ypb.QueryPortsResponse)

  rpc(:DeletePorts, ExYak.Generated.Ypb.DeletePortsRequest, ExYak.Generated.Ypb.Empty)

  rpc(:QueryHosts, ExYak.Generated.Ypb.QueryHostsRequest, ExYak.Generated.Ypb.QueryHostsResponse)

  rpc(:DeleteHosts, ExYak.Generated.Ypb.DeleteHostsRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :QueryDomains,
    ExYak.Generated.Ypb.QueryDomainsRequest,
    ExYak.Generated.Ypb.QueryDomainsResponse
  )

  rpc(:DeleteDomains, ExYak.Generated.Ypb.DeleteDomainsRequest, ExYak.Generated.Ypb.Empty)

  rpc(:QueryPortsGroup, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.QueryPortsGroupResponse)

  rpc(
    :UpdateFromYakitResource,
    ExYak.Generated.Ypb.UpdateFromYakitResourceRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:UpdateFromGithub, ExYak.Generated.Ypb.UpdateFromGithubRequest, ExYak.Generated.Ypb.Empty)

  rpc(:AddToMenu, ExYak.Generated.Ypb.AddToMenuRequest, ExYak.Generated.Ypb.Empty)

  rpc(:RemoveFromMenu, ExYak.Generated.Ypb.RemoveFromMenuRequest, ExYak.Generated.Ypb.Empty)

  rpc(:YakScriptIsInMenu, ExYak.Generated.Ypb.YakScriptIsInMenuRequest, ExYak.Generated.Ypb.Empty)

  rpc(:GetAllMenuItem, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.MenuByGroup)

  rpc(:DeleteAllMenuItem, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(:ImportMenuItem, ExYak.Generated.Ypb.ImportMenuItemRequest, ExYak.Generated.Ypb.Empty)

  rpc(:ExportMenuItem, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.ExportMenuItemResult)

  rpc(:GetMenuItemById, ExYak.Generated.Ypb.GetMenuItemByIdRequest, ExYak.Generated.Ypb.MenuItem)

  rpc(
    :QueryGroupsByYakScriptId,
    ExYak.Generated.Ypb.QueryGroupsByYakScriptIdRequest,
    ExYak.Generated.Ypb.GroupNames
  )

  rpc(:AddMenus, ExYak.Generated.Ypb.AddMenuRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :QueryAllMenuItem,
    ExYak.Generated.Ypb.QueryAllMenuItemRequest,
    ExYak.Generated.Ypb.MenuByGroup
  )

  rpc(:DeleteAllMenu, ExYak.Generated.Ypb.QueryAllMenuItemRequest, ExYak.Generated.Ypb.Empty)

  rpc(:AddToNavigation, ExYak.Generated.Ypb.AddToNavigationRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetAllNavigationItem,
    ExYak.Generated.Ypb.GetAllNavigationRequest,
    ExYak.Generated.Ypb.GetAllNavigationItemResponse
  )

  rpc(
    :DeleteAllNavigation,
    ExYak.Generated.Ypb.GetAllNavigationRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:AddOneNavigation, ExYak.Generated.Ypb.AddOneNavigationRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :QueryNavigationGroups,
    ExYak.Generated.Ypb.QueryNavigationGroupsRequest,
    ExYak.Generated.Ypb.GroupNames
  )

  rpc(
    :SaveMarkdownDocument,
    ExYak.Generated.Ypb.SaveMarkdownDocumentRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :GetMarkdownDocument,
    ExYak.Generated.Ypb.GetMarkdownDocumentRequest,
    ExYak.Generated.Ypb.GetMarkdownDocumentResponse
  )

  rpc(
    :DeleteMarkdownDocument,
    ExYak.Generated.Ypb.GetMarkdownDocumentRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :StartBasicCrawler,
    ExYak.Generated.Ypb.StartBasicCrawlerRequest,
    ExYak.Generated.Ypb.ExecResult
  )

  rpc(:ViewBasicCrawlerCode, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.SimpleScript)

  rpc(
    :GenerateWebsiteTree,
    ExYak.Generated.Ypb.GenerateWebsiteTreeRequest,
    ExYak.Generated.Ypb.GenerateWebsiteTreeResponse
  )

  rpc(
    :QueryYakScriptExecResult,
    ExYak.Generated.Ypb.QueryYakScriptExecResultRequest,
    ExYak.Generated.Ypb.QueryYakScriptExecResultResponse
  )

  rpc(
    :QueryYakScriptNameInExecResult,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.YakScriptNames
  )

  rpc(
    :DeleteYakScriptExecResult,
    ExYak.Generated.Ypb.DeleteYakScriptExecResultRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:DeleteYakScriptExec, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(:StartBrute, ExYak.Generated.Ypb.StartBruteParams, stream(ExYak.Generated.Ypb.ExecResult))

  rpc(
    :GetAvailableBruteTypes,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetAvailableBruteTypesResponse
  )

  rpc(
    :GetTunnelServerExternalIP,
    ExYak.Generated.Ypb.GetTunnelServerExternalIPParams,
    ExYak.Generated.Ypb.GetTunnelServerExternalIPResponse
  )

  rpc(
    :VerifyTunnelServerDomain,
    ExYak.Generated.Ypb.VerifyTunnelServerDomainParams,
    ExYak.Generated.Ypb.VerifyTunnelServerDomainResponse
  )

  rpc(
    :StartFacades,
    ExYak.Generated.Ypb.StartFacadesParams,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :StartFacadesWithYsoObject,
    ExYak.Generated.Ypb.StartFacadesWithYsoParams,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :ApplyClassToFacades,
    ExYak.Generated.Ypb.ApplyClassToFacadesParamsWithVerbose,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :BytesToBase64,
    ExYak.Generated.Ypb.BytesToBase64Request,
    ExYak.Generated.Ypb.BytesToBase64Response
  )

  rpc(
    :ConfigGlobalReverse,
    ExYak.Generated.Ypb.ConfigGlobalReverseParams,
    stream(ExYak.Generated.Ypb.Empty)
  )

  rpc(
    :AvailableLocalAddr,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.AvailableLocalAddrResponse
  )

  rpc(
    :GetGlobalReverseServer,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetGlobalReverseServerResponse
  )

  rpc(:QueryRisks, ExYak.Generated.Ypb.QueryRisksRequest, ExYak.Generated.Ypb.QueryRisksResponse)

  rpc(:QueryRisk, ExYak.Generated.Ypb.QueryRiskRequest, ExYak.Generated.Ypb.Risk)

  rpc(:DeleteRisk, ExYak.Generated.Ypb.DeleteRiskRequest, ExYak.Generated.Ypb.Empty)

  rpc(:QueryAvailableRiskType, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Fields)

  rpc(:QueryAvailableRiskLevel, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Fields)

  rpc(:QueryRiskTableStats, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.RiskTableStats)

  rpc(:ResetRiskTableStats, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(:QueryAvailableTarget, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Fields)

  rpc(
    :QueryNewRisk,
    ExYak.Generated.Ypb.QueryNewRiskRequest,
    ExYak.Generated.Ypb.QueryNewRiskResponse
  )

  rpc(:NewRiskRead, ExYak.Generated.Ypb.NewRiskReadRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :UploadRiskToOnline,
    ExYak.Generated.Ypb.UploadRiskToOnlineRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:SetTagForRisk, ExYak.Generated.Ypb.SetTagForRiskRequest, ExYak.Generated.Ypb.Empty)

  rpc(:QueryRiskTags, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.QueryRiskTagsResponse)

  rpc(:RiskFieldGroup, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.RiskFieldGroupResponse)

  rpc(
    :RiskFeedbackToOnline,
    ExYak.Generated.Ypb.UploadRiskToOnlineRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :QueryReports,
    ExYak.Generated.Ypb.QueryReportsRequest,
    ExYak.Generated.Ypb.QueryReportsResponse
  )

  rpc(:QueryReport, ExYak.Generated.Ypb.QueryReportRequest, ExYak.Generated.Ypb.Report)

  rpc(:DeleteReport, ExYak.Generated.Ypb.DeleteReportRequest, ExYak.Generated.Ypb.Empty)

  rpc(:QueryAvailableReportFrom, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Fields)

  rpc(:DownloadReport, ExYak.Generated.Ypb.DownloadReportRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetAllYsoGadgetOptions,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.YsoOptionsWithVerbose
  )

  rpc(
    :GetAllYsoClassOptions,
    ExYak.Generated.Ypb.YsoOptionsRequerstWithVerbose,
    ExYak.Generated.Ypb.YsoOptionsWithVerbose
  )

  rpc(
    :GetAllYsoClassGeneraterOptions,
    ExYak.Generated.Ypb.YsoOptionsRequerstWithVerbose,
    ExYak.Generated.Ypb.YsoClassOptionsResponseWithVerbose
  )

  rpc(
    :GenerateYsoCode,
    ExYak.Generated.Ypb.YsoOptionsRequerstWithVerbose,
    ExYak.Generated.Ypb.YsoCodeResponse
  )

  rpc(
    :GenerateYsoBytes,
    ExYak.Generated.Ypb.YsoOptionsRequerstWithVerbose,
    ExYak.Generated.Ypb.YsoBytesResponse
  )

  rpc(:YsoDump, ExYak.Generated.Ypb.YsoBytesObject, ExYak.Generated.Ypb.YsoDumpResponse)

  rpc(:CreateWebShell, ExYak.Generated.Ypb.WebShell, ExYak.Generated.Ypb.WebShell)

  rpc(:DeleteWebShell, ExYak.Generated.Ypb.DeleteWebShellRequest, ExYak.Generated.Ypb.Empty)

  rpc(:UpdateWebShell, ExYak.Generated.Ypb.WebShell, ExYak.Generated.Ypb.WebShell)

  rpc(
    :QueryWebShells,
    ExYak.Generated.Ypb.QueryWebShellsRequest,
    ExYak.Generated.Ypb.QueryWebShellsResponse
  )

  rpc(:Ping, ExYak.Generated.Ypb.WebShellRequest, ExYak.Generated.Ypb.WebShellResponse)

  rpc(:GetBasicInfo, ExYak.Generated.Ypb.WebShellRequest, ExYak.Generated.Ypb.WebShellResponse)

  rpc(:GenerateWebShell, ExYak.Generated.Ypb.ShellGenerate, ExYak.Generated.Ypb.WebShellResponse)

  rpc(:SetYakBridgeLogServer, ExYak.Generated.Ypb.YakDNSLogBridgeAddr, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetCurrentYakBridgeLogServer,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.YakDNSLogBridgeAddr
  )

  rpc(
    :RequireDNSLogDomain,
    ExYak.Generated.Ypb.YakDNSLogBridgeAddr,
    ExYak.Generated.Ypb.DNSLogRootDomain
  )

  rpc(
    :RequireDNSLogDomainByScript,
    ExYak.Generated.Ypb.RequireDNSLogDomainByScriptRequest,
    ExYak.Generated.Ypb.DNSLogRootDomain
  )

  rpc(
    :QueryDNSLogByToken,
    ExYak.Generated.Ypb.QueryDNSLogByTokenRequest,
    ExYak.Generated.Ypb.QueryDNSLogByTokenResponse
  )

  rpc(
    :QueryDNSLogTokenByScript,
    ExYak.Generated.Ypb.RequireDNSLogDomainByScriptRequest,
    ExYak.Generated.Ypb.QueryDNSLogByTokenResponse
  )

  rpc(
    :RequireICMPRandomLength,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.RequireICMPRandomLengthResponse
  )

  rpc(
    :QueryICMPTrigger,
    ExYak.Generated.Ypb.QueryICMPTriggerRequest,
    ExYak.Generated.Ypb.QueryICMPTriggerResponse
  )

  rpc(:RequireRandomPortToken, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.RandomPortInfo)

  rpc(
    :QueryRandomPortTrigger,
    ExYak.Generated.Ypb.QueryRandomPortTriggerRequest,
    ExYak.Generated.Ypb.RandomPortTriggerNotification
  )

  rpc(
    :QuerySupportedDnsLogPlatforms,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.QuerySupportedDnsLogPlatformsResponse
  )

  rpc(:GetAvailableYakScriptTags, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Fields)

  rpc(:ForceUpdateAvailableYakScriptTags, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(
    :ExecYakitPluginsByYakScriptFilter,
    ExYak.Generated.Ypb.ExecYakitPluginsByYakScriptFilterRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :GenerateYakCodeByPacket,
    ExYak.Generated.Ypb.GenerateYakCodeByPacketRequest,
    ExYak.Generated.Ypb.GenerateYakCodeByPacketResponse
  )

  rpc(
    :GenerateCSRFPocByPacket,
    ExYak.Generated.Ypb.GenerateCSRFPocByPacketRequest,
    ExYak.Generated.Ypb.GenerateCSRFPocByPacketResponse
  )

  rpc(
    :ExportMITMReplacerRules,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.ExportMITMReplacerRulesResponse
  )

  rpc(
    :ImportMITMReplacerRules,
    ExYak.Generated.Ypb.ImportMITMReplacerRulesRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:GetCurrentRules, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.MITMContentReplacers)

  rpc(:SetCurrentRules, ExYak.Generated.Ypb.MITMContentReplacers, ExYak.Generated.Ypb.Empty)

  rpc(
    :QueryMITMReplacerRules,
    ExYak.Generated.Ypb.QueryMITMReplacerRulesRequest,
    ExYak.Generated.Ypb.QueryMITMReplacerRulesResponse
  )

  rpc(
    :DeduplicateMITMReplacerRules,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :GenerateURL,
    ExYak.Generated.Ypb.GenerateURLRequest,
    ExYak.Generated.Ypb.GenerateURLResponse
  )

  rpc(
    :ExtractDataToFile,
    stream(ExYak.Generated.Ypb.ExtractDataToFileRequest),
    stream(ExYak.Generated.Ypb.ExtractDataToFileResult)
  )

  rpc(:AutoDecode, ExYak.Generated.Ypb.AutoDecodeRequest, ExYak.Generated.Ypb.AutoDecodeResponse)

  rpc(:GetSystemProxy, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GetSystemProxyResult)

  rpc(:SetSystemProxy, ExYak.Generated.Ypb.SetSystemProxyRequest, ExYak.Generated.Ypb.Empty)

  rpc(:GetKey, ExYak.Generated.Ypb.GetKeyRequest, ExYak.Generated.Ypb.GetKeyResult)

  rpc(:SetKey, ExYak.Generated.Ypb.SetKeyRequest, ExYak.Generated.Ypb.Empty)

  rpc(:DelKey, ExYak.Generated.Ypb.GetKeyRequest, ExYak.Generated.Ypb.Empty)

  rpc(:GetAllProcessEnvKey, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GetProcessEnvKeyResult)

  rpc(:SetProcessEnvKey, ExYak.Generated.Ypb.SetKeyRequest, ExYak.Generated.Ypb.Empty)

  rpc(:GetProjectKey, ExYak.Generated.Ypb.GetKeyRequest, ExYak.Generated.Ypb.GetKeyResult)

  rpc(:SetProjectKey, ExYak.Generated.Ypb.SetKeyRequest, ExYak.Generated.Ypb.Empty)

  rpc(:GetOnlineProfile, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.OnlineProfile)

  rpc(:SetOnlineProfile, ExYak.Generated.Ypb.OnlineProfile, ExYak.Generated.Ypb.Empty)

  rpc(
    :DownloadOnlinePluginById,
    ExYak.Generated.Ypb.DownloadOnlinePluginByIdRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :DownloadOnlinePluginByIds,
    ExYak.Generated.Ypb.DownloadOnlinePluginByIdsRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :DownloadOnlinePluginAll,
    ExYak.Generated.Ypb.DownloadOnlinePluginByTokenRequest,
    stream(ExYak.Generated.Ypb.DownloadOnlinePluginProgress)
  )

  rpc(
    :DeletePluginByUserID,
    ExYak.Generated.Ypb.DeletePluginByUserIDRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:DeleteAllLocalPlugins, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetYakScriptTagsAndType,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetYakScriptTagsAndTypeResponse
  )

  rpc(
    :DeleteLocalPluginsByWhere,
    ExYak.Generated.Ypb.DeleteLocalPluginsByWhereRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :DownloadOnlinePluginByScriptNames,
    ExYak.Generated.Ypb.DownloadOnlinePluginByScriptNamesRequest,
    ExYak.Generated.Ypb.DownloadOnlinePluginByScriptNamesResponse
  )

  rpc(
    :DownloadOnlinePlugins,
    ExYak.Generated.Ypb.DownloadOnlinePluginsRequest,
    stream(ExYak.Generated.Ypb.DownloadOnlinePluginProgress)
  )

  rpc(
    :DownloadOnlinePluginBatch,
    ExYak.Generated.Ypb.DownloadOnlinePluginsRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :DownloadOnlinePluginByPluginName,
    ExYak.Generated.Ypb.DownloadOnlinePluginByScriptNamesRequest,
    ExYak.Generated.Ypb.DownloadOnlinePluginByScriptNamesResponse
  )

  rpc(
    :DownloadOnlinePluginByUUID,
    ExYak.Generated.Ypb.DownloadOnlinePluginByUUIDRequest,
    ExYak.Generated.Ypb.YakScript
  )

  rpc(
    :QueryOnlinePlugins,
    ExYak.Generated.Ypb.QueryOnlinePluginsRequest,
    ExYak.Generated.Ypb.QueryOnlinePluginsResponse
  )

  rpc(
    :ExecPacketScan,
    ExYak.Generated.Ypb.ExecPacketScanRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(:GetEngineDefaultProxy, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.DefaultProxyResult)

  rpc(:SetEngineDefaultProxy, ExYak.Generated.Ypb.DefaultProxyResult, ExYak.Generated.Ypb.Empty)

  rpc(:GetMachineID, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GetMachineIDResponse)

  rpc(:GetLicense, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GetLicenseResponse)

  rpc(:CheckLicense, ExYak.Generated.Ypb.CheckLicenseRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetRequestBodyByHTTPFlowID,
    ExYak.Generated.Ypb.DownloadBodyByHTTPFlowIDRequest,
    ExYak.Generated.Ypb.Bytes
  )

  rpc(
    :GetResponseBodyByHTTPFlowID,
    ExYak.Generated.Ypb.DownloadBodyByHTTPFlowIDRequest,
    ExYak.Generated.Ypb.Bytes
  )

  rpc(:GetHTTPPacketBody, ExYak.Generated.Ypb.GetHTTPPacketBodyRequest, ExYak.Generated.Ypb.Bytes)

  rpc(
    :RegisterFacadesHTTP,
    ExYak.Generated.Ypb.RegisterFacadesHTTPRequest,
    ExYak.Generated.Ypb.RegisterFacadesHTTPResponse
  )

  rpc(
    :ResetAndInvalidUserData,
    ExYak.Generated.Ypb.ResetAndInvalidUserDataRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :CreateYaklangShell,
    stream(ExYak.Generated.Ypb.YaklangShellRequest),
    stream(ExYak.Generated.Ypb.YaklangShellResponse)
  )

  rpc(
    :AttachCombinedOutput,
    ExYak.Generated.Ypb.AttachCombinedOutputRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :IsPrivilegedForNetRaw,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.IsPrivilegedForNetRawResponse
  )

  rpc(:PromotePermissionForUserPcap, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(:SetCurrentProject, ExYak.Generated.Ypb.SetCurrentProjectRequest, ExYak.Generated.Ypb.Empty)

  rpc(:GetCurrentProject, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.ProjectDescription)

  rpc(
    :GetCurrentProjectEx,
    ExYak.Generated.Ypb.GetCurrentProjectExRequest,
    ExYak.Generated.Ypb.ProjectDescription
  )

  rpc(
    :GetProjects,
    ExYak.Generated.Ypb.GetProjectsRequest,
    ExYak.Generated.Ypb.GetProjectsResponse
  )

  rpc(:NewProject, ExYak.Generated.Ypb.NewProjectRequest, ExYak.Generated.Ypb.NewProjectResponse)

  rpc(
    :UpdateProject,
    ExYak.Generated.Ypb.NewProjectRequest,
    ExYak.Generated.Ypb.NewProjectResponse
  )

  rpc(
    :IsProjectNameValid,
    ExYak.Generated.Ypb.IsProjectNameValidRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(:RemoveProject, ExYak.Generated.Ypb.RemoveProjectRequest, ExYak.Generated.Ypb.Empty)

  rpc(:DeleteProject, ExYak.Generated.Ypb.DeleteProjectRequest, ExYak.Generated.Ypb.Empty)

  rpc(:GetDefaultProject, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.ProjectDescription)

  rpc(
    :GetDefaultProjectEx,
    ExYak.Generated.Ypb.GetDefaultProjectExRequest,
    ExYak.Generated.Ypb.ProjectDescription
  )

  rpc(
    :QueryProjectDetail,
    ExYak.Generated.Ypb.QueryProjectDetailRequest,
    ExYak.Generated.Ypb.ProjectDescription
  )

  rpc(:GetTemporaryProject, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.ProjectDescription)

  rpc(
    :GetTemporaryProjectEx,
    ExYak.Generated.Ypb.GetTemporaryProjectExRequest,
    ExYak.Generated.Ypb.ProjectDescription
  )

  rpc(
    :ExportProject,
    ExYak.Generated.Ypb.ExportProjectRequest,
    stream(ExYak.Generated.Ypb.ProjectIOProgress)
  )

  rpc(
    :ImportProject,
    ExYak.Generated.Ypb.ImportProjectRequest,
    stream(ExYak.Generated.Ypb.ProjectIOProgress)
  )

  rpc(:MigrateLegacyDatabase, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.Empty)

  rpc(
    :QueryMITMRuleExtractedData,
    ExYak.Generated.Ypb.QueryMITMRuleExtractedDataRequest,
    ExYak.Generated.Ypb.QueryMITMRuleExtractedDataResponse
  )

  rpc(
    :QueryMITMExtractedAggregate,
    ExYak.Generated.Ypb.QueryMITMExtractedAggregateRequest,
    ExYak.Generated.Ypb.QueryMITMExtractedAggregateResponse
  )

  rpc(
    :ExportMITMRuleExtractedData,
    ExYak.Generated.Ypb.ExportMITMRuleExtractedDataRequest,
    stream(ExYak.Generated.Ypb.ExportMITMRuleExtractedDataResponse)
  )

  rpc(
    :DeleteMITMRuleExtractedData,
    ExYak.Generated.Ypb.DeleteMITMRuleExtractedDataRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :DeduplicateMITMRuleExtractedData,
    ExYak.Generated.Ypb.DeduplicateMITMRuleExtractedDataRequest,
    ExYak.Generated.Ypb.DeduplicateMITMRuleExtractedDataResponse
  )

  rpc(
    :ImportChaosMakerRules,
    ExYak.Generated.Ypb.ImportChaosMakerRulesRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :QueryChaosMakerRule,
    ExYak.Generated.Ypb.QueryChaosMakerRuleRequest,
    ExYak.Generated.Ypb.QueryChaosMakerRuleResponse
  )

  rpc(
    :DeleteChaosMakerRuleByID,
    ExYak.Generated.Ypb.DeleteChaosMakerRuleByIDRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :ExecuteChaosMakerRule,
    ExYak.Generated.Ypb.ExecuteChaosMakerRuleRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :IsRemoteAddrAvailable,
    ExYak.Generated.Ypb.IsRemoteAddrAvailableRequest,
    ExYak.Generated.Ypb.IsRemoteAddrAvailableResponse
  )

  rpc(
    :ConnectVulinboxAgent,
    ExYak.Generated.Ypb.IsRemoteAddrAvailableRequest,
    ExYak.Generated.Ypb.IsRemoteAddrAvailableResponse
  )

  rpc(
    :GetRegisteredVulinboxAgent,
    ExYak.Generated.Ypb.GetRegisteredAgentRequest,
    ExYak.Generated.Ypb.GetRegisteredAgentResponse
  )

  rpc(
    :DisconnectVulinboxAgent,
    ExYak.Generated.Ypb.DisconnectVulinboxAgentRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :IsCVEDatabaseReady,
    ExYak.Generated.Ypb.IsCVEDatabaseReadyRequest,
    ExYak.Generated.Ypb.IsCVEDatabaseReadyResponse
  )

  rpc(
    :UpdateCVEDatabase,
    ExYak.Generated.Ypb.UpdateCVEDatabaseRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :ExportsProfileDatabase,
    ExYak.Generated.Ypb.ExportsProfileDatabaseRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :ImportsProfileDatabase,
    ExYak.Generated.Ypb.ImportsProfileDatabaseRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(:QueryCVE, ExYak.Generated.Ypb.QueryCVERequest, ExYak.Generated.Ypb.QueryCVEResponse)

  rpc(:GetCVE, ExYak.Generated.Ypb.GetCVERequest, ExYak.Generated.Ypb.CVEDetailEx)

  rpc(
    :SaveTextToTemporalFile,
    ExYak.Generated.Ypb.SaveTextToTemporalFileRequest,
    ExYak.Generated.Ypb.SaveTextToTemporalFileResponse
  )

  rpc(
    :IsScrecorderReady,
    ExYak.Generated.Ypb.IsScrecorderReadyRequest,
    ExYak.Generated.Ypb.IsScrecorderReadyResponse
  )

  rpc(
    :InstallScrecorder,
    ExYak.Generated.Ypb.InstallScrecorderRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :StartScrecorder,
    ExYak.Generated.Ypb.StartScrecorderRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :QueryScreenRecorders,
    ExYak.Generated.Ypb.QueryScreenRecorderRequest,
    ExYak.Generated.Ypb.QueryScreenRecorderResponse
  )

  rpc(
    :DeleteScreenRecorders,
    ExYak.Generated.Ypb.QueryScreenRecorderRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :UploadScreenRecorders,
    ExYak.Generated.Ypb.UploadScreenRecorderRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :GetOneScreenRecorders,
    ExYak.Generated.Ypb.GetOneScreenRecorderRequest,
    ExYak.Generated.Ypb.ScreenRecorder
  )

  rpc(
    :UpdateScreenRecorders,
    ExYak.Generated.Ypb.UpdateScreenRecorderRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :IsVulinboxReady,
    ExYak.Generated.Ypb.IsVulinboxReadyRequest,
    ExYak.Generated.Ypb.IsVulinboxReadyResponse
  )

  rpc(
    :InstallVulinbox,
    ExYak.Generated.Ypb.InstallVulinboxRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :StartVulinbox,
    ExYak.Generated.Ypb.StartVulinboxRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :GenQualityInspectionReport,
    ExYak.Generated.Ypb.GenQualityInspectionReportRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :HTTPRequestBuilder,
    ExYak.Generated.Ypb.HTTPRequestBuilderParams,
    ExYak.Generated.Ypb.HTTPRequestBuilderResponse
  )

  rpc(
    :DebugPlugin,
    ExYak.Generated.Ypb.DebugPluginRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :SmokingEvaluatePlugin,
    ExYak.Generated.Ypb.SmokingEvaluatePluginRequest,
    ExYak.Generated.Ypb.SmokingEvaluatePluginResponse
  )

  rpc(
    :SmokingEvaluatePluginBatch,
    ExYak.Generated.Ypb.SmokingEvaluatePluginBatchRequest,
    stream(ExYak.Generated.Ypb.SmokingEvaluatePluginBatchResponse)
  )

  rpc(
    :GetSystemDefaultDnsServers,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.DefaultDnsServerResponse
  )

  rpc(
    :DiagnoseNetwork,
    ExYak.Generated.Ypb.DiagnoseNetworkRequest,
    stream(ExYak.Generated.Ypb.DiagnoseNetworkResponse)
  )

  rpc(
    :DiagnoseNetworkDNS,
    ExYak.Generated.Ypb.DiagnoseNetworkDNSRequest,
    stream(ExYak.Generated.Ypb.DiagnoseNetworkResponse)
  )

  rpc(
    :TraceRoute,
    ExYak.Generated.Ypb.TraceRouteRequest,
    stream(ExYak.Generated.Ypb.TraceRouteResponse)
  )

  rpc(
    :GetGlobalNetworkConfig,
    ExYak.Generated.Ypb.GetGlobalNetworkConfigRequest,
    ExYak.Generated.Ypb.GlobalNetworkConfig
  )

  rpc(:SetGlobalNetworkConfig, ExYak.Generated.Ypb.GlobalNetworkConfig, ExYak.Generated.Ypb.Empty)

  rpc(
    :ResetGlobalNetworkConfig,
    ExYak.Generated.Ypb.ResetGlobalNetworkConfigRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :GetGlobalProxyRulesConfig,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GlobalProxyRulesConfig
  )

  rpc(
    :SetGlobalProxyRulesConfig,
    ExYak.Generated.Ypb.SetGlobalProxyRulesConfigRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :CheckProxyAlive,
    ExYak.Generated.Ypb.CheckProxyAliveRequest,
    ExYak.Generated.Ypb.CheckProxyAliveResponse
  )

  rpc(
    :ValidP12PassWord,
    ExYak.Generated.Ypb.ValidP12PassWordRequest,
    ExYak.Generated.Ypb.ValidP12PassWordResponse
  )

  rpc(
    :RequestYakURL,
    ExYak.Generated.Ypb.RequestYakURLParams,
    ExYak.Generated.Ypb.RequestYakURLResponse
  )

  rpc(
    :ReadFile,
    ExYak.Generated.Ypb.ReadFileRequest,
    stream(ExYak.Generated.Ypb.ReadFileResponse)
  )

  rpc(:GetPcapMetadata, ExYak.Generated.Ypb.PcapMetadataRequest, ExYak.Generated.Ypb.PcapMetadata)

  rpc(:PcapX, stream(ExYak.Generated.Ypb.PcapXRequest), stream(ExYak.Generated.Ypb.PcapXResponse))

  rpc(
    :QueryTrafficSession,
    ExYak.Generated.Ypb.QueryTrafficSessionRequest,
    ExYak.Generated.Ypb.QueryTrafficSessionResponse
  )

  rpc(
    :QueryTrafficPacket,
    ExYak.Generated.Ypb.QueryTrafficPacketRequest,
    ExYak.Generated.Ypb.QueryTrafficPacketResponse
  )

  rpc(
    :QueryTrafficTCPReassembled,
    ExYak.Generated.Ypb.QueryTrafficTCPReassembledRequest,
    ExYak.Generated.Ypb.QueryTrafficTCPReassembledResponse
  )

  rpc(
    :ParseTraffic,
    ExYak.Generated.Ypb.ParseTrafficRequest,
    ExYak.Generated.Ypb.ParseTrafficResponse
  )

  rpc(
    :DuplexConnection,
    stream(ExYak.Generated.Ypb.DuplexConnectionRequest),
    stream(ExYak.Generated.Ypb.DuplexConnectionResponse)
  )

  rpc(
    :HybridScan,
    stream(ExYak.Generated.Ypb.HybridScanRequest),
    stream(ExYak.Generated.Ypb.HybridScanResponse)
  )

  rpc(
    :QueryHybridScanTask,
    ExYak.Generated.Ypb.QueryHybridScanTaskRequest,
    ExYak.Generated.Ypb.QueryHybridScanTaskResponse
  )

  rpc(
    :DeleteHybridScanTask,
    ExYak.Generated.Ypb.DeleteHybridScanTaskRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :GetSpaceEngineStatus,
    ExYak.Generated.Ypb.GetSpaceEngineStatusRequest,
    ExYak.Generated.Ypb.SpaceEngineStatus
  )

  rpc(
    :GetSpaceEngineAccountStatus,
    ExYak.Generated.Ypb.GetSpaceEngineAccountStatusRequest,
    ExYak.Generated.Ypb.SpaceEngineStatus
  )

  rpc(
    :GetSpaceEngineAccountStatusV2,
    ExYak.Generated.Ypb.ThirdPartyApplicationConfig,
    ExYak.Generated.Ypb.SpaceEngineStatus
  )

  rpc(
    :FetchPortAssetFromSpaceEngine,
    ExYak.Generated.Ypb.FetchPortAssetFromSpaceEngineRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :EvaluateExpression,
    ExYak.Generated.Ypb.EvaluateExpressionRequest,
    ExYak.Generated.Ypb.EvaluateExpressionResponse
  )

  rpc(
    :EvaluateMultiExpression,
    ExYak.Generated.Ypb.EvaluateMultiExpressionRequest,
    ExYak.Generated.Ypb.EvaluateMultiExpressionResponse
  )

  rpc(
    :GetThirdPartyAppConfigTemplate,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetThirdPartyAppConfigTemplateResponse
  )

  rpc(:CheckHahValidAiConfig, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GeneralResponse)

  rpc(
    :ListAiModel,
    ExYak.Generated.Ypb.ListAiModelRequest,
    ExYak.Generated.Ypb.ListAiModelResponse
  )

  rpc(
    :AIConfigHealthCheck,
    ExYak.Generated.Ypb.AIConfigHealthCheckRequest,
    ExYak.Generated.Ypb.AIConfigHealthCheckResponse
  )

  rpc(:GetAIGlobalConfig, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.AIGlobalConfig)

  rpc(:SetAIGlobalConfig, ExYak.Generated.Ypb.AIGlobalConfig, ExYak.Generated.Ypb.Empty)

  rpc(:ListAIProviders, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.ListAIProvidersResponse)

  rpc(
    :QueryAIProvider,
    ExYak.Generated.Ypb.QueryAIProvidersRequest,
    ExYak.Generated.Ypb.QueryAIProvidersResponse
  )

  rpc(
    :UpsertAIProvider,
    ExYak.Generated.Ypb.UpsertAIProviderRequest,
    ExYak.Generated.Ypb.UpsertAIProviderResponse
  )

  rpc(:DeleteAIProvider, ExYak.Generated.Ypb.DeleteAIProviderRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetAIThirdPartyAppConfigTemplate,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetThirdPartyAppConfigTemplateResponse
  )

  rpc(
    :GetFingerprint,
    ExYak.Generated.Ypb.GetFingerprintRequest,
    ExYak.Generated.Ypb.GetFingerprintResponse
  )

  rpc(
    :AddFingerprint,
    ExYak.Generated.Ypb.AddFingerprintRequest,
    ExYak.Generated.Ypb.AddFingerprintResponse
  )

  rpc(
    :ModifyFingerprint,
    ExYak.Generated.Ypb.ModifyFingerprintRequest,
    ExYak.Generated.Ypb.ModifyFingerprintResponse
  )

  rpc(
    :QueryFingerprint,
    ExYak.Generated.Ypb.QueryFingerprintRequest,
    ExYak.Generated.Ypb.QueryFingerprintResponse
  )

  rpc(
    :DeleteFingerprint,
    ExYak.Generated.Ypb.DeleteFingerprintRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :UpdateFingerprint,
    ExYak.Generated.Ypb.UpdateFingerprintRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :CreateFingerprint,
    ExYak.Generated.Ypb.CreateFingerprintRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(:RecoverBuiltinFingerprint, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(
    :CreateFingerprintGroup,
    ExYak.Generated.Ypb.FingerprintGroup,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(:GetAllFingerprintGroup, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.FingerprintGroups)

  rpc(
    :RenameFingerprintGroup,
    ExYak.Generated.Ypb.RenameFingerprintGroupRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :DeleteFingerprintGroup,
    ExYak.Generated.Ypb.DeleteFingerprintGroupRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :BatchUpdateFingerprintToGroup,
    ExYak.Generated.Ypb.BatchUpdateFingerprintToGroupRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :GetFingerprintGroupSetByFilter,
    ExYak.Generated.Ypb.GetFingerprintGroupSetRequest,
    ExYak.Generated.Ypb.FingerprintGroups
  )

  rpc(
    :ExportFingerprint,
    ExYak.Generated.Ypb.ExportFingerprintRequest,
    stream(ExYak.Generated.Ypb.DataTransferProgress)
  )

  rpc(
    :ImportFingerprint,
    ExYak.Generated.Ypb.ImportFingerprintRequest,
    stream(ExYak.Generated.Ypb.DataTransferProgress)
  )

  rpc(
    :GetReverseShellProgramList,
    ExYak.Generated.Ypb.GetReverseShellProgramListRequest,
    ExYak.Generated.Ypb.GetReverseShellProgramListResponse
  )

  rpc(
    :GenerateReverseShellCommand,
    ExYak.Generated.Ypb.GenerateReverseShellCommandRequest,
    ExYak.Generated.Ypb.GenerateReverseShellCommandResponse
  )

  rpc(
    :QuerySyntaxFlowRule,
    ExYak.Generated.Ypb.QuerySyntaxFlowRuleRequest,
    ExYak.Generated.Ypb.QuerySyntaxFlowRuleResponse
  )

  rpc(
    :CreateSyntaxFlowRule,
    ExYak.Generated.Ypb.CreateSyntaxFlowRuleRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :CreateSyntaxFlowRuleEx,
    ExYak.Generated.Ypb.CreateSyntaxFlowRuleRequest,
    ExYak.Generated.Ypb.CreateSyntaxFlowRuleResponse
  )

  rpc(
    :UpdateSyntaxFlowRule,
    ExYak.Generated.Ypb.UpdateSyntaxFlowRuleRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :UpdateSyntaxFlowRuleEx,
    ExYak.Generated.Ypb.UpdateSyntaxFlowRuleRequest,
    ExYak.Generated.Ypb.UpdateSyntaxFlowRuleResponse
  )

  rpc(
    :DeleteSyntaxFlowRule,
    ExYak.Generated.Ypb.DeleteSyntaxFlowRuleRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :CheckSyntaxFlowRuleUpdate,
    ExYak.Generated.Ypb.CheckSyntaxFlowRuleUpdateRequest,
    ExYak.Generated.Ypb.CheckSyntaxFlowRuleUpdateResponse
  )

  rpc(
    :ApplySyntaxFlowRuleUpdate,
    ExYak.Generated.Ypb.ApplySyntaxFlowRuleUpdateRequest,
    stream(ExYak.Generated.Ypb.ApplySyntaxFlowRuleUpdateResponse)
  )

  rpc(
    :QuerySyntaxFlowRuleGroup,
    ExYak.Generated.Ypb.QuerySyntaxFlowRuleGroupRequest,
    ExYak.Generated.Ypb.QuerySyntaxFlowRuleGroupResponse
  )

  rpc(
    :DeleteSyntaxFlowRuleGroup,
    ExYak.Generated.Ypb.DeleteSyntaxFlowRuleGroupRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :CreateSyntaxFlowRuleGroup,
    ExYak.Generated.Ypb.CreateSyntaxFlowGroupRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :UpdateSyntaxFlowRuleGroup,
    ExYak.Generated.Ypb.UpdateSyntaxFlowRuleGroupRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :UpdateSyntaxFlowRuleAndGroup,
    ExYak.Generated.Ypb.UpdateSyntaxFlowRuleAndGroupRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QuerySyntaxFlowSameGroup,
    ExYak.Generated.Ypb.QuerySyntaxFlowSameGroupRequest,
    ExYak.Generated.Ypb.QuerySyntaxFlowSameGroupResponse
  )

  rpc(
    :SyntaxFlowRuleToOnline,
    ExYak.Generated.Ypb.SyntaxFlowRuleToOnlineRequest,
    stream(ExYak.Generated.Ypb.SyntaxFlowRuleOnlineProgress)
  )

  rpc(
    :DownloadSyntaxFlowRule,
    ExYak.Generated.Ypb.DownloadSyntaxFlowRuleRequest,
    stream(ExYak.Generated.Ypb.SyntaxFlowRuleOnlineProgress)
  )

  rpc(
    :SyntaxFlowScan,
    stream(ExYak.Generated.Ypb.SyntaxFlowScanRequest),
    stream(ExYak.Generated.Ypb.SyntaxFlowScanResponse)
  )

  rpc(
    :QuerySyntaxFlowScanTask,
    ExYak.Generated.Ypb.QuerySyntaxFlowScanTaskRequest,
    ExYak.Generated.Ypb.QuerySyntaxFlowScanTaskResponse
  )

  rpc(
    :DeleteSyntaxFlowScanTask,
    ExYak.Generated.Ypb.DeleteSyntaxFlowScanTaskRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QuerySyntaxFlowResult,
    ExYak.Generated.Ypb.QuerySyntaxFlowResultRequest,
    ExYak.Generated.Ypb.QuerySyntaxFlowResultResponse
  )

  rpc(
    :DeleteSyntaxFlowResult,
    ExYak.Generated.Ypb.DeleteSyntaxFlowResultRequest,
    ExYak.Generated.Ypb.DeleteSyntaxFlowResultResponse
  )

  rpc(
    :QuerySSAPrograms,
    ExYak.Generated.Ypb.QuerySSAProgramRequest,
    ExYak.Generated.Ypb.QuerySSAProgramResponse
  )

  rpc(
    :UpdateSSAProgram,
    ExYak.Generated.Ypb.UpdateSSAProgramRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :DeleteSSAPrograms,
    ExYak.Generated.Ypb.DeleteSSAProgramRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QuerySSARisks,
    ExYak.Generated.Ypb.QuerySSARisksRequest,
    ExYak.Generated.Ypb.QuerySSARisksResponse
  )

  rpc(
    :QueryNewSSARisks,
    ExYak.Generated.Ypb.QueryNewSSARisksRequest,
    ExYak.Generated.Ypb.QueryNewSSARisksResponse
  )

  rpc(
    :DeleteSSARisks,
    ExYak.Generated.Ypb.DeleteSSARisksRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :UpdateSSARiskTags,
    ExYak.Generated.Ypb.UpdateSSARiskTagsRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :GetSSARiskFieldGroup,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.SSARiskFieldGroupResponse
  )

  rpc(
    :GetSSARiskFieldGroupEx,
    ExYak.Generated.Ypb.GetSSARiskFieldGroupRequest,
    ExYak.Generated.Ypb.SSARiskFieldGroupResponse
  )

  rpc(
    :NewSSARiskRead,
    ExYak.Generated.Ypb.NewSSARiskReadRequest,
    ExYak.Generated.Ypb.NewSSARiskReadResponse
  )

  rpc(
    :ExportSSARisk,
    ExYak.Generated.Ypb.ExportSSARiskRequest,
    stream(ExYak.Generated.Ypb.ExportSSARiskResponse)
  )

  rpc(
    :ImportSSARisk,
    ExYak.Generated.Ypb.ImportSSARiskRequest,
    stream(ExYak.Generated.Ypb.ImportSSARiskResponse)
  )

  rpc(
    :SSARiskDiff,
    ExYak.Generated.Ypb.SSARiskDiffRequest,
    stream(ExYak.Generated.Ypb.SSARiskDiffResponse)
  )

  rpc(
    :CreateSSARiskDisposals,
    ExYak.Generated.Ypb.CreateSSARiskDisposalsRequest,
    ExYak.Generated.Ypb.CreateSSARiskDisposalsResponse
  )

  rpc(
    :QuerySSARiskDisposals,
    ExYak.Generated.Ypb.QuerySSARiskDisposalsRequest,
    ExYak.Generated.Ypb.QuerySSARiskDisposalsResponse
  )

  rpc(
    :UpdateSSARiskDisposals,
    ExYak.Generated.Ypb.UpdateSSARiskDisposalsRequest,
    ExYak.Generated.Ypb.UpdateSSARiskDisposalsResponse
  )

  rpc(
    :DeleteSSARiskDisposals,
    ExYak.Generated.Ypb.DeleteSSARiskDisposalsRequest,
    ExYak.Generated.Ypb.DeleteSSARiskDisposalsResponse
  )

  rpc(
    :GetSSARiskDisposal,
    ExYak.Generated.Ypb.GetSSARiskDisposalRequest,
    ExYak.Generated.Ypb.GetSSARiskDisposalResponse
  )

  rpc(
    :SSARiskFeedbackToOnline,
    ExYak.Generated.Ypb.SSARiskFeedbackToOnlineRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :GenerateSSAReport,
    ExYak.Generated.Ypb.GenerateSSAReportRequest,
    ExYak.Generated.Ypb.GenerateSSAReportResponse
  )

  rpc(
    :CreateSSAProject,
    ExYak.Generated.Ypb.CreateSSAProjectRequest,
    ExYak.Generated.Ypb.CreateSSAProjectResponse
  )

  rpc(
    :UpdateSSAProject,
    ExYak.Generated.Ypb.UpdateSSAProjectRequest,
    ExYak.Generated.Ypb.UpdateSSAProjectResponse
  )

  rpc(
    :DeleteSSAProject,
    ExYak.Generated.Ypb.DeleteSSAProjectRequest,
    ExYak.Generated.Ypb.DeleteSSAProjectResponse
  )

  rpc(
    :QuerySSAProject,
    ExYak.Generated.Ypb.QuerySSAProjectRequest,
    ExYak.Generated.Ypb.QuerySSAProjectResponse
  )

  rpc(
    :MigrateSSAProject,
    ExYak.Generated.Ypb.MigrateSSAProjectRequest,
    stream(ExYak.Generated.Ypb.MigrateSSAProjectResponse)
  )

  rpc(:GetAllPluginEnv, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.PluginEnvData)

  rpc(
    :QueryPluginEnv,
    ExYak.Generated.Ypb.QueryPluginEnvRequest,
    ExYak.Generated.Ypb.PluginEnvData
  )

  rpc(:CreatePluginEnv, ExYak.Generated.Ypb.PluginEnvData, ExYak.Generated.Ypb.Empty)

  rpc(:SetPluginEnv, ExYak.Generated.Ypb.PluginEnvData, ExYak.Generated.Ypb.Empty)

  rpc(:DeletePluginEnv, ExYak.Generated.Ypb.DeletePluginEnvRequest, ExYak.Generated.Ypb.Empty)

  rpc(
    :GetAllFuzztagInfo,
    ExYak.Generated.Ypb.GetAllFuzztagInfoRequest,
    ExYak.Generated.Ypb.GetAllFuzztagInfoResponse
  )

  rpc(
    :GenerateFuzztag,
    ExYak.Generated.Ypb.GenerateFuzztagRequest,
    ExYak.Generated.Ypb.GenerateFuzztagResponse
  )

  rpc(
    :ExportSyntaxFlows,
    ExYak.Generated.Ypb.ExportSyntaxFlowsRequest,
    stream(ExYak.Generated.Ypb.SyntaxflowsProgress)
  )

  rpc(
    :ImportSyntaxFlows,
    ExYak.Generated.Ypb.ImportSyntaxFlowsRequest,
    stream(ExYak.Generated.Ypb.SyntaxflowsProgress)
  )

  rpc(
    :CreateHotPatchTemplate,
    ExYak.Generated.Ypb.HotPatchTemplate,
    ExYak.Generated.Ypb.CreateHotPatchTemplateResponse
  )

  rpc(
    :DeleteHotPatchTemplate,
    ExYak.Generated.Ypb.DeleteHotPatchTemplateRequest,
    ExYak.Generated.Ypb.DeleteHotPatchTemplateResponse
  )

  rpc(
    :UpdateHotPatchTemplate,
    ExYak.Generated.Ypb.UpdateHotPatchTemplateRequest,
    ExYak.Generated.Ypb.UpdateHotPatchTemplateResponse
  )

  rpc(
    :QueryHotPatchTemplate,
    ExYak.Generated.Ypb.HotPatchTemplateRequest,
    ExYak.Generated.Ypb.QueryHotPatchTemplateResponse
  )

  rpc(
    :QueryHotPatchTemplateList,
    ExYak.Generated.Ypb.QueryHotPatchTemplateListRequest,
    ExYak.Generated.Ypb.QueryHotPatchTemplateListResponse
  )

  rpc(
    :GetGlobalHotPatchConfig,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GlobalHotPatchConfig
  )

  rpc(
    :SetGlobalHotPatchConfig,
    ExYak.Generated.Ypb.SetGlobalHotPatchConfigRequest,
    ExYak.Generated.Ypb.GlobalHotPatchConfig
  )

  rpc(
    :ResetGlobalHotPatchConfig,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GlobalHotPatchConfig
  )

  rpc(
    :GroupTableColumn,
    ExYak.Generated.Ypb.GroupTableColumnRequest,
    ExYak.Generated.Ypb.GroupTableColumnResponse
  )

  rpc(
    :UploadHotPatchTemplateToOnline,
    ExYak.Generated.Ypb.UploadHotPatchTemplateToOnlineRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :DownloadHotPatchTemplate,
    ExYak.Generated.Ypb.DownloadHotPatchTemplateRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :SetMITMHijackFilter,
    ExYak.Generated.Ypb.SetMITMFilterRequest,
    ExYak.Generated.Ypb.SetMITMFilterResponse
  )

  rpc(:GetMITMHijackFilter, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.SetMITMFilterRequest)

  rpc(:ResetMITMHijackFilter, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.SetMITMFilterRequest)

  rpc(
    :ExportHTTPFlowStream,
    ExYak.Generated.Ypb.ExportHTTPFlowStreamRequest,
    stream(ExYak.Generated.Ypb.ExportHTTPFlowStreamResponse)
  )

  rpc(
    :ImportHTTPFlowStream,
    ExYak.Generated.Ypb.ImportHTTPFlowStreamRequest,
    stream(ExYak.Generated.Ypb.ImportHTTPFlowStreamResponse)
  )

  rpc(:CreateNote, ExYak.Generated.Ypb.CreateNoteRequest, ExYak.Generated.Ypb.CreateNoteResponse)

  rpc(:UpdateNote, ExYak.Generated.Ypb.UpdateNoteRequest, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(:DeleteNote, ExYak.Generated.Ypb.DeleteNoteRequest, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(:QueryNote, ExYak.Generated.Ypb.QueryNoteRequest, ExYak.Generated.Ypb.QueryNoteResponse)

  rpc(
    :SearchNoteContent,
    ExYak.Generated.Ypb.SearchNoteContentRequest,
    ExYak.Generated.Ypb.SearchNoteContentResponse
  )

  rpc(
    :ImportNote,
    ExYak.Generated.Ypb.ImportNoteRequest,
    stream(ExYak.Generated.Ypb.ImportNoteResponse)
  )

  rpc(
    :ExportNote,
    ExYak.Generated.Ypb.ExportNoteRequest,
    stream(ExYak.Generated.Ypb.ExportNoteResponse)
  )

  rpc(
    :StartAIReAct,
    stream(ExYak.Generated.Ypb.AIInputEvent),
    stream(ExYak.Generated.Ypb.AIOutputEvent)
  )

  rpc(
    :StartAITask,
    stream(ExYak.Generated.Ypb.AIInputEvent),
    stream(ExYak.Generated.Ypb.AIOutputEvent)
  )

  rpc(
    :QueryAITask,
    ExYak.Generated.Ypb.AITaskQueryRequest,
    ExYak.Generated.Ypb.AITaskQueryResponse
  )

  rpc(
    :DeleteAITask,
    ExYak.Generated.Ypb.AITaskDeleteRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QueryAIEvent,
    ExYak.Generated.Ypb.AIEventQueryRequest,
    ExYak.Generated.Ypb.AIEventQueryResponse
  )

  rpc(
    :DeleteAIEvent,
    ExYak.Generated.Ypb.AIEventDeleteRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QueryAISession,
    ExYak.Generated.Ypb.QueryAISessionRequest,
    ExYak.Generated.Ypb.QueryAISessionResponse
  )

  rpc(
    :UpdateAISessionTitle,
    ExYak.Generated.Ypb.UpdateAISessionTitleRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :DeleteAISession,
    ExYak.Generated.Ypb.DeleteAISessionRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :GetRandomAIMaterials,
    ExYak.Generated.Ypb.GetRandomAIMaterialsRequest,
    ExYak.Generated.Ypb.GetRandomAIMaterialsResponse
  )

  rpc(
    :ExportAILogs,
    ExYak.Generated.Ypb.ExportAILogsRequest,
    ExYak.Generated.Ypb.ExportAILogsResponse
  )

  rpc(
    :CreateAIMemoryEntity,
    ExYak.Generated.Ypb.CreateAIMemoryEntityRequest,
    ExYak.Generated.Ypb.Empty
  )

  rpc(
    :UpdateAIMemoryEntity,
    ExYak.Generated.Ypb.AIMemoryEntity,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :DeleteAIMemoryEntity,
    ExYak.Generated.Ypb.DeleteAIMemoryEntityRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :GetAIMemoryEntity,
    ExYak.Generated.Ypb.GetAIMemoryEntityRequest,
    ExYak.Generated.Ypb.AIMemoryEntity
  )

  rpc(
    :QueryAIMemoryEntity,
    ExYak.Generated.Ypb.QueryAIMemoryEntityRequest,
    ExYak.Generated.Ypb.QueryAIMemoryEntityResponse
  )

  rpc(
    :CountAIMemoryEntityTags,
    ExYak.Generated.Ypb.CountAIMemoryEntityTagsRequest,
    ExYak.Generated.Ypb.CountAIMemoryEntityTagsResponse
  )

  rpc(
    :StartAITriage,
    stream(ExYak.Generated.Ypb.AITriageInputEvent),
    stream(ExYak.Generated.Ypb.AIOutputEvent)
  )

  rpc(:CreateAIForge, ExYak.Generated.Ypb.AIForge, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(:UpdateAIForge, ExYak.Generated.Ypb.AIForge, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(:DeleteAIForge, ExYak.Generated.Ypb.AIForgeFilter, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(
    :QueryAIForge,
    ExYak.Generated.Ypb.QueryAIForgeRequest,
    ExYak.Generated.Ypb.QueryAIForgeResponse
  )

  rpc(:GetAIForge, ExYak.Generated.Ypb.GetAIForgeRequest, ExYak.Generated.Ypb.AIForge)

  rpc(
    :ExportAIForge,
    ExYak.Generated.Ypb.ExportAIForgeRequest,
    stream(ExYak.Generated.Ypb.GeneralProgress)
  )

  rpc(
    :ImportAIForge,
    ExYak.Generated.Ypb.ImportAIForgeRequest,
    stream(ExYak.Generated.Ypb.GeneralProgress)
  )

  rpc(
    :QueryAIFocus,
    ExYak.Generated.Ypb.QueryAIFocusRequest,
    ExYak.Generated.Ypb.QueryAIFocusResponse
  )

  rpc(
    :StartMcpServer,
    ExYak.Generated.Ypb.StartMcpServerRequest,
    stream(ExYak.Generated.Ypb.StartMcpServerResponse)
  )

  rpc(:GetToolSetList, ExYak.Generated.Ypb.Empty, ExYak.Generated.Ypb.GetToolSetListResponse)

  rpc(
    :GetAIToolList,
    ExYak.Generated.Ypb.GetAIToolListRequest,
    ExYak.Generated.Ypb.GetAIToolListResponse
  )

  rpc(
    :DeleteAITool,
    ExYak.Generated.Ypb.DeleteAIToolRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(:SaveAITool, ExYak.Generated.Ypb.SaveAIToolRequest, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(
    :SaveAIToolV2,
    ExYak.Generated.Ypb.SaveAIToolRequest,
    ExYak.Generated.Ypb.SaveAIToolV2Response
  )

  rpc(
    :UpdateAITool,
    ExYak.Generated.Ypb.UpdateAIToolRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :ToggleAIToolFavorite,
    ExYak.Generated.Ypb.ToggleAIToolFavoriteRequest,
    ExYak.Generated.Ypb.ToggleAIToolFavoriteResponse
  )

  rpc(
    :AIToolGenerateMetadata,
    ExYak.Generated.Ypb.AIToolGenerateMetadataRequest,
    ExYak.Generated.Ypb.AIToolGenerateMetadataResponse
  )

  rpc(
    :ExportAITool,
    ExYak.Generated.Ypb.ExportAIToolRequest,
    stream(ExYak.Generated.Ypb.GeneralProgress)
  )

  rpc(
    :ImportAITool,
    ExYak.Generated.Ypb.ImportAIToolRequest,
    stream(ExYak.Generated.Ypb.GeneralProgress)
  )

  rpc(
    :IsLlamaServerReady,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.IsLlamaServerReadyResponse
  )

  rpc(
    :IsLocalModelReady,
    ExYak.Generated.Ypb.IsLocalModelReadyRequest,
    ExYak.Generated.Ypb.IsLocalModelReadyResponse
  )

  rpc(
    :InstallLlamaServer,
    ExYak.Generated.Ypb.InstallLlamaServerRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :StartLocalModel,
    ExYak.Generated.Ypb.StartLocalModelRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :StopLocalModel,
    ExYak.Generated.Ypb.StopLocalModelRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :DownloadLocalModel,
    ExYak.Generated.Ypb.DownloadLocalModelRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :GetSupportedLocalModels,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetSupportedLocalModelsResponse
  )

  rpc(
    :AddLocalModel,
    ExYak.Generated.Ypb.AddLocalModelRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :DeleteLocalModel,
    ExYak.Generated.Ypb.DeleteLocalModelRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :UpdateLocalModel,
    ExYak.Generated.Ypb.UpdateLocalModelRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :GetAllStartedLocalModels,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetAllStartedLocalModelsResponse
  )

  rpc(
    :ClearAllModels,
    ExYak.Generated.Ypb.ClearAllModelsRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :IsSearchVectorDatabaseReady,
    ExYak.Generated.Ypb.IsSearchVectorDatabaseReadyRequest,
    ExYak.Generated.Ypb.IsSearchVectorDatabaseReadyResponse
  )

  rpc(
    :InitSearchVectorDatabase,
    ExYak.Generated.Ypb.InitSearchVectorDatabaseRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :GetAllVectorStoreCollections,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetAllVectorStoreCollectionsResponse
  )

  rpc(
    :GetAllVectorStoreCollectionsWithFilter,
    ExYak.Generated.Ypb.GetAllVectorStoreCollectionsWithFilterRequest,
    ExYak.Generated.Ypb.GetAllVectorStoreCollectionsWithFilterResponse
  )

  rpc(
    :DeleteSearchVectorDatabase,
    ExYak.Generated.Ypb.DeleteSearchVectorDatabaseRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :UpdateVectorStoreCollection,
    ExYak.Generated.Ypb.UpdateVectorStoreCollectionRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :ListVectorStoreEntries,
    ExYak.Generated.Ypb.ListVectorStoreEntriesRequest,
    ExYak.Generated.Ypb.ListVectorStoreEntriesResponse
  )

  rpc(
    :CreateVectorStoreEntry,
    ExYak.Generated.Ypb.CreateVectorStoreEntryRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :GetDocumentByVectorStoreEntryID,
    ExYak.Generated.Ypb.GetDocumentByVectorStoreEntryIDRequest,
    ExYak.Generated.Ypb.GetDocumentByVectorStoreEntryIDResponse
  )

  rpc(
    :ListThirdPartyBinary,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.ListThirdPartyBinaryResponse
  )

  rpc(
    :InstallThirdPartyBinary,
    ExYak.Generated.Ypb.InstallThirdPartyBinaryRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :UninstallThirdPartyBinary,
    ExYak.Generated.Ypb.UninstallThirdPartyBinaryRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :IsThirdPartyBinaryReady,
    ExYak.Generated.Ypb.IsThirdPartyBinaryReadyRequest,
    ExYak.Generated.Ypb.IsThirdPartyBinaryReadyResponse
  )

  rpc(
    :StartThirdPartyBinary,
    ExYak.Generated.Ypb.StartThirdPartyBinaryRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )

  rpc(
    :PluginTrace,
    stream(ExYak.Generated.Ypb.PluginTraceRequest),
    stream(ExYak.Generated.Ypb.PluginTraceResponse)
  )

  rpc(
    :GetKnowledgeBaseNameList,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetKnowledgeBaseNameListResponse
  )

  rpc(
    :GetKnowledgeBase,
    ExYak.Generated.Ypb.GetKnowledgeBaseRequest,
    ExYak.Generated.Ypb.GetKnowledgeBaseResponse
  )

  rpc(
    :GetKnowledgeBaseTypeList,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.GetKnowledgeBaseTypeListResponse
  )

  rpc(
    :DeleteKnowledgeBase,
    ExYak.Generated.Ypb.DeleteKnowledgeBaseRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :CreateKnowledgeBase,
    ExYak.Generated.Ypb.CreateKnowledgeBaseRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :CreateKnowledgeBaseV2,
    ExYak.Generated.Ypb.CreateKnowledgeBaseV2Request,
    ExYak.Generated.Ypb.CreateKnowledgeBaseV2Response
  )

  rpc(
    :UpdateKnowledgeBase,
    ExYak.Generated.Ypb.UpdateKnowledgeBaseRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :DeleteKnowledgeBaseEntry,
    ExYak.Generated.Ypb.DeleteKnowledgeBaseEntryRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :CreateKnowledgeBaseEntry,
    ExYak.Generated.Ypb.CreateKnowledgeBaseEntryRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :UpdateKnowledgeBaseEntry,
    ExYak.Generated.Ypb.UpdateKnowledgeBaseEntryRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :SearchKnowledgeBaseEntry,
    ExYak.Generated.Ypb.SearchKnowledgeBaseEntryRequest,
    ExYak.Generated.Ypb.SearchKnowledgeBaseEntryResponse
  )

  rpc(
    :QueryKnowledgeBaseByAI,
    ExYak.Generated.Ypb.QueryKnowledgeBaseByAIRequest,
    stream(ExYak.Generated.Ypb.QueryKnowledgeBaseByAIResponse)
  )

  rpc(
    :BuildVectorIndexForKnowledgeBase,
    ExYak.Generated.Ypb.BuildVectorIndexForKnowledgeBaseRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :BuildVectorIndexForKnowledgeBaseEntry,
    ExYak.Generated.Ypb.BuildVectorIndexForKnowledgeBaseEntryRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :GenerateQuestionIndexForKnowledgeBase,
    ExYak.Generated.Ypb.GenerateQuestionIndexForKnowledgeBaseRequest,
    stream(ExYak.Generated.Ypb.GenerateQuestionIndexForKnowledgeBaseResponse)
  )

  rpc(
    :ListEntityRepository,
    ExYak.Generated.Ypb.Empty,
    ExYak.Generated.Ypb.ListEntityRepositoryResponse
  )

  rpc(
    :QueryEntity,
    ExYak.Generated.Ypb.QueryEntityRequest,
    ExYak.Generated.Ypb.QueryEntityResponse
  )

  rpc(:CreateEntity, ExYak.Generated.Ypb.Entity, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(:UpdateEntity, ExYak.Generated.Ypb.Entity, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(
    :DeleteEntity,
    ExYak.Generated.Ypb.DeleteEntityRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QueryRelationship,
    ExYak.Generated.Ypb.QueryRelationshipRequest,
    ExYak.Generated.Ypb.QueryRelationshipResponse
  )

  rpc(:CreateRelationship, ExYak.Generated.Ypb.Relationship, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(:UpdateRelationship, ExYak.Generated.Ypb.Relationship, ExYak.Generated.Ypb.DbOperateMessage)

  rpc(
    :DeleteRelationship,
    ExYak.Generated.Ypb.DeleteRelationshipRequest,
    ExYak.Generated.Ypb.DbOperateMessage
  )

  rpc(
    :QuerySubERM,
    ExYak.Generated.Ypb.QuerySubERMRequest,
    ExYak.Generated.Ypb.QuerySubERMResponse
  )

  rpc(
    :GenerateERMDot,
    ExYak.Generated.Ypb.GenerateERMDotRequest,
    ExYak.Generated.Ypb.GenerateERMDotResponse
  )

  rpc(
    :ExportKnowledgeBase,
    ExYak.Generated.Ypb.ExportKnowledgeBaseRequest,
    stream(ExYak.Generated.Ypb.GeneralProgress)
  )

  rpc(
    :ImportKnowledgeBase,
    ExYak.Generated.Ypb.ImportKnowledgeBaseRequest,
    stream(ExYak.Generated.Ypb.GeneralProgress)
  )

  rpc(:AddMCPServer, ExYak.Generated.Ypb.AddMCPServerRequest, ExYak.Generated.Ypb.GeneralResponse)

  rpc(
    :DeleteMCPServer,
    ExYak.Generated.Ypb.DeleteMCPServerRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :UpdateMCPServer,
    ExYak.Generated.Ypb.UpdateMCPServerRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :GetAllMCPServers,
    ExYak.Generated.Ypb.GetAllMCPServersRequest,
    ExYak.Generated.Ypb.GetAllMCPServersResponse
  )

  rpc(
    :UpdateMCPServerToolConfig,
    ExYak.Generated.Ypb.UpdateMCPServerToolConfigRequest,
    ExYak.Generated.Ypb.GeneralResponse
  )

  rpc(
    :RAGCollectionSearch,
    ExYak.Generated.Ypb.RAGCollectionSearchRequest,
    stream(ExYak.Generated.Ypb.RAGCollectionSearchResponse)
  )

  rpc(
    :DownloadRAGs,
    ExYak.Generated.Ypb.DownloadRAGsRequest,
    stream(ExYak.Generated.Ypb.ExecResult)
  )
end

defmodule ExYak.Generated.Ypb.Yak.Stub do
  @moduledoc false

  use GRPC.Stub, service: ExYak.Generated.Ypb.Yak.Service
end
