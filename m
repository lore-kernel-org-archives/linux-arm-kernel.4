Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C762C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bC6+kNGl;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ksbDO9ue
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vX8O1z/wCsK0a/QkbFQbFW/W6xGdJHLpiEg+LyQ27h0=; b=bC6+kNGlAIp1ZZ
	ZhhKa7I0Na+Hc6d6ImNDkX6/bD5vjzCjfVZtxXaCLSkwW41xPn/9lVdiuEOjv2Ahz6EqYmqswMrLv
	HU05C27OknblTLzOpGEXY73nR8LWS8t/moJhXQeJXpdxu08/GUtbRTh1Ff+Stu3AE0d8YDNoxeO0y
	X/9RHj5yBbShixD1jCZHgPQb5w9H/2wfPQ3fyp3pSh0I0b72YY2l/dZRuBIQIrbTWyXRdo5ajxhnr
	Sy2+5DQ+v4EDRoYhofRsFxkVxPrBuRWvk7Io6GYffW84PnSlqYQgmJSlQEWo2gjxfmm7wXgWHMQPv
	JmauHK6rYrBs8lqjMYEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmfr-0000000C2fa-1nWJ;
	Wed, 02 Dec 2026 15:55:16 +0000
Received: from mail-norwayeastazon11013022.outbound.protection.outlook.com ([40.107.159.22] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmfh-0000000C2eM-45o6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:55:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iP1PsNWDMqC6y2vjs9QVneOHzlhjuOHND8rSOjKUEhRxiRfc1aC9RwKP88OXfWtylgzZ8oaZa66TzvYgdbeVQahGzdbfK25EYO6JYcCqV5PXnQKtVdYeAXKbWrvepSHZCn5eeVRF0VfboVz7QYns/zf9ZtxeAWqzQeOSkg2PC+OMcmdZ6ajKvxbupvD7m5vgW/mn8NBZO8nbKgldevOgQKd4G457SU3ix15u1PH+IP62Q1NFingh7rJosD/af7O3xotgK+oGfEc8JYZgOHbqB+UR15bpVR2lCtLBJBziAvOFeb/EK3nxaDPf8CavNjV66rFT4vsBWWO/WhEWV1SpVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vX8O1z/wCsK0a/QkbFQbFW/W6xGdJHLpiEg+LyQ27h0=;
 b=YO6bTdne+LD3jL2gwCk+PwwKFKs22hwuPoZjHoJVhJ0SO6e1FkwbEem+GN+7x+cz/g2oju0BETSDkLH9jm59J91c+wr/T0WaX/+wKf1vUu4+SSI6wjU3oz5oaUqZVf4QxdhRt4Z0oUPyyon30BAsxQNO7Lx4uj5FBzRlE54ggNMEDfHOl7sZKZXOCj1US2URitXOImeVx5X59rOZNFpFzhqFzjpT3w9x+MDvu9WNdIIMGPPC9cKLrZpvGgiamgjF4kxX+hxSF6gws/En5oy62HysAi6rVcwlGz4dn2QTW5YOLX45Z1WHTF56K2ImFO1gG0FUTUa3CCYx1zNyDYfxnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vX8O1z/wCsK0a/QkbFQbFW/W6xGdJHLpiEg+LyQ27h0=;
 b=ksbDO9ueYy7sDQfj1PcG64jX4MO57n7RtEzV3+PYIvgXl6GcO0H+i88wtL0LSq9273B1ZJ2Lep6re/wl9UYlM/ntIDajxxRV9R4ERNS5T49ptQ7g8sLyddbMF/lmcdc6KHC2gDpyHU9x55EN7Sj1C4O899WrNnYvVuuuvw0g00/tLvGcvmUtIY7v6u/H+BmBsLCwrHlv92APBBUVGriDBW1wfg1C7dwydTord+4YoTFBna3N7hhP/vxVZUGWFT5KVjA47KCv6IMf+hqjswKf3+MGsnGMYYpYyK+SA2oOuOuyB/4FnpabErzMztbul0gg5e4sVN4p8/mEJmMSX38DrA==
Received: from AS9PR05CA0279.eurprd05.prod.outlook.com (2603:10a6:20b:492::11)
 by VI1PR10MB7877.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1bc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:54:57 +0000
Received: from CPH1EPF00000523.eurprd05.prod.outlook.com
 (2603:10a6:20b:492:cafe::61) by AS9PR05CA0279.outlook.office365.com
 (2603:10a6:20b:492::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:54:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF00000523.mail.protection.outlook.com (10.167.241.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:54:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:56:02 +0100
Received: from localhost (10.252.9.7) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:54:43 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Wed, 2 Dec 2026 16:54:24 +0100
Subject: [PATCH v2 1/2] clk: stm32: add support for a parent table in the
 muxes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-ups_mp13_clk_rng-v2-1-269dd27234c4@foss.st.com>
References: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
In-Reply-To: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>
CC: <linux-clk@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226881; l=3148;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=sjsy0hbz2BlMItXTUHiuEVEtyDwFxUPydn45rxx9fVA=;
 b=2/vU2xUAmrjp6bzqgZmGN/4gOgaaeP6CoNSkv7Z+Rtp3Ct9P+XLimjSWlvvM5mVCX9YE2XCUi
 5VHu5ucnAYnDnMDBNCM8HDPZ2C1n04no9UHKTeMyT6A9VlyIrkeTehz
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000523:EE_|VI1PR10MB7877:EE_
X-MS-Office365-Filtering-Correlation-Id: 638d5cfa-d8e4-4e7d-aa9d-08df508c9d14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|10067099003|11063799006|56012099006|261021121427099003|261026121527099003|261009223027099003|261102123227099003|261021123027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: X//Lefgm3cRp9ANkITQY73IdK2uRGuEH2aCbvGT36Fmq9ey81xlQrZkO2PTHVwxv/aZHqcsp3ydLleMlHQSi9e1jfzFuKqkbMtPjwEJ6GsBiVriV38myAm2Mnlu7oPMK8iulgDs0YptVmtFu6IolWSN/Kjxnrf9xjiG3QNjfsi7QXl7uBsm60G9Fh29dS3TX+fnf1fX6R2z7cOgUNJfMRC5SrYUdx29qmCUtDKOJXZs6fWwcUMre7jvFi8Ob5dSBvSVMg7lCXCkXfaBVkvm3iQIVtO8gQNjdTfHI5mYdrna5jDGC/jHKWYhq/jYrdw/0pS/LQSobQnRQxhMfHZq6Yrn7ifLlz8vyRZvVVCb+trEwRk2MIsECi7NLd7WBVkM8PbH7342kjpmRNIq3YjXrIe6gUK0RVf0vwDRzqbRT0Z0I9AoxywTkNIRahX5OLmbptxzmorJWFigpNYl5XwwymYl+rI8G3u4Z1hY+gHWGMM9Mar5hVMYT+4sf93i5EtBt3s1XaoJxC4SOkvfD8Et7sj5rdfJYOUzEcTCoiGxNnJIRLfoD7ehBUPO+HsxcYr6hHh8K9GzeI2xfV5kmwYA3aqJvx6yyTiJtPr4TzoMqHxkjd30Hr5xG6y2XO5HE6P6Y/IQ0kQJjTpAEaOTeE7besQXIlWRTQE1/FjnSXCNfq+HK2Yyr1eVUK04vUK8RaGxNbERvarUgsOrsCXf11iiqeA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(261021123027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vYZpT1B5UOPZKX63ElASe630aKyMIb0iSG0T3c2DP4US5V2E4uaqphClloTm7zVsX0rviI33VZUUNUCt2GmyrU3dYfwDzZT3mIWe51bW+aYLbTUDeSi8yMxY6IwvEudYAYBXDIUdRuQaEI9qnmCbKTVMTkvOgokNy82iOzP6XoQj06gwuC9SJfsAlrCS+0xnBbmcSfqYvlQGBa828GCqOTrAFijEOjKkmUZbd2kVM8/TlKjXeGTIi9O64rk6O6E+Y/5AkodQoMCrf99wzIUaxTvidL4iiS0r6mztPn26S5COafGHdIEkb/mObiTnwPwJ3N9fhK6Ihf77Zw1B7d/NvC2uigPx7nX90/3P1txr4bZM2D1sPry2g4HWOPsBNY1/RZCttu7Ma7cfPih4UADzLBBWgH3pLCTWMzr4jPkkw9DTXXkUeAcDJD1841oZps8x
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:54:56.9968
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 638d5cfa-d8e4-4e7d-aa9d-08df508c9d14
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7877
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_075506_134471_945C2247 
X-CRM114-Status: GOOD (  15.60  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some muxes have values of their selector field that are reserved and
must not be selected, so the parent index can't always be taken as the
register value.

struct stm32_mux_cfg already has a table member that is not used by the
muxes. Use it to translate between the parent index and the value of the
selector field with clk_mux_val_to_index() and clk_mux_index_to_val(), as
the generic clk-mux does. The table must have one entry per parent. When
no table is provided, the behavior is unchanged.

A value read from the hardware that is not in the table is reported as an
out of range index, so the clock is seen as an orphan by the framework.

Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 drivers/clk/stm32/clk-stm32-core.c | 11 ++++++-----
 drivers/clk/stm32/clk-stm32-core.h |  2 +-
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/stm32/clk-stm32-core.c b/drivers/clk/stm32/clk-stm32-core.c
index edabc160a6f2..0c0a847d0e65 100644
--- a/drivers/clk/stm32/clk-stm32-core.c
+++ b/drivers/clk/stm32/clk-stm32-core.c
@@ -98,7 +98,7 @@ int stm32_rcc_init(struct device *dev, const struct of_device_id *match_data,
 	return 0;
 }
 
-static u8 stm32_mux_get_parent(void __iomem *base,
+static u8 stm32_mux_get_parent(struct clk_hw *hw, void __iomem *base,
 			       struct clk_stm32_clock_data *data,
 			       u16 mux_id)
 {
@@ -109,7 +109,7 @@ static u8 stm32_mux_get_parent(void __iomem *base,
 	val = readl(base + mux->offset) >> mux->shift;
 	val &= mask;
 
-	return val;
+	return clk_mux_val_to_index(hw, mux->table, 0, val);
 }
 
 static int stm32_mux_set_parent(void __iomem *base,
@@ -120,7 +120,7 @@ static int stm32_mux_set_parent(void __iomem *base,
 
 	u32 mask = BIT(mux->width) - 1;
 	u32 reg = readl(base + mux->offset);
-	u32 val = index << mux->shift;
+	u32 val = clk_mux_index_to_val(mux->table, 0, index) << mux->shift;
 
 	reg &= ~(mask << mux->shift);
 	reg |= val;
@@ -259,7 +259,7 @@ static u8 clk_stm32_mux_get_parent(struct clk_hw *hw)
 {
 	struct clk_stm32_mux *mux = to_clk_stm32_mux(hw);
 
-	return stm32_mux_get_parent(mux->base, mux->clock_data, mux->mux_id);
+	return stm32_mux_get_parent(hw, mux->base, mux->clock_data, mux->mux_id);
 }
 
 static int clk_stm32_mux_set_parent(struct clk_hw *hw, u8 index)
@@ -459,7 +459,8 @@ static u8 clk_stm32_composite_get_parent(struct clk_hw *hw)
 {
 	struct clk_stm32_composite *composite = to_clk_stm32_composite(hw);
 
-	return stm32_mux_get_parent(composite->base, composite->clock_data, composite->mux_id);
+	return stm32_mux_get_parent(hw, composite->base, composite->clock_data,
+				    composite->mux_id);
 }
 
 static int clk_stm32_composite_set_parent(struct clk_hw *hw, u8 index)
diff --git a/drivers/clk/stm32/clk-stm32-core.h b/drivers/clk/stm32/clk-stm32-core.h
index 4be103710e12..813d7e874f82 100644
--- a/drivers/clk/stm32/clk-stm32-core.h
+++ b/drivers/clk/stm32/clk-stm32-core.h
@@ -13,7 +13,7 @@ struct stm32_mux_cfg {
 	u8	shift;
 	u8	width;
 	u8	flags;
-	u32	*table;
+	const u32 *table;
 	u8	ready;
 };
 

-- 
2.43.0


