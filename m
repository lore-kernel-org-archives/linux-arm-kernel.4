Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1AC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c0JzAqol;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=GTkrCU3e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NJXTwJhjmfBCz6HGHLwnheSDyH8pSibQzp9BJ/BZ3k0=; b=c0JzAqol343IZnLetwmHggHbfc
	+y0lhyPIhU6gCyXzknZeQofkw1TcqGEA04jwBqcQUhsVt7RZikmqBu8AUcgLtOjTf8kN+0OvUEW6P
	KaaDmkLC/b6Jw8o0abFRueQqfxlkWqkVoxG9K6vzOIkUQQGZiUf7WZVd8uWfSZm8pGQF6nBzFZUPb
	0Fo4KypPL46y6G9v2rWVcLOVVBw+qBU1NOTMxG3xYvj8HZArF/1l3Pr6kJnKmh3z/aDRyuwWVCs9K
	TVYGPwGhBr1Cej1rCutiAAf7QyZfhar/4jHcBIvwMQnaIOt5vlcW2Nf2V2OXQTbkYXkwdVOWtSS0l
	V1zcMaGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxvD-00000009ZY0-1rRB;
	Tue, 08 Dec 2026 16:20:07 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxv9-00000009ZVN-0ECj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:20:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bLtGNvwhk9foVWaLjry5AhX4wLEplICDJn5QL/NKVvP7eScq+kCY+0W38KvsAhvGJjyQbsLNY5s0Q2Xl9466M+4fduEHz/h1sZDW2GH5tYeFdojeY97XbH2L+kHQb5WNzYLP/UvutsaKH25y2kAfy1vN/rYNqd2tKt94so5RGHAO6oGtEmVFwfjqssTUSszfhUGUNqDSPMqR9nKG0fTVxqCsQRa7/gJIKVdu4SA+wTDXbyObtZ6/q/GIQYhWwTGvYcaJd7IS8sIH4+1GhFOQVnQdqR1QAVKXGFD3bi0yayPM4BY8FvgiBkea1J+9LBjrNRQ/wgckJVG7QtDvkIOrTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NJXTwJhjmfBCz6HGHLwnheSDyH8pSibQzp9BJ/BZ3k0=;
 b=tF7+9Rqi7edmDQNp7xueutyXwMtycOBW6wkttTo9D+T4uQcrYXeeqFAB82MpcEC0chQeMeSwtd1rotf1elc3YHqp9oQDkS5Q1LMi8aDdu0ca1K88Tu4iR3HQFTpKdUovIE7vJUMYReklVY/DIA61Q0M1YINLIz2Nui1Jlm8Pxs4TAj0sN9vEHzvTNNEdJzoheJexuOHHwNHknBBltUhWolUGB4OZLC04sHtH0XF60OvzbZwQsxI7mFNGR9rhHRS6/wy29TizABJ/lcUEz8KHMpalx7Z5Df5ZrwIn3fF7t+/TuVWWIPKnt7YzRLb6a1fdhTDL4DLNvD0aXVPlP3KFGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NJXTwJhjmfBCz6HGHLwnheSDyH8pSibQzp9BJ/BZ3k0=;
 b=GTkrCU3eNQbNuyrn4NBQiXv9R1DyybnoUKYPBZUERsx0A4i9ytnO4i2UIyea6N+bwJebwCh9WfgBwYQV2dbVk7CXKSKc6QsUqJ3n/yK7RD9vnsOFWnm+BxAk680nFNpAPtcBQq8RknBBUJqZHIwoWCdH0ZjZqRMTn77lbq8ET2musxwOcBBnEM3JfyOPg0AW8GFWIMLYroKLnWPtmmG+KGdZ2vrW0SndoRY3DnrzOPwipasjahJzlQv5WmmhLk8Ufv5wiBOA7r/xQwTEzkD9YtgNLA47SdghgV0FPSGR4Ezl0N7U253QN3D/P4BSxjkuizI+qVqoJ+RRbMzCaJ+m2g==
Received: from AM0PR02CA0197.eurprd02.prod.outlook.com (2603:10a6:20b:28e::34)
 by GV2PR10MB6067.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:af::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:19:55 +0000
