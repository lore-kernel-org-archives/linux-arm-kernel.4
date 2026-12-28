Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87183606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 09:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bp8ks1WJ;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=jaWGboVe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=keNOIqhHYaGxp1fpBIziJFivpZ3etFtMaPwYDbq/800=; b=bp8ks1WJ9xoHiN
	2CbGwoYh9tuTFxlkV+dRJ8Fi33DeIpqc+PAcp9bBMsyvvHo3qRcjD+Hm0m1vNE5gtOmY5JUtTO6i/
	g01JZXsdsBy5XR/mARBC5w3jGYrCJNDMv/y0tItA0Ky66GphauMsDb8phrWuvoPo8V6fxnmLMphbp
	O8ntjTHf+H1dV1HbKKhuHA4lXVex7EAljTVunKVNclSvz5vXRl28jbVAAJF4T5zQWBUQd7/pqVIfy
	berR3wldVe7nLml2wc/GoevRwVOp7EllQ6c6nvKRy62+vI7rvvyfMtflcO22F8hCPKhhdyH2XalyV
	nb1RqR8vwPII7JbbpXAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7OB-00000001sJW-1w14;
	Mon, 28 Dec 2026 09:51:35 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7O0-00000001sG9-3Zhc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 09:51:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KoO441HRPR41NRo6BkUOR1zeiVVDX3YRuvgMPIrUFBkl49+L2FY0y+G2ffFBcro9ocfWsakt2soKbw/ppBGUlfOLIfnNvSG54pGPrdzRe6DUnzmw99KAGo6sCX57Dug76WRyoJIgP17Mz6gzAHdUNUO/1xE6WybPqfSMWmcHCVZrTjti3x+UgfEKoKJ/oVHfrsBdH2BMGREpWKt5H25bUa9xzYEjaBO97b6QeR7WyyjzVagP0DB5FWkJVQxA6GfUM7iis5QKwkbddjHifUXx6OouZVbdfD/aVrZ0uFjpOzpqc7N5O6u/WbeKGuLaoKPqfvUFTAMmdBSClGvgK84lRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=keNOIqhHYaGxp1fpBIziJFivpZ3etFtMaPwYDbq/800=;
 b=C2L1lyG7t+iTBKE/6eqDLphDL4fmwGKulpKEYuDkye3V37pNTDkPgtgh98WT1BxAqiWCF3AsZR4O0cn7lCCuZCMPj7EKDmle1N6R++512oib+BnlcX2U3rY9uDyN/05pyaNUPyf8ji9/Ga5xr40OalM1iiX4D8XBqVx92d6/AZbmvRp+DOOKnAxgnLR0WgkDN+WxRHGXWlTYqvZ8fs90NeItbTyEF+4KKRaBxLS/lQp/MVBU2c2GiC/8viw86RVG15Q7SOmwnGSo9BZKCQgNVd0ngvxSNq0H0dcEV16CrrU5D4WESNFglRHgf/z2hScV7aO68KWXbWLmT7928DcIMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=keNOIqhHYaGxp1fpBIziJFivpZ3etFtMaPwYDbq/800=;
 b=jaWGboVeryiBpY7jhHvUmywE3302XBHlGtMAOI4h++goDtsgBFLsUGynfHIkwGZQO3TL1nl9OmJTtKE6IQpLMnq6VOgIl37ZQiHk23ENjHEiRbeZHLQmrIcxWQVwI/ALmooeTHhfmxAWzXKs0MrrmeV5lTk9ZLFjTZIJEXw2M7I=
