Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D50E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DuTM4T4i;
	dkim=pass (2048-bit key, unprotected) header.d=bshg.com header.i=@bshg.com header.a=rsa-sha256 header.s=selector2 header.b=ctl+l40m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KbsVFHHNWEIQ8gIVOt5ue3JIGnd5xN+OpcNqAdKpcd8=; b=DuTM4T4iE6plnk0OqitNnWxbyw
	QmC5Oto0s2+ikqWghWyos/p0EIycEpDu3XP6HN4TzDhF9zs79DbYhmnd+dIeHGYafWhsEFL+CiZPi
	eiulo73FT0yWAb93v3RTn2YLygWGTp4PKumYrqfsvNK8+nlSq24I+LuWLBPv9YV3nH4EDez+dotzt
	q+LQSR61J0oNe+q9DIEfjWApJXii75KwhTVK+kFhgpbulCog5L4on0L0L6mVXCd5nwHJjOjftPi/b
	aPVMUJQ04FqtUr4tr0cGZyn1yi/4LjV4FHJ7vRTY4GG/q7qad5JNjXfhXH2ePDbblVhe8g17TBAPG
	FdlWJBdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYhc-00000005nLw-0sab;
	Mon, 07 Dec 2026 13:24:24 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYhZ-00000005nKm-3rj9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:24:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mD0w1ihdG5WuQ4cC3vU0O8lLMhppaVpKtOKqGyqLU/rFihvmeUimcaiswuaOkn1+iPw9xtZaqlY1cxk5LO2bQk5XtXDyBhfV4hGu89Rt/fNFEoocDVjKDTIsTmHYubScAY7lJyHx3te44LSrvNJzOtoIytVR7wD39VDDaFf9MVY+ZnHFGjGLkvt/BIHQhp9JtqSbVvYLVgAVMD1XWLOURibtIwwvp4SCJ1U2MUy4GmQamD46SKqUBeJ5VcbZZNxj0HfS4LVnJ2KQOtGpDKsBP2kGP/BMkNW7ytHuikmJwpCvymPpfgBbg8aaMMkxkcZGeZUBOc8JdCLp45VHazi/Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KbsVFHHNWEIQ8gIVOt5ue3JIGnd5xN+OpcNqAdKpcd8=;
 b=uUBdMZMXhYYvxkPBPCYm6I7T+My2DR8d7pib+sZAwSzz0Lv0QsNuZVn9R4/X9EYkuWL43Z/dZ73k1mYtEuZ+cQjiSNs0eNBEbWOLawGdPMFyl47dB7McVHIBrRAXIoPGo2SkySUvARrIWbWiQqaYkJyJMvC8qK7FZ1SIsIqKgpvTEGTEzHfFw6B+sHjIkjxqYVjPn0XTe0ML/qQxIzfc+2WoQiBrFLAYlOJHCTjxE5VnUDM1t3HNnggR6xhUTDrEaaAOXtu7y7Esn+EHzLHJScxmreY/wRVUcD9WoKMCqF5H7NSMn4Y/1IP2jwI7aZwzDb+gHwrQlN1byu+wul4FKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=bshg.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=bshg.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bshg.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KbsVFHHNWEIQ8gIVOt5ue3JIGnd5xN+OpcNqAdKpcd8=;
 b=ctl+l40m7F3rrpg0aUeAxg8JYnaiQXLp0pHqBZ9OMywnvp5+K2goysGb+1FEONnBL7onHRTOCjqXyHU0Rggrqlv6MbB5wsoCOnFSH+T2utE103qsmLYoTJEZEbmD7UELHtaCtaZyx10ydeDu1ua/WgOydj/rT56qLaP3YUgsh7IocJqi+MOk7+efY/QvUdeOR/UXUDF/s9PY2ONbMvtVUA/g0OJzXU3lNqcy5hJqovKbrHe0G3jDpMLwCL/PY64IGrhv24k0UInWgXmoO0FBZJmfovFIPOZRBMYrIHMEPeoBgIBKK50WcUW3LotFkWGCnonCO1MxGulQfv/tKTDZsQ==
Received: from AS4P191CA0045.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:657::28)
 by PA1PR10MB8502.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:441::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:24:17 +0000
