Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0BC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PDbbeMEu;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=ijIMpiEn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mKI6vBjYNqsxlf7UT7JAk6Dm5YIEf00FAkKJsGmQJG0=; b=PDbbeMEunoghmy
	Jeb4epTD4ZszBopXcv3OLEMHFFl0H1WOAbeQNRcsbtnHskdR0PYmnr8xDlZVEE6sHBczuRUEWlFT9
	efJFsFExYTQ2BhbJDEYlqPU+VY+H+3Vu90UKWYdbFZkt5ZUqRS+RNFH3YwTwWfcB3GyW1B43ePR2p
	6ZEPaD45cD3TDwDyd4YY57WOG9oKqqga9ejzKMB26tIghCxBDNKIFGEnR5f9wwxtqMKlO5W5oEd4r
	EnKTou4adbKX0YmeDNfsaFzvYWKvGp7blre38xYWtNJ0Tdpp8+MNj91Jw3/7nFwSRoiQphjhXP1bK
	DcSc/0ss/pCHD7pCD/vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85v-00000001vPl-30Uz;
	Mon, 28 Dec 2026 10:36:47 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85p-00000001vJD-3nME
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:36:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XZokNQu63tg/KRxqvFjAGKqDp+msygbyV0FOpsISdsthUAt66MAiY+obT1zCxpXa0XNifduXnobf1iYnSysmr7yq5vTSzUOqH0fs+MuC/rgKtX6o9qZeva8uRZKlRgG+vh0d161dl0d0//aFkvl0IPNgy/CynYNsLWI71OO8itnUmc3ryS29MQ5TXyN8qFe+ieZ5bBMt+1dHx14lgH0jVBjJMBxxgAYzbG3LQLTaJvM4wYh/4dgjrROSFGfqtv926exLRrNVOBR3m4tb4p1gkRn1wAIKHJRUFGMEoQUVSUE4TLa9Pk3JKVOA9uyCF6PLvrrNXmEgNg2IMjvn6YG6Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mKI6vBjYNqsxlf7UT7JAk6Dm5YIEf00FAkKJsGmQJG0=;
 b=aCKQXVGsVU8ohD4f6h3gIzU5d9Vy26Z9H4tLzyON7UxZquCuwGDBvPWtKvzb6W2cwhi5yeMeR/rdFa4G8Urf4Jj24qNQCvyFAkBN7jCbaz5C7q+owYAbWWu8xyVM3EtrSX4MiZJpUG4gpU5oMsEfMsRH74ub/t3/2OJ0MAqn9DJfGAM7DDlOtUepKRFT+9qJ1gdfbS5AN7SzJQTEbG8gpgooS3x9Yd7ZGSrSvL7gdjLRdksvotOAmXPuXvo7SavgNAmDWir0tOCQPUWhTC5wylrQlVUKTSVXbkdSteBFoi41WgwwaAVMJbfSg8orj0ExrcggG/C0z1jnvbDi+ZqJqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mKI6vBjYNqsxlf7UT7JAk6Dm5YIEf00FAkKJsGmQJG0=;
 b=ijIMpiEnusM6DDP98qJ9iw07SFXWOwmyrqewjzFMU1YckKssXkNDVNN/fIjfsPREGsDl7GR/4gJGyWUYhlrMnOtwelrcZJYckZlQfjVcd2x6D21R+yroYiVswGPWvRpTC6+LyLGlCnut1EDEtjFWhIhFOr3GJOPQSqbywZhL5D8=
