Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4058606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vJRiqHnn;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=tltnrWip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EcnqSnCYdRKvlJr/jcVnF49Te73LtoEyHdMHpe2wnoo=; b=vJRiqHnnV3DEb7
	K+rZuSjEWR2kpiJLc4kwVQpo1CGh02wz3MpQ+7HOK/IsCLHbovYfpd4b601oGxGJzpCKa4IWu07ZM
	oBZlSThjafrTB/VC6V/z2hMdnaycK0hThzLBqPimsj6hXtEdfW51H68/sNPe828X5iLSLqFLLRj/s
	bi+CVjpyW1tiXFzvQ1gGMuQoNxzx/389TZky6fgflyZLqtEBUCLSSt9b1TiX4WMtkABj9idYhhkR7
	dcMpZUJfAA9rx+/ISfpFurPRypjSmDxSuBlKXcOyr/azDyEJ+U/pkhxbxDUggBVkkl2vIxZbNI4fp
	jAepEHYhWcCu4wxWDrJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAyJ-0000000FVCF-3UM8;
	Thu, 03 Dec 2026 17:51:55 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAyC-0000000FV5w-1jRW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:51:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=arDGp7v3u5NVQIvnREd/ZViyql9lEGCPG+dxFs60+shvfi9+WYSxMOf1SYfs9rwuQcwbVqoVVsEqjMeuEO6n7Ob9km1KMIUVJDXh0lh3pnCsehs8+eg6njZcGkGEwEQUxxVupOHqyDln/05uPge6Ow5awxm61QOkmCyDTsvK5OzRh7GH27OhOGhT5DNCBfHBaLHLPcmHf0wSi3RVNM6KtI/KAnQxDKD8ylyIE6gNEasFc6Qs4hjMZPB5yXXPLtBt7YU3dd6IjKGGCNEXhyYucYssoXxB9ouX8lEXCyqCcIkDlcX+oSvALNjUZXKxKF0EiLDje2rH/kIMzWr45DVuVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EcnqSnCYdRKvlJr/jcVnF49Te73LtoEyHdMHpe2wnoo=;
 b=ZcMdlB2sK0XVbWZ/lDzYWAGp1UnfO/Bo9ioK8yjluO7ZL6gIFPlVpwdE9k/FgwrQuUDfTDUmH5XpcDypFR+42i30GPFsO+aKcyArAUMzRCSBVmVBm1gPIQrj6Uy0e/f9ooJdMiEZ00LL9TZsF6pYzsyRJkzAGgeOOKakgiLVd1h34dZDXfoNjZGr/crP8ErDHfckew8tq8YvPSE+f57XKEiII4jPn9a0t8bGIOmTA0zcuOBikHjH7APL1N+OEqXX+2Q6aWf2RHrAG8X87SfgPRPMAZ/OZ7JjPEPFU3u5A8pbxVc/08z88uIr2zRRTWToKvwcLZYmSwiRJNHrqrPexg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=kernel.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EcnqSnCYdRKvlJr/jcVnF49Te73LtoEyHdMHpe2wnoo=;
 b=tltnrWipgkXCv0JwdGtaJ+dezBvDVOqpY4B8ZWFUiA7rHB4EJb8uEiYIppSAISUd20kMwAyVs4e9geqWWglM/GRZ/VeL85RhfQpQWuUkJZO616oHuf6AUicgeiF7EUDZgU+dlXh8VDltEV9+sL8cWNUp5AjkOmv3y+Cp0on904XzjPfbOCvMkIJbsQ4VH0l2A5MChZIGRvKvoBqfHmDRHXLMxIyS11NCMfX77SW939XQJp/dtt0ILfYAGM0MyEWITzL+O8ikoIDs132QBTdpnBPKXUzO6y6XzxCgQs2v4nrV0CsNBM+UxwpKAzvTgcXxba/rtDTkjZ/v1N2Z4QHiOA==
