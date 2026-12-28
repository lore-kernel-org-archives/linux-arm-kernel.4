Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2E1606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EmIoEwB3;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=SQEfDDZk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=; b=EmIoEwB3GPPwlL
	O3l/InkEMSOfj78+59TRM38OrzyUlMd2Hx5mXjVFIDtxdaLuspmhDzrdiSFXL7+gltQ1i8eXrI2ff
	yevKT9xHjJKuyWMFh20Ffp30tpAq0E/sv8gZhqrs1GG1T6KY30GSsYwTK4UDWu2kP95uW9EAm9jCp
	3xW+Ia6sPqlpqdkmrCmHGG1KYsjpIpzh+hu1P3OLiHjjTvW32r4v5xCZ8+uVQNxdKLQscEYlvA98o
	4kyvR3ijRfSSSQRewSdcMv3q70HKIgTGVbxRHPwDnr3TohNi2+t85jcw+kWWj1i0JVzS7rtTgpZKF
	oyIK3NMVYRWEBrl+wDtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85v-00000001vPN-1s3M;
	Mon, 28 Dec 2026 10:36:47 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85q-00000001vK9-3X7m
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:36:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VT/xKnRUVHtYYjKghmmc4+9OijGTefy3gNq48QOKfSZAW5M+SSbEW37W0qGDjTS0h2LKleSPWAEyRqEogAfYXyaB8NZosvFAwXOUjndW6gfEuegDDxyb8UXRbQuI80QgPTdJE+y/fBZ4woFwUGfCqRei7Xlo3AXayNhnK2bMQZ3tTWvrW2tmMZndfRjotqTp9vaxRzEeRMdwlqq7PLNBo0SK+s26FKdy/k50tLWCcaWNjuJHiBDaQpQH2aALdPaK7uFxFQ4qVdwx8dSpNMqAi6Rah/hwxJYo07bWxoAbSdxN1TYHrHdXn4m7SV/8JvmnZMKJQSKWdE9s0Q+52BaQGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=;
 b=NX8J5t7OzMkYtwi/d9s6mJPqjbQy/UlAT2T56yXKUXosjoj+3DjXkq4uc/fvulIHOqitje0VE1tCMSaH24c2JGOf7KWliSvo3w2/REX201Lkd9679EpDLP0m+mkWUWQypxLdiMnc8Vqv0U4EqTiQr0B2v+7Dj1w7eSEWPTIcDMh8pgdIPunv59h/Ccy8pdBG7KRkFcKvQWoGmeLyXucwwAWFgvxgGdmZCtBLzBQsp6Q7ggd+lk86fnRoNM9MIdaIJYNy3gaRWM3AQ3Acge4NgaeoAvXC878EkMJyIdLQ9E+ORINvMFHFo1JP8i3KnN3oRR40LxIOvKny4lA+8Wj+tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=;
 b=SQEfDDZkUBIY0OyAuIvcBWjvIzwA8jxdmwghOUyI7Ame6thD2id8wwjZRLJCFdZGL9D0y34mQl3v0N7dYfHRYalS67DOxgomBidM/MeBzhqLvwP2JiyCMkecOSjND/E08U9I3kLS4nBeZenQYPTBJpaecJS36zewMZjBR7UCYlI=
