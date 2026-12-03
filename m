Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8FA606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Y32OGvz;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=n9XX0JdP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BCdjgplvnntCIMleqKrXPVMBA0+gSJgEFo/7Vd6AFzI=; b=1Y32OGvz77QV7x
	TfVd/VdHphtttoVj5HTb8LStt16domB4HvWxhjfejY5SNw3bHQ8F2FdfBt8bxTcysQSSjWQYLCk7w
	P9hdG0e++1YZPN5KJ7HiaVE+ii1LIlC0eU0jhFGUcs2OByxPxyUVOtgENgcn94vJ9rL24XuFeHPeL
	wpJs3nJwnlvB27o56w+lbZd3I+u3uBJoC/V768wxAoqRj45dxwpuFgQS28TzCw31jL3Yrze58S/y0
	vpBHRg6+rMRtbUDbuD6XE4eXrQTy7smsPJeYH5n0lrlZ4QfRQRszkOGQ2DGC+2iW83B6wwNaNbS1P
	Oa8SxR2V4VqKkAVuMnNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAyF-0000000FV8q-2ocL;
	Thu, 03 Dec 2026 17:51:51 +0000
Received: from mail-westeuropeazon11021074.outbound.protection.outlook.com ([52.101.70.74] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAyC-0000000FV5P-1SkJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:51:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tLZTi6iPPmf3EiMBC9a3HdTwFtTD9eA2zzJfRd4D3WEgzG+JDMVlQal8vdGNQnBlP7BLFuaigzkqPaPXHzQNMK7T7aA4ZXxvzoy0n8qcKOOFNRRQFJh+MXsmL/ozTYvsNlzPg21IlngVeWPwTFU4MnRNkIN3hV3usjTfEMUV710ukl2bTFuBEyyWFX2J/KLDcRYLD5UlsB23Rj9Cjd3R5Mo+iTQaQkIdrz2EwapLe65Xx9MgzYExmLsd0CEiG66H21iVOW2xWD8PGPraH6IdSRadD5AlHNQKE92/ad1jwlc8FP4LWXoLdPPDSXz01etjdn7uKScbw1JQFDXyi+S48A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BCdjgplvnntCIMleqKrXPVMBA0+gSJgEFo/7Vd6AFzI=;
 b=v9WENN2n9rGekw/q/I7K/LQ1ovl1J6gWSPDVK3j9WNjgiUkh4JlVlmfBMkiEaNoAD67tcKIM5EDPYNu2HBwrRyxOG6X89plkaepxWCmSSboBhv/MYjiWq1etQ7QjXQYUPhBzm8keJW9JHu0AuOCQKAbM1YSFwhFTJxBd43VIpB5+wiCqcgQQh1gv5LfOneKlegJ6WUTmbobz6HJOoZgLuxICRWH2JKURMcm4RveMylJnyYNrRB80v5VjUfmpJthqKm8tCOeCKyHdJj83m65dzbsO/wVeThYwbJ4GvBrluuNFZIyKqW63xUsBEG3DO/looqJZdK5uADwnTET0kmh4GQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 91.26.50.189) smtp.rcpttodomain=kernel.org smtp.mailfrom=phytec.de;
 dmarc=fail (p=quarantine sp=quarantine pct=100) action=quarantine
 header.from=phytec.de; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BCdjgplvnntCIMleqKrXPVMBA0+gSJgEFo/7Vd6AFzI=;
 b=n9XX0JdPekOTtQFL3M64hEl5xBkcvAH03ZtaMAOVtHpXpBKTV1bhoVrzbsY5T1LTuFXRkIurILQE0l2ClO5zPo6J8eDuMWsmPI02kQOqz69vMuM98eZxOHDvNomd9MxVIecWUD4ClRc+p8/HiYWxYu48DfdTP1LywG6OWNAn92zZqxrfqJB3YvRiuTUkj/0ybQp+tAi0rvkIgKRIQ5BXBa84/GR3c59Yrt3WlSPZP+QvvJTk09WNw8s0l/NMG3fV09aEW7ZZ5Dzu8Y6rx6Vz7hGOuPIaii4URRmFF5NijFwZBm87/3/WjAF58nYuuL6OJsJFYWYX0yKT7UfgLz2Y6w==