Received: from VE1PR03CA0025.eurprd03.prod.outlook.com (2603:10a6:803:118::29)
 by AS4PR02MB8406.eurprd02.prod.outlook.com (2603:10a6:20b:519::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:36:37 +0000
Received: from MI3PEPF00008499.eurprd03.prod.outlook.com
 (2603:10a6:803:118:cafe::4d) by VE1PR03CA0025.outlook.office365.com
 (2603:10a6:803:118::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:36:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF00008499.mail.protection.outlook.com (10.167.240.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Mon, 28 Dec 2026 10:36:37 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 11:36:35 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 11:36:35 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 2DA272DB1;
	Mon, 28 Dec 2026 11:36:35 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 20FED305C428; Mon, 28 Dec 2026 11:36:35 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Date: Mon, 28 Dec 2026 11:35:57 +0100
Subject: [PATCH v2 3/3] arm64: axis: artpec8: Add watchdog and pmu nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261228-artpec8-wdt-update-v2-3-d3f7a5e7e43f@axis.com>
References: <20261228-artpec8-wdt-update-v2-0-d3f7a5e7e43f@axis.com>
In-Reply-To: <20261228-artpec8-wdt-update-v2-0-d3f7a5e7e43f@axis.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
	<linux@roeck-us.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, "Jesper
 Nilsson" <jesper.nilsson@axis.com>, Lars Persson <lars.persson@axis.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>, <linux-watchdog@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-samsung-soc@vger.kernel.org>, <linux-arm-kernel@axis.com>, "Kanak
 Shilledar" <kanak.shilledar@axis.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1556;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=7S+44drVFRum7TXI7IlBZrzLTxpmvNW9AOIWEwXjiFU=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2sl7z6HlqcFTspPV5BjlPtA2DFGM52e6cXCVXYh8eE
 Tzv/R6pjoksDGJcDJZiiiznjLZH70/+pztH2ukSzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGDFwcQrAVMe0MPyzsNw3/0ra+wzDQ/5LCiebdQdI6drLbOQxyzsYY/NtustdRob3GjY/6tZ
 8EG7Nv5/PxW2kHXBcRoE5vOD+a4nGW/Lpt/kB
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008499:EE_|AS4PR02MB8406:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b06deb4-7dda-47a7-58bb-08df64ce738e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|7416014|376014|261223233116899003|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 9akE4uaa1ndq3W4iUK0zwBJ6GLWtkCEbrDMqaIW81rPraoV/8VNOc/Ic2vyr3lIaq+4Y5XgCVaSqiUGCKwUwdrIV8czfPj2A4sjq6MRfFbpYPhlsl0LK5cp3iwJAK/V02HUZ7ndJjoo7Le+MI1m8ZS3SdVl2umyUIl63BZn6Sr8D2DArExHLiMJtTkNcAhEWAU4ouhPSPHsBS2hDU8kQMIHhf7sFx0EgG+t/Lu7l+d8fSz7MUfxXmhR/B8WvQkd0BsORH77kRjAEFChXRnPTiPIo5L5N94lRmOQy7j+Tg/nyjbb2in7tm+iDCGT+3Gy2WD0ePfHOhtffeS6Pj98Q4vBmMzzzC4fH4taalebzBiAaZJ6/DdbYGZ4/LLJ2m4nHfo3x+FFOHfxYzw99f7pRtqpbqmTgPg+n81ouypPz9vag2fu1flyJ93dexhVdDdapYvT0c5xw/0F7nZwqQcyrZKOdKj/9iTs/pDUR+5J7TZn6Gh4hjgZhzALK/VRNsXgOiPaaxybmK3cUoC9YW0Jrnhvs7wC6qdg6uEgYBGM/37MGOxjn+fyFNPHA8x+bFVZOnkm4seMt7bf1exyNtFlj1xADUbseCefsV5bQVk2VazG8FXj6TWPfdlYE/Jmuoe+LLZzTNRxfrDf0tTlH5r8n/9YgE0xSMvEeYk4uvivkcwrA2JfzNZnfDcly7vZr39/82a4cmqTNis6NHeiyn3AFeg==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TmEx3s5X0uglFI1LeodMNBp2e9/DQC10QP2pBu1VZZteIhKh9HqRLmPCCeC9Umrq5/o2kxzGtBbaSkmrK+Ga4Wnl3ycHH0/GzkP3xEZMd7JKuwZnrJPT+hCD97uAvZaqdrZrmxCcD7I+0YsVeH2FAZRkL1uP1CAyEf12nn3QyK4Ys/rcet1bnMg/gVabDy7RzAfTwwOCV87/yUBvMZvnYXYdIaLV3zZxpojQeCHsPMAd7MRpe3bS2aWWBS5XDavtYSeRtllXwTkSvMlXCDcqDq466/GCRZmDgUPieEc9/ZiGwMjPpj+9wg6uwk2U+sP/9qzEf9QX2jg/gfHFssYTkRsoSeLXaQTMCD7ogcCb5XJuBcrhumVA6kVmK2QOarsCs+025ikX1PQnASoode0GzciKs2JnZujLNU2NUw3IZElAsg4y43RZ4TY1zmJlUuxc
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:36:37.4014
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b06deb4-7dda-47a7-58bb-08df64ce738e
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008499.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR02MB8406
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_023641_948401_2B2D040E 
X-CRM114-Status: UNSURE (   9.10  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The devicetree for ARTPEC-8 is missing the watchdog and the PMU system
controller nodes. Add these nodes to prevent the ARTPEC-8 Grizzly
development board from going in boot loop with bootloaders that enable
the watchdog.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
 arch/arm64/boot/dts/exynos/axis/artpec8.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/axis/artpec8.dtsi b/arch/arm64/boot/dts/exynos/axis/artpec8.dtsi
index 9cfaf4935dd4b..4b93c85735e61 100644
--- a/arch/arm64/boot/dts/exynos/axis/artpec8.dtsi
+++ b/arch/arm64/boot/dts/exynos/axis/artpec8.dtsi
@@ -139,6 +139,15 @@ timer@10040000 {
 				     <GIC_SPI 466 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		watchdog: watchdog@100a0000 {
+			compatible = "axis,artpec8-wdt", "samsung,exynos7-wdt";
+			reg = <0x100a0000 0x100>;
+			clocks = <&fin_pll>;
+			clock-names = "watchdog";
+			interrupts = <GIC_SPI 471 IRQ_TYPE_LEVEL_HIGH>;
+			samsung,syscon-phandle = <&pmu_system_controller>;
+		};
+
 		gic: interrupt-controller@10201000 {
 			compatible = "arm,gic-400";
 			reg = <0x10201000 0x1000>,
@@ -222,6 +231,11 @@ pinctrl_fsys: pinctrl@16c30000 {
 			interrupts = <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		pmu_system_controller: system-controller@16c40000 {
+			compatible = "axis,artpec8-pmu", "samsung,exynos7-pmu", "syscon";
+			reg = <0x16c40000 0x10000>;
+		};
+
 		serial_0: serial@16cc0000 {
 			compatible = "axis,artpec8-uart";
 			reg = <0x16cc0000 0x100>;

-- 
2.43.0


