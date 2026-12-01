Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB59606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sEWHzsHp;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LdEm0iOg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n4ZcNSZZ+ZHC7kjS1bKwGpzMqH1dQku8KSwO4y3uMZ0=; b=sEWHzsHpSXD9wA
	38UZFMrLa7gzfr5jQ48Hb5Kjfza3ip64NpGr+kPp8LOIwN38kDghyEsPIXVtCzLwyn+ysmzKE3x2p
	VNkI3mYRKPirEV7F5Ci7CywAkK0lIB03CbsfE6ESjDmVMKOT71D2LDrYQw1i5A3Vt7VcYmV6lQ6Zo
	GF43pRdxGKvkVkIoO+6pq3fRxufa4BdV2cxV7vUi7cXzAWGffsmAcLyx6h2LNESm99hV+o2TON5Lz
	I+nYZA3w2nJXw+9OjBaL4NSyPfs21PuKp176+QMNKvqNx/V6Q7XJoLrtuCSkM8ovZ/U9aYsbLFLCI
	JgD2KioaOqPH144B2z/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJJu-000000072Du-2rYr;
	Tue, 01 Dec 2026 08:34:38 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJJc-00000007254-1kvu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:34:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d/ZehHuofUJrcVqOXXYIHgseZorAZAS8uv4ysUurmUj/T/q/Q2r3Dh7Tb8bcUHggy4k9kgYf1cvS2fnq0+SHzUvnVB3a0ThJm8ITPPdMrtOdTA8O/tTJ0tovFd3zCMT6uebFN+zqP/prj01QYeqKUu+Am6NNwdDGj7CrDoLjdeCEoDbjRDSqMoIs1+qiDK9kBPdOzVqdEPZOtWRCrdoQbOwo5ImMI4Y0q81GbAEpKlIGiHN1vp97ehTjtfGfOir57rZiZ7laYwyNMHcL7QD1E3FjmV9KtGai/M09m0bcqL5m5+snK1MQE4GYlmx6kthfMh89EFoajQqoY5Fi5ss8/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n4ZcNSZZ+ZHC7kjS1bKwGpzMqH1dQku8KSwO4y3uMZ0=;
 b=LQq73rid7ZrN6H8OQUvgvDewBjV77ErKBEPyKw4WCO4fzYnQoEhBdNFMdeS3kOqBS154ysaPQ+jQqPwGh77h5ICYKSET3+dWs5+j2RdPqDSaqqt1KkVQdUa1E5FE29JJ1zaL3CvQDS+fJ9f5p1KxpgRc+3B2USicOXUisiHdUt3No9rh55o/qvJagM+NrypcDnofLDroMLB1Az34s5ZFzwgfUFt8p8LH39KHcAR8I6QxkL+Cyi81QIWkveFOmvA4ZYyVFiTAKt4HC+CB3UwkywgSQoOeeIxyfi+yhzbFNsQIfioix0pzcVxjf69LW9wViRu6SsVBybeA5PR1lDKmqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n4ZcNSZZ+ZHC7kjS1bKwGpzMqH1dQku8KSwO4y3uMZ0=;
 b=LdEm0iOgQ2CdwDmA8OpNSmBg1ZsEIfaDGevHOnox3x2yCMxvYTAuJbuKoea/UXBizmLJcTY9HkhkjWTmA9vwccVTC/oCd5iW16c5EPO6LkoPRTBzSfOI9J3jVzINoOIZwsC3JyZnEi/JMas4BS+zutWFGBjw9MspWwdyC1oKT7rMxdOdL85P0+489G1Rdh3ssYLwkyYX5mSxbIf/+UMvOi0Xk7KEmsI91toKAWl/LT2SY3gM6FnaXT8slG6hgPuRI14ZQ5+U+wZQrF8SlzS70CWb/A6W8jlPF0WJMNNLVe9vKi9rBmCLZ6V8Fa76Lf9kdseDH26gRalrPDyEuuLTdQ==
Received: from DU2PR04CA0259.eurprd04.prod.outlook.com (2603:10a6:10:28e::24)
 by MI3PR10MB9897.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:290:77::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:34:13 +0000
