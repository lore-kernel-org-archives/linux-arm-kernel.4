Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E888606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OqIdY1M7;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jN2Vk9Q+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1sCaiQvzQ2jK+1T020pOLjlZ8w1Bdw75MVaXKqmENfM=; b=OqIdY1M7wvzO8K
	QIW+whooNgQKsaVpJOTkJZbRH8K+sFKZtYRKD2oZyK8C0EhBpOXb2gEj6sT1bVwZjvJsgzNH/BbfJ
	MucRFbOwdH2NdevUcwtGF64tNEKDaqrX7gJwTcypOa207EuomexQl7ZXYs6j/ErCpxnSEumC2YJxb
	xuujHq/rIVhvJR/v/2VHgXZw7Ohhb+Q/T5zCAJVj1hHf/Lp+De/AF1vmL49wzQf6J37MZSj+t8Fxk
	36RLfuO0CsJ5aMqgNarJa0pCEbhT0Nny1G0OG1ZDPF2erofzvLLS/bKgYVs5vNAAPQCFPW73oslp1
	Z4yGQG8nQWULbJsozqLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxvJ-00000009ZaK-2nhh;
	Tue, 08 Dec 2026 16:20:13 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxv9-00000009ZW2-2W3m
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:20:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bH4PvvkBbhfXlYJA3LIL6D/bDqORvyWGmxDdqJEQwD3RcZZSwfMMwpe3wj+/nR2mM00bF2+Oa28pm1Jke6KGsOOHkEUyf0fJCaaeRzHcIhw8/XMxDKeBr2ry4rQBhaKl/raMQIjDMm0Jbfk/V8zL2w3yavD+NarAuFbxbjZXBohtwklqqCZBSBiuf3TaFvW2yXM3iv5j/812FpbiH0uILERctbBY/Dy0i2AHjhCGGKKpvZOI7IdaSgXoeHEAROaHG02X+iBLbFWThlMzI86wM71UzvAN4DROg6t0QFD9fsXn28ORUHq9d+DJty3cBN8qGGkf8o21R7ys5LKTOmlfhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1sCaiQvzQ2jK+1T020pOLjlZ8w1Bdw75MVaXKqmENfM=;
 b=WM9Yu0PNvx7DZJyef7WhqcFChv4UWWAPY2b5+HakSU6yU5buR0Xl9Y0uhXJynKyfvI+DWrvBEFYLEI/R0+MTromcRmB8LZMRZ9X+KQZc6zp4H6Gc9hzx8ACx07ldYg3HaOxnE7vlWCLvNappAMGPiWdNksTNQcsW8CG9+MkPu19t2kv7po8aYk/X6tgXh2MMf7gS/CXvrluwEBrXMWj865O0YVoPDXGsRaIlJZYKs14DCIgbxWQLGKgazPcIbhtV/x8FKF/Sgn049fsTO2s0CIjmWRXt7cgNCE50asXcLGiQGweXHD8spX7jzEHEU6Lipvd/uYFjmS2mOIJwlHtp5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1sCaiQvzQ2jK+1T020pOLjlZ8w1Bdw75MVaXKqmENfM=;
 b=jN2Vk9Q+nhiiPnKd9rKs5T0LsoiBZ2GboyXyo+CYHTqsCNgEE49iQYqC+lQM8bTfwkWv9PIbL3xsIHbEN4Bac0xLMJuWguWLBtT8OWc6pwDVOgKJn7zsUnQSCu3q9tzR6l11Iw5bfFRgWXIkfFmmHtGYQb3RFfuVPy+3g7HuycqL/W3ZayPls59n4oiUHnG87c1tmRw+TWcmsSNZ1WRHCeae8DtqFXu2ugYEmG5emksgH5IgD6QO4a3acarriVHKErkUsU6fuVIWxRbtjaPOesqC+ehi4Gg/tx+XxtozfSKpLhY/GYaKRAufdrfUEJk6fd6L53yyLbpysVOVRqUvDg==
