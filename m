Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874C8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hi5fG4Ya;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JeNvN6CM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:CC:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ojhkxQi5SqvKs4embytbthPaqb419umeRHVdfiMmEtc=; b=hi5fG4YaCl5Rq6xs4wUglW15Do
	tVwTImSDWTRHeiGHMlRndlYZlIYz0mcVJ9YJLWctg8QxWVyMzjTVve5rb3ZfgsgnTZpE10BfX9v3Z
	i3mEiyIETow0iO/Z580FyeQABirxzrM4HJKCffmuzYHvieMWK9wFap7aT554h2FXSQ1Aw7wg0VuFD
	EOKdNTHbOBe5+7HYAHc94+2ubSEjz2jfNiX/BX7tsql8uqz5LsSJbdAgRJzKv8Eulsbh57JemNnjB
	7WVdSIszVg9vCgWYYWeasWWraNdYSKaszVOoUXbCLaJ63dvsZJNNPQt+nscseJixPHYZ3eAUkx3ja
	SsVCumPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZab0-00000001VgI-3P9W;
	Fri, 04 Dec 2026 21:13:34 +0000
Received: from mail-southcentralusazlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c10d::1] helo=SN4PR2101CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaam-00000001Vf9-1pNh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:13:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VlzxyIINflz56Qzzwx6a7FFBRc/ljxTJdRTu2bbvdWXsTRnGlYcPvKzo8FQpz0NQkGJJ3e1RkLBdDI+nCg3qN9j+vXsN98DS34i97s/UmoBYWPewJh2lfJAYPqpJwIvJKN3d9IPb3RrEpoH34SC9rO0hFBCAeX81jTLUfO0u5boRLbiPBy8YJNTYFhthczX8/K4hNVb/d90FfvP5L5jQSkCH0aDaWESP52qCiAYlc23SZ4729tcAS4Ok91K+p3AAh9qFjaDDwz3ShWIjUbV2OJteM09x44ROsIDkJuwY/DwIWbLg6kWvWPu7ojTDa4ZqnwFL7Ql/yrtn8aTJrcJHzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ojhkxQi5SqvKs4embytbthPaqb419umeRHVdfiMmEtc=;
 b=U6KZTA9Tj9TNy6YKOX77LjRQc1DcAcgQinapmIHt0KrWUxakSkjzX+Nublt/JALqvSV9lpGz785MLAo7uIEQ92HG7u3F/v6SI9apdcn7W9Jj3wcKINF4t0gvjCeg1NC//GRX2j/lOhXWBA6fhsc1+tigCz89MrvHEBTgsoQi53yAs0JVfdrFlSCmfqICAtKlA5wuk0C0TDV2hM4+3bXumM/IkK9YBOtSDIvSU8wIt8vIDS6coOpj2S04E8KutF2+ha+gF+Gh6K4P45EimY+AJN01pozt02sS4zBd31q7Ql4duONJebMmfR7yQXcJZaEivwvDXKKWQTxUepiQkl5wQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ojhkxQi5SqvKs4embytbthPaqb419umeRHVdfiMmEtc=;
 b=JeNvN6CMBY/ZzzRg/WNGaU8mGbj8g8IR/NzfxjBYrc7mNhf5gwJ1K/e0tcjPj/X4zpY1t+H7xtJA/ko22qsjprWWFZCHyECgHfwmC1PDuDHTtuX1upg4IRCgWETGEmuThBD0qQjWg2zl8cEysGbdF/nM2DXVNE7be61IMTEOyiojtNWiTujwdhuVDlmRZsu3xZaejnsTVNRv97q9ymIoowTqTXT2yydiuAk4GUMpbkCkBmYcE9C85pO9wZQcov5L7hfV17i8kdKfx0MV77fXGV0Ot0BuBePjvPn6Gy4LweLr1OreLuMFZsyn64V0jEKVhNoWqOmM0s+Kf1cAAXHSPA==
Received: from BN9PR03CA0658.namprd03.prod.outlook.com (2603:10b6:408:13b::33)
 by SA5PPFD8C5D7E64.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8e3) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Fri, 4 Dec 2026
 21:13:08 +0000
