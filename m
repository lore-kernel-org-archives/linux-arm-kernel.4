Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD01606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bYjMPKCF;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ng0upaWY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tiCJcWpPQzp16LQmVuwDKf1/o6O5wYrFt7AjRgkLx34=; b=bYjMPKCFr00gaQ
	b8mlIcV8BB4K/tRldiQ86kXA5EE3TLVW44xPK6/df1mLinMekPqU/ad+rD3ceHeDR8DK3Xb4/dtSl
	dI6WXGDmoVTNkfr4avcrXU9BcxU9+WAc2/kqB+fCsqx22BEoE1/epRF0pXDvhCayY1JgXHZ3sPOUA
	PFru60i/UUmCtzdN1zA+z7AWaZojSdJtTOQ6+QKAx4kvVjiMDxUL5LBAa96gksc70gJOrJaWK9t32
	H/RWgck4iJAogtCA2wPsET6hrBWRZwf3H3Luz/FuJ+IwujZJvKLaNt29WylfTt4Bm5oPmulXIcMIp
	/W7SpE64hoPL0jdCzAYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxvD-00000009ZXs-1GnL;
	Tue, 08 Dec 2026 16:20:07 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxv9-00000009ZVu-27h6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:20:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GHMNWK4fj5H2XuqiFrKODYUX3xqBjNNz6prAygFkMbf1kwri9XWMxyissKq99/p2w1M2fCLLO6W5IweX32CdFrUMscCCZtXj4aZbEhEHPjcit4OJ1dyBO6VK5yNtsaZic4vmgXlKz++tVoVY0o8gxrk4F0jnD72yHAUSwmeGKLhrEUgxVRKFffUGHIFit0150NhuCHFHvCV+Lx3ar7a+QvIQirAgnP1B6lRbo7x2xLdyWVErr19+8pI0dMetL2/oI92NQxtWKLIrZ5VNLvWuvJX4NATPEV4JhuobMreQSakbGGEf1A8qbAXNXXu8GUW98MWP1z76UDkiamh3/tTZWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tiCJcWpPQzp16LQmVuwDKf1/o6O5wYrFt7AjRgkLx34=;
 b=kFxE0+7uJctAe5FVIhp+z2s0vAD1obaBxuEYmOamBHGOX470wkT/KIsWwErWqiJbtPYlOLz4Kz3Q0XIXRUjt7+tjR9qaFPxTY1zjcV7G3HoadRUkIlYHTinqQMy+WK4fk/wpyM34qzZajrh6xLKbk90zY2zQu7Ps4fMZiKsrRDi/vkMi9JMzo/tD5rnC7Q3id78pPlFsa+WVBq3T/zvO/D0NPv7W0/QOG5atLgQkJDhde26B+2y4pnSzcAT8QiXlySvN0/gUL54uW5kwEH4x0dCZ7Os/PYFPC0vrE4HlCDk2zehqi5/1sBu6BSlWp0oxFYWym74++ya1FWZSGrhcVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tiCJcWpPQzp16LQmVuwDKf1/o6O5wYrFt7AjRgkLx34=;
 b=ng0upaWYj+szHXFRwR6td/Jv1AD4D+2g3HtteCqRCNFMRnatzTEllSR73Qa5ZlN6WZseR/7/M0+nrZhzPj6qaQ+1ADsoxoYzTVHApscQYlcK5b92pF4Vv7O6/oQ5XbIguu3siVjIs/gp1VGZq7jYTMAszIBaTUs97Dvq2u0QQMBTEuXzyEfZKftQF229eQ4Zc/LMfHgRtdKH3JMjwVnBNImXDBccdfIHXILVQk2NjffNVqZh+ys46mkMcak6N4NpRIbIjMg+HzHrzC1XZJNlaMuT+8ofFHE2iFWeA1UpWNAVOCzJjQHASAygcLRWMEadf3HlRJj10rKvfqXaayaduw==
Received: from AS9PR05CA0041.eurprd05.prod.outlook.com (2603:10a6:20b:489::21)
 by DB3PR10MB6812.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:438::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:19:57 +0000