Received: from AS9PR04CA0168.eurprd04.prod.outlook.com (2603:10a6:20b:530::13)
 by PAVPR10MB7540.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:2f7::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:19:58 +0000
Received: from AM2PEPF00070CF8.eurprd02.prod.outlook.com
 (2603:10a6:20b:530:cafe::97) by AS9PR04CA0168.outlook.office365.com
 (2603:10a6:20b:530::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:19:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF8.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:19:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:21:07 +0100
Received: from localhost (10.48.87.222) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:19:57 +0100
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
Date: Tue, 8 Dec 2026 17:19:42 +0100
Subject: [PATCH v3 4/4] dmaengine: stm32-dma3: replace hardcoded LLI size
 with aligned descriptor size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-dma3-fixes-v3-4-72c3911f23a4@foss.st.com>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
In-Reply-To: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, =?utf-8?q?Am=C3=A9lie_Delaunay?=
	<amelie.delaunay@foss.st.com>
CC: <dmaengine@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Frank Li" <Frank.Li@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF8:EE_|PAVPR10MB7540:EE_
X-MS-Office365-Filtering-Correlation-Id: e91065bc-9544-47ed-f58f-08df55471a31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|22082099003|18002099003|261102123227099003|56012099006|10067099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Ze4dSIg6cLVpSI5hUbUg3ok8Vl+fMyYUjWnHFkUOuhvZl6TKML1zPXGWCICnEmZuf5MFBwCQvouLRZJS7bgGYXn/OwJk7YcUDOYtXCCIDFVf1z13irsnJaQOJo9R2NrLpoVHT139Pp9r4vfiOp/TERTY4JJql/l7okPJfHpUj6WCseNqqymJ9nM6lfn3okg1deRYEIaTQBZsPwAMbiNniO3pjPw1qB/HW9RaPyVhEJJimVjHApdquNf05jc7geL5Nu4CHFq/Q3FIuwxyZYXDu41TiVV6Zb1HjUwzLKuZwKwchSBd9siIj6x7rht4lC7kw0wYmCTex/iSVIC+4kZamXBpXjWKFzAMtyIg0IREm0SRFQn6wv3FSGQG4rpn/jH3K5fG+RNKjF3MLfHZdzmkQ5RErozyptqjLEFTnjTEpIdazjJ1RS8mx1UAKhYyuR6BcEwACA5TsrnyzR+++m+rwv4p5UCxyTAv/34atEP4bq5K0hFbk7CEKSCDYsRoCYDvHYdQxHQoexFBdoT1XsBvJ5ICGsxbj7DpUVUd2A3OF9EG3bW8eIYqwd/LeIfiWRf6Q5XkmifxwuJgOflsOYWw4RsCTC/qtXw5G/r/yAeSt2o31UPQMt1S8+MKIpO9DmncdHLhxIt1DIf+1ecMjpJqBWGs5+M8HfE3eRCQ8EpVzEeU42Ex05ryXMu0bqyhRum9DiOr8hfXvX6w2/t+pNfIrA==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(22082099003)(18002099003)(261102123227099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: awa1L6OCYlkOyO8916dSdtsY1SQTprc05FcsQu/0BGM++4KtidFT/4yOhYWdbVvoKw2mnSEGupDbYyfXnW2Il24PPuaSZXHNxfBAqJ0CwG1ADibx0jZa9LMjedOpI82Yvw1iHM717/d27kUwKlGKiIxniViGZIb21nOJM8LwL0ykguotluW5JjPXIRHHszgf6lCX7c7nxEU6wjYF2LaFCi1t7GaUwDUJrzqitK5FH61zX2DfhriWfocD8UWBbL4uM/F4Z5di2xZ+1z39fkFOGjC3slvDLCObo/F0IV3Gcce1yh38MCJgDJv8nkEL2kiAmDJYmffiAvAaZw2nf3bP2qiNY3moaoQsLkhCjce13UH4pXWp/GWDQOdzLhszEg8txNjqaCmCXseN29nj/TuoC6yKHTZhni+tBqSw3wI5+EeLWHBx3mFwNFV7a/kcWUIT
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:19:57.9665
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e91065bc-9544-47ed-f58f-08df55471a31
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7540
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082003_708390_BA56EA1B 
X-CRM114-Status: GOOD (  14.76  )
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

The DMA3 driver currently hardcodes a 32-byte descriptor size when
computing the maximum linked-list size and validating the number of
descriptors to allocate.

Compute the descriptor size from the aligned size of
struct stm32_dma3_hwdesc, introduce a dedicated STM32_DMA3_MAX_DESC_COUNT
macro, and use it both for the segment size limit (STM32_DMA3_MAX_SEG_SIZE)
and for the descriptor count check (in stm32_dma3_chan_desc_alloc()).

This also corrects the maximum descriptor count: CLLR_LA holds the offset
to the next descriptor, so for a descriptor size of N bytes the last
valid descriptor is at offset (count - 1) * N, and the maximum number of
descriptors is (CLLR_LA / N) + 1.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
---
 drivers/dma/stm32/stm32-dma3.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma3.c
index afd6b61cbecd..0ee467d8cedd 100644
--- a/drivers/dma/stm32/stm32-dma3.c
+++ b/drivers/dma/stm32/stm32-dma3.c
@@ -251,12 +251,14 @@ struct stm32_dma3_hwdesc {
 } __packed __aligned(32);
 
 /*
- * CLLR_LA / sizeof(struct stm32_dma3_hwdesc) represents the number of hdwdesc that can be addressed
- * by the pointer to the next linked-list data structure. The __aligned forces the 32-byte
- * alignment. So use hardcoded 32. Multiplied by the max block size of each item, it represents
- * the sg size limitation.
+ * (CLLR_LA / STM32_DMA3_DESC_SIZE) + 1 represents the number of hwdesc that can be addressed
+ * by the pointer to the next linked-list data structure.
+ * Multiplied by the max block size of each item, it represents the sg size limitation.
  */
-#define STM32_DMA3_MAX_SEG_SIZE		((CLLR_LA / 32) * STM32_DMA3_MAX_BLOCK_SIZE)
+#define STM32_DMA3_DESC_SIZE		ALIGN(sizeof(struct stm32_dma3_hwdesc), \
+					      __alignof__(struct stm32_dma3_hwdesc))
+#define STM32_DMA3_MAX_DESC_COUNT	((CLLR_LA / STM32_DMA3_DESC_SIZE) + 1)
+#define STM32_DMA3_MAX_SEG_SIZE		(STM32_DMA3_MAX_DESC_COUNT * STM32_DMA3_MAX_BLOCK_SIZE)
 
 /*
  * Linked-list items
@@ -401,11 +403,10 @@ static struct stm32_dma3_swdesc *stm32_dma3_chan_desc_alloc(struct stm32_dma3_ch
 	dma_addr_t base_addr = 0;
 
 	/*
-	 * If the memory to be allocated for the number of hwdesc (6 u32 members but 32-bytes
-	 * aligned) is greater than the maximum address of CLLR_LA, then the last items can't be
-	 * addressed, so abort the allocation.
+	 * If the memory to be allocated for the number of hwdesc is greater than the maximum
+	 * addressable by CLLR_LA, then the last items can't be addressed, so abort the allocation.
 	 */
-	if ((count * 32) > CLLR_LA) {
+	if (count > STM32_DMA3_MAX_DESC_COUNT) {
 		dev_err(vchan_chan_dev(&chan->vchan), "Transfer is too big (> %luB)\n", STM32_DMA3_MAX_SEG_SIZE);
 		return NULL;
 	}

-- 
2.43.0