Received: from BN7PEPF0000009D.namprd04.prod.outlook.com
 (2603:10b6:408:13b:cafe::8) by BN9PR03CA0658.outlook.office365.com
 (2603:10b6:408:13b::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 21:13:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 BN7PEPF0000009D.mail.protection.outlook.com (10.167.248.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 21:13:08 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 13:12:47 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:12:46 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 13:12:45 -0800
Date: Fri, 4 Dec 2026 13:12:43 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 10/13] iommu/arm-smmu-v3: Move the DMA API comment to
 flush_iotlb_all
Message-ID: <axMsy7Qj15USXnb6@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <10-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <10-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009D:EE_|SA5PPFD8C5D7E64:EE_
X-MS-Office365-Filtering-Correlation-Id: 192832e0-df56-46f1-cc58-08df524b651c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|82310400026|1800799024|36860700016|11063799006|4143699003|6133799003|18002099003|22082099003|261009223027099003|261102123227099003|261021135927099003|261022075727099003|261021121427099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: Fi1Fb+Z+FxDf24N9ajZdDJi0YsSs0OwTjSi/6o6yhsMXav2yqP7U/h1n8cQizhzEUD0MK9qQM5BzPsFOLPE21G/q66vPQOew/qoN+ow+/4XjMoyR19vpbGwHSe45kUMVc3UKnpinn1ENEzyJ+e9FBanhK021BZ+10anYTzqifRzb9hHiCwdzZua21Gbp+sghTcMKeEZYKfyxgpvagDwP1pOqnMTfKpXbVFjAifp9P7Hqbus7GJrT/EQfDAzXocLI13Ezg6daEMtVpt6hV3kjbMAca5T/EYFnKQs8mPAw/vpx0vfTCG/naF4Y45crOcZ6KYHDNj/oKuznxuqdnhuzCZN3VkkThXH2q1CT1LVr/ftCaab5dM0+/EUtV33CRIa1xDC7tvL6+Pwf80zGb6mv9oIxX5DO9W4oxZcP6RVEAImUfRYsLhBgUl2+BR0ft+WUwS48cCofCPLZLeHKaHQS+Gm3qcNCKnTeVz54NFo9rThn7ojYOX0Mnfm7G+sgLofaPG9EHE2c3y+1zlhZSIy1+fmOTvKAxxbS6dDFhTyaSrdT7WTzyqG0xKMKRLjph56lvGbA92Kw5IVrhnez9nGsW3fAEyxsNTfKuKWD7HyBKaFNnMkgANM8X+VenOntiQSLc7NJeVnQnshSYpggiO1YGzKort/qSa1HgMKisRvjk7JGmq3JC6TW/C98ymWL6FSw3L/QMKtSVwKM7+1FjPzirA==
X-Forefront-Antispam-Report: CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(82310400026)(1800799024)(36860700016)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261009223027099003)(261102123227099003)(261021135927099003)(261022075727099003)(261021121427099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +PjLcW2iBcyrytYbsAthzZWdz4MKO05gfck+PI2KS8PCJjBL+jJE2wmJf9C429sDASuiQ6FKHTIYFjpHEAVk02aW/R2/XzxvE/gLJnZGqpBOS0qYfTXaMjUheVt0+5P4xHLaYoskkM6D52eR75VqPVwBhjcXLLk/EpBkEzD2Xys67XKgMd6wdveClq5GDYoTzIUGvxxLMKLSUoIHVm5ghLa0GOb5B/2D87wqZhPxbjSZlmnMFrv/AJXNh7CVFWG1M39OVo2hN1QPl6MYUj7BJddlO9/1NgDHKB5Vfz85zWAjduXFzDuXAKZbNNnr9qSdwRIadKmAFUDsI2nSvc5vaLRyZTa3EZ7hyw9ar+0kT4IalHtaFS7gUtxUOZXwisBw/7QBiVbSMktRAaJ34j9WWvo3L5VxxlhSE7Y6KOOl31xnZdi2zv87HbHZkFPTnctG
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:13:08.0508
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 192832e0-df56-46f1-cc58-08df524b651c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF0000009D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFD8C5D7E64
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_131321_487114_4B1924B3 
X-CRM114-Status: UNSURE (   9.52  )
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

On Sun, Nov 15, 2026 at 07:30:40PM -0400, Jason Gunthorpe wrote:
> arm_smmu_tlb_inv_context() is the wrong flush_all for this comment,
> it is only called during io-pgtable destruction not during the dma-iommu
> operation. Move it to arm_smmu_flush_iotlb_all() which is the flush
> that is triggered by the dma-iommu lazy flush thread.
> 
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>

