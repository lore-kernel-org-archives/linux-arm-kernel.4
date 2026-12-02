Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DAA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tzuNKwNt;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=c9+cHDDS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cx4DFVon5v1wL8qeJKRAwklxvPsQc3JenDWuO0Fh/BE=; b=tzuNKwNtcxXJYvnYLDSAAyZUe4
	jMIpSkj7/gsKI478QKpjNzReKNKVxyGbToytFfds6yJAFAhROflCt+BEjLDPNTr5/8FjFV15lT4RB
	5tkC6ActZaXSikqu4KmlpDWp6SzIVvF5XNt+WISuseHEQtHodQUVwRsozl8crRX9RGDWicJGJuJaQ
	jKlQKqpfUh0zC8vC49gBn1or2+F2qfb5ChCZepQwq5xjDid71/Pzwad/7XF+f4Z4nDWJj/l3YkWzp
	Yv1ZPNOCXKse8AgGMgI56mJJVCeT5Lyi+MKy5cB68uh0EiFS54swn1qBqxfMgLbLSuL26wDMvKBub
	CYbVrFPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmfu-0000000C2gD-04P1;
	Wed, 02 Dec 2026 15:55:18 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmfk-0000000C2ef-2QEO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:55:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dzep65vAZVtVgAeDrL5Nj7XVla9tvngRhsGp389yyBegOv+azf5/Ti9WyEMafMFHfNsod6f2h/uOga+wHfB5oZR9eysm6y6V78o5UjtGL4ZJHcwDNiNxMXZTfHa7lv3YiUsZnJkrh2jz3dIN9gRRhSwV73ZbPwolbJjfIU9LzLYFa6gHwGvn7/B4rv/OiUhir+TzwDRnIpxkCtOsjQGA2RVZFgK+LlIzkSoDhJaqBVB59amAK3c+CXKJyJ9kZxqlUG0uXD0uW7PuWQ5qPhTE5JyXWeosQhNnGfnokDq9YlxUayD7jREHXb5NIjffwXvHRx0IKCSdUVexsL7gVoxFdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cx4DFVon5v1wL8qeJKRAwklxvPsQc3JenDWuO0Fh/BE=;
 b=SR9p/Rxhn1jTg60YIbT5Xhq9QN9ncxQSLb1VUrhDl4jcUNy1zhszqN5fcTIxKTUqmznkTapRF5+l9To5ba3gBWJ/wLJgg1SjnHzFLv0X+s4PREboPauC1GaPUJaiAPFRINVtAUIgKRqVpgGDaCGUqmrN3/5Wdd8pIO0Q0U7na1JDci9aPIsr5zYa0B/7GolboI36tWtXAzQpM8AzpM6GnCcV43bDsYmLIZI6wApWT5q60jd/7KflNX8DYAlsIl1WcvKkZ5xCYlE1xVSumxpHKpG85ieAulbGfDwtzYwFj3P81ILGzy3NGifY2GSGYCt6i4QMYloWIAnohTekNd3qSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cx4DFVon5v1wL8qeJKRAwklxvPsQc3JenDWuO0Fh/BE=;
 b=c9+cHDDSZx7UIqL/EboVls0eJ3/mEoZn80sV5hsFD4ZLp3+MvY1vx1Z7g2NIpp4FLU/nSkmN2wWmUHdeAmNmHr2EZs+KbKroyE9okIXaKCFklTlvlOs7sElryc27vibRset6T7gcrAJN5qo3D1n+9ofVA0PVgkyyRUF0fCqMi5CAHR30bp/ZI8v6OOYZKUREhcwPGZ+YM7wYhmLmmPwbA1vQ2zy+vxjx1s+ag1Xk4xIuinmO07Jt09P4CGlRy0tqoY5LohK6G/KFYnnU9FdS0ooqm9xHflj1WccPIW5UsC5r5U7Z3iYovuFV1RfaQXyoHof9Ir7a0OsMoKwJid2XOw==
Received: from AS9PR05CA0307.eurprd05.prod.outlook.com (2603:10a6:20b:491::31)
 by AM7PR10MB3733.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:10c::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Wed, 2 Dec 2026
 15:55:02 +0000
