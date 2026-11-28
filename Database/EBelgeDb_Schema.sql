-- EBelgeDb schema only (no data). Generated 2026-11-28.
IF DB_ID(N'EBelgeDb') IS NULL CREATE DATABASE EBelgeDb;
GO
USE EBelgeDb;
GO
IF OBJECT_ID(N'dbo.Ambarlar', N'U') IS NULL
CREATE TABLE [dbo].[Ambarlar] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Kod] nvarchar(50) NOT NULL,
    [Ad] nvarchar(200) NOT NULL,
    [IsActive] bit NULL CONSTRAINT [DF__Ambarlar__IsActi__160F4887] DEFAULT ((1)),
    [CreatedAt] datetime NULL CONSTRAINT [DF__Ambarlar__Create__17036CC0] DEFAULT (getdate()),
    [UpdatedAt] datetime NULL,
    CONSTRAINT [PK__Ambarlar__3214EC074E0B61D9] PRIMARY KEY CLUSTERED ([Id])
);
GO

IF OBJECT_ID(N'dbo.ApiLogs', N'U') IS NULL
CREATE TABLE [dbo].[ApiLogs] (
    [Id] bigint IDENTITY(1,1) NOT NULL,
    [Level] nvarchar(20) NOT NULL,
    [Source] nvarchar(100) NOT NULL,
    [Method] nvarchar(10) NULL,
    [Path] nvarchar(500) NULL,
    [StatusCode] int NULL,
    [Message] nvarchar(1000) NOT NULL,
    [Detail] nvarchar(MAX) NULL,
    [Username] nvarchar(200) NULL,
    [IpAddress] nvarchar(50) NULL,
    [Duration] int NULL,
    [CreatedAt] datetime NOT NULL CONSTRAINT [DF_ApiLogs_CreatedAt] DEFAULT (sysutcdatetime()),
    CONSTRAINT [PK_ApiLogs] PRIMARY KEY CLUSTERED ([Id])
);
GO

IF OBJECT_ID(N'dbo.CariFiltre', N'U') IS NULL
CREATE TABLE [dbo].[CariFiltre] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [KimlikNo] nvarchar(20) NOT NULL,
    [KimlikTipi] nvarchar(5) NOT NULL,
    [Ad] nvarchar(200) NULL,
    [Aciklama] nvarchar(500) NULL,
    [IsActive] bit NULL CONSTRAINT [DF__CariFiltr__IsAct__2A164134] DEFAULT ((1)),
    [CreatedAt] datetime NULL CONSTRAINT [DF__CariFiltr__Creat__2B0A656D] DEFAULT (getdate()),
    CONSTRAINT [PK__CariFilt__3214EC07A5A3E18B] PRIMARY KEY CLUSTERED ([Id]),
    CONSTRAINT [UQ__CariFilt__F4D918995AFF2040] UNIQUE NONCLUSTERED ([KimlikNo])
);
GO

IF OBJECT_ID(N'dbo.ELogoLogoTransfers', N'U') IS NULL
CREATE TABLE [dbo].[ELogoLogoTransfers] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [ELogoUuid] nvarchar(100) NOT NULL,
    [ELogoFaturaNo] nvarchar(50) NULL,
    [LogoFaturaNo] nvarchar(50) NULL,
    [LogoLogicalRef] int NULL,
    [AktarimDurumu] int NULL CONSTRAINT [DF__ELogoLogo__Aktar__02FC7413] DEFAULT ((0)),
    [HataMesaji] nvarchar(500) NULL,
    [AktarimTarihi] datetime NULL,
    [CreatedAt] datetime NULL CONSTRAINT [DF__ELogoLogo__Creat__03F0984C] DEFAULT (getdate()),
    CONSTRAINT [PK__ELogoLog__3214EC073C9900AC] PRIMARY KEY CLUSTERED ([Id])
);
GO

