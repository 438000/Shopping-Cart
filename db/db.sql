create database Demo_DevDB
go
USE [Demo_DevDB]
GO
/****** Object:  Table [dbo].[CarouselImages]    Script Date: 8/19/2025 6:43:42 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CarouselImages](
	[CarouselId] [int] IDENTITY(1,1) NOT NULL,
	[ImageUrl] [nvarchar](255) NOT NULL,
	[Title] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[CarouselId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ContactUs]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ContactUs](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](255) NOT NULL,
	[Email] [nvarchar](255) NOT NULL,
	[Message] [nvarchar](max) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderItems]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderItems](
	[OrderItemId] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[ProductId] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[Price] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[OrderId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[OrderDate] [datetime] NULL,
	[TotalAmount] [decimal](10, 2) NULL,
	[Status] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Products]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[ProductId] [int] IDENTITY(1,1) NOT NULL,
	[ProductName] [nvarchar](200) NOT NULL,
	[Price] [decimal](10, 2) NOT NULL,
	[ProductTypeId] [int] NOT NULL,
	[CreatedAt] [datetime] NULL,
	[ImageUrl] [nvarchar](max) NULL,
	[Shortdescription] [nvarchar](max) NULL,
	[Longdescription] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ProductTypes]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductTypes](
	[ProductTypeId] [int] IDENTITY(1,1) NOT NULL,
	[TypeName] [nvarchar](100) NOT NULL,
	[ImageUrl] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductTypeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Reviews]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Reviews](
	[ReviewId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[ProductId] [int] NOT NULL,
	[Description] [nvarchar](1000) NULL,
	[Rating] [int] NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[ReviewId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Subscribers]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Subscribers](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Email] [nvarchar](255) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserId] [int] IDENTITY(1,1) NOT NULL,
	[UserFirstName] [nvarchar](100) NOT NULL,
	[Email] [nvarchar](100) NOT NULL,
	[PasswordHash] [nvarchar](255) NOT NULL,
	[UserTypeId] [int] NOT NULL,
	[CreatedAt] [datetime] NULL,
	[LastName] [nvarchar](250) NULL,
	[Address] [nvarchar](max) NULL,
	[City] [nvarchar](250) NULL,
	[Country] [nvarchar](250) NULL,
	[ZIPCode] [int] NULL,
	[Telephone] [varchar](15) NULL,
PRIMARY KEY CLUSTERED 
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[UserTypes]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UserTypes](
	[UserTypeId] [int] IDENTITY(1,1) NOT NULL,
	[TypeName] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[UserTypeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Wishlist]    Script Date: 8/19/2025 6:43:44 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Wishlist](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ProductId] [int] NULL,
	[UserId] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[CarouselImages] ON 
GO
INSERT [dbo].[CarouselImages] ([CarouselId], [ImageUrl], [Title]) VALUES (4, N'/uploads/products/8632521.jpg', N'Image2')
GO
INSERT [dbo].[CarouselImages] ([CarouselId], [ImageUrl], [Title]) VALUES (5, N'/uploads/products/6751777.jpg', N'image ')
GO
SET IDENTITY_INSERT [dbo].[CarouselImages] OFF
GO
SET IDENTITY_INSERT [dbo].[ContactUs] ON 
GO
INSERT [dbo].[ContactUs] ([Id], [Name], [Email], [Message]) VALUES (1, N'Sadaf', N'sadaf917@gmail.com', N'hello')
GO
SET IDENTITY_INSERT [dbo].[ContactUs] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderItems] ON 
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (3, 2, 3, 1, CAST(300.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (4, 3, 24, 1, CAST(1799.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (5, 4, 24, 1, CAST(1799.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (6, 5, 21, 1, CAST(1599.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (7, 6, 21, 1, CAST(1599.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (8, 6, 3, 1, CAST(300.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (9, 7, 21, 1, CAST(1599.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (10, 7, 3, 1, CAST(300.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[OrderItems] ([OrderItemId], [OrderId], [ProductId], [Quantity], [Price]) VALUES (11, 8, 25, 1, CAST(799.00 AS Decimal(10, 2)))
GO
SET IDENTITY_INSERT [dbo].[OrderItems] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status]) VALUES (2, 2, CAST(N'2025-07-28T16:22:11.780' AS DateTime), CAST(300.00 AS Decimal(10, 2)), N'Completed')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status]) VALUES (3, 13, CAST(N'2025-08-13T17:01:35.413' AS DateTime), CAST(1799.00 AS Decimal(10, 2)), N'Completed')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status]) VALUES (4, 13, CAST(N'2025-08-13T17:05:09.400' AS DateTime), CAST(1799.00 AS Decimal(10, 2)), N'Completed')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status]) VALUES (5, 13, CAST(N'2025-08-13T17:08:54.853' AS DateTime), CAST(1599.00 AS Decimal(10, 2)), N'Completed')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status]) VALUES (6, 13, CAST(N'2025-08-13T17:09:42.353' AS DateTime), CAST(1899.00 AS Decimal(10, 2)), N'Completed')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status]) VALUES (7, 13, CAST(N'2025-08-13T17:11:52.657' AS DateTime), CAST(1899.00 AS Decimal(10, 2)), N'Completed')
GO
INSERT [dbo].[Orders] ([OrderId], [UserId], [OrderDate], [TotalAmount], [Status]) VALUES (8, 2, CAST(N'2025-08-19T13:44:44.317' AS DateTime), CAST(799.00 AS Decimal(10, 2)), N'Pending')
GO
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[Products] ON 
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (1, N'The Great Gatsby 1', CAST(599.00 AS Decimal(10, 2)), 1, CAST(N'2025-07-28T16:21:27.000' AS DateTime), N'/uploads/products/The Great Gatsby 1.jfif', N'	The Great Gatsby is a classic novel by F. Scott Fitzgerald that explores wealth, love, and the American Dream during the Roaring Twenties, centered around the mysterious millionaire Jay Gatsby and his obsession with Daisy Buchanan.', N'The Great Gatsby, written by F. Scott Fitzgerald, is a timeless portrayal of the Jazz Age and the disillusionment of the American Dream. Set in the 1920s, the story follows Nick Carraway, a Yale graduate and World War I veteran, who moves to West Egg, Long Island, and becomes entangled in the lavish world of his enigmatic neighbor, Jay Gatsby. Gatsby is known for throwing extravagant parties in hopes of reuniting with his lost love, Daisy Buchanan, who lives across the bay with her wealthy but arrogant husband, Tom. Through themes of love, ambition, class, and moral decay, Fitzgerald crafts a powerful critique of a society obsessed with wealth and status, making The Great Gatsby a poignant and enduring work of American literature.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (2, N'1984', CAST(720.00 AS Decimal(10, 2)), 1, CAST(N'2025-07-28T16:21:27.000' AS DateTime), N'/uploads/products/book2image.jfif', N'	1984 by George Orwell is a dystopian novel that explores a totalitarian regime''s control over truth, freedom, and individual thought, following the life of Winston Smith as he dares to rebel against a world ruled by Big Brother.', N'1984 is a powerful dystopian novel by George Orwell that presents a chilling vision of a future ruled by absolute government control and surveillance. Set in a totalitarian society led by the omnipresent Big Brother, the story follows Winston Smith, a low-ranking member of the ruling Party. Winston secretly despises the regime and dreams of rebellion and truth in a world where history is rewritten, language is manipulated, and independent thought is a crime. As he begins a forbidden love affair and seeks knowledge of the past, Winston’s resistance leads to terrifying consequences. Orwell’s 1984 is a haunting critique of oppressive power, censorship, and the loss of individual freedom, making it one of the most influential political novels of the 20th century.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (3, N'Notebook Pack', CAST(300.00 AS Decimal(10, 2)), 2, CAST(N'2025-07-28T16:21:27.000' AS DateTime), N'/uploads/products/notebook1.jfif', N'Durable, stylish notebooks for everyday writing and note-taking.', N'This premium notebook pack includes high-quality, smooth-finish pages perfect for writing, journaling, or sketching. Designed with durable covers and secure binding, these notebooks are ideal for students, professionals, and creatives. Whether for school, office, or personal use, this pack ensures you always have the perfect place to capture your ideas.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (4, N'Peer e kamil', CAST(500.00 AS Decimal(10, 2)), 1, CAST(N'2025-07-31T14:24:48.000' AS DateTime), N'/uploads/products/peer e kamil.jfif', N'Peer-e-Kamil (The Perfect Mentor) by Umera Ahmed is a powerful Urdu novel that follows the spiritual journey of two individuals, exploring themes of faith, redemption, and the search for truth.

', N'Peer-e-Kamil (The Perfect Mentor) is a bestselling Urdu novel by Umera Ahmed that tells the emotionally charged and spiritually profound story of two contrasting characters — Imama Hashim, a girl from a strict religious background, and Salar Sikander, a brilliant but troubled young man. As their lives intertwine, the novel delves deep into themes of identity, belief, inner transformation, and the quest for meaning in a world full of deception and superficiality. Through trials, heartbreak, and self-discovery, Peer-e-Kamil portrays a journey toward faith and self-realization, making it one of the most impactful and beloved novels in contemporary Urdu literature.

')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (19, N'Jane Eyre', CAST(1499.00 AS Decimal(10, 2)), 1, CAST(N'2025-08-08T14:31:13.000' AS DateTime), N'/uploads/products/jane eyre.jfif', N'An orphaned governess’s journey of love, independence, and self-respect.', N'Jane Eyre by Charlotte Brontë is a timeless classic that follows the life of an orphaned young woman who becomes a governess at Thornfield Hall. Strong-willed and intelligent, Jane navigates hardship, social prejudice, and moral dilemmas as she falls in love with the mysterious Mr. Rochester. This profound tale explores themes of resilience, morality, and the quest for true love, making it a cornerstone of English literature.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (20, N'Nineteen Eighty-Four', CAST(1899.00 AS Decimal(10, 2)), 1, CAST(N'2025-08-08T14:46:34.000' AS DateTime), N'/uploads/products/Nineteen Eighty-Four.jfif', N'A dystopian masterpiece on surveillance, control, and resistance.', N'Nineteen Eighty-Four is George Orwell’s chilling vision of a totalitarian future where Big Brother watches every move. Set in the oppressive state of Oceania, the story follows Winston Smith, a man who dares to question authority in a world where truth is manipulated and individuality is crushed. This profound novel warns of the dangers of censorship, propaganda, and absolute power, making it a timeless and essential read for all generations.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (21, N'The Catcher in the Rye', CAST(1599.00 AS Decimal(10, 2)), 1, CAST(N'2025-08-08T15:01:33.000' AS DateTime), N'/uploads/products/The Catcher in the Rye.jfif', N'A coming-of-age classic about rebellion and identity.', N'The Catcher in the Rye by J.D. Salinger is a timeless coming-of-age novel that captures the voice of teenage alienation and disillusionment. The story follows Holden Caulfield, a disenchanted youth navigating the challenges of growing up in a world he finds hypocritical. With its candid narrative style and raw honesty, this classic continues to resonate with readers searching for meaning, truth, and self-understanding.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (22, N'The Alchemist', CAST(1499.00 AS Decimal(10, 2)), 1, CAST(N'2025-08-08T15:04:02.000' AS DateTime), N'/uploads/products/The Alchemist.jfif', N'A magical tale of dreams, destiny, and self-discovery.', N'The Alchemist by Paulo Coelho is an inspiring novel that follows Santiago, a young shepherd, on his journey to discover a hidden treasure. Along the way, he meets a series of characters who guide him toward understanding the true meaning of his quest. Blending philosophy, adventure, and spirituality, this timeless masterpiece encourages readers to listen to their hearts and pursue their dreams, no matter the obstacles.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (23, N'Harry Potter and the Philosopher''s Stone', CAST(2299.00 AS Decimal(10, 2)), 1, CAST(N'2025-08-08T15:06:51.000' AS DateTime), N'/uploads/products/Harry Potter and the Philosopher''s Stone.jfif', N'The magical beginning of Harry Potter’s unforgettable journey.', N'Harry Potter and the Philosopher’s Stone by J.K. Rowling introduces readers to the enchanting world of Hogwarts School of Witchcraft and Wizardry. Follow Harry, an ordinary boy who discovers he is a wizard, as he makes lifelong friends, learns magic, and faces the dark wizard who killed his parents. Packed with adventure, wonder, and heart, this first installment in the beloved series is a modern classic for all ages.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (24, N'Dracula', CAST(1799.00 AS Decimal(10, 2)), 1, CAST(N'2025-08-08T15:08:44.000' AS DateTime), N'/uploads/products/Dracula.jfif', N'A chilling Gothic tale of the legendary vampire Count Dracula.', N'Dracula by Bram Stoker is a classic Gothic horror novel that introduced the world to the infamous vampire Count Dracula. Told through letters, diary entries, and newspaper articles, the story follows a group of people determined to stop Dracula’s sinister plans after he travels from Transylvania to England. Filled with suspense, mystery, and supernatural terror, this timeless work continues to influence vampire lore to this day.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (25, N'Hello Kitty Diary', CAST(799.00 AS Decimal(10, 2)), 2, CAST(N'2025-08-08T15:15:48.000' AS DateTime), N'/uploads/products/hello kitty diary.jfif', N'A cute and stylish diary for writing, doodling, and keeping memories.', N'The Hello Kitty Diary is perfect for jotting down thoughts, dreams, and daily adventures. Featuring adorable Hello Kitty-themed designs on every page, it adds a touch of fun to your writing. Its compact size makes it easy to carry in your bag, while the high-quality paper ensures smooth writing with any pen. Ideal for students, collectors, or anyone who loves Hello Kitty, this diary is both practical and charming.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (26, N'Giorgione Artist Paint Brush', CAST(599.00 AS Decimal(10, 2)), 2, CAST(N'2025-08-08T15:22:13.000' AS DateTime), N'/uploads/products/paint brush.jfif', N'High-quality paint brush for professional and hobby artists.', N'The Giorgione Artist Paint Brush is designed for precision, durability, and comfort. Crafted with fine, soft bristles that hold paint smoothly, it allows for effortless strokes and detailed work. Ideal for watercolors, acrylics, oils, and mixed media, this brush provides consistent performance for both professional painters and beginners. Its sturdy handle offers a balanced grip, ensuring control and reducing hand fatigue during long painting sessions.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (27, N'Faber-Castell 48 Color Pencil Set', CAST(2100.00 AS Decimal(10, 2)), 1, CAST(N'2025-08-08T15:30:06.000' AS DateTime), N'/uploads/products/artistic paints.jfif', N'Vibrant color pencils for artists and students.', N'This Faber-Castell set contains 48 richly pigmented color pencils designed for smooth blending and layering. With high-quality leads and durable wood casing, it’s ideal for both beginners and professional artists.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (28, N'Apple AirPods Pro (2nd Gen)', CAST(85000.00 AS Decimal(10, 2)), 3, CAST(N'2025-08-08T15:32:36.000' AS DateTime), N'/uploads/products/airpods.jfif', N'Premium wireless earbuds with active noise cancellation.', N'Apple AirPods Pro (2nd Gen) feature advanced noise cancellation, transparency mode, and spatial audio for an immersive listening experience. Designed for comfort and long battery life, they’re the perfect companion for music, calls, and workouts.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (29, N' iPhone 15 Pro Max', CAST(450000.00 AS Decimal(10, 2)), 3, CAST(N'2025-08-08T15:36:46.000' AS DateTime), N'/uploads/products/iphone 15 pro max.jfif', N'Premium Android flagship with powerful camera.', N'The Samsung Galaxy S24 Ultra boasts a large Dynamic AMOLED 2X display, Snapdragon 8 Gen 3 processor, advanced S Pen, and exceptional multi-lens camera system for pro-level photography.')
GO
INSERT [dbo].[Products] ([ProductId], [ProductName], [Price], [ProductTypeId], [CreatedAt], [ImageUrl], [Shortdescription], [Longdescription]) VALUES (31, N'Samsung Galaxy S24 Ultra', CAST(420000.00 AS Decimal(10, 2)), 3, CAST(N'2025-08-08T15:56:54.000' AS DateTime), N'/uploads/products/Samsung S24.jfif', N'Premium Android flagship with powerful camera.', N' The Samsung Galaxy S24 Ultra boasts a large Dynamic AMOLED 2X display, Snapdragon 8 Gen 3 processor, advanced S Pen, and exceptional multi-lens camera system for pro-level photography.')
GO
SET IDENTITY_INSERT [dbo].[Products] OFF
GO
SET IDENTITY_INSERT [dbo].[ProductTypes] ON 
GO
INSERT [dbo].[ProductTypes] ([ProductTypeId], [TypeName], [ImageUrl]) VALUES (1, N'Book', N'/uploads/productTypes/bookimage1.jfif')
GO
INSERT [dbo].[ProductTypes] ([ProductTypeId], [TypeName], [ImageUrl]) VALUES (2, N'Stationery', N'/uploads/productTypes/stationaryimage2.jfif')
GO
INSERT [dbo].[ProductTypes] ([ProductTypeId], [TypeName], [ImageUrl]) VALUES (3, N'Gadgets', N'/uploads/productTypes/gadgetsimage.jfif')
GO
SET IDENTITY_INSERT [dbo].[ProductTypes] OFF
GO
SET IDENTITY_INSERT [dbo].[Reviews] ON 
GO
INSERT [dbo].[Reviews] ([ReviewId], [UserId], [ProductId], [Description], [Rating], [CreatedAt]) VALUES (5, 2, 19, NULL, 4, CAST(N'2025-08-18T16:18:10.883' AS DateTime))
GO
INSERT [dbo].[Reviews] ([ReviewId], [UserId], [ProductId], [Description], [Rating], [CreatedAt]) VALUES (9, 2, 2, N'good', 4, CAST(N'2025-08-18T16:27:49.193' AS DateTime))
GO
INSERT [dbo].[Reviews] ([ReviewId], [UserId], [ProductId], [Description], [Rating], [CreatedAt]) VALUES (10, 2, 4, N'good', 4, CAST(N'2025-08-18T16:54:14.337' AS DateTime))
GO
INSERT [dbo].[Reviews] ([ReviewId], [UserId], [ProductId], [Description], [Rating], [CreatedAt]) VALUES (11, 2, 20, N'good', 5, CAST(N'2025-08-19T13:41:14.737' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Reviews] OFF
GO
SET IDENTITY_INSERT [dbo].[Subscribers] ON 
GO
INSERT [dbo].[Subscribers] ([Id], [Email]) VALUES (1, N'sadaf917@gmail.com')
GO
INSERT [dbo].[Subscribers] ([Id], [Email]) VALUES (2, N'Momina@gmail.com')
GO
INSERT [dbo].[Subscribers] ([Id], [Email]) VALUES (3, N'sadaf@gmail.com')
GO
INSERT [dbo].[Subscribers] ([Id], [Email]) VALUES (4, N'sadaf@gmail.com')
GO
INSERT [dbo].[Subscribers] ([Id], [Email]) VALUES (5, N'sadaf@gmail.com')
GO
SET IDENTITY_INSERT [dbo].[Subscribers] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 
GO
INSERT [dbo].[Users] ([UserId], [UserFirstName], [Email], [PasswordHash], [UserTypeId], [CreatedAt], [LastName], [Address], [City], [Country], [ZIPCode], [Telephone]) VALUES (1, N'John', N'john@example.com', N'hashed_password1', 2, CAST(N'2025-07-28T16:19:54.000' AS DateTime), N'Doe 1', N'House 12,block D', N'Lahore', N'Pakistan', 54000, N'012345689')
GO
INSERT [dbo].[Users] ([UserId], [UserFirstName], [Email], [PasswordHash], [UserTypeId], [CreatedAt], [LastName], [Address], [City], [Country], [ZIPCode], [Telephone]) VALUES (2, N'Sadaf', N'sadaf917@gmail.com', N'sadaf123', 1, CAST(N'2025-07-28T16:19:54.000' AS DateTime), N'Riaz', N'House 51, Block D', N'Lahore', N'Pakistan', 54000, N'03052299203')
GO
INSERT [dbo].[Users] ([UserId], [UserFirstName], [Email], [PasswordHash], [UserTypeId], [CreatedAt], [LastName], [Address], [City], [Country], [ZIPCode], [Telephone]) VALUES (13, N'tom', N'tom@gmail.com', N'tom123', 3, CAST(N'2025-08-05T19:11:35.867' AS DateTime), N'merry', N'House 12,block D', N'maryLand', N'USA', 54000, N'012-22211-2111')
GO
INSERT [dbo].[Users] ([UserId], [UserFirstName], [Email], [PasswordHash], [UserTypeId], [CreatedAt], [LastName], [Address], [City], [Country], [ZIPCode], [Telephone]) VALUES (21, N'Momina', N'Momina@gmail.com', N'momina123', 3, CAST(N'2025-08-19T13:35:19.167' AS DateTime), N'Nadeem', NULL, NULL, NULL, NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
SET IDENTITY_INSERT [dbo].[UserTypes] ON 
GO
INSERT [dbo].[UserTypes] ([UserTypeId], [TypeName]) VALUES (1, N'Admin')
GO
INSERT [dbo].[UserTypes] ([UserTypeId], [TypeName]) VALUES (2, N'Staff')
GO
INSERT [dbo].[UserTypes] ([UserTypeId], [TypeName]) VALUES (3, N'Customer')
GO
SET IDENTITY_INSERT [dbo].[UserTypes] OFF
GO
SET IDENTITY_INSERT [dbo].[Wishlist] ON 
GO
INSERT [dbo].[Wishlist] ([Id], [ProductId], [UserId]) VALUES (8, 21, 2)
GO
INSERT [dbo].[Wishlist] ([Id], [ProductId], [UserId]) VALUES (9, 2, 2)
GO
SET IDENTITY_INSERT [dbo].[Wishlist] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Users__A9D10534FCEC028B]    Script Date: 8/19/2025 6:43:45 PM ******/
ALTER TABLE [dbo].[Users] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Orders] ADD  DEFAULT (getdate()) FOR [OrderDate]
GO
ALTER TABLE [dbo].[Products] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Reviews] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD FOREIGN KEY([OrderId])
REFERENCES [dbo].[Orders] ([OrderId])
GO
ALTER TABLE [dbo].[OrderItems]  WITH CHECK ADD FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD FOREIGN KEY([ProductTypeId])
REFERENCES [dbo].[ProductTypes] ([ProductTypeId])
GO
ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD  CONSTRAINT [FK_Reviews_Products] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[Reviews] CHECK CONSTRAINT [FK_Reviews_Products]
GO
ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD  CONSTRAINT [FK_Reviews_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[Reviews] CHECK CONSTRAINT [FK_Reviews_Users]
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD FOREIGN KEY([UserTypeId])
REFERENCES [dbo].[UserTypes] ([UserTypeId])
GO
ALTER TABLE [dbo].[Wishlist]  WITH CHECK ADD FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[Wishlist]  WITH CHECK ADD FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD CHECK  (([Rating]>=(1) AND [Rating]<=(5)))
GO
