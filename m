Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABF9606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sxhS2X+8;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=gZqcEyU/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XLBY2U8n4Qh5NiZGimoooHz8cwcUkj0IgdqZKS6+AyQ=; b=sxhS2X+8HBEiOH3qctKdoVpIRV
	zWh/OWZNAFLzL7Cp5xydBagdKe+tBljC3rBHisV1jwt9zuehIxG04cKOWsyF0Nyj7oiVrdlasAmDj
	oCZ1eXHCtMeXFLR6z6nAeDjJGgnTiajdNZrLyEbnZDhEW7u951aEa5NZJpKKIZtEiNABf9Tx2xfBz
	cylL1yMSRBpACJi26TQdkh5tdHF14lse2gYRJAclDZiRvq7j1/M/uccOoVXcXwuNO2phyI9UmAwCs
	VOpe73eAKPcpjzSYaQCYITHYOZHjNOf9bQVirBumbkgNpJIDjHJ2FIwutN50u5U/fv+FSQPx9nc25
	J5HR176A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7Ex-00000006qNY-1WqW;
	Thu, 31 Dec 2026 03:54:11 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7Eu-00000006qMx-2Ypf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 03:54:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=an/V4pBJnVP/z59W8VjsN2UAAwc5EqGD91lP1xVYe09VGlEv6LZ9inRKW0mNC23PMybNNClthF09wLISPcWCI/0Im2AerMVUiJxcNExFEIdceEn9fAPLerOEt5R+4s5GtOGwNo1pkFZt7kjW0KIZHtuZ4MTakmrYafdAFq3008suuNJOUEyEuzTo8WhY4aJbU+iH8fGlkRKf3TO+v1OIqfIYwMAN/hHr1JYV46MD3mFt4Fkyx8SNOS47FAh+mnHZd/WNZtti7y4MEM7RVPmRPOPLslgwW3FY7YhR8vXupNbYfHU6J6XXXiZqng7lW6X/h71/yy1izK8mEWYEDRiKrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XLBY2U8n4Qh5NiZGimoooHz8cwcUkj0IgdqZKS6+AyQ=;
 b=TGDFM+JKkE8by11CRjbIxGoTQi/vEO/YMY9F8DFSV5U3EPWTsFkPDQZvc1XLWG3swgcMBRsKRleZCofvcYilKwiQ6U8SONLf04WoPwcuRtIWzfyUliaVKIP+n7n7zIdWJxfZTItn7rWvYLUTjJqLq2HN5InyfQJtMxWdLiuAwJbwWHySMpe7ohdNYe+DCWXhILQzzJ3ySkVBLzo/t36E0WAdGUQ52jmIYsWVyU2nfjzxV+Dcj3DTkpFZZ+ufwH5oYTZY/0Xq8GQLtewW4aWHxpOJ1PZd2n+pqdGx7B0m2IyMZI2u42a5tKxpQUm1PjZglx0Mg93dZ1btnJRrwZkFUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XLBY2U8n4Qh5NiZGimoooHz8cwcUkj0IgdqZKS6+AyQ=;
 b=gZqcEyU/pz0CvaD7RH776VmLe9tKnUnwze4m5u89UxOrdIygrHiueyHUv5rD780VpBjKLM3Fhkfan02HBc/kH/2ceGlxW8ecN/Czo16E5Lvx+Y1QYxIXZFGsaMubU8qrHIOefK4c3A/5bKI18Tl13doPelz2/R594bD5fbc4/00=
