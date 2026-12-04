Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165B0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ROt5HqvO;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B9Iq+9QN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:CC:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qkA/NQvOCRSgM4lRAAw6L3kkuuQ6xbCq7xpDVEIsNb8=; b=ROt5HqvOFrAaBavsHoHO+idMsE
	MgxVNz/ivEC1tCps5EkblY9O7XjZRFtxZsbZGxsXCW/vKdhqwRW6pTlYxYF1cAAfd85uTd8t2oX5V
	XRnYhS8sIKYEzRbRR8pOidbGjTq2gPA+o2yZsRMHb9/I2msclcjhPwZedYUDee+Z30/EVBq/G0kkS
	7zN2fJTpzyjITfMsSaDXpy18JTYZ+5oOCVuRIt3oISiObT/rOspXDzHveIEAafIVTi1eX5gIOKIMX
	5q0HeVu/J3aJu/3I8I7e8HY09QV4Nej0gtdtroV5zHMQGgPRXhvUbcvcmi3JNPPKOvT9cyOAGnhm/
	kkNoZDmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaZk-00000001Vbh-20c1;
	Fri, 04 Dec 2026 21:12:16 +0000
Received: from mail-westus3azlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c107::1] helo=PH8PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaZW-00000001Vb7-37Ta
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:12:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pr2UzPyw5E1U2XOx7Ju+COZZJFvQcJfHJKg9uD+oodaQGpIC8vcliibr4n8C9gu6B5G/UImFWBSRTyohpH9Z9JMmxAdcx+SEHY0sMx4Bl5oX1mRaplsa2s9bFRBw3FfY9d/fYNjur+Qh5nAK7VaZUIeyvMd4TmWiNXaEFxwiGc3VXXuqRrfAvBXiGG1Xjrxl0eYi/qFgYV37R869lfUciIknHMzphekvjXRsjQNgiwAdRLty77kAmVsAZ0Rtvn5RPd5FyBxbeyDeDwFEBvD4Bu3h3M2C2TgaIEp9QYJumErxF113Gn1U4K+WeeHLtbrOoAV1eONlGnZUiFdXeMASkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qkA/NQvOCRSgM4lRAAw6L3kkuuQ6xbCq7xpDVEIsNb8=;
 b=YleuSml7kK73UZmWUfMH3PMsizeSGvBMITTMv4H4QW0G8oKgLn5pbc2qa/Fc/476H76nIeiGlpzpLSBiZR7phzEskhCuWNrqa6JNQuSq/FqKYbQAXKwUYLg/CjpWW45Gm+dyJJXunGT3V4xEkFENPv6YGN8YI4GtUGES4UOrKPrFClTSXLnoN7yg5HWLJawicC0h22Zj+i4abCsM9T7h02+PqQogU/nKK6cu4wQYPDSh7ilET8ysN6TPr5EKSK5Ozi9dN1iXn9xNxmwACEDoRNkLDqiJHF13xWSPtBshzzOxQt3dGhE8I6zUUr3d6GGfWodH7O0kEZi0X0BXw/mYMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qkA/NQvOCRSgM4lRAAw6L3kkuuQ6xbCq7xpDVEIsNb8=;
 b=B9Iq+9QNNNrbl1UC3xj0GtvCLBAz9GsrzREd4RyAlF2ymNiczFphyLH0Nn0MdSnSJxdB+YtlJ3Z8RT1bRMqEsVpN/gfKLCoLJeufxYsD2iahPxF09Ljzhte6C/zuBDsPTdEyhdrEWKRiKzr7abwckppw5lIiYRQOp/Dq6DGiFvpNBGn7bQTKamMVe4y6ZP7Nq34UdCFtPC3OCIUaQ4oFAjUdyS5l+lQOaXeFufGoBNQOmjC+OOq84hp3WqBEv1udhUL3++xZVPbQr047QoG2nKklOw8tKQAH7cmVaV9EJzqorf5Yj8iIFvKzMQO5oIczllHC92JYYbvGPRdS+8taCg==