Received: from DB1PEPF000509E9.eurprd03.prod.outlook.com
 (2603:10a6:10:28e:cafe::88) by DU2PR04CA0259.outlook.office365.com
 (2603:10a6:10:28e::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:34:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E9.mail.protection.outlook.com (10.167.242.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 08:34:13 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:35:22 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:34:03 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Tue, 1 Dec 2026 09:33:50 +0100
Subject: [PATCH v5 4/5] arm64: dts: st: add LTDC pixel clock mux inputs on
 stm32mp23
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-ups_mp25_clk_syscfg-v5-4-aaf559bf6c15@foss.st.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796114040; l=1002;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=YsVNqGbaHgcJ83NvIulPIre68SF+ZafNcCi3g8tMny4=;
 b=ZNOyxlGTJ0m44vdPIk9kS8lO/yF6zilmVKWizR8IDSAKr8ESYE2c23Yx70p9XEFRIdTj4aR2Q
 osbdXqFoqeqBchrWn/Xx645/HViHsn46Mo4ANzqvvyUU9tuwTembZe9
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E9:EE_|MI3PR10MB9897:EE_
X-MS-Office365-Filtering-Correlation-Id: c13f972f-e8ab-4b65-e05f-08df4f85e114
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|921020|56012099006|10067099003|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: dNIFrTQ6GQxJTu58rw7aTOqh6XifHzKrNOavswaguhVCOALBqR2LvRdTwXcFiy81WHCH7sCP0cZgx/7bvoHNe6R7QJYGDPM+eNoDUnLQYtsLqxa0Sn235n6+TW/AfFtzb/PuFY6pJoAIA8FMnarG+G+EbxVonQCIV/HAGuQzGtoSVFlwM44m1HUepYqb8djiAPn8f5UPKNVK+N9YuQByDOPsO6df/ge8/guyQxXIWnK0Pc8Nv279vejZ1yua2bm9BPwSLny8CW+dQBijd33fnvRZ7SoHqu7bGf0sMeA9seey5H3USPcWMT6MKVH9YZVGjJUnOTegoX93SlWyWiMB2kbVoKAwiyEgqmHoqhFZyBmlwO6s/es81pJVLG07MsEX1shgK4z6Ly97VjdhWz+pgQkhDBXYrJjcXZwpN6OpLrKBEvO5vlRryRAbwCWAJ1euZb+7cLFDI+pVVHs+Qesss6JcVR1c+PW9korB421EQk+PfKXaoteO0UKUEhs8ASag1PXWxbc2NXkVU2acF9653JpNuX2skBbrGeE4v/GBm1/zFefIjkv4nz1SPKEcTJKuGA6yXMjqeDTrJmXuE1d4RbPpI0e9iIojvFLSq60mLqAORUhQ1TQ/8Js1WANeaDi0RMPo7Ymdqdie1HPnQkcIlQC1zAEpec3jQpmKkkQU6nNWTaFoNWdsEKOQAhSXvhkvjbklztm5pcowsjZC094HPXER8QDknWWxPP5cilbQQOKfdf4CiAcau7CMMExDlvhe
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(921020)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aPQRiUSpbDwMH4fFvHGhGvs7/TEhsTyM9ts1MQ5kIoCEx/PhmCjzNPbH4nqdlmT9WhKORU2tHHib0Hk2J8qw61Hka9X1qa/xpdaELCizmRCjJOlqLm1/HIedkgEUeCPraRDv67D6pnEzjiLCxLks6fxoDAP+95ZvfdSfJX2f34dfgMfJuN5XmX+a2mCqIHb2eUiYR/ja5FQT0WaDSvF37lNLT/jFyK0broAZ3ArqcfbhLj3cYFaVtYltAI6ndkV7PwFDiNTH0wshnlN1Z2T621aDG+0yvKEqaeG1rbyCWaGaOeLsc2BMT2OInXgvG5m6YryaVDo+TSh1Eg5ZEr3ABiP6SkAm0A6+IxP7oq2k9hBbE5ajVhr6miFoGciTtOYvXnTsuiWI3Yelrf/oUz7ZtBGSYYQovvl4OHFMA1x6v/dKseWruZbwXrHoGFOIARvK
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:34:13.4259
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c13f972f-e8ab-4b65-e05f-08df4f85e114
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E9.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR10MB9897
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003431_273027_A54B42A8 
X-CRM114-Status: UNSURE (   7.86  )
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
STM32MP235, which is the provider of the LTDC "ref" clock, and add its
SoC specific compatible.

The LTDC of STM32MP231 and STM32MP233 doesn't use this clock, it takes
the LTDC kernel clock directly, so their SYSCFG node is left unchanged.

Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp235.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp235.dtsi b/arch/arm64/boot/dts/st/stm32mp235.dtsi
index 7a87c344a4fe..a3423c247df5 100644
--- a/arch/arm64/boot/dts/st/stm32mp235.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp235.dtsi
@@ -32,3 +32,9 @@ vdec: vdec@480d0000 {
 		access-controllers = <&rifsc 89>;
 	};
 };
+
+&syscfg {
+	compatible = "st,stm32mp235-syscfg", "st,stm32mp23-syscfg", "syscon";
+	clocks = <&rcc CK_KER_LTDC>, <&lvds>, <&clk_dsi_txbyte>;
+	clock-names = "ltdc", "lvds", "dsi";
+};

-- 
2.43.0