Received: from DU7P191CA0029.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:54e::24)
 by AM6PPF0793C7AAB.eurprd06.prod.outlook.com (2603:10a6:20f:fff1::9d9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 31 Dec
 2026 03:54:01 +0000
Received: from DB1PEPF000509EF.eurprd03.prod.outlook.com
 (2603:10a6:10:54e:cafe::67) by DU7P191CA0029.outlook.office365.com
 (2603:10a6:10:54e::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 03:54:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 DB1PEPF000509EF.mail.protection.outlook.com (10.167.242.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 03:54:00 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Thu, 31 Dec 2026 04:53:59 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Giuseppe Cavallaro <peppe.cavallaro@st.com>
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	tomm.merciai@gmail.com,
	dinghui@lixiang.com,
	dinghui1111@163.com
Subject: Re: [PATCH net] net: stmmac: stop Tx NAPI before disabling the queues
Date: Thu, 31 Dec 2026 03:53:59 +0000
Message-ID: <20261231035359.2680488-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261116-tm-stmmac-eth-s2idle-v1-1-bbe165b743b5@bp.renesas.com>
References: <20261116-tm-stmmac-eth-s2idle-v1-1-bbe165b743b5@bp.renesas.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 31 Dec 2026 03:53:59.0775 (UTC) FILETIME=[9139A6F0:01DD98DA]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EF:EE_|AM6PPF0793C7AAB:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6905b48e-d307-4f79-f8bc-08df66f1b405
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|261223233116899003|23010399003|376014|1800799024|36860700016|56012099006|11063799006|261009223027099003|18002099003|22082099003|261026121527099003|921020|261022105027099003|261028144727099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1e7VVR0T1C3HEQ0Zk55ZEloV3Nlxzz9GkhFQWNNFc0saiPKYK2Vq34TVrv/YKuW01MmrA3CL4lQW1sSbeHgeZQzycnOt1DW6OtFZom7td/wE8J87RkGtUYrJEttJk9Api/fX7JBXTL4IvEIvOckIP0VFMbI2ecdK4Hp15pYKvRMWVhgwC+ce5JR3KkNDn68jLU0m7VGXr2yxc9+NDiyd5LRdKBSznwKeuxYiLpyabKrxClCYhu0kth9rUMcwb5oklCL+W+MagSJc5D2CUA6ws/DzxIfgaG9VvDdkJ7DZaqUI16zRPLgovV3v1rJHdepUuT/s1fv6QEhhHXnbV8zRe4Qn/m7nlq8+EWb6PFjFVEGcdjTo7jgcw3zz+1CF4BAqHpwRC3oVpdxW+5ORDAmP/fqT4rbywn9vGrPvBBr6cEFsJuTZdAEk7En4HEfmOBsCwFTnSMquPslKScRetk3LQ+Ncwqd2dyYotGpmJ+HGq6tAvQLn8z+vgN5MqaghUJqTIctPwOODr34jPVbpl/n0WL4nt6T1e/FJp3NsLP16OQuwWNSDtP69Hn7L2Dtq2AmINAwkKZLVXG165fvxnEJMgMURs62s9jd0RxDDML8zwk0DBrde9Zgp5srZrxly2lekOL1B4JZcYNQnoTWU2GlNe8d4CE5yeLZneUgFpccNFH/IHd++29kd/c/1Pa4opi0mXRfc9rz83Q6iiB/26JSTfIFXMD1RU9mUD2Ii3vtw8g7ixMfVQeL40MiJi2ReSuAU
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(23010399003)(376014)(1800799024)(36860700016)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(921020)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6APU03KTbQQlT5jFCUZzmsg+wXDk0VSQo4seOe4eG3uuZ/18BzZkrcpbeAuTXuPpJUBVKvghPHZ2pXVSPDg/3BDfFF0GZI8Q0mUeX2Z39lkY6HlzT2G4FUsjYlBH6Lt2jM1OOqq4NQ/UJowC19ngF8wNWPLraGa1YeA1Sd25cI1qKSVRXD29xhmRoi4c3k6xjXx2q78ES0AHulTPctdXg9d3bDiRma2i/UYeK205Oq9HsVZwH7e6YDg5t0Ezaz9CWnrHFw259uE/DkXpvtL92uXkl3Aa+AQ+mm3WQ5BeZ+lXXYuS96nrfjOxoY6+wTImQxaC2t1jhyz2WVCbYbMfDPbeCfXkX2c/AaKqJhakFC+debHpQE45xNIaqn0SwXyK1moIJ0ralHMVzb38llzEv+VIRwOmxfu6GBCDAI4gc+J5psDU13KMDrUjBzUyrvv+
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 03:54:00.2435
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6905b48e-d307-4f79-f8bc-08df66f1b405
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509EF.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PPF0793C7AAB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_195408_713346_CBA03B49 
X-CRM114-Status: GOOD (  14.61  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tommaso,

we hit this bug independently on an i.MX8MP board (dwmac-imx, RMII,
100 Mbit/s, no Wake-on-LAN, no XDP) and traced it down before finding
your patch. Some data, in case it helps to get the patch moving.

The race happens at a measurable rate. With a debug print of the Tx
queue state in stmmac_suspend() (v7.3.9, without the patch):
- idle link: queue awake after the detach in 2 of 300 suspends
- 250 ICMP echo requests/s across the suspend: 5 of 50
The queue was still awake after stmmac_stop_all_dma() in each of them.

What it costs on i.MX8MP: with stmmac_pltfr_noirq_suspend() and no
Wake-on-LAN the clocks are off until stmmac_pltfr_noirq_resume(). A
packet sent from a kernel timer in that window reaches stmmac_xmit(),
and the DMA register write hangs the SoC until the watchdog resets it;
there is no oops and no bus error. With the queue woken deliberately
after the DMA stop:
- 9 of 9 suspends with a timer transmit between the two noirq
  callbacks hung (5 IGMP reports answering the LAN's querier, 4 ARP
  requests from neigh_timer_handler)
- 0 of 26 suspends without such a transmit hung
One hang seen without forcing ended in the same IGMP timer.

With your patch as posted (applies unchanged to v7.3.9), 304 suspends
with the 250/s ping:
- the queue had been woken before netif_tx_disable() in 15 of them
- it was stopped after netif_tx_disable() and after the DMA stop in
  all 304, and no suspend hung
- in 2 of the 15 the IGMP timer also fired with the clocks off, which
  is the combination that hangs without the patch; both resumed

This was one board, on v7.3.9 with our pending suspend patches and the
debug prints on top, not on net/main.

Tested-by: Johannes Schneider <johannes.schneider@leica-geosystems.com> # i.MX8MP

On the two points of the automated review, from reading net/main:

1. stmmac_tx_err(): I agree that it can still wake a queue after
   netif_tx_disable(). stmmac_dma_interrupt() and stmmac_msi_intr_tx()
   call it on tx_hard_error, and the channel interrupts are masked only
   in stmmac_deinit_chan(), after stmmac_stop_all_dma() has stopped RX
   and TX. We never saw it: no queue was awake after the DMA stop in
   the 304 suspends above, nor in 1261 more with a variant of the fix
   (NAPI disabled before the detach). It also restarts the Tx DMA, so
   it looks like a separate problem to me.

2. stmmac_xdp_xmit(): not exercised here, no XDP program was attached
   in any of our tests, so I cannot add data.

Best regards,
Johannes

Prepared with help from an LLM-based assistant.