Received: from CPH1EPF0000051B.eurprd04.prod.outlook.com
 (2603:10a6:20b:657:cafe::33) by AS4P191CA0045.outlook.office365.com
 (2603:10a6:20b:657::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:24:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=bshg.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=bshg.com;
Received-SPF: Pass (protection.outlook.com: domain of bshg.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 CPH1EPF0000051B.mail.protection.outlook.com (10.167.241.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:24:16 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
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
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>, Kaiwen Zhang
	<kaiwen.zhang@cn.bosch.com>
Subject: [PATCH v2 1/2] arm64: dts: imx8mn-bsh-smm-s2/pro: allow powering off SDIO Wi-Fi card
Date: Mon, 7 Dec 2026 14:23:09 +0100
Message-ID: <20261207132310.120964-2-external.Waldemar.Rymarkiewicz@bshg.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
References: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051B:EE_|PA1PR10MB8502:EE_
X-MS-Office365-Filtering-Correlation-Id: a31d8399-33d9-4e64-0fea-08df546564d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|82310400026|19092799006|23010399003|10067099003|56012099006|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: Rsm2go73IKZAmsOoszTIT1SpBKGmCdLxCZNZWQzfVirt+PP2nmBtoDy/R0WKBnzhgbyksSV83xGI/6WS6iuu1iYSCB3DDIa2XlVDf8MAGqp7RU2MUahVTnYge+Kp7goCMPMrjbqcleh7HZUR89NBXrLneyl2QMLWsiFM6P5dFmBXoRnyBMWSxhCEbBjLwwOIDqn3p6ADueN+/XHlAAoRlgPrsSL20/+BuPIt0HA52+PmmsYqdOWS6ZtoypXG/N1t10SraZz1hoPJuWjm0g43t1E5LbtL+HtCWMTbMMy0zacqsbKvbz0nrFTidRvz6s4xbR+JZIk5v5X1OgB6+1AEhKjYvtM9n6wgXg51D4fHpnHsbLtRx7+N/4hjKfNq5ip7+ZiQNQ2xqcW6AR/JgNh5c9P+YymsfnpWNUehkniPHVz7JRrZZs3E25bpK7ckjpjxAiAdiJsYI245C48Q+UFYj+hoyjQWds+LcpbSqHXV8TtnzIIstRut3hH5fbKloRVMLANqW4RKr5jBqbsLNRKG6YzR13+12txn9w3qFNWfG0nvWqFeTkqbMkC8ZR3w3aT2knxgGQtG0oJ5ugkSqcbkmZxuSRt6tJjJgTyw/KmiQ1yE5VJs4qml42GunpBvri0fZuFRb8jayWq9GKIUNXiWy+4OnhXIAIZowhwYl1Suzpo5DndeZ6iM8qFL3XFIvMHPXOX3beiUMJEhIwj+/ZPbjw==
X-Forefront-Antispam-Report: CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(82310400026)(19092799006)(23010399003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +7y7XnxxEiqBz/DesIKkomRpN7n1z7PKmpKjMhR4XTWyUMhCltc8Maa9X2NK5POIjjih7cbPMWtmHNvonLWyXszQTEaYaLqzjntF6e7dfmC82C5zG5EdafgGGclB21XprD6j5k6Zvr8eAeSVWhjCclpBc7OBNxnUkT+TbWLRaV6yCfZpyfttXma3QAKWa5jT0x8HPtTm/6rBvkrKHMMEHjKb0OyhPsj4yuyovhhFi38EGUxrQQB1sZUCCAsaKffK6QGXWP/WOoNC44HTfIqVaBpZJXYDA6KpoQg3V4L6O0nEZEpQZ0467zYihz6HV2jCFWt2jAcQWDTjy1zq//lAKIUqn1oih4gbWNjfM58wL2mUzbsJ7okxpgB9K+Ytl+pq7CgoK03P8XcDQb2m1cvn9H0VuHb8eAhy0nb5VwJ1FGgKFwDR5Z/DDVNDACx1u90h
X-OriginatorOrg: bshg.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:24:16.9010
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a31d8399-33d9-4e64-0fea-08df546564d1
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000051B.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8502
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_052421_965272_C6EAD485 
X-CRM114-Status: UNSURE (   8.94  )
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

From: Kaiwen Zhang <kaiwen.zhang@cn.bosch.com>

Add the cap-power-off-card property to the usdhc2 node so the MMC core
can power down the onboard SDIO Wi-Fi module via mmc-pwrseq during
runtime suspend, driver unbind, or card reset instead of leaving
it continuously powered.

Signed-off-by: Kaiwen Zhang <kaiwen.zhang@cn.bosch.com>
Signed-off-by: Waldemar Rymarkiewicz <waldemar.rymarkiewicz@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
index d20393c2d901..67c4f3e364eb 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi
@@ -263,6 +263,7 @@ &usdhc2 {
 	mmc-pwrseq = <&usdhc2_pwrseq>;
 	bus-width = <4>;
 	non-removable;
+	cap-power-off-card;
 	status = "okay";
 
 	brcmf: wifi@1 {
-- 
2.43.0


