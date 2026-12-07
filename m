Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC3F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QPoSg9UN;
	dkim=pass (2048-bit key, unprotected) header.d=bshg.com header.i=@bshg.com header.a=rsa-sha256 header.s=selector2 header.b=lTpXbQLQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cHoLTr20TNoRgFReMzNC0oks3w6e5n9e1A1fhh36y4w=; b=QPoSg9UN/ZF/HJJriYS3nDHK+6
	g7thJJB/LNJuO0MXreO7U4kfkHVeiOCtVwWuVPqsaNy6xyvQ8zVQ6o54q0GK94cQgaggpdWRYVlo+
	gNl1mzH57M9iWlx4F2lrNLNE6kxHswUcv3LTuJzSMhgOZR9yM+uxkFr2MTks1jStAz+mmoAaDnJwt
	VzZ5ADAghaVCG+F3Lig4G5UcL4XJRqdO3i1cEkOUZWF4CgpHF3jwtf8PGjGnwMvap/yWpuwN+MgJj
	CdKSIvxZBszX06qNwVTGZpcQwL4XCOZQOm1tlZA6g2XNTM7eltnVEm5s9dUgh7bypaFXVb+6V+kRW
	Udn5mljg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYhi-00000005nPZ-2Dg3;
	Mon, 07 Dec 2026 13:24:30 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYhb-00000005nL4-2qwt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:24:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gjGRk3JgPsEgXfnO956NVz6C/lQ2OrSVXmM/C5/HyPCvDdU6MVBPNKP0QJZ8foKck0veSLNyJTguXknpcSuhoZxFajkQvJ4GXqWAd4PjwvMiuWR9xlvaGo8yKgqZSZbFvnGuKzKryF4dL54+MqToIW7k/l0fb/5wSYc4TGbJmnSVJfBB9GbB8rxmWIfrmKa2C+G1aoHAnazMTzLYAWuD1aTnThghHeUCUDyGgfE12nkAV0HNwvBJTwSGEj3q0zMHvQcKjg7kPk9TP7xIK4hf/bCxVZq/dsqcxA+lH4VDpZecvN+bp27qsZ+i+viNuGm2mmLo5cZUIJof3hS6mHyENA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cHoLTr20TNoRgFReMzNC0oks3w6e5n9e1A1fhh36y4w=;
 b=qnyCNyxIFofALcHpI7E9rpKQDOVnKIM/y52GmQ4UiYc5aFFLMAGllAivyGby57e8TEcQSv8ZhT43eeI1SmE/yPva+mARQ5OWyutS/u8oPpz0123kESM+syT4uay5fF0gRl7PvxzQNCbx+5cWqXZWOOEb30Xy7vZ0Yt5YxinkIfJBODvfaZjBkkhAKI7DqpQ3xxv7VoULek/hpplyKB5wZjNvZEFlP2cXANlH2t1ht56DvGXxcTWvqjmfhf/LAaM0k2H/sUT1QjEcKo9se/6pUIiNuOVQr6TPoUUxPVp8M97aHABI4VHC/QsKjhwFT73+R5v9bFCOm7AYfDWg/ZIFlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=kernel.org smtp.mailfrom=bshg.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=bshg.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bshg.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cHoLTr20TNoRgFReMzNC0oks3w6e5n9e1A1fhh36y4w=;
 b=lTpXbQLQlvqGlHJVs0HDKYbv+cWqE/BJJ9XwU4zvbyI4QNsMMwle8GrZad08P+KSWvzXG49cys0gxwqf3FVvU04ED4gm0PVGnMAG60xHR0qTN7aM4FcGylMsNNFlFImsGKpPZWCdijGj7Z09bOyV7BgI/UCoTbNGA/fxTTXIiNB73wRmNFKSmc5HXuKMaZe27rOtxLWQ2hwl1m0lh4/WiTQptYHbmLG5FXsrAL2MP7G4Narb0ehFzQVlD4KV3xCjiwg5daWQAymE1cUFcpCiMvZh4nWmJkI+Cu5ezCQH6u9QlCFymLb4ACOPyhNbi9XTVMx9tArX8BqAxQM4+aKSQw==
Received: from AS4P189CA0054.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:659::18)
 by GV2PR10MB9722.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:350::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:24:13 +0000
