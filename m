Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B5D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gxgv5nOZ;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SqDdtUEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lbAZy9R3DiPlS2vlIj+yIQnZjcJ30AbQW3JI5ZQ0zLo=; b=gxgv5nOZdVfU1H
	Auh4hD6KKqta6zoNzgUDHcwTSGYkVVDAO036Czftk8bjuRt4shWHnohlmgnbge6gYpibw/En5C7HU
	mlrmoFVe+PH34mZcWKLRMt3REq1Dxwd0qligofqY4fW57qY5w4rIL8FB6MI0NE1wUjf6ov9ZO4+dj
	QuIe84ryJib1Q20xspMuNFnfGsrdqfyOzy52fTTt8fiSIh/6fy5SwZr2CNDfJZqe+pkeXNbXpYuad
	IYJ8ol7EqZqn4v0ek6Xit7MxDzncNOaAq6OPhbxGJg3VeL1kiJwBt+Hh32Di3veveEDbVEtd4/WKs
	wAY7BY957KUE7tuTTicQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxvJ-00000009Zaf-3Wpj;
	Tue, 08 Dec 2026 16:20:13 +0000
Received: from mail-northeuropeazon11011016.outbound.protection.outlook.com ([52.101.65.16] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxvB-00000009ZWo-1sHB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:20:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=szBh6SnsZ9CKfJSkJsBfRBd6iJuNGnZoQuhC38nt0dMtjFbZ7koMozw/7O2YFsbH2MRfe1Ysy8E4DSdVBZ95AqWI5dTiQwfB4XO1dz+B8Wyx9c8cRzVk7h6dT4fH7GuxrJVv79rtkekfHYeIga/hDqNZ4PEvlaHpCKD4Z7m2vtBrZeunPe569xP54afPAgxZQkf/iXdxzuZEJ/JVKn5vPbieiq4TFTycKnbkV+RxtR3ZHT/jqlnXra1ccrJiZlDea9XtTDMU0vDNk/yI+t8dj3YHCnvYUzKY3cvygmakWaXRxsoAKnMiVSJBxDwDW/s9612/VXR1VpAuh3zHt6bdMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lbAZy9R3DiPlS2vlIj+yIQnZjcJ30AbQW3JI5ZQ0zLo=;
 b=nhknv7zCR8T58PnUAHe87hRqUL8CI1zpQJmtXQysIkME2Yp9Czi5vZ21qGZmAn4rCm+PK8rA0AbQWR/95T7BiMRqCWxTal+3q4LrSuKRMN4OoOG+1YAbz0ewtI+19yp9bmaBoumOFG8uay96+1E3I/4RRbAJzhmUa2aaH7Ouu12CarK54OysW0spvpGX3Ih3UZUqhPaUHX5uzkFScfSaeWs87NLnMxpDdYt6fVuHD/3qEla0QQMW0mWXuAYrnSr1uUnZOxgDwNVTOUa9dLQL5BCKi+fVZSJa+U95+HwD5x6lDdxKH/yzZ+lyh04l5XQoBRZ0nm/Zs1YPBZN0uJYzcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lbAZy9R3DiPlS2vlIj+yIQnZjcJ30AbQW3JI5ZQ0zLo=;
 b=SqDdtUEVyAg9exgQDFdfVu3g3DviSJUL04JseUG9i+q0HEmWMxbNlwino5sXN9pB/8iHdht75cJ7w0wCNLLsL1u0m87poZTdFZv9fcmBtk+gT/F4NIHerrf+lPfauxHSDTt9hUNFUq2+zkiGE6h1kzx4yWtb6j56aVY2mw4JvJgBkQX+Pv/Bp1uvO7kDoeHFwDtni/OIOpSj/YWQNRoFySaaMgvn/dWgp4ovZyh4XtKOkvKaXBOIyhCmi59LTscRtKzmJQFiv1RwOuh6BIl3ao0kgoQIuM+VM6FFz+N9zynQGhyjiBdUagM/5GtFGU6Tky28GQ2DEGZ8AerT9DPXqQ==
Received: from AS9PR05CA0053.eurprd05.prod.outlook.com (2603:10a6:20b:489::33)
 by VI0PR10MB8383.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:231::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:19:57 +0000
Received: from CPH1EPF0000051C.eurprd04.prod.outlook.com
 (2603:10a6:20b:489:cafe::7f) by AS9PR05CA0053.outlook.office365.com
 (2603:10a6:20b:489::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:19:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000051C.mail.protection.outlook.com (10.167.241.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:19:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:21:19 +0100
Received: from localhost (10.48.87.222) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:19:56 +0100
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
Date: Tue, 8 Dec 2026 17:19:41 +0100
Subject: [PATCH v3 3/4] dmaengine: stm32-dma3: validate LLI pool
 allocations and fix cleanup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-dma3-fixes-v3-3-72c3911f23a4@foss.st.com>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
In-Reply-To: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, =?utf-8?q?Am=C3=A9lie_Delaunay?=
	<amelie.delaunay@foss.st.com>
CC: <dmaengine@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051C:EE_|VI0PR10MB8383:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e71b6d5-91d0-4eed-fc35-08df554719c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261102124527099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: rkjd3pcgJUsbHknCAoL5VCZyIwb+krCv8BJ46gIxnOBDBWLai+q1leWhU6ZmxdxMOuXXkbgST4xkV1Hb8iVLde0QtrraNRRvMAJQd/cNKWgnoZoC0i8siA2K8OIZTDsmKduUy52trsYgCBGEfXvFU/2LwQ3vkYsDfOzPfBSxtZqtwc67sFVBLzHueh/a9kqVirhVm5QSSwYnXSavPgcXwOHjKojXbAEcNhyzxfDftVw+oCV5b/hdB/84TmVNtk7mPqzkEF3P1L9JOgejMY5AbFkORFA2QUZ+Ak3Xu0mI+M9yzi4ZyVU0AwfoGAbfZtFaBjaEwv8L+MdTQn5RKHJyCZX3SKt4bCppKThQZ72VjAhP7E7BpvW65DQwqTm2UmmZUHAhMH+WprjTFxUkV4ZWuTJKaPjSkDrhVczwZvA5jUcdf1vfdh2DViw1tO5TJziiQZK81T5TeomvmiK2HusCQU7e0XgdHnPQqI7BaN+tQB2wRZvWXc8jSQLXUFjIwqYmO0pTDwWWMkOMf4FOyjBVXHKbU0jXTJqjfgZD1C6ipi3RQ+bDhzg5Bd9TIjZhPaOdGGCqdYOMPJwmQKQ6P36sVhtgvOAtP3W+Q0SMxFCjC7EpVkmVR1QNWAAWhb/Rb0Gnx6uqL2LT+I53XLqDXcSXflMDrg0qKAS2szAAsKa3omD5hxwzXyE5nUg1UJZecY3wNuFKmJR/Cp2ltEI7Y21PwA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261102124527099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3pbRxTpSh2cBTolzwZguX/TfXsy3FgHW1rvOlkqSpbUVsdUz7eiIG46PoMJFn/MK5C5x1o8Os7+8/MZ9cgfWzrJvl0yqCrgmeJouHI7lx37mFY2ADFopvzdZAop1Z1zsJ1rSgGm3OyNiijH5+Kn0LxasyXJAqrIWD5dFk6i2F1BbBWYwc/MEnZvq+KON5GKgaZciIAFdyhHpEr8XeCzmHdPzqMSBLVKkLSumKI+URaNsAQMClJmRJVwzXJiy2upa2f7a9SeKhDx3cBuXBR5fymV/GF3JbPiVlDz8nRW15uoHvuvuUz/fmSE3T1+GnYyA8A2pVhkPc9rNfPkGtOJFRZBIDaqgZWPk2YTMpMHsYwqLs4/j9JWsJK7t3NeeSacMY6ah5wMTw/YlZRQyMWT0TYtsqaeCFZ8ffxxSVhTmNGFELsr4fJonFAp7hcWWoMD6
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:19:57.2266
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e71b6d5-91d0-4eed-fc35-08df554719c2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000051C.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8383
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082005_512106_5A90AF7B 
X-CRM114-Status: GOOD (  16.19  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All descriptors in a linked list must share the same 64 KiB address
window because CLBAR provides the common upper address bits. The DMA pool
boundary only constrains individual allocations, not the whole list, so
descriptors in a single list may be allocated from different pool pages in
different windows.

Check each descriptor's base address and reject lists that span multiple
windows, instead of letting the hardware fetch descriptors from wrong
addresses. Track the last allocated entry so that the error path frees
exactly the descriptors that were allocated, including the one that
failed the window check.

While at it, simplify the ccr initialisation, which is functionnaly
equivalent to the previous code.

Fixes: f561ec8b2b33 ("dmaengine: Add STM32 DMA3 support")
Cc: stable@vger.kernel.org
Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
---
 drivers/dma/stm32/stm32-dma3.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
index f7e3ad61c823..afd6b61cbecd 100644
--- a/drivers/dma/stm32/stm32-dma3.c
+++ b/drivers/dma/stm32/stm32-dma3.c
@@ -397,7 +397,8 @@ static void stm32_dma3_chan_dump_hwdesc(struct stm32_dma3_chan *chan,
 static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_chan *chan, u32 count)
 {
 	struct stm32_dma3_swdesc *swdesc;
-	int i;
+	int i, last_alloc_idx = -1;
+	dma_addr_t base_addr = 0;
 
 	/*
 	 * If the memory to be allocated for the number of hwdesc (6 u32 members but 32-bytes
@@ -419,18 +420,38 @@ static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_ch
 							&swdesc->lli[i].hwdesc_addr);
 		if (!swdesc->lli[i].hwdesc)
 			goto err_pool_free;
+
+		last_alloc_idx = i;
+
+		if (i == 0) {
+			base_addr = swdesc->lli[0].hwdesc_addr & CLBAR_LBA;
+			continue;
+		}
+
+		/*
+		 * dma_pool boundary=SZ_64K only guarantees that one allocation does not span a 64KB
+		 * boundary. It does not guarantee that all allocations of a given linked-list land
+		 * in the same 64KB address window required by CLBAR/CLLR addressing.
+		 */
+		if (base_addr != (swdesc->lli[i].hwdesc_addr & CLBAR_LBA)) {
+			dev_err(vchan_chan_dev(&chan->vchan), "LLI crosses a 64KB window (%pad)\n",
+				&swdesc->lli[i].hwdesc_addr);
+			goto err_pool_free;
+		}
 	}
-	swdesc->ccr = 0;
 
 	/* Set LL allocated port */
-	swdesc->ccr &= ~CCR_LAP;
+	swdesc->ccr = FIELD_PREP(CCR_LAP, 0);
 
 	return swdesc;
 
 err_pool_free:
 	dev_err(vchan_chan_dev(&chan->vchan), "Failed to alloc descriptors\n");
-	while (--i >= 0)
-		dma_pool_free(chan->lli_pool, swdesc->lli[i].hwdesc, swdesc->lli[i].hwdesc_addr);
+	while (last_alloc_idx >= 0) {
+		dma_pool_free(chan->lli_pool, swdesc->lli[last_alloc_idx].hwdesc,
+			      swdesc->lli[last_alloc_idx].hwdesc_addr);
+		last_alloc_idx--;
+	}
 	kfree(swdesc);
 
 	return NULL;

-- 
2.43.0


