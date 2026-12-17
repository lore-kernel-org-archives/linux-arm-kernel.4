Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEA2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FyOGS5in;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sCsSWHYa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n74H4geNp5X+jDQDKHZ2vfh+UAn9Pz7IsZIh7MeQhjc=; b=FyOGS5inYjeLxOyfXU1R5PB7R3
	yOivvoZTUSH6RYh0/JZl7Ibx1oWIBKO7wb4egBE2tpG1TldE5IAV7wIMgzZ7sPL5NGJ5nNc+nOA9a
	H5DkAug/5vDd5sqnjfnv6B80r4dl23EWXrrLn7H7f/fNhXI+JE5isRdEAVLxJ2CNMdQgd2yf73Mk6
	RazheoAPLKb8OxEDkE4Kpojww7NSkrIB+7BfhMRcG+ZvHojsP4Lkts87rs2z6YsPOMFqte1M4aqyR
	oQdJniUBaBBw7iGTYQ2EKA0lmqO+UJC2zNhh2ubcTczvDiV3cRFRpPZLL9aF0NvTnL4G8d7oTjNbP
	UsGNomzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAZv-0000000Gi7v-22QM;
	Thu, 17 Dec 2026 12:27:26 +0000
Received: from mail-westus3azlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c107::1] helo=PH8PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAZs-0000000Gi78-30LI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:27:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W9HRJMxcji84xESWvKIpTyL8KDMMqka6d7+kZ+OPt2KpwwkAYDcIMV3EsxEp59toEX5GOtMg+p4g2Kw8RbAIr/6d0KD6UHIA4GjPJ3ERyawi3S4eVB1vsXGqGGfsm40BPJx15ddhB2u+bG1yuAZbTO4q2OlRMBPSioR9rFNcd/XiQw+wQTrzG6BNa4xW28gZLHlBbqSx01k3xwNtPCOGhumHTeU5jU33EyP8ZhXkqYsxoPCW991sc9WdLCjOnqRScz5WGH9TvTJQ4WAkC7E3xTfJJaGOKtUvtL4tsVT4lHd1oTylNNcxMLFAdODTgg8m++C3HvmiMwRJbdPBOCOUCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n74H4geNp5X+jDQDKHZ2vfh+UAn9Pz7IsZIh7MeQhjc=;
 b=SU+iB9gHqthrA9ukX+chx59hgooDPaX9Zpf9+SoQtkq+XRiaZBWtH6zK/AXrDRZXj/QNAxahaDhKhOB7WiapeRPGc+aZYROyydgoF0u2O+ZUwtoKOMmen5+YVavjDfiv892K/BIUvZh6I6tAlnt8rVLyvx89y4J/fMSHyOeXpTfagviHGG1AHV1q7p1tuGRgtdnhZ1nq4RSK1CQYh+0XbPQ3WhgUOtFNKCd7wpgDSavlW8XBNZwf7b9JvK4/SKN91ioBYFHq3Ylxkd66jrDusrQHquR2lnt5YI4s7U0lcy9bSplL143PazsPxwdb2nqUhs4fzX2oSs2FMm0g1uJY7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n74H4geNp5X+jDQDKHZ2vfh+UAn9Pz7IsZIh7MeQhjc=;
 b=sCsSWHYaGmoH0GeRxr7B/JklfARxQweioQ52fQ1zVwnJa4hCiB6ORxYSXQmIqY09D4naGBvnOJqWsfX5jtUkPEKjQlvaGekhyATigj+jB7HAsSfikmibOkzbav0olXQZnQkHZ7bWtWHda9dGNvqVoCkVxB9xfOSunjloFMvBO+s=
