Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E28606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yphsf+3h;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=K8VYEaUc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P/nXM10j6ULWI7FbigADtXC4dipwTIL5bgjP6+T+OZ8=; b=Yphsf+3hDv+pM0
	F8qnbbiU+up12aV3JDwA20SNivjUsHm07M2QWo3pBJCTObO2VxTQCk2B+O29sBC2IKvVazAIeXT8V
	0Qt0pCALRBq3YrBB/dGmzbBRlPNonTwXbt0hNIRxNZfxbim2UJiLiXUeiaFUuK6FJKE6gAXSSHCVg
	ulP9LJhp6cd48fWut5Q1Zprq+ZIzXbbfB5I1+ntF5IWsy0VeroT7KWPJjU9l2H+axpVjrJii07/YO
	Z/adGCSxEEU0wyarIt8En6/Ieh+Gds/dN/yH05mxUGorq0D+FZAB1ID6HaaXDj2zUmSX9Z5/Z1S2M
	gzZADSbl5oPHFaFxereA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJJr-000000072Bp-1xtd;
	Tue, 01 Dec 2026 08:34:35 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJJd-0000000724j-2SXE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:34:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DDri7JrPC50DoJhPf3D2EOGGsOTB0W/T2aGYMkP1uPGPokMWxwLPprGZbThkmjmvaDzNcF+XUDpt9H61unPGDzfRk+VkLHTz9d5G7g0FQV33vBAXm8JQcW7qLcrsprB1gNmMn8RWqFDr2on7wOREHanDKuOiElxKy8kuLv3G/Fz6ns6mAjbkpOSxFhDHK1QWQaWzle+gfql/wShdwTMLSlqK58Ok2lOETsuwL0VDk6nMxgCv9/z0+mQZpinoBdx6lYONfYJcoggVYUL/lH9sYS8zrRsc+pvLDRz/8KAxxlUlKTqL4QARl78iRJVCSp9OkJrqnsBH1+Dkkcl5AyIkwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P/nXM10j6ULWI7FbigADtXC4dipwTIL5bgjP6+T+OZ8=;
 b=BCX+NiXkS1CT1mef0Xh3VipNiCNVA4nZ+sl2YKfKkA1WMmveSQ+7cEFH3u50hBGqbv+OrFOCUzCQe4H7HoEqr66L8EtPV1qY75Q/JJZOs2I8Rdq5fR2Bg4PlWlIDrTlzfmhL9Cx7zQX66U8WpqeLfJNv6BZfGOEVykrkYA0nbmggvlnVcZX5kbLKBRt2AWbAKPfXnKYzhx3RMLIW2o0ncHjSFHcERgB+ooariC6ChBKJKlSNvnVO+EnaYHiy3buYHr/2LgtfTrJSEGcOLvmJHxUJ7gXw+1lcYwr3DCRidupNAP07yDjJMgB/8pwwjlPP9EfwdH4evP9Edbt7x5XQpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P/nXM10j6ULWI7FbigADtXC4dipwTIL5bgjP6+T+OZ8=;
 b=K8VYEaUc21Vplr2HIr5guAb4LC2Ehvjk0UnBwRcXRtC1OBGniHcus7vf0u0NsxOTHwYtvv/6v/ZjnCP9Ufzg6yxNFmUMU2+u51S23dOZRS6hekzC6+zMnvj5P7QlgFfIVNwOCSsbayzATbqbENj2MfUppwcTG2WbEZ1oUAlSQMYyiO1QbP/OMZw8HZeQMNHYR/MLfQam26CGJbE9Ji60YvetJc5R2+GjNsIl+FCW3i583+s6qk2E2V+N0PYuOG9i3h3lvUX4BVI+a3srtjHre8l8265ogHqnsC4TSM5a83vTzKTsn5kv0ehqLCCpar7ogVLtZ9zUpojdDvGgrCbWDA==
Received: from MA3P292CA0014.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:2c::15)
 by AS4PR10MB6062.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:581::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:34:09 +0000