Received: from CPH1EPF0000051C.eurprd04.prod.outlook.com
 (2603:10a6:20b:489:cafe::46) by AS9PR05CA0041.outlook.office365.com
 (2603:10a6:20b:489::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:19:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000051C.mail.protection.outlook.com (10.167.241.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:19:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:21:18 +0100
Received: from localhost (10.48.87.222) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:19:55 +0100
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
Date: Tue, 8 Dec 2026 17:19:39 +0100
Subject: [PATCH v3 1/4] dmaengine: stm32-dma3: clear flags before signaling
 transfer completion
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-dma3-fixes-v3-1-72c3911f23a4@foss.st.com>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
In-Reply-To: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, =?utf-8?q?Am=C3=A9lie_Delaunay?=
	<amelie.delaunay@foss.st.com>
CC: <dmaengine@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Jerome Audu <jerome.audu@st.com>, <stable@vger.kernel.org>, Frank Li
	<Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051C:EE_|DB3PR10MB6812:EE_
X-MS-Office365-Filtering-Correlation-Id: 346f17ab-0573-47a5-64f9-08df55471949
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|11063799006|22082099003|18002099003|10067099003|261026140227099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: j7AeGOmMISfWY+dmokvmffrqv+OxaYKnP4Muhn/4OevZKcav9p9ZLkl6pXocn3xS7kZ7OFq11A9XTv18XWnZOvMPDJ2xzwkAMjJ/vtzmtUQwGIspGkRskv+TTHNGv8s6uyJGSnvs30MbFPE3FXIRj667N9lUfkgMGi2gUDFpJhALAaKxP9lfualE6I72Rk8nnBPTh11ccVqkQSxK+yGxoG6nMBX0/+zCrTzM+jnz1ul0iENZx/5FMjj0de17okHYgZRZ7H+bY/ELmuEH+p7EWQ4qES+p+v9/S/oXPsPG9RRn7DSudZJfgMCAWcEDw8qa4cFgPwUdIdKCYsgVgt6B4gJwlCvbA6tDOeZ8gAwGI79fQz3yGR4IrpqVvNrdSkcxtLoDThiRqp3yjXnc/f+RggJ7YZHkA/hWUxwlhvBycs0qLU5WW8NxwS7XeQcDaSA5aEqrBoZNKz3T2LAXryjLdfAaY5fgOAqm2CNFv7zMtEgCVOrXWAVcunYmKic42uy6IkZ6tDd7E/q4+Hf2s4eIyfgMgD2GZ3V++urMg32ZeBH+8TASIx60d//ufiMNSrmBxw7EHo3EaRSeV0L535waGlhwzbCOC+8Of6ZO/HFHQZrZ7LGjfiFOlqzyftcwTi6373IJU/utpmphzpxOYeYcQINuSQQ+cKM7njzUKFppJfmoBoi2gJJe5EoI7kVhy8MCx18dqZiXdknNO9tqtgM2cA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(11063799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: f8b7K+c35YgiAHNhLUEBHNvfX8yNMH+RAghBUkb00a5MUZX902GtS013u4X5iPMnBTl1DGyku6goQAcsnj3vHrFnMRAOsS92oyX6T4o9pDnd/iDsls8kgh9rFOEgZ+Q/Lw56zS4lqK8QYxBYMShAze9NOaiVahNJ8eoAapirEWScjLxbr9itlSmp+iB+rCKyf/lt5rzAawV6Eia804RWlsrsZusxWbMxzMpAvoQvze5V2OOa2vdJscuCI3QxPU1oCRq/lIEDDzmEF09Xu4m2xg4vYhqY2jJBq8ENSqCFWctGA4HyiM0idLW+cnf6i8jdXh4FaPSQjYxK2av6Ym7dNnGZuAAez3ZiBG/CQuE9+0Nj+hh+Eue/R9lzbwb0hxwOUAr6d8cwvx0RVSQO8vPnPXU+upj/zuHvD/5TPPw1gypm1jgbnHpCRQeQ3k8ubrz/
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:19:56.4225
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 346f17ab-0573-47a5-64f9-08df55471949
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000051C.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB3PR10MB6812
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082003_555306_8E6E2BF2 
X-CRM114-Status: GOOD (  10.71  )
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

From: Jerome Audu <jerome.audu@st.com>

The interrupt handler clears channel flags after handling the captured
status. However, stm32_dma3_chan_complete() can start another transfer.
If that transfer completes before the flags are cleared, its Transfer
Complete flag is cleared without handling its completion, potentially
causing a timeout.

Clear the captured interrupt flags immediately after reading the channel
status and interrupt enables, before handling the events. This prevents
the handler from clearing a completion flag raised by a newly started
transfer.

Fixes: f561ec8b2b33 ("dmaengine: Add STM32 DMA3 support")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jerome Audu <jerome.audu@st.com>
Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
---
Changes in v2:
- Commit message rephrased according to Frank Li's review
---
 drivers/dma/stm32/stm32-dma3.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
index 34d913b09453..25c1f6bcca5d 100644
--- a/drivers/dma/stm32/stm32-dma3.c
+++ b/drivers/dma/stm32/stm32-dma3.c
@@ -1008,7 +1008,7 @@ static irqreturn_t stm32_dma3_chan_irq(int irq, void *devid)
 {
 	struct stm32_dma3_chan *chan = devid;
 	struct stm32_dma3_ddata *ddata = to_stm32_dma3_ddata(chan);
-	u32 misr, csr, ccr;
+	u32 misr, csr, ccr, cfcr;
 
 	spin_lock(&chan->vchan.lock);
 
@@ -1021,6 +1021,14 @@ static irqreturn_t stm32_dma3_chan_irq(int irq, void *devid)
 	csr = readl_relaxed(ddata->base + STM32_DMA3_CSR(chan->id));
 	ccr = readl_relaxed(ddata->base + STM32_DMA3_CCR(chan->id)) & CCR_ALLIE;
 
+	/*
+	 * Half Transfer Interrupt may be disabled but Half Transfer Flag can be set,
+	 * ensure HTF flag to be cleared, with other flags.
+	 */
+	cfcr = csr & (ccr | CCR_HTIE);
+	if (cfcr)
+		writel_relaxed(cfcr, ddata->base + STM32_DMA3_CFCR(chan->id));
+
 	if (csr & CSR_TCF && ccr & CCR_TCIE) {
 		if (chan->swdesc->cyclic)
 			vchan_cyclic_callback(&chan->swdesc->vdesc);
@@ -1050,15 +1058,6 @@ static irqreturn_t stm32_dma3_chan_irq(int irq, void *devid)
 		stm32_dma3_chan_reset(chan);
 	}
 
-	/*
-	 * Half Transfer Interrupt may be disabled but Half Transfer Flag can be set,
-	 * ensure HTF flag to be cleared, with other flags.
-	 */
-	csr &= (ccr | CCR_HTIE);
-
-	if (csr)
-		writel_relaxed(csr, ddata->base + STM32_DMA3_CFCR(chan->id));
-
 	spin_unlock(&chan->vchan.lock);
 
 	return IRQ_HANDLED;

-- 
2.43.0