Received: from AS4P250CA0004.EURP250.PROD.OUTLOOK.COM (2603:10a6:20b:5df::12)
 by AMBPR02MB11908.eurprd02.prod.outlook.com (2603:10a6:20b:763::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:51:13 +0000
Received: from AM2PEPF00070CF9.eurprd02.prod.outlook.com
 (2603:10a6:20b:5df:cafe::5a) by AS4P250CA0004.outlook.office365.com
 (2603:10a6:20b:5df::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:51:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 AM2PEPF00070CF9.mail.protection.outlook.com (10.167.242.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:51:13 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Mon, 28 Dec
 2026 10:51:13 +0100
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Mon, 28 Dec
 2026 10:51:13 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:51:13 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 131912D97;
	Mon, 28 Dec 2026 10:51:13 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 06937305C427; Mon, 28 Dec 2026 10:51:13 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Date: Mon, 28 Dec 2026 10:51:02 +0100
Subject: [PATCH internal-v2 2/3] dt-bindings: samsung: exynos-pmu: Add
 compatible for ARTPEC-8 SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261228-artpec8-wdt-update-v1-2-35cb63fb00dd@axis.com>
References: <20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com>
In-Reply-To: <20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=863;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=Gou210qitXYb9rA2rnEx5n9Q4KZ8riGv+HeHKfl+p8s=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2MuTe6y9nbq+iu0ttcvHWslVRS3OWVH3/cclk5Z3ov
 MmXg39FdUxkYRDjYrAUU2Q5Z7Q9en/yP9050k6XYOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApnp5PyPDI/H66fz+K8Jqhe3aGGsPXZ9x9WuhR/O0ljixL/mF/Ge7GP4Z9kw1u7b
 6W8re+D0tQTyrFvw4/L13SmaE5sO394p5mXcxAAA=
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF9:EE_|AMBPR02MB11908:EE_
X-MS-Office365-Filtering-Correlation-Id: f42c5808-bb66-4463-1a8f-08df64c81c2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|261223233116899003|18002099003|22082099003|261026121527099003|10067099003|261021121427099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: NEOlWcNF39F+BmdW8fh+mu4HFnqQdaINUPnoxmNBT4THO5z0j0oKD1RYYewBfP2zine2af15fI19eE51pZ/sRcxhEWTgAXOJV9+hMASqkuJCd780oZZGZXCmlOOWVnEirboxQqLavnZ1tCMsK+yAzc5iCQjaus5b76eEpJDuYauT6BVUwmuUp5uFN27TEplL0LsdoB9y/+KKUO514EzITk0OZGsznYBuSyvsRmFDXZ/BahzFlpvK3EAJbySia+hlLl3y97DMiFFNP6wwK9IOZES+JBnYF8HJbkrjQVT47SnW0QwA9yXBLZ/aeQt3cSaRlE/9V2F6FcjAhMGAjjw+grCu1zTMtFC7OAAi0NKN9Vty0Rt6xTi6SZ8F2I63l4kXC2EaIXmrw5A00ycY6l1Co0+9u9umAckkHYJ/laaV3SH5FFgrp5lRDPKeZI0z1Y95pLqqretMZmxrX6BNjL1MdFM7xiqiZ5I1r4bc9pUVaOCvAIQg7LlFMBFZCeHHXk2ntPHU5TTB+CIwjx1sFPM3rs8F4nJQsgWKlbeVikyema+z/JVHTq8gt4Tj1Jni60PAufy2uTPRWmErOnQstSC8KsdKFjIYVvvmP01x7j44dzWzBdvXURJFSNvhUuHzWWIWIzcabGbhptD173oevw1F5ze5a9IT7OnwA8N3QC2XPsr+9shUhc0YP+EENVGH5iWZkxAjLVstxnWpA6gWXMYznQ==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qi99I511UWIwXi6Iq/3QiAItpcQonMmD+qck3J2iUs59akRIf4m4OTWY9xOBkIILtaT6FM0Kbycn0JQPSMWPYKaOXrA4gg+9JQ6TFQU9ZdeL4bUByPBeMzdU2FwLzPda1HLDwHoLX+7F3X9yr86Z9Fg5s6S3gWf0ApBuZpMBmEzchvSzUzATG16XFASOnw7B1mmYxi5VSmOCdxkbTUJdYCRk+5WzxtKcz4hdo6zWiuc3Ck8VDIMULOGKcAb6zxBPDsLECHWuqCU5tiAVaIV++MRcSTdNlNY3KeMnaYRItHJG2JLUb8SBRxRNwcC2fqm4tQ7Gvez9+ntYBj8FNPrPHu8i0qz+95vXurXv8M+L9bD0vEfkhj1FC3DmZjKPBgEMWmqUF4EOp2iN6Fo4/6dj7Tl1VbzmZ+u4k8LVzBZqsoZVSZhWpyYJktuHbXMieXLU
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:51:13.8489
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f42c5808-bb66-4463-1a8f-08df64c81c2d
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR02MB11908
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_015124_896156_E58A2E82 
X-CRM114-Status: UNSURE (   7.69  )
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

Add Axis ARTPEC-8 PMU compatible to the bindings documentation. It
reuses the samsung,exynos7-pmu design.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
 Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b36..4f97cc3810eef 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -31,6 +31,7 @@ properties:
           - const: syscon
       - items:
           - enum:
+              - axis,artpec8-pmu
               - axis,artpec9-pmu
               - samsung,exynos2200-pmu
               - samsung,exynos7870-pmu

-- 
2.43.0