Received: from DUZPR01CA0214.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::19) by AM9P195MB0807.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:1f9::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:51:41 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::a6) by DUZPR01CA0214.outlook.office365.com
 (2603:10a6:10:4b4::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:51:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 DB1PEPF000509E3.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:51:41 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 18:51:39 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Date: Thu, 3 Dec 2026 18:51:23 +0100
Subject: [PATCH v4 4/6] arm64: dts: imx95-phyflex-libra-rdk: Add M.2 Key-E
 88w8987-bt overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-wip-bhahn-imx95_upstreaming-v4-4-c5e940fb8e1a@phytec.de>
References: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
In-Reply-To: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawnguo@kernel.org>, Frank Li
	<Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
	Yannic Moog <y.moog@phytec.de>
CC: <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<upstream@lists.phytec.de>, Benjamin Hahn <B.Hahn@phytec.de>
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320290; l=1867;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=TXYBlmi/TGqQSCFg95JfphYfMb36Yv79CsXIgBFeF5k=;
 b=VTZh2g5WPFFb2V6DnvqNFykYrjPInh7crSepgMa9tchw8I9S8CdOS1JDw4tNoyZ30sPGKZvbN
 Fql5Oi+EQB9C4H/cuS/sBATF2QalYgsvxmVWWBRD2WPLJ2iB3pw+Ua4
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E3:EE_|AM9P195MB0807:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c65a640-3d2b-486a-38a2-08df51661682
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: yNNRAVXCQmQSS+eYh7x5vYh7vDCNgel/Os2PcSl57KEgItsB9rICTZG4mqd09ITpDNUp8PycrAZXiF1K2Ns/YKqybSzuPrFEZHSKYy47NIcSWUE3hfJGa0Gef/ppFiLWlMIwnSAqIor8RHa1fEZkcuGrMj2X6UqMgnV34ThEHWV5T2ea/JZH/j1OyyXY08CsjmkQc4fiUH/kSDEzun2CWYokwJXngWMMBQvkckyrl5Ij5retl8RSR3TEd+IY3w33y7BCDhlxNDXwo4Z5uZ1JkGl/xLCeqRjk7cceaK/teq5VqhNDr8oObmL1LNJUgqYRpd5s12i+bAcl9Ogv5KErGP9osFlhIC5piXRK3ksWjZ5BjLaaMBSfGXQhA+vvN8xQ2/G91M8Hve8BtoK+FAGY3Wa0ttT025O4ywRw3R/sB7Y9eKl+cf6k6eJZ0qAhazttndTSVMB7LJ17KVoH4qUysMV9vmVMe+DuPMnpf+XZ++PrO3ZsalaYMDadmchYf8k2ZIPuyg95GuFK3qdhyLclbeq19l9GStAKHBRofDwcpMyPO1+xh1XTyHvKUdgjBfpClbkidz0fvt0IIMCtCscFeX9orHrTae2xtwd9SjZopL9wRt3EMlIgh16nCWpsrAoz43zkG2J3jJaL4Ig2XMH5YIgaKCxnL9ZtANGtuVKpC36in5VJJXoDNX4kkJtK49McjfJCLtPuHhnSK/CTM9kvQw==
X-Forefront-Antispam-Report: CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /+d9sW4PO/+wAgTQWkAODVjYNliwuaLUPUg5j8Y31ImSzlLJh+2Y6V3rW1b0/hMpq3MIHKhHvZ6OjxJk1nMBIYdPIJVQl+dNJMD4GeIiM7CSX03L0Wd85MM8iE06LeVZCqceQeNXBt8o6iZ5ZtZAEc8VwjTxzQjf8vonPFPmfxLOiLvG04LuUqBP9ta49/z+C+uAskpbs0g7vGk7jInQuPaBy48xY+E3vqBRD+cM9yE5KTfR+yr/8pFJ71gaFMleAr8qpS5W3Y0cai7K2HyDoJsWLYNkns3wPBmdPeFrmbBBuQgMMcfDDd86RzhjS71Cfg1LOxv2Hw7L29b+oct0FIupzCqQctnn+Y3uOeXc8u3GthefVlJw1MTChxcnmMC81LmmlWadpnKWWFV/uJc0gvEa+CDHWlJeEfsuFHYHSK3qajWxFixLZzQeOYMusPiu
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:51:41.5325
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c65a640-3d2b-486a-38a2-08df51661682
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P195MB0807
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095148_530291_8D8AA443 
X-CRM114-Status: GOOD (  11.01  )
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

Add overlays for M.2 Key-E WIFI/BT cards that need the nxp,88w8987-bt
compatible in devicetree (tested on IW611/IW612).

Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
 arch/arm64/boot/dts/freescale/Makefile                  |  4 ++++
 .../imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso      | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index 999daa0dbf1c..fe8210676c4c 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -1135,9 +1135,13 @@ dtb-$(CONFIG_ARCH_MXC) += imx95-libra-rdk-fpsc.dtb
 imx95-phyflex-fpsc-g-som-temperature-dtbs := \
 			  imx95-phyflex-libra-rdk.dtb \
 			  imx95-phyflex-fpsc-g-som-temperature.dtbo
+imx95-phyflex-libra-rdk-bluetooth-88w8987-dtbs := \
+			  imx95-phyflex-libra-rdk.dtb \
+			  imx95-phyflex-libra-rdk-bluetooth-88w8987.dtbo
 
 dtb-$(CONFIG_ARCH_MXC) += imx95-phyflex-libra-rdk.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx95-phyflex-fpsc-g-som-temperature.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx95-phyflex-libra-rdk-bluetooth-88w8987.dtb
 
 dtb-$(CONFIG_ARCH_MXC) += imx95-19x19-verdin-evk.dtb
 
diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso
new file mode 100644
index 000000000000..74d13b45b370
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * Copyright (C) 2026 PHYTEC Messtechnik GmbH
+ */
+/dts-v1/;
+/plugin/;
+
+&lpuart8 {
+	bluetooth {
+		compatible = "nxp,88w8987-bt";
+		fw-init-baudrate = <115200>;
+	};
+};
+
+&uart1_bt_rs_mux {
+	idle-state = <1>;
+};

-- 
2.53.0