Received: from AM2PEPF00070CF2.eurprd02.prod.outlook.com
 (2603:10a6:20b:28e:cafe::48) by AM0PR02CA0197.outlook.office365.com
 (2603:10a6:20b:28e::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 16:19:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF2.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:19:55 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:21:04 +0100
Received: from localhost (10.48.87.222) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:19:54 +0100
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
Subject: [PATCH v3 0/4] dmaengine: stm32-dma3: fix IRQ flag race and
 linked-list handling
Date: Tue, 8 Dec 2026 17:19:38 +0100
Message-ID: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIABouGGsC/1WMQQ7CIBBFr9KwloYBbYMr72FcIAyWRYthGqJpu
 Lu0cdEu38x/b2GEKSCxa7OwhDlQiFMFdWqYHcz0Qh5cZSaF7ABAczcaxX34IHHXWYUIzjgjWBX
 eCbdH3d8flYdAc0zfrZ1hvf4zUuwzGbjgXmoL/qx6pfXNR6KW5tbGka2hLPeyOsiyysJcngKU7
 7WTR7mU8gOD4Hhe4wAAAA==
X-Change-ID: 20261119-dma3-fixes-d6c3ee1dada0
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF2:EE_|GV2PR10MB6067:EE_
X-MS-Office365-Filtering-Correlation-Id: d2bbd378-0e0d-4cd2-ca0c-08df55471886
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|11063799006|56012099006|6133799003|13003099007|10067099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261022075727099003|261028144727099003|18002099003;
X-Microsoft-Antispam-Message-Info: hLKFMKU5MXOYrX55owHxqT+5j7zsEUwc70zuynwwH2TAi+FYT+PQjgaKehjIc+p1rGIwnQNJ6hmAy4r6p58fZRZ16RbEOXjWWluMAhnhGJHykzkm9+/uYxFr4IbTXzsv+TXKf3pJ/7hSXCv+QuITrVfLy8Qoj3Jw5hfMlUroF8hYCNE4fncS2Vl/JGlPBPKfENbFApRRclIX5l4Bfg/7bOVGTT+RriKpy8WR9b7G2KS04hCWXZJksLVmJjNR9nwARg0cFIG141IbCgxe/9m6L1gNJe4LTNW6yRKTctNCewYnB55ETNXdo6722HzH/vC7DrE2bLl01z2sUKBBjqncblgxxm6eZqEA4jFQtqAXmG4xf22ws6a3DcZCm21U5t8ZLnMw4BtCgTEVoRQohd4FWL9l+cKi/Rs7RWKsbd4AEKYpqvRM2D/rp/YOWAR5YLbuKJ0jrztJuA1ans8ltUWLmA1C4rKBG7aWQSdDQ7R0i7dAHVNe9O1C1TeeymeDsmVrqhsEncjAlty2vvW1aC8Yl+3xTT12w15q3COvV5q9d9Lo5bHUKuogBQ/auCY5Oq4hSgydvnEVTH4x5wSOwatM16EOgiJFMH+GnyTY/az6qT5q1JmgTeh7vxT5A1Os0oqiug0rTRtTM9lpDYrkEG+8l0JBn4ZgzL8uIZPC3Z10/F8=
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(11063799006)(56012099006)(6133799003)(13003099007)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261022075727099003)(261028144727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tu9hJuuMGw4lkkDaTZ/W/k0XdgJaUKVxD1xpRxknLqWvKhzvJpZA4H791MM8C6je0hzfb1QvCdLLqRkakPDZAQOOR1HSta4hvBIA83cSqpjFqEyMcoSKAMWkkBSLfE547yO8EZA+HCqKOQ+k1LJchXkBdugIBZK7Cwk/sVcLMM/uFA/PhtpMpBHiIOIwELwDwQCk6HOjQ8d+pdwJQiFRvfyUO8+KUFwD15SSLnj5APQX5/HUMU4g4J5kLQddsdVQ7EE3rThJa+28lCTXNEUo42OKG8ng5j0xV3oziNtTZFZW6FE7fuyT3ag1mHI3hopHaWq2KLmmsRTB9Js7MIQiNlV2ETnxbilyIBv2xU5Noo8o0wAW2cElmjXN52I4uO+ZFdfC9ityrsp0As9L2Fz4yhqCcarhSMt9gWLBSvQgfwN69ZgJ2pPTrUqh55V+NKyX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:19:55.1516
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d2bbd378-0e0d-4cd2-ca0c-08df55471886
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082003_334626_322DC23B 
X-CRM114-Status: UNSURE (   9.13  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes issues in the STM32 DMA3 driver around transfer
completion and linked-list (LL) handling, plus a related cleanup.

- Patch 1: clear channel flags before handling completion, so the
  Transfer Complete flag of a new transfer started from the completion
  path is no longer cleared, which could lead to a timeout.
- Patch 2: write the LL base address (CxLBAR) when starting a transfer
  rather than at allocation, as other transfers prepared in between could
  change it.
- Patch 3: reject linked lists spanning several 64 KiB windows, since
  CLBAR provides the common upper address bits. Lists may now fail to be
  prepared when crossing a 64KiB boundary, which is preferable to
  the hardware fetching descriptors from the wrong addresses.
- Patch 4: cleanup, derive the descriptor size from the structure and
  correct the maximum descriptor count to (CLLR_LA / size) + 1.

Patches 1 to 3 fix issues present since the driver was introduced and
are marked for stable.

Signed-off-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
---
Changes in v3:
- No code changes.
- Add Frank Li's review trailer on Patch 1.
- Rebase on top of v7.4-rc5.
- Link to v2: https://patch.msgid.link/20261123-dma3-fixes-v2-0-0a5b013f79d2@foss.st.com

Changes in v2:
- Address Frank Li's feedback: rewrite Patch 1 description more clearly
  and add a blank line to separate paragraph in Patch 2 description.
- Link to v1: https://patch.msgid.link/20261120-dma3-fixes-v1-0-f29c1f437399@foss.st.com

To: Amélie Delaunay <amelie.delaunay@foss.st.com>
To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: dmaengine@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-arm-kernel@lists.infradead.org

---
Amelie Delaunay (3):
      dmaengine: stm32-dma3: set LL base address when transfer starts
      dmaengine: stm32-dma3: validate LLI pool allocations and fix cleanup
      dmaengine: stm32-dma3: replace hardcoded LLI size with aligned descriptor size

Jerome Audu (1):
      dmaengine: stm32-dma3: clear flags before signaling transfer completion

 drivers/dma/stm32/stm32-dma3.c | 78 ++++++++++++++++++++++++++----------------
 1 file changed, 49 insertions(+), 29 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261119-dma3-fixes-d6c3ee1dada0

Best regards,
--  
Amelie Delaunay <amelie.delaunay@foss.st.com>