Received: from MAD0EPF000008B6.eurprd04.prod.outlook.com
 (2603:10a6:250:2c:cafe::12) by MA3P292CA0014.outlook.office365.com
 (2603:10a6:250:2c::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:34:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008B6.mail.protection.outlook.com (10.167.241.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:34:08 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:35:10 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:34:04 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Tue, 1 Dec 2026 09:33:51 +0100
Subject: [PATCH v5 5/5] arm64: dts: st: add LTDC pixel clock mux inputs on
 stm32mp25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-ups_mp25_clk_syscfg-v5-5-aaf559bf6c15@foss.st.com>
References: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
In-Reply-To: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>, <amelie.delaunay@foss.st.com>
CC: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-clk@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796114040; l=1087;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=4dXblQTzCZM3TRWN7qnmeHjXClFZIU+VAyWz2uAcbG0=;
 b=kvdZhT9Zhm2feNJzpi7LQd5ztnrm5mHlojncze5gBfErXhUcDhfTz4OnoEyrTv2ZnlSoC5Cck
 m7twSQ6Q1C0C6B9HM4TbkahBpjQU1d8SJC8hTZwWLtsqiMbbUs3vY0D
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B6:EE_|AS4PR10MB6062:EE_
X-MS-Office365-Filtering-Correlation-Id: a19d3ec6-23b1-45f9-0f8c-08df4f85de6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|921020|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: DMP+E3mJfFww3LbGswqZ2pxIpLD+R1k+yVvOgo36ElLGUl6DiFhFVNxqjCAw6BHJ4zXRkHCbx2MY2DqkSYwlHfwQVPKVjhvTtcdR2RrQPJ/wGrEexhQun/VMAKNqp2heoopuq8ZJBt3Fs/LvSaxutNV64VuuEIBQH9/fCLvS3vPnc6pGjplWkG1lnvJREZNr/gTPbX4Z0JphLNo3kn2WWG+fIV3LonGNx9B8/wLvlzip5Xw4TNrJp+Zc45npPLRZesgouAJYA5cysr230Ej1axAO2xClWLOJTDhnDw6zn1Td6FhOlGOrxjfRYD1HXAgkONxDipwoCM6vTOrOImYnqF33ibyFnllb6PimoG86DfiqdMah+9NhihBYfZ9CXj55Xafp1he/FDmPg+TlBI6oXCv0Ysme1gbSqQX0fEwA7zKd7+/jueXrg3aqGs5UgCDhYqrJVsadlILwDIBp8UM5DjM4Y2E6OiIrKxDZEVGezFrWbsyqJi98qy7Uv+XQdGZbiwpjtAtc2IyqokGj6c40OBtIBVnLSDrXr1tsk3GPdAWr6McNa0tTIgOvzyvepdw5wtxYtkv+/8MRvSElrmlBENmCE4wj61az3JkDZlRrgObq3dA35EtHGzSBTf0+Q18vrd+V9X0PGm0YwG2WYYBPpj2F+tootWisy6gyA3ri1fpdzS4ElKN3Pybbg4Id9iha4D8HcxIbi9YVoaF+jMZZYWDKsoD9Vh52BbiFDs0xKGuzLIXqqBrA2MMDV0gTlK5W
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BaJfXRy/Tb1Oyj89JQnaqYmem/ERA+CnKO6IHXKQiIaUwyPg3WKVLhVQYOOnHCsYiIpD9SmE2kzZ3kwXLU2G+KA5Lm7YZLFFfVsULLoYCb79FrfKqlScsR+h23XtqGuYB4qWJRvdKJfa8CPgy3U2//77HqDIYrer60U+aOmkPcYDEYHCDxwwHBEsJlqjOZkAg5VcYv1PT/37vt0eqz2YJOdw/8FCixBh4tJEfl5J/z+Yv5Vbp9JBrQZAwOM2iTtEjxsp4h8+DxnyRjhhhp5/Ki1sulSPKVrgLMWxOCv3mwnvnToKUjEI3VR0SCrlr7+N1TnWyMm+JQ8AG+CEsFfh0r0sZvhLO5biq6rNAmLNnA09tKGfl2Q0XEPOsjGkuzwzlhb+6VxkpEwELdyvw0GUKma4+6FXkNFk1cg1X+7h86h3MvGbXbDrQWrGYM/PzlqX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:34:08.9554
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a19d3ec6-23b1-45f9-0f8c-08df4f85de6b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B6.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003431_352735_181E94A3 
X-CRM114-Status: UNSURE (   8.67  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the inputs of the LTDC pixel clock mux in the SYSCFG node of
STM32MP255, which is the provider of the LTDC "ref" clock, and add its
SoC specific compatible.

The LTDC of STM32MP251 and STM32MP253 doesn't use this clock, it takes
the LTDC kernel clock directly, so their SYSCFG node is left unchanged.

Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp255.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp255.dtsi b/arch/arm64/boot/dts/st/stm32mp255.dtsi
index 7a598f53a2a0..4d4d100d3f89 100644
--- a/arch/arm64/boot/dts/st/stm32mp255.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp255.dtsi
@@ -40,4 +40,10 @@ venc: venc@480e0000 {
 		clocks = <&rcc CK_BUS_VENC>;
 		access-controllers = <&rifsc 90>;
 	};
-};
\ No newline at end of file
+};
+
+&syscfg {
+	compatible = "st,stm32mp255-syscfg", "st,stm32mp25-syscfg", "syscon";
+	clocks = <&rcc CK_KER_LTDC>, <&lvds>, <&clk_dsi_txbyte>;
+	clock-names = "ltdc", "lvds", "dsi";
+};

-- 
2.43.0