Received: from VI0P190CA0014.EURP190.PROD.OUTLOOK.COM (2603:10a6:800:29c::20)
 by DU5PR02MB10777.eurprd02.prod.outlook.com (2603:10a6:10:529::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:36:38 +0000
Received: from MI3PEPF0000847F.eurprd02.prod.outlook.com
 (2603:10a6:800:29c:cafe::46) by VI0P190CA0014.outlook.office365.com
 (2603:10a6:800:29c::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:36:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF0000847F.mail.protection.outlook.com (10.167.240.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:36:37 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Mon, 28 Dec
 2026 11:36:35 +0100
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Mon, 28 Dec
 2026 11:36:35 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 11:36:35 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 2AD262DAE;
	Mon, 28 Dec 2026 11:36:35 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 1E9E7305C425; Mon, 28 Dec 2026 11:36:35 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Date: Mon, 28 Dec 2026 11:35:55 +0100
Subject: [PATCH v2 1/3] dt-bindings: watchdog: samsung-wdt: Add compatible
 for ARTPEC-8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261228-artpec8-wdt-update-v2-1-d3f7a5e7e43f@axis.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=905;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=FS3xxLtvp1JSeYG8zPA0JlNL69cr8BYWUsO+nUkiaPg=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2sl427W5rbOmpZ6pSdZfnR11bde/1togHr/a4CRl9Y
 +M7nr0ks2MiC4MYF4OlmCLLOaPt0fuT/+nOkXa6BDOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkYMXJwCMNWzfRj+WXKej2y4uMzhXLWb28NCn/Wb7qQ/zjVuOVlg5Mxgk2y0l5Fh6/u73hu
 qPpw4f8yk3OuxleiFhy1PZj3sXXBwxv1fP6XrmAA=
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000847F:EE_|DU5PR02MB10777:EE_
X-MS-Office365-Filtering-Correlation-Id: 8274bf1b-5337-481d-6566-08df64ce73bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|7416014|261223233116899003|82310400026|23010399003|1800799024|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: p4K51+qds34pEGVvmIs3NUQJ1FDC5NLjG7FHB0tFOhhOlwN11Wm0YF/Xa8H6KzCiU/SI0P5VORF4TNCXDh5Tfh/GUi22mscMOeJCSEBbLMKvON4+U6Wk/0p1BuvUDX/phxMoFeJx0Ct+C4noJ9Yme8sNNsgedH/F34d5TohFD7Q/M9XFZv1dGyQkh44obRIdfIkWuMQ37XX7qrzZoXr1tpJPylzzmdim77w5Cp3I54qWW+8tp1GMUJb3PqV5hg9qfjIR6agWW3jLBRyj3Xa+BLDjWZGTEiUlHjmHNwvmBkcj9k/Aczt606m9rYu/mkmsNHk3fRODetsQzYP+H8ur45iKHAq5pmNOUH/ae/5w4LESYK4lfFaJjC9mQPW6Db8NwCDiosPvdommYrf/rvUMFLwxVHDkDceLt1yTKy403/hvC+pTcOTd3lrL5mT20p9geZljyNquX1vYWbadE2VdVBHtJ/DocHMPONHV+lUsOdnbonqMAdv7vjmn6b+jANC3IOMkq272ZZdeTppdoUWGf3wbHPMbZreRWeHYlrSlH9lQdVpZq/hX6DAYTDbQea1wyfoXLP5E7FjcRleSeAZAw5ggwN4PD+dcWSlMHkFj1wjn/lWbyS/zxpcdPrOmh/biMu8Fac10rQ5HYDCAfp0FuMVpW1RCWHbTpw5FktNjJWvv1x6LQC0QUE0rThvKS2Lk7RgUGsXki+YzzRsaJBmgXw==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(261223233116899003)(82310400026)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ai71Pa7n5pyOCvRZ538zSn/IVbdp5RiV51Jv8sZbXwar+jjpqwQQG4OrznfeoEGZd6cyZemLeY1r6c79UUSyiYbZKkOg6EiJ4ZyTlJtdHSerAsoZclM7ngJWgONC83syJAYhxwoxp+eizA2n7EvNM9H3u4CI2szZuu5/rWVhw6DGWcipHsewKighVilksFGW+Q3+VNt0Uq+dh1ybN7H/8BzL0Qd/UscGigveX5U7Q4v8qMySOgyBav4Uf9AttzvH5MUkzX2yc//Wa/9suTmTRw81SqXS5vbrTJDbkZF3NO/EAswXKcijsNxabBL49TyKp+D0vpSjCWLAvs95HzwpdQKE+UQO6m7By+oBpBIARY02Y+1lfRzNbkpDpI3kyI/qJiHd4GySjEFKsYZMRSrvjoujesFXYM0oegPfDZck2/nUHXUqXYUQjVhtSpKNDHQZ
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:36:37.7056
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8274bf1b-5337-481d-6566-08df64ce73bc
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000847F.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU5PR02MB10777
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_023642_877839_0C822F48 
X-CRM114-Status: UNSURE (   7.73  )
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

Axis ARTPEC-8 uses the samsung watchdog. Document the specific
`axis,artpec8-wdt` compatible in samsung-wdt binding.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
 Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index 37d9fc9b68f47..eeffe2a0ba55c 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -31,6 +31,7 @@ properties:
           - samsung,exynosautov920-wdt            # for Exynosautov920
       - items:
           - enum:
+              - axis,artpec8-wdt                  # for Axis ARTPEC-8
               - tesla,fsd-wdt
           - const: samsung,exynos7-wdt
 

-- 
2.43.0


