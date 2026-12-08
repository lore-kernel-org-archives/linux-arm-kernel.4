Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1EA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R5phrjBX;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=BwSFFrhw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FjOse753/6fNFX9vH0S/brHyz0NBi/NtFqMYFR8iFAE=; b=R5phrjBXhvfcN2
	Oi2RXXEhN2sC93ge7GmWZp1uUMmRAGqG4t5RwRqiTC7ljhwitFe9VE10WXt24aPDPu82tugkzugTZ
	AoAxILhgqBAzFFgrjMB3iPjXb0z8SzV5IWwhbTAIK2YYhTTKazjbnqgx/6SVW2MXvfimDDcdU9iOh
	WCUtxuoOzAJZbZ6ywWnYxHkvLNSli314InZRif3oH38KtBEowoS7Vs+SUenUEV/+Yss1GWSjse+oT
	LzDgshIeJthi9nKy1Kad1ntVGJ5AqllGKY8Or17hRGr/gD+NjRUD+BAigeLhMy1ewQGaXzivUsiQO
	dBWHNtEqlRmlbmEOqakw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxvJ-00000009ZaA-2LjB;
	Tue, 08 Dec 2026 16:20:13 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxvB-00000009ZW7-07lY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:20:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M+6s9/V1hw4I9jISQhOlZw4BCPLSjhAv+qbsSj2Zmj9T31CYi0JhF+39n58XPvSHTx2Ave4lfxMd0UETX1uXZesIzfT6FSPiCiKGakvDw3VixNFHeSrkmynSwo1P++u7HR55YZvMbkZzybKjTefvNcS9e2c0dIluGV9Fg0+mM4GCE1zT+1ViqV3jD7Xg9AxdshVoa/muf1dV5e6mYjAusAcump81OW4trSjv0eTacbTmke3tOlmgjqecBw2Xxs0qxcLp+vqH6Apy6lqUVqTljzj2qhrppyybZgolZW8cpbxoszXIGKtce+7t2woqBmFfPzg5H4Zr2Xex34mgHCVhJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FjOse753/6fNFX9vH0S/brHyz0NBi/NtFqMYFR8iFAE=;
 b=KkqmeisM4HhjlmN1yOQdphYQN9XKwrHeAPrqxebrEK4YYkmHg4cbRCiVFgk76IC9JAgEQ4p5OAH4j6bRopy9HVWTs8K6lJy2J338QoBFtaY6Wy6/ewN/WZ57vojtdAqVAXtwKlgDF8bhBnSvYnxRdw1zsGuhv9mWuOrWqzKMqCNBy3HuLzmdp837J27WqcEOSGIJA7Ac3CCKQRantJgqxf/Vwt+ZAzrTbCzmo17ZfYPOo4K0L8AMd9awo3Zivn9duCJHaDfCtYekH2gcXtPoO3CE9Nu8KGPB5b7s4kpO/3VmF9/OWv5xcot/s5mYDUFAEI126JBZ6ufpeY/paZxR6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FjOse753/6fNFX9vH0S/brHyz0NBi/NtFqMYFR8iFAE=;
 b=BwSFFrhwquB56m0RJbXf3NmpfriTWX6IWua6mPvo8sOguAFu/4QK83HO/ttjOxmJTBNJYAvA0K2oW7uRsuF02wgsbmvG+ppro7csET9LOGWazDyZJ9qB68EsTdASRyriZklvu7bu+iRbW+y4nxbKJKI205jnNfiCVAvOpLaSE8XkUI5bqtb6Q6MmZtHg/Cb1fPMFEkUOVygz2dnKY+oS5xEh5NJ76VKPetIDLZTfJwWAXX3Wg8K0ryGqXX1UPzKt5DiCvW2IuRC9y9uSC/eWVDOTyX73j4FIMTiMYLce//119j3pjytBSw8xmvPLLNE00H6PviGKZFTnirEDAU8gNA==
Received: from AS4P195CA0026.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5d6::12)
 by GV1PR10MB8371.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1cd::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:19:57 +0000