IF OBJECT_ID(N'dbo.ELogoSettings', N'U') IS NULL
CREATE TABLE [dbo].[ELogoSettings] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Url] nvarchar(500) NOT NULL,
    [Username] nvarchar(200) NOT NULL,
    [Password] nvarchar(500) NOT NULL,
    [CreatedAt] datetime NOT NULL CONSTRAINT [DF__ELogoSett__Creat__6FE99F9F] DEFAULT (getdate()),
    [UpdatedAt] datetime NULL,
    CONSTRAINT [PK__ELogoSet__3214EC07856E88F9] PRIMARY KEY CLUSTERED ([Id])
);
GO

IF OBJECT_ID(N'dbo.FaturaAmbar', N'U') IS NULL
CREATE TABLE [dbo].[FaturaAmbar] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [ELogoUuid] nvarchar(100) NOT NULL,
    [AmbarId] int NOT NULL,
    [CreatedAt] datetime NULL CONSTRAINT [DF__FaturaAmb__Creat__1BC821DD] DEFAULT (getdate()),
    [UpdatedAt] datetime NULL,
    CONSTRAINT [PK__FaturaAm__3214EC07D9DC0BC9] PRIMARY KEY CLUSTERED ([Id]),
    CONSTRAINT [UQ__FaturaAm__E31C4FF924C2D22B] UNIQUE NONCLUSTERED ([ELogoUuid])
);
GO

IF OBJECT_ID(N'dbo.FaturaSatisElemani', N'U') IS NULL
CREATE TABLE [dbo].[FaturaSatisElemani] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [ELogoUuid] nvarchar(100) NOT NULL,
    [SatisElemaniKodu] nvarchar(50) NOT NULL,
    [CreatedAt] datetime NULL CONSTRAINT [DF__FaturaSat__Creat__3D2915A8] DEFAULT (getdate()),
    [UpdatedAt] datetime NULL,
    CONSTRAINT [PK__FaturaSa__3214EC0739253A25] PRIMARY KEY CLUSTERED ([Id]),
    CONSTRAINT [UQ__FaturaSa__E31C4FF97648DB3A] UNIQUE NONCLUSTERED ([ELogoUuid])
);
GO

IF OBJECT_ID(N'dbo.LogoSettings', N'U') IS NULL
CREATE TABLE [dbo].[LogoSettings] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [ServerUrl] nvarchar(500) NOT NULL,
    [MachineId] nvarchar(100) NOT NULL,
    [FirmNr] nvarchar(50) NOT NULL,
    [ClientId] nvarchar(200) NOT NULL,
    [ClientSecret] nvarchar(200) NOT NULL,
    [CustomerId] nvarchar(200) NOT NULL CONSTRAINT [DF_LogoSettings_CustomerId] DEFAULT (''),
    [LogoUsername] nvarchar(200) NOT NULL,
    [LogoPassword] nvarchar(200) NOT NULL,
    [IsActive] bit NOT NULL CONSTRAINT [DF_LogoSettings_IsActive] DEFAULT ((1)),
    [CreatedAt] datetime2(0) NOT NULL CONSTRAINT [DF_LogoSettings_CreatedAt] DEFAULT (sysutcdatetime()),
    CONSTRAINT [PK_LogoSettings] PRIMARY KEY CLUSTERED ([Id])
);
GO

IF OBJECT_ID(N'dbo.LogoTokenCache', N'U') IS NULL
CREATE TABLE [dbo].[LogoTokenCache] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [AccessToken] nvarchar(MAX) NOT NULL,
    [ExpireDate] datetime2(0) NOT NULL,
    [Server] nvarchar(100) NOT NULL,
    [Firm] nvarchar(50) NOT NULL,
    [CreatedAt] datetime2(0) NOT NULL CONSTRAINT [DF_LogoTokenCache_CreatedAt] DEFAULT (sysutcdatetime()),
    CONSTRAINT [PK_LogoTokenCache] PRIMARY KEY CLUSTERED ([Id])
);
GO

