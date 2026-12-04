Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845C1606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkn05lMA;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Px3SYjuT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=; b=rkn05lMAiaqPRh
	s5V05980z5Awr2C8NB77xIUg5B9yKvc0rPL3DoNYJpA2KmVBK+CaglUokDVeRRv+GGp+Nt9kl03uY
	QoM/SUr9e/+XSprH96CR8WZ2VYH4o6Us8RfNvDYOLPQ9fRJVtDH3x9lKrGxClaLnGVBUfMLcJwllt
	tF6P2litZ6scUA7AOR9i5L5q45ZWNFn9EJZDT6GEp8nQmq3BZb2S4ATx3MWd6OfTpMlopNBPtLLLx
	RSO+qDgk7MZNUdVs2Jkg1TOhr0RGrL+Jh2wiaGSalGLZ68RyQPb7ZglI9x3frEGG+lTbVAhKf6lNe
	TFqX0C21kCzPjrkOKp+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRD3-000000005uC-1h0T;
	Fri, 04 Dec 2026 11:12:13 +0000
Received: from mail-northeuropeazon11010005.outbound.protection.outlook.com ([52.101.84.5] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRCw-000000005nJ-1WZy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:12:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FS6xIf+sezyW4nX74jF3qWW+0rUhlpWwQgtP6ifU7IkAW0jRnvrZbexObhRLo1seO9qEJcVt1alptVtDpk36nIi2JPJOUfV+wvEl2lP2f1iQjulzeRTysheuoGT4bC2u0XvSQfFWG3go2fDcs8e9EPNibaIN+xwu/83tArQSOHq4/jwLJu0UhOY/433eYvHvU0mT5OjEcNzaQTTlHjZ439CGre86ctj2MiDtHk7uYMU6ZhmFd/QtsOmsKs5rQ2SejUSqykCHHzfecOICEGF77LzC+8pozeAu+XxLex+4DsGpBgYqwlv8UOQlvEod7kGi5DZwWemEA1ZUyX+SC/miRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=;
 b=hX5j19oyJauto9uamtSCB0lQ5vRlW06kzr6QxpM8fTN9KZbRI/9ir1TC3uD9su3tWrndK1oRgcBYW3HhCFf4zy6LpWBYxVEODIOORm8lWvyQmwDRqYHqUTwZEtnqteg4meKwCpAuFYJBBIfLxuSCQFcdQLPG7pC5jw3oSPa5jwxKVfIGItygMxHdwe+jvvcYZNPB9OxjT8HxH0Y+e9NfF2W7UEWJfgCeH88xSMMiGgBIVK6NxcRyb4MRMThUm//I1oUSWTlsS60c3+dLr+MGccDMSJuD6qJtGuQYJ4SULWP5HfTSLf2Xf6L0Ha//HQ5I+aH0CfvPxYXPRHjxH5QXGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=;
 b=Px3SYjuTk0dRRAL0tUkGx+ZyaLF7WZ9cuk0EiuY4hdxptDdtK/yly3A5Hj6WDcfOqD1y0nC31mK40feXKFlBwEy85G/Wknxvpt78kIhB+wHZ8snkFYZqYR78alx8zTEFIpevPC2ig0RuAk04oqctcWO0TccwAK5ylpEQmCKG6SAyEBFkdm7xFytJwsfNU4g9OwCNjk6yOMKGXOJXBDutOQtBx3cmTMafZUG7mQuehbpIoyrAIxG+mkjk29l6t19DqBKmVN+wFLvJLRKm4uzjJNTvw3128Q8MQVD3iLlvFexXbHHqVJTdtjGGYyF1vZeLr4qcdgZUX1c0wdu1iK2gwg==
Received: from VIXP296CA0036.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:36e::18)
 by GV2PR10MB9629.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:327::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 11:11:56 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:800:36e:cafe::4a) by VIXP296CA0036.outlook.office365.com
 (2603:10a6:800:36e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:11:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:11:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:13:16 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:11:55 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 12:11:38 +0100
Subject: [PATCH 07/11] media: stm32: dcmipp: isp: expose active sink format
 & compose
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-7-e809f8c193e6@foss.st.com>
References: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
In-Reply-To: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|GV2PR10MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: a1c5db6a-6f69-4021-60c4-08df51f768c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261026140227099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: E6CO8uSaXWqkCinmRB3m15uvKAqLgf7gXvuXxSKBw3H996biQbJE5SY9TTDy8sTqYSWCh1W+YvAChFvkTLMqqBVVGJDoMyDKlfCm3uZalgEFVbaEmKBia2WpDjvcCD0a+/KG8MUZnUQeT8IQCQL1uNIxamTC1zl9wqd53d9+ttCg0cMKOKEwiWymdeWuFgky+Fy5ILOBMjOONWmSXtMo3rwg4bDZWIPmQAc1+Oul+pXM6oFWtREz50nG/u7R0U/TibA0yqK1dAn3vUqraq8HA1W3TVQVmyqaFv1S+eprDz5sIFkYLva3mW0FU2sIq7wsA0B8AaxlmWEb9Rjlcgofz1cJr4lg0MH4cXVlAAOZlztmVNT9H15pBQ7H62GJ2VYrEl1ouNcWFAiqMCHFgJKQpzUNXM9afZc38PyRlJQ+DcDFh1FDHTWdFxPejRYDNSOPRdS15kgllcLFL8vntNZmgoVxeN5ZADvP2uKHnU3jlKUq9p99xBoOT1Be+5U6n+NnSMefF53Mz3Py+HtltbZiqrufUzuAe5xCJQxRBXM3KV9JIdUr3FQ8ODYEpcBVA4bHbujMBnUjSyv1ooxtuTl/EkwsGrNm9KiuMc/f3O2gyU5G7b6Zvx7hKXMZ0QThAWm2eWoJTZ5Pr+Q5gv3fo4xZD7XFEgikweAObhs9BZogZr0sYgiJnw14Y4YrjccJ2AjIHqSesmb2w83dG1xGhotRfw==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3hY/U4NPj8jXjlTS7DCSRbkKtwpeWJ/PJZwsImGWRrhmFZTekv4lbIQgqQ26MioMCqf1dMXIbtXznMaMGcPTWBrYHlTjc/o5FBpwVHr4Pe0k5dTN8yhuHkcWxycPyHJl95PX85woETL9qFOcbXwgi8hqz6w/32nMyxnSyYXl9YG0zu8rbBjDdj/dh+fFtcBcF1rrrREHcZrYH2me+unKnLiMJemjF7QG+TOs8Wz1X0A+PnG0f1ot9X5+3mr9p777X9iC5wsXuKTAA/1UbpXoRBu/K6+6YVDqbAYjFF1GIFWBBA1SNfUoiMXUiTzrNWrHheAV54u4MEe3BxgoybA3XNJqiAO6UHKxXDIJpk9gBQwgnYQsh00zMvJE6dmf6N82tCN0l8HsIttgd/C8d5tnmkHVRI35BR016+JzSxK3jMnQ/TdV6v05X408llgtlAM2
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:11:56.5807
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1c5db6a-6f69-4021-60c4-08df51f768c7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9629
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031206_415229_98CA6BBE 
X-CRM114-Status: GOOD (  10.65  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the ISP subdev active sink format and compose size via the dcmipp
main structure in order to be used by ISP statistics video device.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h | 3 +++
 drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index b40ed25dcf73..21ee903ae3a8 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -267,6 +267,9 @@ struct dcmipp_isp_device {
 
 	void __iomem *regs;
 
+	u32 sink_code;
+	struct v4l2_rect sink_compose;
+
 	u32 frame_sequence;
 
 	u32 vsync_mask;
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index dfa3e27a02ee..4678b6fefafc 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -380,6 +380,10 @@ static int dcmipp_isp_enable_streams(struct v4l2_subdev *sd,
 	/* Configure Demosaicing */
 	dcmipp_isp_config_demosaicing(isp, state);
 
+	/* Make the active frame information available to other entities */
+	isp->sink_code = v4l2_subdev_state_get_format(state, DCMIPP_ISP_PAD_SINK_VIDEO)->code;
+	isp->sink_compose = *v4l2_subdev_state_get_compose(state, DCMIPP_ISP_PAD_SINK_VIDEO);
+
 	/* First VSYNC will increment the counter, making first frame 0 */
 	isp->frame_sequence = U32_MAX;
 

-- 
2.34.1