Received: from AM2PEPF00070CF7.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d6:cafe::2c) by AS4P195CA0026.outlook.office365.com
 (2603:10a6:20b:5d6::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:19:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF7.mail.protection.outlook.com (10.167.242.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:19:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:21:06 +0100
Received: from localhost (10.48.87.222) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:19:55 +0100
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
Date: Tue, 8 Dec 2026 17:19:40 +0100
Subject: [PATCH v3 2/4] dmaengine: stm32-dma3: set LL base address when
 transfer starts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-dma3-fixes-v3-2-72c3911f23a4@foss.st.com>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
In-Reply-To: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, =?utf-8?q?Am=C3=A9lie_Delaunay?=
	<amelie.delaunay@foss.st.com>
CC: <dmaengine@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF7:EE_|GV1PR10MB8371:EE_
X-MS-Office365-Filtering-Correlation-Id: bfff6e6b-907a-420b-7916-08df55471970
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|5023799004|11063799006|6133799003|261009223027099003|18002099003|22082099003|261022075727099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 5yGaMTY0chFFGyTYSJA5uHug0SC6Kyqb4QAREXXqndTcsBJHmkYf4dxm6yCtZDOY1VqzjMZFMXTAhwhOqx1DxDgXp6yQHlXwPPNYnDGWqmveFa2Rs3yxGN13Gyxy6QBfBdGDAaYxqyOrG+cazt5RM9lexvmK6l7VTmJykrZgqDuk+zQ+SvUvoRKXa+M+Oh3Kq+I+or+STRFOfsCn31JvhAAWNkQ6dVVrnX+i0QGBgcUK2qwe1EVrPV9CHDBWpOapwojB+nCz13SpxONuD3UiCqv/oDj9MnFzT5wfZxIPAlM4KrWvpBl7fsS/cSUr1+J5RmTR3j+PTp+IteDuICyYHgBSnYIO3jz0xcbZVSOtE5xwgzbRFG7mH5NeTm17PTYR3tufZJiT1sLM1OETn5AX30Vt8a81w6yL4e9gD073h7lDPRuI2Zu7Jfs1KddGqttPiC574N8zbO5hcXidoOc3pLqzGW9w/T6mr733so0Tcru6m4tXYfUx1uwzDyiBGim7ntaVMlHj2zbIwptBEducnBMEs+7Vi4BraiOZTGZ9pqyXvdFIhfFR7LzSk2oZjVi+kw+rsJFBTa3GO4itX2GoTQU6uQb0e9MkBTuVdkzoILGG+lXZ8z0HGDH3eoVeR3SiJq4YVGeEmdNG2vcTl/ycasiRdPYRXklwKAYH80hGMiZgCY3fGG4/nyd0/9Rk1TfTAwJMOwl/z3Kd9/qYBnT6tw==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xVEYAGq9nzIZIXrnN1gT71RqOfxJDnpeEqGMNZTTtIWoPDVsFF7Lj/bZCYUK2K4gT2vXDPGgjWNeyK4SfT9c6vVUIkhDxRhQwyebETf76FcsGxYu723OuGGm3qFDstuUXrIBhXYuklMfWwi2KGJmF9a4wIdGNA5equmhkHhRifIsrdLMBYkINbmaEpa8JSWkWuHdKRtQ2saN5DqtOwTEjbUTLUbi/D6jn2qUiedXj0BiigWSrVZRvzUJFywiqhcuNUnCoF3STKbtNKWxLv+B1vD/9i1TaPDs1BH+8qUTgRTU4jZdOvbJGw3GMYZYYoi7XiAw1Lw1PnJQOHtpV/bAiUej6jjiMH4ASGtEzhJxAznF8ZCEohVK/ZuYabkrHNcbP7ynYhBz7CcmqWGfK0yLx4rK/uW9NGOUqZa6DjMlaADrvBqaotpF12HRdHvTleVe
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:19:56.6867
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bfff6e6b-907a-420b-7916-08df55471970
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8371
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082005_120959_C589594C 
X-CRM114-Status: GOOD (  11.38  )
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

Linked-list (LL) is allocated in stm32_dma3_chan_desc_alloc(). The LL is
then used when starting the transfer in stm32_dma3_chan_start(). Nothing
prevents a user from preparing another transfer before starting the
previous one. If, for the same channel, another kind of transfer is
prepared (using dmaengine_prep_xxx API), the LL base address may change.
This address could be overwritten in the CxLBAR register if the channel is
disabled, or the CxLBAR might not be updated if the channel is enabled,
leading to a mismatch between the transfer being started and the LL pointed
to by CxLBAR register.

To avoid this, write the LL base address in CxLBAR when starting the
transfer instead of when the linked-list is allocated.

Fixes: f561ec8b2b33 ("dmaengine: Add STM32 DMA3 support")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
---
Changes in v2:
- emtpy line added between parapragh following Frank Li's review
---
 drivers/dma/stm32/stm32-dma3.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
index 25c1f6bcca5d..f7e3ad61c823 100644
--- a/drivers/dma/stm32/stm32-dma3.c
+++ b/drivers/dma/stm32/stm32-dma3.c
@@ -396,7 +396,6 @@ static void stm32_dma3_chan_dump_hwdesc(struct stm32_dma3_chan *chan,
 
 static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_chan *chan, u32 count)
 {
-	struct stm32_dma3_ddata *ddata = to_stm32_dma3_ddata(chan);
 	struct stm32_dma3_swdesc *swdesc;
 	int i;
 
@@ -423,10 +422,6 @@ static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_ch
 	}
 	swdesc->ccr = 0;
 
-	/* Set LL base address */
-	writel_relaxed(swdesc->lli[0].hwdesc_addr & CLBAR_LBA,
-		       ddata->base + STM32_DMA3_CLBAR(chan->id));
-
 	/* Set LL allocated port */
 	swdesc->ccr &= ~CCR_LAP;
 
@@ -790,6 +785,10 @@ static void stm32_dma3_chan_start(struct stm32_dma3_chan *chan)
 	writel_relaxed(hwdesc->cdar, ddata->base + STM32_DMA3_CDAR(id));
 	writel_relaxed(hwdesc->cllr, ddata->base + STM32_DMA3_CLLR(id));
 
+	/* Set LL base address */
+	writel_relaxed(chan->swdesc->lli[0].hwdesc_addr & CLBAR_LBA,
+		       ddata->base + STM32_DMA3_CLBAR(chan->id));
+
 	/* Clear any pending interrupts */
 	csr = readl_relaxed(ddata->base + STM32_DMA3_CSR(id));
 	if (csr & CSR_ALL_F)

-- 
2.43.0


