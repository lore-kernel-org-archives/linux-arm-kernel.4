Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D2C606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CQ/zSMs3;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=c9eHLp/R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C5VXzf4Wa1lhX2ksPd9/hpcbYb6TN8p+z49lAEiFxys=; b=CQ/zSMs3FprSOS
	Gf15EQAyURCXg5TcPjPzgUYSILThvYEwdGY3C0E39YUaPmC+1JrwiL0D2M+0LlA9jj9OISN+kbmUh
	c7kwH3X/OtHUf4NrMvyUE8DY/2A6Zlzq8HqQpKqAARyiwKqlEi1aRQIBWmQHT54D0oQha21OWmYB1
	K1dTf3XOF/y1X/V2tLEAv90datwifhhJcNfxDT2RkR14dX/QKzPLujDvFCdOw+V5Z7eYV21PLxQwH
	R/d3q+4sMIWRLFfq6pictu+O2BQIOcfcuQMBfWbbNLVu87EVoNruM17MTKMp6lQhJT0h5QWwFuqmz
	r0HKsDtTKpAlToS+QwuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavxN-00000009BzS-2sbT;
	Tue, 08 Dec 2026 14:14:13 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavwy-00000009BiJ-050Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:13:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WdRzzT4lTnd6j02ZJZYfOLMEZtoc+O73l3URAnXwYA/+W3tjnNSON5i4nVIRqmYPNVImnRpfYb+kpv81U6SfaKWpFORiO+u/d0aWkt/d1ZtyfFGnnoAZ/ANe/UjVVl7cNnHY9wU03TeSk1zDMEiFxdEM6jLaptK8N4s1Bt5lP7wTR1Wb2BAwbW4zy/XFLD5GmcukkH3f5MNFVWFhPB9nyAhjtIXncuvtU3YDQ60TDcXpPDYktoATO1lNhG11nD5+BQhc12Q6DTF+wMyVGxI1uM3RuHDkzwU5o+Bha4bDwW6cD2ay/BshBsb5Mr7KTKU/ZTxu8PrMMJ+ZGLJf6PTy4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5VXzf4Wa1lhX2ksPd9/hpcbYb6TN8p+z49lAEiFxys=;
 b=G1zBWndKZLJAq9VWk/DsXFjYYniZgz5V7TedrPvPnQpaN8+P5RT0T4VPR2WZx2vcMzLEDDBOgO7FhphI4zxtll6kWv0s61jI6pmYITfdsH3QbJxNMHs0vHcADQkL6hiViafeUHo8UOyumKS3DiFaWRhD3tU29A70xLqtgGBcSpd/lt8A7QbM8HUKbM+SlyCj97Qs0n8Hq/QFO5txTnJOgglf2JTBQOcrG6RVks/cgSpz8PiJxn6BH1r9YibUk97ZBG7xpJ7ggXiZ1konOvO4cG6kADHmOF7OdlQICXRIdxVV9V4778VHg8SE9CUbXFyo8unNQzo/52xbh9Zd47VZtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C5VXzf4Wa1lhX2ksPd9/hpcbYb6TN8p+z49lAEiFxys=;
 b=c9eHLp/RWn9RA3LFfE/NfbQ+vFy4WCx87iYkz1YCHJa9KKRoWHejnPi2vT6WYOnevY/SpymHSE8VwSjhmZYuzg5oSQ4TO1ECfQfzmRlYmFZBVhSc0klkvGOvTxQOZ6yROto2HvyW6xkEQx0rYyTEFDSC81ikrwS9aW7W1W6emuDTiuKCE94y+ALTIG7ycVfy5zf12ognxFBmNRbnO1J/hCtzVEJkVsC1B1RkdRa/f9vpgc77ngkhHUNHAxS1UksPwOUVT9HA8wk9x3zJLVDVgrAWYpkmT2HWdBFqhwbhhFfpTtnM9yT5paCzKwmLnRNEKAui+c+PtWnMT8ig8cuCdQ==
Received: from AM6PR10CA0096.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:89::32)
 by PAWPR10MB791956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:4c7::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:35 +0000