Received: from DB3PEPF00008859.eurprd02.prod.outlook.com
 (2603:10a6:20b:491:cafe::12) by AS9PR05CA0307.outlook.office365.com
 (2603:10a6:20b:491::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 15:55:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF00008859.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:55:01 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:55:49 +0100
Received: from localhost (10.252.9.7) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:54:42 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Subject: [PATCH v2 0/2] clk: stm32mp13: remove LSE from the RNG1 kernel
 clock sources
Date: Wed, 2 Dec 2026 16:54:23 +0100
Message-ID: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAC8/EGsC/2WNQQ6CMBBFr0JmbUmnxIKuuIchxNYpNAolHSQaw
 t2tuHT5XvLfX4EpemI4ZytEWjz7MCZQhwxsfx07Ev6WGJRUGiVq8Zy4HSYsWvu4t3HshCON2hR
 lZYyFNJsiOf/ak5cmce95DvG9Pyz4tb8YqvI/tqCQotKGXGXl0dKpdoE55zm3YYBm27YPFZcsC
 rIAAAA=
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>
CC: <linux-clk@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226881; l=2142;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=CSEag2T5tFUl7ACk/kvgHYCeKxb1n6o2q1wZTgB4I1E=;
 b=edut8jdUZrNGpeMMbQyvFLuKtqrlaByarr4KjmjW+AqFKqLCpUuZKsj//aYsla2XuXimMfrMM
 JhlEc6LNR6EDfsStkn3yz1LFRUTVNu/QRruUIdg1sumeQYIyA87vvtA
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF00008859:EE_|AM7PR10MB3733:EE_
X-MS-Office365-Filtering-Correlation-Id: afa6be0d-25a3-4620-983a-08df508c9fe2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|11063799006|6133799003|261009223027099003|18002099003|3023799007|13003099007|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: bq/HUv26G4SbVH5BYYlhc14Y3e0ppxDXPHm4oRK43AAmXSuai+7XrmzYkYPjBvtA3R1+xcc+XUcTJWbIMV2n0rRC8g5sX++wehFJinmXqDk1pHOcvuqd0y0PyQ6/gjiWqVqfwrRPru0cd9ZqGoKFFgMmsfe155sO9Us21ul9PKUCmRtXsYrNwm9LNjC8wvXfAsdej2wJvCgIYT7FPPgKoPUNJD1O0GpT9QLkBadmgMDBRLklaJlKJPm+VM45x8idSSU2WNTJebkULXDScMRMxGL/FwdDnkblFYmPvrjW/3spb9VC+hg5AJn898BoC637xk2MgzeVm5Ri6fyNEVDSioUPAhQ51N/OJzVE24DfbPTA39QJqmix5aYPSXqkmse+vX383ZC40pGQmrmGxQw4tG4ee3Mpzzr0RPHPmIHacnU3lk+NBg+x+mq7uS/cADkPkUcazTzcEoe1GzdGgghPlmZrubPOtgItIwtpJpAf51LiPWQA+G4aivU4QWOBhgMPFnQm4nLeudgSQL5HcQ8liGC8CcsCKSnvZ2ZOoqPncoCwV1JN+LPvUnZ2BNXHwpHUeWDqeWGgWtQ9GLwd/UEyWCrkvEw+eshVcqcBmkBai+0WSemt4qbs15TijFeo1radYbxX9trJ7KYeBqV8s5lGN+M2M649voqp903wMc7i3C8=
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WZDAhrec7cLanTcQ7AxMWoV3dl3JFDCvX5B539WY6iEprt8TeIJzCn8R5HYolero5IGqBhFSuT1TpPgLu0Cfobyade9SOPrEYgVGRDnvdHzq80DTdNRTVhqezBY80SrazLEK8HnQ29eVNBcl+6QxsVwxgA3vxkb2T0b6nbVrYkOlaUhKpKTbZyNRpkJGBFGaj8x2mBKwhrZ9WJ5QIBTqYMYwapBNunnQ9eWMp8zxpJhFYsfW12ln8C1krnHRFxaAnppPOUMw0FpyrMyygYz8WaRGW/+m9qpgdzg/TwrFoO25CKF8YAJIwl/2vRKrXlKwVjjj47ujBKgqiCYgeGeCSHMqdzwumhda08Uh3HLZpVjCdb2YriQJSzlcfx2yMXTGGhR02DqTAb7/yK+AUGzxO09wI56TkhJ5XZset8f87i00ZLsx4Dx8O5U+CgZO4Z4L
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:55:01.6889
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: afa6be0d-25a3-4620-983a-08df508c9fe2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF00008859.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3733
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_075509_700759_6C1B3BCE 
X-CRM114-Status: GOOD (  12.24  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On STM32MP13 silicon cut 1.1, the value 0b10 of the RNG1SRC field of
RCC_RNG1CKSELR is reserved: LSE can no longer be selected as the RNG1
kernel clock source.

The clock framework assumes that the parent index is the value of the
mux selector field, so the LSE entry can't simply be dropped from the
parent list: ck_lsi, which is encoded as 0b11, would then end up at
index 2 and the driver would write the reserved value 0b10 to select it.

This series therefore:
 - makes use of the (so far unused) "table" member of struct
   stm32_mux_cfg to translate between the parent index and the value of
   the selector field, as the generic clk-mux does. Muxes without a
   table are not affected;
 - removes ck_lse from the parents of rng1_k and describes the remaining
   ones (ck_csi, pll4_r, ck_lsi) with a table { 0, 1, 3 }.

If the hardware reports a value that is not in the table (e.g. LSE left
selected by an earlier boot stage), the clock is reported as an orphan
instead of being given a wrong parent.

rng1_k is not registered when RNG1 is secured (RNG1SECF set), for
instance when OP-TEE owns the RNG, so the series only matters for
configurations where Linux owns RNG1.

No in-tree device tree selects LSE as the parent of RNG1_K.

---
Changes in v2:
- Use clk_mux_val_to_index() and clk_mux_index_to_val() to translate
  between the parent index and the register value (Brian)
- Drop the num_table field and its -EINVAL check in set_parent (Brian)
- Link to v1: https://lore.kernel.org/r/20261127-ups_mp13_clk_rng-v1-0-86bef8c05ce9@foss.st.com

---
Gabriel Fernandez (2):
      clk: stm32: add support for a parent table in the muxes
      clk: stm32mp13: remove LSE from the RNG1 clock sources

 drivers/clk/stm32/clk-stm32-core.c | 11 ++++++-----
 drivers/clk/stm32/clk-stm32-core.h |  2 +-
 drivers/clk/stm32/clk-stm32mp13.c  | 17 ++++++++++++-----
 3 files changed, 19 insertions(+), 11 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261016-ups_mp13_clk_rng-fe616b378bbc

Best regards,
-- 
Gabriel Fernandez <gabriel.fernandez@foss.st.com>


