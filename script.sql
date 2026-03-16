create database [PhotographyCompany]
USE [PhotographyCompany]
GO
/****** Object:  Table [dbo].[Customers]    Script Date: 26/03/2025 12:05:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customers](
	[Id] [smallint] IDENTITY(1,1) NOT NULL,
	[lastName] [varchar](10) NOT NULL,
	[fatherName] [varchar](10) NULL,
	[city] [varchar](15) NULL,
	[phoneNumber] [varchar](10) NOT NULL,
	[Email] [varchar](20) NOT NULL,
	[motherName] [varchar](50) NULL,
 CONSTRAINT [PK__Customer__A4AE64D8F5E27271] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EeventType]    Script Date: 26/03/2025 12:05:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EeventType](
	[EeventTypeId] [smallint] IDENTITY(1,1) NOT NULL,
	[EeventName] [varchar](10) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[EeventTypeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Eventes]    Script Date: 26/03/2025 12:05:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Eventes](
	[EeventId] [smallint] IDENTITY(1,1) NOT NULL,
	[CustomerId] [smallint] NULL,
	[photographerId] [smallint] NULL,
	[EeventTypeId] [smallint] NULL,
	[dateEvent] [date] NULL,
	[EventAddress] [varchar](20) NOT NULL,
	[EventTimingId] [smallint] NULL,
	[priceId] [smallint] NOT NULL,
	[WorkHours] [smallint] NULL,
	[dayInWeek] [varchar](20) NULL,
	[price] [smallint] NULL,
 CONSTRAINT [PK__Eventes__9863AC3915D94C8E] PRIMARY KEY CLUSTERED 
(
	[EeventId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EventTiming]    Script Date: 26/03/2025 12:05:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EventTiming](
	[Id] [smallint] IDENTITY(1,1) NOT NULL,
	[EventTimingName] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Photographers]    Script Date: 26/03/2025 12:05:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Photographers](
	[Id] [smallint] IDENTITY(1,1) NOT NULL,
	[lastName] [varchar](10) NOT NULL,
	[firstName] [varchar](10) NULL,
	[city] [varchar](15) NULL,
	[phoneNumber] [varchar](10) NOT NULL,
	[Email] [varchar](20) NOT NULL,
	[salary] [smallint] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Prices]    Script Date: 26/03/2025 12:05:11 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Prices](
	[Id] [smallint] IDENTITY(1,1) NOT NULL,
	[EeventTypeId] [smallint] NULL,
	[photographerId] [smallint] NULL,
	[Price] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Customers] ON 
GO
INSERT [dbo].[Customers] ([Id], [lastName], [fatherName], [city], [phoneNumber], [Email], [motherName]) VALUES (2, N'שמעוני', NULL, N'ירושלים', N'0527146727', N'a1@gmail.com', N'אילה                ')
GO
INSERT [dbo].[Customers] ([Id], [lastName], [fatherName], [city], [phoneNumber], [Email], [motherName]) VALUES (5, N'ראובני', N'null', N'בני ברק', N'0504107777', N's@gmail.com', N'מיכל                ')
GO
INSERT [dbo].[Customers] ([Id], [lastName], [fatherName], [city], [phoneNumber], [Email], [motherName]) VALUES (6, N'ישראלי', N'ישראל', N'ביתר', N'0504107989', N'y77@gmail.com', N'דסי')
GO
INSERT [dbo].[Customers] ([Id], [lastName], [fatherName], [city], [phoneNumber], [Email], [motherName]) VALUES (7, N'שמואלי', N'שמואל', N'בית שמש', N'0504109144', N'y77@gmail.com', NULL)
GO
INSERT [dbo].[Customers] ([Id], [lastName], [fatherName], [city], [phoneNumber], [Email], [motherName]) VALUES (8, N'אפרתי', NULL, N'ירושלים', N'0527168946', N'y77@gmail.com', N'אפרת')
GO
SET IDENTITY_INSERT [dbo].[Customers] OFF
GO
SET IDENTITY_INSERT [dbo].[EeventType] ON 
GO
INSERT [dbo].[EeventType] ([EeventTypeId], [EeventName]) VALUES (1, N'חתונה')
GO
INSERT [dbo].[EeventType] ([EeventTypeId], [EeventName]) VALUES (2, N'בר מצווה')
GO
INSERT [dbo].[EeventType] ([EeventTypeId], [EeventName]) VALUES (3, N'אירוסין')
GO
INSERT [dbo].[EeventType] ([EeventTypeId], [EeventName]) VALUES (4, N'ברית')
GO
INSERT [dbo].[EeventType] ([EeventTypeId], [EeventName]) VALUES (5, N'בת מצווה')
GO
INSERT [dbo].[EeventType] ([EeventTypeId], [EeventName]) VALUES (6, N'אזכרה')
GO
INSERT [dbo].[EeventType] ([EeventTypeId], [EeventName]) VALUES (7, N'מסיבת בוקר')
GO
INSERT [dbo].[EeventType] ([EeventTypeId], [EeventName]) VALUES (10, N'מסיבת ערב')
GO
SET IDENTITY_INSERT [dbo].[EeventType] OFF
GO
SET IDENTITY_INSERT [dbo].[Eventes] ON 
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (3, 2, 1, 1, CAST(N'2025-05-01' AS Date), N'בני ברק', 1, 1, 12, N'ראשון', 2700)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (4, 5, 2, 2, CAST(N'2024-05-01' AS Date), N'ירושלים', 2, 3, 9, N'שישי', 5150)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (16, 5, 5, 3, CAST(N'2024-05-01' AS Date), N'ירושלים', 2, 3, 9, N'שבת', 5150)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (17, 6, 2, 4, CAST(N'2024-08-01' AS Date), N'ביתר', 2, 3, 8, N'שלישי', 5800)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (18, 7, 6, 5, CAST(N'2024-05-01' AS Date), N'ירושלים', 2, 3, 8, N'שבת', 4550)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (19, 8, 7, 6, CAST(N'2024-08-01' AS Date), N'ביתר', 2, 3, 8, N'שלישי', 5300)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (22, 5, 8, 7, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 9, N'שלישי', 5400)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (26, 2, 8, 10, CAST(N'2024-08-01' AS Date), N'ביתר', 2, 3, 8, N'שלישי', 3800)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (28, 8, 8, 1, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 4, N'שלישי', 4400)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (29, 7, 8, 2, CAST(N'2024-05-01' AS Date), N'ביתר', 2, 3, 7, N'שני', 4450)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (31, 6, 7, 2, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 8, N'שני', 5300)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (33, 6, 1, 7, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 8, N'שני', 5300)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (35, 6, 6, 4, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 2, N'שני', 4700)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (36, 7, 5, 10, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 6, N'שני', 4600)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (37, 2, 2, 2, CAST(N'2022-05-01' AS Date), N'ביתר', 2, 3, 8, N'שני', 3050)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (38, 2, 1, 6, CAST(N'2021-05-01' AS Date), N'ביתר', 2, 3, 8, N'שני', 3050)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (39, 5, 2, 3, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 9, N'שני', 5400)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (40, 2, 1, 2, CAST(N'2024-08-01' AS Date), N'ביתר', 2, 3, 15, N'שני', 4500)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (41, 5, 1, 2, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 7, N'שני', 5200)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (43, 7, 1, 2, CAST(N'2019-06-01' AS Date), N'ביתר', 2, 3, 3, N'שני', 4300)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (45, 8, 1, 2, CAST(N'2011-06-01' AS Date), N'ביתר', 2, 3, 8, N'שני', 4800)
GO
INSERT [dbo].[Eventes] ([EeventId], [CustomerId], [photographerId], [EeventTypeId], [dateEvent], [EventAddress], [EventTimingId], [priceId], [WorkHours], [dayInWeek], [price]) VALUES (51, 2, 1, 2, CAST(N'2024-06-01' AS Date), N'ביתר', 2, 3, 8, N'שני', 3300)
GO
SET IDENTITY_INSERT [dbo].[Eventes] OFF
GO
SET IDENTITY_INSERT [dbo].[EventTiming] ON 
GO
INSERT [dbo].[EventTiming] ([Id], [EventTimingName]) VALUES (1, N'צהרים')
GO
INSERT [dbo].[EventTiming] ([Id], [EventTimingName]) VALUES (2, N'ערב')
GO
INSERT [dbo].[EventTiming] ([Id], [EventTimingName]) VALUES (3, N'בוקר')
GO
SET IDENTITY_INSERT [dbo].[EventTiming] OFF
GO
SET IDENTITY_INSERT [dbo].[Photographers] ON 
GO
INSERT [dbo].[Photographers] ([Id], [lastName], [firstName], [city], [phoneNumber], [Email], [salary]) VALUES (1, N'שמעונוביץ', N'מיכאל', N'בני ברק', N'0527168946', N'm@gmail.com', 1755)
GO
INSERT [dbo].[Photographers] ([Id], [lastName], [firstName], [city], [phoneNumber], [Email], [salary]) VALUES (2, N'ראובניץ', N'נחום', N'ירושלים', N'0504144789', N'n@gmail.com', 13580)
GO
INSERT [dbo].[Photographers] ([Id], [lastName], [firstName], [city], [phoneNumber], [Email], [salary]) VALUES (5, N'פרלמן', N'ישראל', N'בית שמש', N'0504166123', N'y11@gmail.com', 6337)
GO
INSERT [dbo].[Photographers] ([Id], [lastName], [firstName], [city], [phoneNumber], [Email], [salary]) VALUES (6, N'מאירוביץ', N'מאיר', N'ביתר', N'0583215461', N'y11@gmail.com', 6012)
GO
INSERT [dbo].[Photographers] ([Id], [lastName], [firstName], [city], [phoneNumber], [Email], [salary]) VALUES (7, N'שמחוני', N'שמחה', N'אחיסמך', N'0504109144', N'y11@gmail.com', 6890)
GO
INSERT [dbo].[Photographers] ([Id], [lastName], [firstName], [city], [phoneNumber], [Email], [salary]) VALUES (8, N'דנון', N'דני', N'ירושלים', N'0583215095', N'y11@gmail.com', 12635)
GO
INSERT [dbo].[Photographers] ([Id], [lastName], [firstName], [city], [phoneNumber], [Email], [salary]) VALUES (9, N'דניאלי', N'דניאל', N'בני ברק', N'0527146727', N'y11@gmail.com', NULL)
GO
SET IDENTITY_INSERT [dbo].[Photographers] OFF
GO
SET IDENTITY_INSERT [dbo].[Prices] ON 
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (1, 1, 1, 20000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (3, 2, 2, 5000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (4, 3, 5, 8000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (5, 4, 6, 3500)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (6, 5, 7, 4500)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (7, 6, 8, 2000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (8, 7, 9, 5500)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (9, 10, 2, 6000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (10, 2, 2, 5000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (11, 2, 2, 5000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (12, 2, 2, 5000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (13, 2, 2, 5000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (14, 2, 2, 5000)
GO
INSERT [dbo].[Prices] ([Id], [EeventTypeId], [photographerId], [Price]) VALUES (15, 2, 2, 5000)
GO
SET IDENTITY_INSERT [dbo].[Prices] OFF
GO
ALTER TABLE [dbo].[Customers] ADD  CONSTRAINT [DF__Customers__city__3A81B327]  DEFAULT ('בני ברק') FOR [city]
GO
ALTER TABLE [dbo].[Photographers] ADD  DEFAULT ('ירושלים') FOR [city]
GO
ALTER TABLE [dbo].[Prices]  WITH CHECK ADD FOREIGN KEY([EeventTypeId])
REFERENCES [dbo].[EeventType] ([EeventTypeId])
GO
ALTER TABLE [dbo].[Prices]  WITH CHECK ADD FOREIGN KEY([photographerId])
REFERENCES [dbo].[Photographers] ([Id])
GO
