Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE23606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3xeWAhPM;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YQIZv9G5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TBHdSFcOlYzHnZBN9FpHi9oMu5jwiBreyJpaMTKapIA=; b=3xeWAhPMxs5C+efC2+egzHsFbB
	IEYu/4ZN2KSH1QrJ8XsELHc/i2yCOer2OwIRKNB1ZLh0W0vwN1SqCexcYbZzO+EtFuJ8DhhIPIJIY
	zZ7Y+0Q6vzBHe/2DmXSuAJUFrtfvg/3P5oe98i0WLgQ5l2JUesJ6XTAu3q6uTuWQy/SHGLrPpIUC3
	LX0eM9Z4XrZZ+JFvrWTOk9Al3PTEVd13mzbPV/k7CXvejMNfXiJ0s3GB0jAtYwLuEYovGMv5YUPr8
	4YXzOdev5WijWKrwa6KXdkMpalT3Wi1Z6AxnvSZJL/q20+W5QuDpSTdZRJc+ZWWlNnoFTmEnLe68T
	dsmo2OOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjOE-0000000BSxX-2zsB;
	Wed, 02 Dec 2026 12:24:50 +0000
Received: from mail-eastusazon11011033.outbound.protection.outlook.com ([52.101.52.33] helo=BL2PR02CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjOB-0000000BSxE-23uZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:24:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xDjWaMk7auJdYeZPIXh50XMz+NJnkuFnc99PQ0PloIMl4aPQcTJzYkepInnv8+rxhdL+iAHSwKKYj0rWg1mMTd03KZMAuoKziktg62Yom1L3bWHJh7BHuyh7LV/e981Sil4I8DoYdbqEQDKBCBvjGTR6+qPAUdOlh5CYUh6OLPqFSUIevixs9BAi4yee2TR64yPlyffO8Mt/yVbDTLuoJVl6cNghLhpRLmZJlYU7jBNtxEYDbGNaayPOHucSGPr02+Ae+BZbj415LHbIQUK2DRYc2/GbeeujyihGeodmTJGl5SdOWFXJi6JtuXQvjyvr1bEUsY6CocGeH3qNmkWIJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TBHdSFcOlYzHnZBN9FpHi9oMu5jwiBreyJpaMTKapIA=;
 b=suGwfKFnpktKHoEp326YQgKv6l/LLwBzVayrRsmt6ClXndAciKsF53uZoDnsdCWIJsc6KNeo8aZ1A1K8YT69d/rCyMJPUVaw81tbAoPHfwMiUvX8Jk6xHzDVdW/C6IifsbykahwBGFvkCWaJtBUMYAdsNBP1pwsUQk+SLEiyc6MuYC3/tf8pQV/JYDmk/7GfPKMriOdF6n6OLA5X9Vrp67KEvVNszgLvRNmNAh4mlIRO9WpllVQeklO842JviNOSQrW5zpwj/tC8slgBT57i9Z2CgM/yHtw5+qrg+TqtIEAK9fxu7pMawgWODb9gjNYr52Ahvwqd5HxL8s3K7IKzeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=huawei.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TBHdSFcOlYzHnZBN9FpHi9oMu5jwiBreyJpaMTKapIA=;
 b=YQIZv9G51Jzo9NBmUZyFNh7HPuahJjE0Z+Nkihi4jsuOHwthMzUbuuSIHD2+1US1VjioHI29nfhXHbPsoKGpuX9GHF5JMr++OKm0ATm1jIBvcT+kpJ1bY9D2OUkkHV8xP5ECzGXVBIAusAXk54OTaJiwat2ypKqHRg8BkNy92e2GgXUHUepDxJaryJDGfnXz1igsMJOKySfP/8alC1yTLld5UaxIGxbJJqk3K/4pbOQ4I2G3Mgf+QqpNrlSFsOts2HQPHPcUrNftenH98T94irqeFBNvh6ZAJgLwimJeKB0HaPjJ3O2CRdnaGZrwPw8d5IOebvgQx/jiik6k2xyPIQ==
Received: from MW4P223CA0005.NAMP223.PROD.OUTLOOK.COM (2603:10b6:303:80::10)
 by SJ5PPF0529573EF.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::987) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 12:24:39 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:303:80:cafe::4c) by MW4P223CA0005.outlook.office365.com
 (2603:10b6:303:80::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 12:24:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ5PEPF000001EC.mail.protection.outlook.com (10.167.242.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:24:37 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:24:19 -0800
Received: from abhshinde.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:24:18 -0800
From: Abhishek Shinde <abhshinde@nvidia.com>
To: <tujinjiang@huawei.com>
CC: <akpm@linux-foundation.org>, <catalin.marinas@arm.com>,
	<dave.jiang@intel.com>, <david@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>,
	<ljs@kernel.org>, <mark.rutland@arm.com>, <peterx@redhat.com>,
	<ryan.roberts@arm.com>, <sunnanyong@huawei.com>,
	<wangkefeng.wang@huawei.com>, <will@kernel.org>, Abhishek Shinde
	<abhshinde@nvidia.com>
Subject: Re: [PATCH v2 0/4] arm64: Add PUD THP support for DAX and pfnmap
Date: Wed, 2 Dec 2026 04:23:47 -0800
Message-ID: <20261202122347.1402285-1-abhshinde@nvidia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261117020237.4037980-1-tujinjiang@huawei.com>
References: <20261117020237.4037980-1-tujinjiang@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|SJ5PPF0529573EF:EE_
X-MS-Office365-Filtering-Correlation-Id: 6426499f-bb6e-4a52-f45c-08df506f3b68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|7416014|1800799024|36860700016|23010399003|11063799006|18002099003|22082099003|261026121527099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info: O0ohV/8R3DxyoNoT+GZ69Q80GaF3wIk40PW6U3egXFHWC8irQwSTt4iJ/PiRSi/umFcS9rjdWIRe5u4nFL6q/UKrSPDjRn8mm1SAbrdMz44mmoypok2BzGlZWSr8hkCLOaLpWPwBWr1O7QeRDLgtN3q76jfYZnltNl1IT6FP+Wh6JFjqyx64MCO8k1yek7xJ/BYVR0k8bnvEGrYo7blVPVLshAExy3S7kCxxCRGYTCZ/PFy8gX5sMDFyRafjVCjTQD8KzdxmNWz+2CTV+vluljWrHf9PIdxwamKBUO8Yfhen57K7rEMMZs07LqKxClpygBajaXEQeOc5UgFjggf/V+oud2Hr8ojkc2ji3cIIxlysS5u2AXp5hO3QiP6aPGZaCBBeDfNwhplXQCbzQsvBgmOvYJA8qC84zGhMV+2aWDEtONqF08UfA1iSyUC1/fZ5SUFMFftz6UseArwOgtIu6eCa16XZYCmQPazco8lGjeKPagSblMvcVtu6OvhfS7BqJu1NhavEMQGgiTOKyP2pWiRY0kHpFNb9aYrDqFwuUQLGxcSbRdPishu286zpmOu6lOXRhsEubMo2iVpx/IipQRXCKjZVUWDhvKNuAV4E9mJlyDZo0y7xlPFPfawmLV9k1zzDtNH1MFoZmgtVC5eVQu1UHvlJMkCWUWd4SX8jgRdSfqm48wXiKeod/dSb2TV5mQX0R7n4si6DgSF4lBUdCA==
X-Forefront-Antispam-Report: CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(1800799024)(36860700016)(23010399003)(11063799006)(18002099003)(22082099003)(261026121527099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zpq7FQWopzuZiAms9MFmHO4duEnylHhmtI+Pt019GGKgjtaQozCI/NwRXMV9yFd81sqzP/aqsLy+AbKDBo0nEQkHh2vKt/6q2DnYG8/cM7DsxfE7G8tU9GOXmF+BG+7NLej9cpvSj8ZlGdwWWz0cb8XIezyfTHCYJQPyp9lWD9uZgF25sGFc+QlY3C3YSS7arW1ExQyiaJvFCQ70fVWoGxvG14YKIt8g4mVh4b0uwyeSAoxIk9/UgPbANConEQNVCA5m4h+s8sPk6+9cOz9075Mk4SpJYgOqrfOmFpID/KljGVe8sShhTzUQ5bq1lz/lGuaYRnhj3cWFdyLLowiRK++CAXA8n/EQT+f7AsqAwyz436t3rnzxyd81QRInQm3i18qHXCL+qwR5h5pBmB8mLBJDrVgF5JRvc6lTtmxVa5lX2EU54B6FTBUe6kP9klAZ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:24:37.7932
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6426499f-bb6e-4a52-f45c-08df506f3b68
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0529573EF
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_042447_530526_B0218A3C 
X-CRM114-Status: UNSURE (   5.52  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested by applying the series on v7.4-rc2 with 4K pages, doing VFIO
passthrough of NVIDIA GPUs with nvgrace-gpu-vfio-pci on GB200.

Tested-by: Abhishek Shinde <abhshinde@nvidia.com>

