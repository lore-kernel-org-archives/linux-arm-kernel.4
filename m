Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15887606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 09:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wttJQYMx;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=ouTERrSs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=; b=wttJQYMx8V1LhC
	oeRSwv2JnauGtjiIV+hWmXsJqJaK5xsxa/mcZi/SgvF3ddm7mHaUjkEuqyoHNhlIq7FOLpWE49Zi0
	e5NqMleSogw2uG+O/YS3chRifmeh/uLFBNWw5nIrsrINkB3KNMm0uoVt8EAg1jzGEovCbe3Jc6J2g
	09h/ERwJCPDClMCLN+kILeZIVBEQMLfmdY91VVeq+H6KE0QWonMYMGqMUO3xCfhhwdHIQROrPxlyD
	BtG3cfIjQik3kbiy9mb0sNF514uHWwsAZ6vOk7kzA2GU9EP6lhV560IzzfCqe7l8yPTOU+U1BB/6J
	qIROADiiQwZ8bThh2/5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7OB-00000001sJ3-0oL7;
	Mon, 28 Dec 2026 09:51:35 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7O0-00000001sGA-1a7f
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 09:51:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gZGlEJQch+DYVRKcB8dcDg083mpHiz/SB1rZKaIurzay/tC84tMlEhwQaTj5fPUE2u1o01JGxMmXB67TncmgJPV/FGe31boI+ySYDoplAfaR6OEKRqgrbB5ZNTGUez3BQKVLwOPNvyJyQKNWrMxC9W9goTth99xsY/gTYPVt4+pcjZjopu0JiXku/jtoIDbDhwOl1qvcmTnUT0MFW1Zm3E/RaU3GG5EigEgilXGjwbcpLTG3Ubeqf4LOfykIQIqw/X3XrDV4PRdz7Y/n+HTpb5LMuk7Ev2b23RSig8pIOkVv5hDDpLziz/pwSajO4TujenVNghmiIQ4oF3wo70bPVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=;
 b=t5aciolLdbp8lqHXvf6UHBg6zvkTAwZSqOt6kwuve/M4yWTQGC4jaTPrSw/g4VphieOgr35q+t2QEkJij/dz1WNiTKz4kKbOpsRkNO3Ygev/j9kq+C4D5g0h3CeZI6UuLXVG5SSbUQkkBMW8hHi6+UGpz/5sVmqq1GG/wiUn2SrOZRl0F64qqn0Y7ZRJcjVqA+rq1HGzI3EWmkQ4vvdRevbM+zudaE/TnaZzbcxJJpZmkdLQK/0QjsrgXtkioKkclZCr9ou1jFzQfYoqPjX5cZu2Ecrv8A0YGakC0/T5QnJB7jT4xnP5KONnQxbWsw5j3c53Fd5gRruEVElf94Yx9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=;
 b=ouTERrSsRzVQv4qgoZb8uCR8xIoA/ovOn3oyTjHxRi0L5lyfN8d/8IHIT6osiujSoV76Sm9xHRTLX1t1iEvI/lqDaCyRA5MdlNhbjWbGyQ6QwcXo+2F13KdCWOfsRVOPr80F8NImYhtzgWZQFSP/xdOwXpUsyMwSSJFDT+SxsOU=