Received: from CY5P220CA0004.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:ed::15)
 by DS0PR12MB9273.namprd12.prod.outlook.com (2603:10b6:8:193::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:27:11 +0000
Received: from CY5PEPF00000E84.namprd05.prod.outlook.com
 (2603:10b6:930:ed:cafe::42) by CY5P220CA0004.outlook.office365.com
 (2603:10b6:930:ed::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:27:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY5PEPF00000E84.mail.protection.outlook.com (10.167.247.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:27:10 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 06:27:09 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 04:27:08 -0800
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 06:27:05 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek
	<michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>, "Shubhrajyoti
 Datta" <shubhrajyoti.datta@amd.com>, Daniel Borkmann <daniel@iogearbox.net>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>
Subject: [PATCH net v2 0/3] net: xilinx: axienet: Fix teardown after failed MDIO setup and open
Date: Thu, 17 Dec 2026 17:57:01 +0530
Message-ID: <20261217122704.3807004-1-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E84:EE_|DS0PR12MB9273:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a612883-b1d4-46b7-0530-08df5c391270
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|18002099003|10067099003|261009223027099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|11063799006|13003099007|261022105027099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: NsIQ47XzaIB4rVRgoLgEKLeVbh9XmFs3NcezNWgWTHlqxWyfe/oJLMi/GFpMrN6Y7AZuOl2lmeOinLG5nXpsr9gXGZ8iN+NIkVLg7b++4dCxHIm8LpFDDniPjhAPeF/xFIBjWCmP2j7YlO2j81fhir+p1teympb8Zy6YzajarVP86m1nBa7Uepi78NRyP9TAdMVtuBTqaVMs3e9DvrmP7PQuU9Pz9lq1ZTXwm0zqr5q/7wL/w8JN71Fc3DW51oWUJXkUM4UP4lG+nT2YjioHmMHiUtFQKjxN94Xdih7oTHQsxLXXIxk225m+MpSvmR7pyMnmhR0XUAO0hvFOtzpWT3AeFJNVb35ZMiKOOh+kOeaDoKtKh1U0GvJ5b+brZbU67CknCsv7IYoi2jXAkUKvf7NGL67+Lrvnwh1ITU7ncSnnY5A/Jw/ftt5ZgYNT8fE2KA3EHfJTphAeMMDZdshy9+RywmpQMyhRzwtTSDvbgM6BlRz+YNOZdezNIQUYJv5xZhqrOqhRELJ8I3SyK141KTkK/91sRgjAbFZHH3wbe5gCJ/aL3GGrypnixTQ5BVRuIOL8rFzg6wGPsEoWYs58di/evmatRky3tolHDrjNdxGevBqfKQuVc4S0/Phi5YIVdaPDUWjYH8p7DA0zkBRuRA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(18002099003)(10067099003)(261009223027099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(11063799006)(13003099007)(261022105027099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OTD3ziNvGZvfbEq9aVNOl/5fdf7YPRJ9eVqjPAe3Ep/yuPQX6Cz9x4+2z+sNROnCzNQeJPuVh4A40UeSBUCxHJFYarqora0kkW2ypqquFMQh4TASwwlxwfrn88nLc1T2VaKYmsNt0H6KAHz28rTKMvewlmgeZXNMdBlK31eyAKaqaSFjvNdM/M1FYGnRFwf8aOJ+x4FlJjpQveBwPe/2Tg4URatotK5Ea1ANIHmazkOcjmAgfFBZr/5alzi2M1C8HRGipiV4HF76Z9K9AfmJdr1w7QSQC+TFZy5O2PgHkWounx/Q/3Ip4fWZ5evVFrFHN33/uVZn22r/eoTKotDMC/mdG7LJRaJe9PRZZueoReF8ARFZwUXKHO6T1xNHMVHLC8JuHohjOYD7QGVmaNahQ6zvRN+8jAxSknaBOYZ5vSzdqHDAx2K3317OyR5j82wy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:27:10.1234
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a612883-b1d4-46b7-0530-08df5c391270
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E84.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9273
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_042720_864995_A7DB30A0 
X-CRM114-Status: GOOD (  11.53  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes teardown bugs in the AXI Ethernet driver when MDIO
setup or ndo_open fails. They came up in the review of the XXV 10G/25G
support series [1] and are split out of it so that they can go to net
and stable.

Patch 1 guards the MDIO teardown in axienet_remove(). A failed
axienet_mdio_setup() leaves lp->mii_bus NULL while probe carries on, so
unbinding the device dereferences NULL in mdiobus_unregister().

Patch 2 restores the check of the axienet_device_reset() result in
axienet_open(), which was lost when the MDIO enable was dropped.

Patch 3 undoes axienet_device_reset() on the open error paths. A failed
open left the MAC enabled and, on the non-dmaengine path, leaked the
descriptor rings with the DMA still running.

[1] https://lore.kernel.org/r/20261114182947.2908628-1-suraj.gupta2@amd.com

Changes in v2:
- Drop the failed-resume fix (v1 4/4). Fixing it properly needs changes
  to the common open/stop paths, so it will be handled separately.
- Patch 2: describe the NULL TX ring dereference and the PhyRstCmplt
  timeout in the commit message.
- Patch 3: stop the DMA before disabling the MAC, since the core reset
  in axienet_dma_stop() enables the transmitter and receiver again.
- Rebase on net/main.

v1: https://lore.kernel.org/r/20261209174554.547951-1-suraj.gupta2@amd.com
---

Suraj Gupta (3):
  net: xilinx: axienet: Fix NULL deref on remove after MDIO setup
    failure
  net: xilinx: axienet: Check device reset result in ndo_open
  net: xilinx: axienet: Unwind reset state on ndo_open failure

 .../net/ethernet/xilinx/xilinx_axienet_main.c  | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)


base-commit: eb71efcafb3c9422025a4c79fcb55afabd859e15
-- 
2.25.1


