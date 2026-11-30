Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552A5606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jHVZ6mhL;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HEqBVi1H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:CC:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HR8nKCFftd7vFOl9Elh3JY0GNmXCathn4exK3VcO7Mc=; b=jHVZ6mhLACU7ZpPpJY/QZz2Lqs
	vKfW8ZaeCU4xtVDhBZvRdfW8jtae8Koy190daAcuw17q+Ain51PYugYzjCHk6LptW+UodT4gVgm5i
	hnRRfpA0MEIWrdTliuO51h0sajXitERts57YBnmm72P8B/HXpjcoK88nKaVi1W4fv0LDeFVda4nkC
	eN2vL8sttAtKFVgU2UM3hV9IujZk9A9zOkSOYk0lCe9eRb0Owg6UO2LBAMLd3Vwvi/R7Ll30MuQq8
	ppGGG5qjpKjzqbsIEJr/PKVuN0ZbSjJeJrq+1ciMeVhTdN/svK6HE1IZfYhOlLyPsndUVzTxrFYqV
	qx4C9/DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYA7V-00000005zrG-3coZ;
	Mon, 30 Nov 2026 22:45:13 +0000
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYA7S-00000005zqg-2mzr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 22:45:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gJ6J997wGP5Y1ILRkCgR+OOOw+zuJlQIT0/etc5+fjIvJyg6cf1uwls8PPHUh2oKxKJl/Z+2H57Uvd6Hb3MdlBWuBeWcsdei1aYh9mrv4QpZj0eQ/szZPLRYxUDkvKWApdLmdk6z/U/g9UCOz77XKraNCjtw4bLmZQgxpQePrcP1lvZAuQpFNn4Lum8vhWlr30yU1/x751z++PI8Brdj8eE0SSm0xAXWKhN7Tfh8xfjxyBOQ4NuPitdiSg86smcKlhNXfVBqbgl7TpduYR0VbiRpy8JONM4qV2dU86OsWGdQ3Xykjk5nQU2s9k0U+63BpqTRhXrHowxfYTaX+ppscQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HR8nKCFftd7vFOl9Elh3JY0GNmXCathn4exK3VcO7Mc=;
 b=tBfNnnciftMqpyQSHMxVoGwxBmwS6gUL5SEgVTecr9RxywYfKuZWJUyAGBTMqBZHBdmMwOMdEfPCCUdG+TD/bLUvyevdN63JKmIY8FqmpRQHnbvnhas5TmNygVawTWpXMzHLJghH9vdc3oqK1en2Ct0Ma+FETyGbzTKO/2tmBFf+G6XSuPSUjFuVWlDD2IdkJnDbZ5dUW6tv0vu50uKKJq2DwjKirG9biqqj/8VHuGsNVfsqxw1gVH/11NdBsLZkhmsyRIS0Pf8hGZnCgAtJB1XJt/Ej+FVgsMEKQEWa+6QDs2rOg8FhtUtdaqSrWkMr/tey76a9qT7966tHtDpZKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HR8nKCFftd7vFOl9Elh3JY0GNmXCathn4exK3VcO7Mc=;
 b=HEqBVi1Hv3yvAEkaXUtXk/HpFkzDWYyA1oDq21XQj9voEGYAzRjieqGdi4J9SpnAj+DtrJQK5ZvIkjsyLrFVBjQqyvtpTmlWeNxr3yNO7d6D/NjG8tqyxpP5/FRWR1L7oAPXydCVVOppdM0cCnIkNa3r1RE5tkbkXRhibP1N+RtEq7M3hlYfRhxAXAZTR0YOvhxnG2nl53GRCpejS7Y0mgIjXcQQj0aB7KbWIgEa7hfhZ+Ju7H2BscvOAR/QeqcK2JoGL7QjKqdEI2GlxMjHK6C4Ym5JMpQJvhmToSDEjPY93jz9qeS0D6DzUj7/KY5lASnVqjLQiEu1GiaXYz9zeA==