IF OBJECT_ID(N'dbo.RevokedTokens', N'U') IS NULL
CREATE TABLE [dbo].[RevokedTokens] (
    [Id] bigint IDENTITY(1,1) NOT NULL,
    [Jti] nvarchar(200) NOT NULL,
    [Username] nvarchar(200) NOT NULL,
    [ExpiresAt] datetime2(0) NOT NULL,
    [RevokedAt] datetime2(0) NOT NULL CONSTRAINT [DF_RevokedTokens_RevokedAt] DEFAULT (sysutcdatetime()),
    CONSTRAINT [PK_RevokedTokens] PRIMARY KEY CLUSTERED ([Id])
);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_FaturaAmbar_Uuid' AND object_id = OBJECT_ID(N'dbo.FaturaAmbar'))
CREATE NONCLUSTERED INDEX [IX_FaturaAmbar_Uuid] ON [dbo].[FaturaAmbar] ([ELogoUuid]);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_FaturaAmbar_AmbarId' AND object_id = OBJECT_ID(N'dbo.FaturaAmbar'))
CREATE NONCLUSTERED INDEX [IX_FaturaAmbar_AmbarId] ON [dbo].[FaturaAmbar] ([AmbarId]);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_CariFiltre_KimlikNo' AND object_id = OBJECT_ID(N'dbo.CariFiltre'))
CREATE NONCLUSTERED INDEX [IX_CariFiltre_KimlikNo] ON [dbo].[CariFiltre] ([KimlikNo]);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_ApiLogs_CreatedAt_Level' AND object_id = OBJECT_ID(N'dbo.ApiLogs'))
CREATE NONCLUSTERED INDEX [IX_ApiLogs_CreatedAt_Level] ON [dbo].[ApiLogs] ([CreatedAt] DESC, [Level]) INCLUDE ([Source], [Method], [Path], [StatusCode], [Message], [Username]);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_ApiLogs_Source_Level' AND object_id = OBJECT_ID(N'dbo.ApiLogs'))
CREATE NONCLUSTERED INDEX [IX_ApiLogs_Source_Level] ON [dbo].[ApiLogs] ([Source], [Level], [CreatedAt] DESC) INCLUDE ([Message], [Path], [StatusCode]);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_FaturaSatisElemani_Uuid' AND object_id = OBJECT_ID(N'dbo.FaturaSatisElemani'))
CREATE NONCLUSTERED INDEX [IX_FaturaSatisElemani_Uuid] ON [dbo].[FaturaSatisElemani] ([ELogoUuid]);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_LogoTokenCache_ExpireDate' AND object_id = OBJECT_ID(N'dbo.LogoTokenCache'))
CREATE NONCLUSTERED INDEX [IX_LogoTokenCache_ExpireDate] ON [dbo].[LogoTokenCache] ([ExpireDate]) INCLUDE ([Server], [Firm]);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_LogoSettings_IsActive' AND object_id = OBJECT_ID(N'dbo.LogoSettings'))
CREATE NONCLUSTERED INDEX [IX_LogoSettings_IsActive] ON [dbo].[LogoSettings] ([IsActive]) INCLUDE ([ServerUrl], [MachineId], [FirmNr], [ClientId], [ClientSecret], [LogoUsername], [LogoPassword]);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_RevokedTokens_Jti' AND object_id = OBJECT_ID(N'dbo.RevokedTokens'))
CREATE NONCLUSTERED INDEX [IX_RevokedTokens_Jti] ON [dbo].[RevokedTokens] ([Jti]) INCLUDE ([ExpiresAt]);
GO

IF OBJECT_ID(N'FK__FaturaAmb__Ambar__1AD3FDA4', N'F') IS NULL
ALTER TABLE [dbo].[FaturaAmbar] ADD CONSTRAINT [FK__FaturaAmb__Ambar__1AD3FDA4] FOREIGN KEY ([AmbarId]) REFERENCES [dbo].[Ambarlar] ([Id]);
GO