Received: from DB9PR05CA0004.eurprd05.prod.outlook.com (2603:10a6:10:1da::9)
 by AS8PR02MB6773.eurprd02.prod.outlook.com (2603:10a6:20b:25a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:51:17 +0000
Received: from MA3PEPF00000407.eurprd04.prod.outlook.com
 (2603:10a6:10:1da:cafe::60) by DB9PR05CA0004.outlook.office365.com
 (2603:10a6:10:1da::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:51:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MA3PEPF00000407.mail.protection.outlook.com (10.167.241.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:51:17 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 10:51:13 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:51:13 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 1980E26B;
	Mon, 28 Dec 2026 10:51:13 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 050B6305C425; Mon, 28 Dec 2026 10:51:13 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Date: Mon, 28 Dec 2026 10:51:01 +0100
Subject: [PATCH internal-v2 1/3] dt-bindings: watchdog: samsung-wdt: Add
 compatible for ARTPEC-8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261228-artpec8-wdt-update-v1-1-35cb63fb00dd@axis.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=905;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=FS3xxLtvp1JSeYG8zPA0JlNL69cr8BYWUsO+nUkiaPg=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2MuTQMcyPO6jA/tLnDuPqNWvnPP/0NVPOOXDN0sMLP
 1XKT5u3t2MiC4MYF4OlmCLLOaPt0fuT/+nOkXa6BDOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkYMXJwCMNU6MxgZDghY9BtYXDl/aMLl060f9iikVy321LA+sb9M/OxFniy/RoZ/9hs+LV+
 52e/Gs1nvvi9cI1ktqP5bcPbmFnmjD2lHC/ttGQE=
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000407:EE_|AS8PR02MB6773:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ddd4def-8ef7-4e14-766a-08df64c81e49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|23010399003|376014|7416014|1800799024|82310400026|36860700016|30052699003|11063799006|56012099006|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1fez3+K3UmUTesldxLQiGn0Q5BQbvtsUoPCk8MW9skper04/QIIsIbz2iwnt+J599j0nW1sQe4TWkyHjPAqzh7zKbCgVeUNOleXVAevvz7zyCDbsL5Wk5EXUJVzBfxaFuYtYL4sTGTGHKJWtBbDY/9+AuqKUMhoid2U06UmouYUxMcPrBRqignLFnYB3u8NVEtTq2QHpTrHr8e25qgUyOPL8YoI3iAnE7se5AAwBqDOZre+RpNWasTrocZEZtadQ9Ytjy0IkyFKUr1K/6tL6NMsWTrTBjHg3fQ/Y/qjD8zwXQKA2mfP6TRDcce3jANUAuXNE2uZwnap4eDP0MXZIGUAOGWSa3CKelr8bomiztTg80z45fYYy7yFzvE8+89nsaIMJ27+RYg2q5/03A7sZg7CIroPtYKa1I8kKSh6/dlJxae5KfS+5xAk8Eo+vEttjbUwC1/xHpFv4pOiFnvzBjdXmom3E6xziwPjLFgE3qv5McFeUAmeyqn1CWo8YGt4/jVIr1CrgrvUxBivWWXqrQoINb4q1tj872I4HfTIIgeebz88v19t7YUQ9CBS90hmo7zO1/mqcQSvjziTTXcAe7t/IXvHhjR6dFs8s0Ul3BYGP2TpvYZ84h/aJ5atozhxB7CCtCUVWNBdM36DmwrYHxjXNdY9Zqo4MTDjAbo8qezl78x3ngypAFh1WqI/PDimRYPllK2NM9ibrSn010TNA6Q==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(376014)(7416014)(1800799024)(82310400026)(36860700016)(30052699003)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 7ovxd3CrEQC7fwpNDjWsbpszUEaxDKK+gJ15XLvPOqIyGbcsjUN1vm+IqXCdHLXP5cAzRHvw4SPKsy0ySB45UhsW1hggZEBqRbvY4rJ+LbG0RrYKCqqa62jOzM+n4yyGgZm1zH33vfu9Ca10PqrrZ8LmN+rEU63xStczfDCJu84njSpSWoRfKGtbMys/efzlATzFob9mDsoPktwCFTsfCWJ/lK3New0Y/IaOqtVPBejNalFHs4651Kz1m36A8gT+Nktcq8Fkks8k7mVBBjDdzbsYL6mvqU8qHoZ7KFBdCb/OadRncZhosHrR0wtOC8prW3XhvwgJS2WBzAWceK+awpMdDlBEffNd6zyxn7B8+a1Kpv+tj2yd9G+5Fjh1+8euP/dcvJmmYHTiWttWlLZPTrj1X0q+rIv4Yb+jvJZHagnugEQlMNzF0DZLtw/Pi89L
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:51:17.3370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ddd4def-8ef7-4e14-766a-08df64c81e49
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000407.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB6773
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_015124_422905_00E375A6 
X-CRM114-Status: UNSURE (   7.41  )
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