Received: from CH0PR03CA0267.namprd03.prod.outlook.com (2603:10b6:610:e5::32)
 by MN2PR12MB4207.namprd12.prod.outlook.com (2603:10b6:208:1d9::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:45:02 +0000
Received: from DM3PEPF000265BF.namprd03.prod.outlook.com
 (2603:10b6:610:e5:cafe::4e) by CH0PR03CA0267.outlook.office365.com
 (2603:10b6:610:e5::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 22:45:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 DM3PEPF000265BF.mail.protection.outlook.com (10.167.23.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:45:00 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 14:44:33 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:44:33 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 14:44:31 -0800
Date: Mon, 30 Nov 2026 14:44:29 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 05/13] iommupt/kunit: Skip test configs without
 supported features
Message-ID: <aw38TWmjLf6MzZO3@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <5-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <5-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BF:EE_|MN2PR12MB4207:EE_
X-MS-Office365-Filtering-Correlation-Id: b38db505-4366-4e25-782e-08df4f339116
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|7416014|376014|23010399003|82310400026|10067099003|56012099006|261026121527099003|261022075727099003|261021135927099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: OsinrDI9uVnXEcFFRk9R7s5oDVxzz+s/DSbE/UgNCLdJyMfw1vXvc4eeoKiS+pByv9guwZNhAFu1PX8JIBNOHsu2wKv6TNhfU4R/I5lecvnOXBJ8amDicMW4LLk+m9oor3VYMuGMWnKJfdXXkvGbUipoWWYHCkyg7w087WaFsmibBC9+ls1j/a5IQzYc2Y1DhSuzvOYDGAZyOb/GGLTN3/HGDnq/0a/4Fo2/fK0dDZn9hgiitgU0PaLQEUlDAMKrd0kmt3X3qNkAeA2bNAzWZFiKzY/MIpry2nR+C58mn7nvZ0Kcn9OFmyWUkSdRj+Sw3BWsqmnGVL1YfpTpzWEwZTYV0+tqvFNbqqmt5Yl8Gncu8xp5LGllYchfeb1dzEj4mb4Jnp1CUVEsinM3j5vBRjaGfgO1IUm045iADKp/huGxlu484ftyIP6tS7nT0l5F/Dc/rRd69dLKusA5OedIEV0+4dCOkKyCXGLstyr4eotblkIc5IjObboqTOuUB9BOSbHNdLpsl0XGmpNq4EGrd4KCu/xzVow07I+OX1ZJ67lLQAg8MdC7Fh+FL9RbjH5L0q+GM6gSF2A1NofmDSxMws+O6o/wrd+byOfjPFCjGZktf1EMqlmT0J56jWQdeqXec7H8Z1sMwDCElmqQXWRWWRIUIDgrhlm+sT+/DVEm29zdQzvRjku5h+HWKZfC5kR4
X-Forefront-Antispam-Report: CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261021135927099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +eTJZWvyfL+eu1lWY0+4sa0W3C2Ry2pnEgDMWOt8wBaE1fiLw2M/AbSTewpW+B7sRKkhJg5pF7XL/oEu+mt1zThJ3E2pR/t2F7tmne9e0GA3CDdQvaU0OX8H5ClEK9N+SiqQWYW33Zsm7rhkeDIIguzgIcj+wJK9qb/ruMM/owPS0pDPIMxTPQpSi0WzSfLpR/dsKv25uPbI6fiL7vNOt4zYcbRwD26B02NsyBZHFTK7C9OaPCpyFO6hueGTvaJl0UoV8an5/CamBI94W194AGHqp0xQe2Jr12aZIVhQD8Jgst4SlNXxZAE0HrNpoQxS47D7ciuLYJ3emzedHvieO37izk84M0spDP5r1hGv1RZpruSlVR0XxpfA4+lybYeMIhVevLqfn7TkqAftM1H0JVba4F4A+3ih81UH/G9ufNZh0mq5SEM9InapXoWjH56t
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:45:00.4764
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b38db505-4366-4e25-782e-08df4f339116
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4207
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_144510_711362_6410DB58 
X-CRM114-Status: UNSURE (   9.03  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 07:30:35PM -0400, Jason Gunthorpe wrote:
> Some of the tests configs can test features we don't currently enable,
> like TTBR1 on ARMv8. Instead of blowing up, skip the test. When
> CONFIG_DEBUG_GENERIC_PT is set all features are force enabled during
> the build so everything can be tested. That is the normal mode for the
> kunit.py runner.
> 
> Reviewed-by: Pranjal Shrivastava <praan@google.com>
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
 
Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>

