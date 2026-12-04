Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA1F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 01:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=14R8QxX7;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e12RBlTL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:CC:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FMvwni83Fx/Qyl7zZGIUIY5FW7bkpirh9MIPGJnCbAw=; b=14R8QxX7eUK2oiblhj9LojZ28h
	+RJ11uHfmVG7t419fxViX+VaU5xO8KfRRpmTyBtCXGyBHEEgykIRii/8FT5J1ceLca8eAlnNl1lWj
	QVFKRxCm/c0UTc7DwVbLRG1PZUvt3ChpBu9lfg+XQB2U/0StQhKl/jqmSwkU5v7XyJ2AcRdlIRTTT
	j90nkw7bEgG6Tgm7e06bJk5/9z5q9rEXaK7HNAMld07NB5PxAjjkwZQ1NDSafnUG+8hxHivKvl1H/
	TKJeomBlj9VQjJLz31CX9xC9VebiT9cUiVlfGY2K5MCQYhjXRBZnIuzpVRky+8zha+44TTNa1Le8O
	FOrzzwvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIGl-0000000GMIC-0LGV;
	Fri, 04 Dec 2026 01:39:27 +0000
Received: from mail-westus2azlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c007::2] helo=MW6PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIGi-0000000GMHn-0q2i
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 01:39:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YrdwlUOjAoKk+QX3ISOqaNNegcamjicon9fWHuQRx52Zyxzh0Le8l7eyTPJUBF8nwNvcs31yi0Sn1OwOH3Ewzq6UPegy6ogVwSpfGfuZTSIjIo0rWOf7g9aUN7XYnheyAivnxmQPE/fWGzsftKFDpaiQTfoIsf2FNhYTMvlk9LSoz9j589Tvc/uFORN4bhrVjkd4bFQS0APPea3/wiMGOgat002QIrP4iTjVfqAIPoIdywYYtOwCb38FGu/uu/A4hoxMbksVoES/uLcijflqulzMYxvscnh/+TPyG1eZUz5lfDqThBFCV8w27y+UTshpoU/c/cQk9LZ4ctcRXDjHTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FMvwni83Fx/Qyl7zZGIUIY5FW7bkpirh9MIPGJnCbAw=;
 b=WiGDeCWJkPmG4XOQOCjXahdb4OL9i99alL8ifZ+NZmRmTjnzFaNDae+WxLdRUgIw6wDpFtEUhbc8g8r06rJvBicuuyxn/JPhh1H52DzoWxkebpudjGktP6x3Z0DAcjyDrFZEkYoLkuRqTnaoHsHpkJ2l8sPI9lwinZu07hIthNvZMr25fQc/tRI+HPAGVXw51R4G+6Mk+rySm4fP72JI7U/x5Wekxc7De5mii4dQT/RfUG1rbp7gwZBhm8YCZRCNd1mSUKU8HtFVkZjHYXfOPHcArKwkbiy8jedsrpo5llBVbovVAB8tABKDqTJwPozYxGJjFk4EYFdKCmInr5dE2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FMvwni83Fx/Qyl7zZGIUIY5FW7bkpirh9MIPGJnCbAw=;
 b=e12RBlTLn5oKFz3IT+EoY82fMIohItVGovKhVND7fJOol8GneMWSgqwMUcBO/EXETSS/fwYHtc0AI8EnVUU/x7QaRIzqlYTMGOyrlApc1NIn4yCXVyspzqg5/5rkEj/KYmyL8WQoA3lEoPTwAZ0+9Qd557IC9pXfWc1QWAPBIzrclQBfqkV/hjbzhM8f97DzQVVCJ2Ij05el2r/EEdf1daC+JJIbFxfAaau52k6FEbACyqizbnfy1iklXUdAxJqS1s/KImYW1maR8mc2y2rQobHc+Gikv1TJ3ZHzLt+Jf4VTybbjbA+hJn66L1EaOIUauEaMfNXIelBQntMbzCDrHQ==