Received: from DUZPR01CA0217.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::11) by AM9P195MB0919.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fa::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:51:41 +0000
Received: from DB1PEPF000509E3.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::2d) by DUZPR01CA0217.outlook.office365.com
 (2603:10a6:10:4b4::11) with Microsoft SMTP Server (version=TLS1_3,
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
 2026 18:51:38 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Date: Thu, 3 Dec 2026 18:51:22 +0100
Subject: [PATCH v4 3/6] arm64: dts: imx95-phyflex-fpsc-g-som: Add temp
 sensor overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-wip-bhahn-imx95_upstreaming-v4-3-c5e940fb8e1a@phytec.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320290; l=1783;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=jLpMz6a+C95A1GqF/LIyoYvyTXsz02i9Sxy9ooGwPs0=;
 b=vgNr69R0G6wj76nt2j66huTyK36KnQOT/hJSdv0SG1j+xZvms5EMVcJy9SCCQ+k3uwvyDDZgS
 26vifCeA977Ck1FfgYFvXhmo427ETLAJgEzD8AjaAw6A/5ydSqF/Q9f
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E3:EE_|AM9P195MB0919:EE_
X-MS-Office365-Filtering-Correlation-Id: bcc3197b-2b97-4a20-1dec-08df51661640
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: bRIzap+zZg6nsIKeHbS5u6yI+66JmfyQ38k0VoqHG5fUuKeaLwuES/22K852dEYsmPltGpgCRFHoswjjae4/nJ+TuLig9zA/3jrHPO2i/G4YXAUT5XfqT7RJKvnmfBmrpFp23yDl0l4kQTtPphQdIVrrFZfkLJAjlrJBH+GwG6rqlp3OihK8S214rED37WMGtGXm0Xc1nItFOkIi53TjaLnU9i4eZfCmnn7usruEBtaKrooesWConzP6pm/ZdJw2VGWmWIuwtPFwm0DpD1cB1S9493bSNiGw6p8qevaef3wG3PIzQC85UZWOLPpnvfihs+PMhUUJSlqKiw9ggnnC2glghqfF8IQDVB0DpQZAhkvuAmHqoNmfPkEBPnJJlSvxbMAFr2sX4TdwkM/adzWPLSyXjh4EA/EV4TrZUIlCoMOS2+MMbpQKgIK9eeOnwkmK1rjy4k4C3VieIe0bRJrQFDjssLEUSEu+650dwwlKHPDbTlFx1kxjZALM06pATgJOx4ikxkgoIPq1Ry4CRsS10HYMnO3+4BxTzy5Bqxmtr6aLjXXoFZvo9gejfeDA7/lOi4w8UhynobK9TZcrf2R13LW4GcY/hx4cEKBKrHI/VPNaSfQWn9FDLDHAVLjd3wm+eUvqbWUVgL0OWlOMCcdNGvZcmmxG6ww3EqHL/RuSprJ+aOVJeSEBmHLmV8xthydB0ev6haGB6qy43uQ79EuVSQ==
X-Forefront-Antispam-Report: CIP:91.26.50.189;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:Postix.phytec.de;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Lex0/C7ew1VglugD9JTe345Jf6Pa09al53zQ/71qwKGr8RDJfMhvQ6kNTPTl3NaecmHfs6gv7CA4f7OxbYaFJlENLniAWyTvbdt3zJud6bIAIX6Gdx50Gq5/TsaCaxRLKmH5/GQu8cvl5S/KbSue0q0iXpPHB//UYT7eibh+tbs9cziWMId6RP03XJmr+s/hGIINA9oI58H/rKlAGcF50tyqOvf5DmoyMU8plhBhuACS38/FCZ537XlefdLc/kezLjUEbC2KIYMNog1pLvNfzYOupw83q5BsFVqqHUs506UCq0NYETc7TPXB/OfEsV8ea8rzT3kkJNqY8pOsGi/P5aUnREPD57tOFpCaIpLUZ5rpDuAC9mTwanIebNh+rQf+x5/V3m8hvI5WknkZNH7mnzXmbC+NZo1OTTknkt/+adqp576a3fB5IS+9CWabR91X
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:51:41.0977
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bcc3197b-2b97-4a20-1dec-08df51661640
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29;Ip=[91.26.50.189];Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E3.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P195MB0919
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095148_402023_73206E1D 
X-CRM114-Status: GOOD (  11.86  )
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

Add overlay for SoM temperature sensors. They are optional and will not
be populated on every SoM.

Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
 arch/arm64/boot/dts/freescale/Makefile             |  5 +++++
 .../imx95-phyflex-fpsc-g-som-temperature.dtso      | 23 ++++++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index 5237daaae1f0..999daa0dbf1c 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -1132,7 +1132,12 @@ imx95-19x19-evk-pcie1-ep-dtbs += imx95-19x19-evk.dtb imx-pcie1-ep.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx95-19x19-evk-pcie0-ep.dtb imx95-19x19-evk-pcie1-ep.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx95-libra-rdk-fpsc.dtb
 
+imx95-phyflex-fpsc-g-som-temperature-dtbs := \
+			  imx95-phyflex-libra-rdk.dtb \
+			  imx95-phyflex-fpsc-g-som-temperature.dtbo
+
 dtb-$(CONFIG_ARCH_MXC) += imx95-phyflex-libra-rdk.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx95-phyflex-fpsc-g-som-temperature.dtb
 
 dtb-$(CONFIG_ARCH_MXC) += imx95-19x19-verdin-evk.dtb
 
diff --git a/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som-temperature.dtso b/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som-temperature.dtso
new file mode 100644
index 000000000000..84afe1ff9f06
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som-temperature.dtso
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (C) 2026 PHYTEC Messtechnik GmbH
+ */
+
+/dts-v1/;
+/plugin/;
+
+&dram_sense {
+	status = "okay";
+};
+
+&emmc_sense {
+	status = "okay";
+};
+
+&ethphy_sense {
+	status = "okay";
+};
+
+&pmic_sense {
+	status = "okay";
+};

-- 
2.53.0