Received: from AMS1EPF00000091.eurprd05.prod.outlook.com
 (2603:10a6:20b:659:cafe::92) by AS4P189CA0054.outlook.office365.com
 (2603:10a6:20b:659::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:24:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=bshg.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=bshg.com;
Received-SPF: Pass (protection.outlook.com: domain of bshg.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 AMS1EPF00000091.mail.protection.outlook.com (10.167.242.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:24:12 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:23:52 +0100
Received: from TRTWCN12235.de.bosch.com (10.44.106.233) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:23:51 +0100
From: Waldemar Rymarkiewicz <external.Waldemar.Rymarkiewicz@bshg.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	<s.hauer@pengutronix.de>
CC: Shawn Guo <shawnguo@kernel.org>, Waldemar Rymarkiewicz
	<waldemar.rymarkiewicz@gmail.com>, <devicetree@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>, "Michael
 Trimarchi" <michael@amarulasolutions.com>
Subject: [PATCH v2 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: keep SDIO Wi-Fi powered during suspend
Date: Mon, 7 Dec 2026 14:23:10 +0100
Message-ID: <20261207132310.120964-3-external.Waldemar.Rymarkiewicz@bshg.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
References: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000091:EE_|GV2PR10MB9722:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ad15935-c960-43bb-8bf9-08df54656273
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|82310400026|376014|36860700016|7416014|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 3i8uTOolNdVYuOWVMO0ENSuzCgvzz6vxmYJeyLaIb4GsZKIybgBHgOJSY2Sy1vZc16z707A5lSV2ssu+O6cDRZq3VM/SD8W/PvhOY1iDhklObAlV9RdUtIpyW4ysIyi6ibm3JX4X5POhPcOnvKdo338oJ28/ItTFlvBdC5YUKlcJ1qg4wb4Zl7dHugC9Yh6eQqaUTSiseoSaJuOuHlKf8D0OIlQovN6XzkuUDwtXnciKi8dRjOWZ81/pttGDQKadnDKr6Ea+uvySAskTRd61p2mxbCZ4xNF0iU9QDKpgyr9BT7RKuYu++9M5FkkodUgMhFqtb80EDqxL4ZEDv1kSKFA+whZ1X1oMmX5A/0jdlQ1pAj6GKEzs203GiVcxtUQi26Y1y8mG7qx4SHyjHiTUtSHhQK6oe4g4bsWXWxWHStkivRLsYDpESl+heZzo+n8drdKNg6Rdn42PP5BpeDgwZG/QWrxNzt480T67/CaRxPsrU2SL7KD24xLDb0h1/tTKYtejyZAvv4NDBLeKvTJhbr+ZwLTr1L35rouW48udPlnMo+k4+DOrU3odISYOuaftoKXRkop7pAhMGoWjqTUHiKitNvG1FxIFs7RV+aOYpr2YgHwgNZ5B03qpRfKnPVlzWfx9vYX7lTTDs7Mtge9t5zzqtBg7kjOkY1mYZvBGWce3Ag/LMW7pUL/2EGCIlMjYYFyrnSzVEHdoA+QK4+zkJQ==
X-Forefront-Antispam-Report: CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(82310400026)(376014)(36860700016)(7416014)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: upDNvUptvOcMnShhI3ryezBGvH06B6UYjVpuwPzcH1kKEMCfIe53NI+j+YkXZPzrX7A3o0Acqq+/+sCNb1JRQeWOsYDa5JsccOLksqDc8sKnGfqCvVERhF/tUj5/ncvNZVE+F2EbXnJbY/MWqTVeqhhSjbHqo/lk+v/qtQKL/19HkqKldxvRk5ts0otIWevvaNp1jYJuTNZ+mnWP8o5ysVgm0etBqsPSUUM2fkxPjP8aWA4+yNwJw6ncmlk6XlLd/3HcmsVurjiM0BwTeI8vg5CPmO8/Kx0XZ0t6xw+i8zvbLZCNw/jCoUWipWpPpl7RWUWsox6ZlQH796xKmWiRcdR1Y8oOvUy4KJbXUg94gRVEinXQnubhnmdcNWfq/qhFSYidnkKz61GqfqauSZOWyqbDc7Ql+u0aeSPi5MI23zGxyGROg6GOmBUS9FVRtWxG
X-OriginatorOrg: bshg.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:24:12.9398
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ad15935-c960-43bb-8bf9-08df54656273
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000091.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9722
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_052423_745598_38513852 
X-CRM114-Status: UNSURE (   9.42  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Add the keep-power-in-suspend property to the usdhc2 node so the
SDIO Wi-Fi function driver can request the card to stay powered
across system suspend, which is required for WoWLAN.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Waldemar Rymarkiewicz <waldemar.rymarkiewicz@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
index 67c4f3e364eb..dee126fbf4e2 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
@@ -264,6 +264,7 @@ &usdhc2 {
 	bus-width = <4>;
 	non-removable;
 	cap-power-off-card;
+	keep-power-in-suspend;
 	status = "okay";
 
 	brcmf: wifi@1 {
-- 
2.43.0