Received: from AMS1EPF0000009D.eurprd02.prod.outlook.com
 (2603:10a6:209:89:cafe::2b) by AM6PR10CA0096.outlook.office365.com
 (2603:10a6:209:89::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF0000009D.mail.protection.outlook.com (10.167.242.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:33 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:43 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:33 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:27 +0100
Subject: [PATCH v7 09/10] ARM: multi_v7_defconfig: Enable NVMEM_STM32_TAMP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-upstream_nvram_reworked-v7-9-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
In-Reply-To: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>, Srinivas Kandagatla
	<srini@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: Simeon Marijon <simeon.marijon@foss.st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009D:EE_|PAWPR10MB791956:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dba1646-ecf6-4e69-e20b-08df553571be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|7416014|376014|1800799024|36860700016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: jdDCMfL01cJ3as5KhXotxg4U9mur45VdNDhlOO4DFrLc8+HyVgy0OApoT1uupgLOhbGw/bfMj8JCaHYWVotb2RXFnQlJ9znF2td/F2Bz2ApN8rF5Qlz3y7blkLH4xIdUM4GDOUplww90a6hy68Y8AoYOJZGgvzwPu/MDsjktSWQd2yWaxWPzSmI8KeIoWdMDMkNb8y8xpS7Iyv5Tz+1RkunzHPfrYbaf9WGg5zbHDUqe8ShAuvfjSDf0PWa5xYBp3QpudinA8WKUM9cZtpAAM4lwLjxtVGdFzs0GXvP7C0+7s5chIKRCWCFFCHfRS5YbH7k4zqiTh6dKm+Ay42uHxYspiudQxQ5QWUpLCRpiCZemUkwPkvXceexn9GnB8GJ4RWlIawTQITumEcxhvoadGaleBFY+a7iQYevn0lVP4/0qrQVimQS2+J97iVPTuBXKPTWMhxqwyaeNu60vgh7WbhNA1vblvR7wi4u8NY4OQZQlAutBDHZpjpbl3V1TugVj9yOBVzBING13zTp9cTbzIGwSsCCEFBB/vlJ8f0/30UKb/Kfn9UZQuU3sSro3STyTD4wH8P1WlxNsgQT1VJooTm7dsLEwhfNBLPE8gN2l3729LgAo2ULnKQvl78KPQGNzSS+AIyX/JoIoxgtEsKgLGP4AhVi9LSREewdt1pivs6/MCDWJLtg5ismJDUdxVjs3hwr6wkThaQMA3CMjB+XtsQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(7416014)(376014)(1800799024)(36860700016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: W9SdgoZiE2iZls6rpiS09p1dMdTGw3bIPJYEitC9NvsNO0Jk2xBBMZ7ZDGLY4ED8gVc5DSyNWynXlzYNl2fTWlfskKVoDDWB1cGlG45mpj7FEJn12Dojh5cLsxVKUNP3ghqG3NiKkumn/oJnQFkQg4PZ1xoL3RewsNRHOeNz1Iuo8ZhJyvRLSF54BD7xdyjtRTbA1u2LQvbvBSWT4W9txfu1Veml6V8Lazpwl1xcT0NgmKT/wC+yDOpQf14gjgLedypNYrRNmJ/HziaOyQspI7UdClky8uJibp1SwWbN5MXW6qsd2AWoFZ3Q1T4goO/4wBtOUcSXntuMRZIgTL8sK5nurVRM0S6AwQfPVTjArH1YP7toQ0DLfCRc6S6+8n44jsBZcx5tLGYJX1S7TKI+Yq7LcTMuJBy+hZr69/cvCeRobTrSeMauoW+nqnh6j0cg
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:33.9074
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dba1646-ecf6-4e69-e20b-08df553571be
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000009D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB791956
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_061348_108033_2A410217 
X-CRM114-Status: UNSURE (   7.09  )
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

Enable stm32-tamp-nvram driver as module in multi_v7_defconfig.
This driver is needed on STM32MP1 platforms to get access
to TAMP backup registers.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm/configs/multi_v7_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01c..5dce10ccbfc0 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -1260,6 +1260,7 @@ CONFIG_NVMEM_QCOM_QFPROM=y
 CONFIG_NVMEM_RMEM=m
 CONFIG_NVMEM_ROCKCHIP_EFUSE=m
 CONFIG_NVMEM_STM32_ROMEM=m
+CONFIG_NVMEM_STM32_TAMP=m
 CONFIG_NVMEM_SUNXI_SID=y
 CONFIG_NVMEM_VF610_OCOTP=y
 CONFIG_FSI=m

-- 
2.43.0