Received: from MN0P223CA0015.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:52b::9)
 by DS0PR12MB8814.namprd12.prod.outlook.com (2603:10b6:8:14e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 21:11:50 +0000
Received: from MN7PEPF00000150.namprd04.prod.outlook.com
 (2603:10b6:208:52b:cafe::5) by MN0P223CA0015.outlook.office365.com
 (2603:10b6:208:52b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 21:11:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 MN7PEPF00000150.mail.protection.outlook.com (10.167.254.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 21:11:50 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 13:11:19 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:11:18 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 13:11:16 -0800
Date: Fri, 4 Dec 2026 13:11:15 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 09/13] iommu/arm-smmu-v3: Remove io-pgtable-arm from
 sva.c
Message-ID: <axMsczqsF0CkoIXr@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <9-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <9-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF00000150:EE_|DS0PR12MB8814:EE_
X-MS-Office365-Filtering-Correlation-Id: ec4090c7-314b-42cf-0cab-08df524b369f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|7416014|376014|23010399003|82310400026|261102123227099003|56012099006|10067099003|261021135927099003|261021121427099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: LBSzPvDrcOVr0yT/jyCjNp6w8bpHOOpciWBUZ76Pi1gvfthXqNx0fDYyupXRxjQmGi3KX818PypMnnWI4NQP4PDDWS3EoipNWKL6Yml8rgnYTJyosYirSZl2LNVz9vveRKYndfA69LIJDl382DuiYd7YNuBxc5UWj2/5As50FFE+dcquyL5ib/MwL7VbzYxrurEx6uQyLpNRuBXraaHvPwSsQ6et6P8VOUyvABGZDISsI9fo1CVZqxUmq5cZXaLic1FHHVAlzg0wg9KUste9nNLZtbjOXj4N0ijgUOhi6pkmTyYMkKBFZeMRqBMtqpoYk4jLZbbVyjIjXjCWxIu3+IJJN+t1wW7feOlQoHiaT+B3nXjGNp71MK/Hmf1HbLC/Cx0wFUs+y77dNAJ8i6vrsctSywsQeNeF2LIgi8Ql2NtBlc79ltc6G4v2J3X4CbURYwl2ANCfB7VFkRrwD9EDAJ8F+LwCqYVoB2+k6QZjYZ2lbF8l/im2Zj2euhsLNEwquAJm9DektNXT1T5sCsxBWb5epMZNK2pvQZsO1k+Y5kSYXE24PawXyu/I8ZxELSSGJUwqTdsHMVSpybMpTO+d6Pr5CK0otQlhqlCIq2lKAf9C/ENEDhMMRB5KumVIrSaVRWPHaYjpUvqrEVbEaMPo1ExvUO54Ao13OrUgow7+LHvEITRiHmFevH7azf4dCFqZbEjTcHKH34TLGjTePsJuug==
X-Forefront-Antispam-Report: CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(376014)(23010399003)(82310400026)(261102123227099003)(56012099006)(10067099003)(261021135927099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BpEG5waPKI6IPPrLuv0gH7KkU6dRzQyaD5wUpcz99Zk6jRyDuWCPPG8SKFzK9mNg5KjE3spNAYf7uMqAztzoqJXgiXgbb0sRrlU4bj6YxBQtLEgrBYoP4EAUz/DWxd4fXLvDLkOJQ/fDwqaXHHXnmolUzcXTCgYTMkAwd0DNkeeLxm68DQ6UkBae+mfIBcafTk9z1boL40YjbqyaraE9/FaftNwlSWryvp3ZNhjg+2I2jRqBeZiOEgLR7FKLZmNh7AsJAZ2Jnv8oJwj4LxuAG9wZlvNMNRKSAPx7MwudaHHGFXwMu/ETNTmEck2SAn908n2MLV/HhZt1Yht0uTfs3mMVa4vyCCuTpDDTJzN7x+jEFKFQmNBBw+TQJk+4Ofagu2ew93cRyHitOKYtrsxV6uHw9MdufT4+8wfK67AlrZw2A1UOoscJC1nIVmxqmWh7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:11:50.0371
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec4090c7-314b-42cf-0cab-08df524b369f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF00000150.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8814
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_131202_809562_A9C11E7C 
X-CRM114-Status: UNSURE (   8.51  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 07:30:39PM -0400, Jason Gunthorpe wrote:
> This is only being used to get some STE constants. Use the same constants
> from the arm architecture code in sysreg.h instead.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>