Received: from BN9PR03CA0480.namprd03.prod.outlook.com (2603:10b6:408:139::35)
 by CY8PR12MB7660.namprd12.prod.outlook.com (2603:10b6:930:84::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 01:39:15 +0000
Received: from BN7PEPF00000092.namprd03.prod.outlook.com
 (2603:10b6:408:139:cafe::1e) by BN9PR03CA0480.outlook.office365.com
 (2603:10b6:408:139::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 01:39:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN7PEPF00000092.mail.protection.outlook.com (10.167.245.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 01:39:15 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 17:38:59 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 17:38:58 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 17:38:57 -0800
Date: Thu, 3 Dec 2026 17:38:55 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <iommu@lists.linux.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, David Matlack <dmatlack@google.com>, "John
 Garry" <john.garry@arm.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
	<patches@lists.linux.dev>, Pranjal Shrivastava <praan@google.com>, "Samiullah
 Khawaja" <skhawaja@google.com>, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 07/13] iommupt/armv8: Add DBM support
Message-ID: <axIZr9pckXy4llBS@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <7-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <7-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000092:EE_|CY8PR12MB7660:EE_
X-MS-Office365-Filtering-Correlation-Id: 9855c5d0-c059-48f5-bc5e-08df51a767c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|7416014|36860700016|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261021121427099003|261021135927099003;
X-Microsoft-Antispam-Message-Info: phZyb9GafvUjXp7EXJby5x+FFuA5uNk+8I4qRZDjWpwYEBgULHiea+inNy1jL+JCdI3e4Pkm68RcxtOmWsrZH79bpT4mTi30D5tyyXL5huByoL+DOzVXQwxoxr1tSsZQJ7DjSKKESTU7SQunu+x87QHiHgCAtmxXFEyMuS9YJCalE6iEhVqp5Jj+gAUfocKuvQ7mYQOP3C35MQwQ1ulUUA6zPZNySSpelSEz4zQ46A5oZVN5AKkYBFyNDth9iNpvAOfF/wvgFV3Ne8vPEyY5XNIffASeQ+pWQ8CaoCV4pwwHelhH12JU7v95gL0QyHoxqSctKRN+l+ixHQMQx0Ljtu82154K17PFzQr2nWVphOcT0v5HnShoA6DvjQIs9T1LrHUwKiOX1w0l3JjDa8uJZST5SPKNB/+hgxN1vDFBmt+yqCeEmHC0SFOTadP5EA+WwcZGGMqEl/Hu+8sA+daWFXyBjiOvcBW6hqAE8BHUO36e6NButOy/Dn2d4Cl9wfPoG5aqVLVDJmlyihXgWCgsjGi9y61SN8oe6J+DtA5OFx91Ym1VZ2ti24E+oF8ObpU8822XVxjbwWnrS1irNtYnjy1EXdEM0q6CDDN41b7ZpOTF85VQ6ktojBB65X2NtFAmGqY8f0B1XwTR5cFjfRpGh0KO3qp3Y4EPqrxXuFHI74Z0OxYWCaaDGHb1OpxRTRV5
X-Forefront-Antispam-Report: CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(7416014)(36860700016)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NS3B3YsE33MET5YRv1i53z4ncCbP4mbNWCnT4J2+JlH0N1WRJwfLcU1oCQO4mIzmDINTUXn8XMYkF/JO3d4sv73pfJarYJYwhXjw3Jtov5BjfBH/b16uuaD+6xQt9TZRFyRRvPBiIXIlTfBVQNK7moa65c7zEP+04BNFTqYSb2EKBf9qHVqCkfC5r5p/4uGtdYsDUfF8dBxCZgSFoxFxL3MkTnpX/PPjulpSFSRH5J/WNctfCBUJVASpiN069VPshhF4+Btx2G9oO6Dw6NFcp01sQCM6kdVrYxewWKKAMn8xip/oLBHeo0PMb/7bmv+z7YWDAKw2/Kg7QBhx8onwMaIJq84WFoEgWd2HLbho5MOF2f7VJhdb9rYkHbLHxdZC6UsEZdcN5DvnBDpQwek441nfpY/s8bBwFzTKaKgGV6q2kgNrP7FrCQcSuUop+Vs4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:39:15.0238
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9855c5d0-c059-48f5-bc5e-08df51a767c0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000092.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7660
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_173924_249989_4C64683D 
X-CRM114-Status: GOOD (  12.25  )
X-Spam-Score: -2.3 (--)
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

On Sun, Nov 15, 2026 at 07:30:37PM -0400, Jason Gunthorpe wrote:
> Provide the functions required to do dirty tracking with variations for S1
> and S2 formats. This follows the same scheme as iopgtable where the table
> starts off dirty to avoid any HW updates, and once dirty tracking is
> started it will be cleaned.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>

Two nits below, but they are ignorable.

> +static inline bool armv8pt_check_is_dirty_s1(u64 *tablep, u64 entry)
> +{
> +	return (entry & (ARMV8PT_FMT_DBM |
> +			 FIELD_PREP(ARMV8PT_FMT_AP, ARMV8PT_AP_RDONLY))) ==
> +	       ARMV8PT_FMT_DBM;
> +}
> +
> +static bool armv8pt_clear_dirty_s1(u64 *tablep, u64 entry)
> +{
> +	WRITE_ONCE(*tablep,
> +		   entry | FIELD_PREP(ARMV8PT_FMT_AP, ARMV8PT_AP_RDONLY));
> +	return false;
> +}

Could this be "inline", matching with armv8pt_check_is_dirty_s1?

> +static inline bool armv8pt_check_is_dirty_s2(u64 *tablep, u64 entry)
> +{
> +	const u64 DIRTY = ARMV8PT_FMT_DBM |
> +			  FIELD_PREP(ARMV8PT_FMT_S2AP, ARMV8PT_S2AP_WRITE);
> +
> +	return (entry & DIRTY) == DIRTY;
> +}
> +
> +static bool armv8pt_clear_dirty_s2(u64 *tablep, u64 entry)
> +{
> +	WRITE_ONCE(*tablep, entry & ~(u64)FIELD_PREP(ARMV8PT_FMT_S2AP,
> +						     ARMV8PT_S2AP_WRITE));
> +	return false;
> +}

Ditto

Nicolin

