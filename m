Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24782606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oNdt67zy;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=n+sLLeZ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=; b=oNdt67zyCP3SsA
	eqNE9cqav8f/ZtVpVlGBOba/25EXWp63B8aGMyy0g1kxweDNq6BtMr6CENoGyk5eTmWNAWvT9gjkI
	SwbA5gR9bYy25902M0RFrZmyLpr8I3/6/upRuQYI6L8AeqQq1tgFZQ0VXHT39HH2W4PgacwGS3k2N
	ajIsiw5m2wE9ICJOiRLfdHuKrlrxxspMo3b1AobevVP+YP4eWtvuyLSiZXk4JoeST0hsbAGgbvEPM
	LMIw09QVCwT3cGzyVJoZEgMeCiqXvjOniaWd0rCuRIl5erEJamQuOL5btIAGtFNY1MHvk8bhqZxMb
	Qawv6AJ377sn91ZW8e7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTat-00000000SPM-3yhw;
	Fri, 04 Dec 2026 13:44:59 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTaK-00000000Rvq-0oIA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:44:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JCyQDInOCIFqowX7/AhfE/30/F7k4CIHbtWwFCDRuU+R/mTsRbzxjcAaH3QxXLCZwJeeXWzuylpTjcZNNfzZ0fJQ12ilNN29GHL5S0oaRxxIHLJWuFuqLr0fyHYT66diontKchOnojJxDDB5eZFZuZXYSvf0rcAWEPrR9gJ5wKt2gS5KzlUuh2oUj7YZsTiHMhOTFMjYnd+Rg2iY8AAUMkcJoDpOKy/1X9Rjxy7McuOY8zMHwucZC0KZZ02ND7iro5oMwbt9GtTmDoGHXVXetgLNvZKfOu1snBjAStWZ38pfxMShYdwZjBgoL0tVDNcpKsioEI0G6LKoimIXYHusJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=;
 b=RNCjVOC2WSyxIQLW9bRsC0U/7aJPINfoKmWZHgafE+WxyaqJWQzue1LDNlVQb0ID+OrZDbsMvj40FPTTl5va3bI1CK1eJO4lUQznHpN9SqGZMGrVLGl6gMBttX6p32bATnMG6JY+wRnCLnEaDA56AlIOXb83uvvOHD8bBpbw4S8iuCopy4KgssJfR+SxXKMttz7UntvigwUi3GwV2dZmeL0w6NsXE+6xVQ3vBZ0B0w4HCv3x/4mkC2B+OdrSD+YyKJ7RhSeco+m7gl3QeUegaamCaFRE8XNzeuPuyen8r1roY4Dxmxupj7yWRUtCdSJuTv2fNShAlaY4fuZ1NwASWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=;
 b=n+sLLeZ/hr3cIziUzdn3IyxlqmPzXoKWt2B9TnhJPoFYtnE3zkIdaR8A3K74dKSafDYDuKTP2sz+avvEWJlyLUYwn9pe2aZpylPi22enHpVCRNm3ovyvePZTekhYuMIcgkjQRwIZRmogAfjyjVTYFUyyBCUhQFegvH4SbhWvaTz+UWMWdlNjVeMZiU3WkTcg+M9fF+v+gK3Lx+lSpV6QkaIhjU7VPJvTW6sJZEgVJdX2qN9cpVCWHgdDZiDel1Rlu+lJKpTym5lE44Vo0432mx4ey31zHgeKCLo/O+VEstqOp/UpbSvEAmTMvxt9conzo7WfVg2WGb2XRi244JX/7w==
Received: from DU2PR04CA0085.eurprd04.prod.outlook.com (2603:10a6:10:232::30)
 by AM7PR10MB3463.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:139::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 13:44:19 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:232:cafe::77) by DU2PR04CA0085.outlook.office365.com
 (2603:10a6:10:232::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:44:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:44:19 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:36 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:57 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:53 +0100
Subject: [PATCH v2 11/11] media: stm32: dcmipp: core: add isp-params &
 stats devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-11-73b25e8961d7@foss.st.com>
References: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
In-Reply-To: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|AM7PR10MB3463:EE_
X-MS-Office365-Filtering-Correlation-Id: 72ce95f5-34f4-45a6-8383-08df520cb27a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261009221227099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: w/YTMZ0SP6CYwnXDi1+Eo6Y6QvqS2FLv4EGGzmrsx20eCV9JGRxC7y3lPlPmHXwecPumTxwCd59v69Ha+YrzCrm3S+NISeqN5xY9HGmd0ONAQq5Y5o7qG6OMdBGf73uu6xPekuLJm6xkJFcSRio977gmnyTGf3hFzYRVvMfeIzOd3caCQB/0PPpz33bP8bxlvlaeMtnKcGEFyPzOYq+R5vp1n+Avpl7R7PhMA2PcVsIuxt1XlR5MTpwGDloTxNh6nQw1Efh23QQztlij5WuNI3ZeVL6PfWTHSxwndq7tR99vgOkreex3QqsNrICysTuHaLBN7QrsoscJ27gBgvWFnM+3tzYpq8e8h8R/c7oFa4c+dOFvxFno7b0d3wqs6R/YG5GWAVv5oUD4akCgx6r1rkE9/utdBqa1gN6vc1ZWFYJNvQDrMSN85E2n2Z8guN4eWDJAzkcNjRwEiURv2QPDQdMRhvHvNhFiQdfGYVyNaBeqBzuHytQtm5MJkA1/78UU5OykLS0ncZBIThv3y4Pwotfhld9cEk9QsM0eONfv6rYp9HbWytGmFrSAfY5N9rhhy799SSa+XmGRtiSXe0YheW7E3V4axYuG+osdM1/lgjNkEJcgo8MBfnevBwwRUJdDBiBYY4V5yQ4fxoF85ETKiwHAdVgKybgihvbiPouFL9qPIBPzSByPiVktVBaBUz5W48JL8cxZFn1QmSoVq+Qocg==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ec3WBfBIic+I3CPyf3UF1NB/Nr8hBFYwuMC2J4aww6AMHpAZ0a5Gh+Zl5OW+76uyGYNq5/dSbfA05C/CpbSceTvJ8onn+LB+3J++Tzkwaxi0PdE9I3h4cLmxcC/aDvtzoC0Jc1ZPMHO5sdOQ6fMec6Gvg+wyWU0QKDs+aivuqzHT4xzyF6EEu4I3zKYz0RQ5BqeXJ+tb1GaT+vG92WVGqETt4n/S200nA7iDW5GFknxUyQZrJ2qjcLM39OIV6w8krSezZWpYCu7HDoqThllE2j8+xNQ1uBsxtoAgmZ0+K6R+/cWwAbW2PMQfb4X/RJVaps3BIN+nD10jHeiYtBEoMVb1eBPDDz8n2c6cNQelFI4LtrMaQW3wzla0ifAxaiOL9i4FN4I+kMJGt27GjfB9P7t7gMlsmuwuZwc8DDxMyeaNO6wVFefHH2lv3Gckf2kr
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:44:19.6244
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 72ce95f5-34f4-45a6-8383-08df520cb27a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3463
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054424_307137_3252A48B 
X-CRM114-Status: GOOD (  10.03  )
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

Connect dcmipp-statcap and dcmipp-isp-param devices to the isp subdev

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c   | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c
index 59481be9aa82..d3c85d8fdf70 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-core.c
@@ -80,6 +80,8 @@ static const struct dcmipp_pipeline_config stm32mp13_pipe_cfg = {
 #define	ID_MAIN_CAPTURE	5
 #define	ID_AUX_POSTPROC 6
 #define	ID_AUX_CAPTURE 7
+#define	ID_ISP_STAT_CAPTURE 8
+#define	ID_ISP_PARAMS_OUTPUT 9
 static const struct dcmipp_ent_config stm32mp25_ent_config[] = {
 	{
 		.name = "dcmipp_input",
@@ -121,6 +123,16 @@ static const struct dcmipp_ent_config stm32mp25_ent_config[] = {
 		.init = dcmipp_capture_ent_init,
 		.release = dcmipp_capture_ent_release,
 	},
+	{
+		.name = "dcmipp_main_isp_stat_capture",
+		.init = dcmipp_statcap_ent_init,
+		.release = dcmipp_statcap_ent_release,
+	},
+	{
+		.name = "dcmipp_main_isp_params_output",
+		.init = dcmipp_isp_params_ent_init,
+		.release = dcmipp_isp_params_ent_release,
+	},
 };
 
 static const struct dcmipp_ent_link stm32mp25_ent_links[] = {
@@ -131,6 +143,10 @@ static const struct dcmipp_ent_link stm32mp25_ent_links[] = {
 	DCMIPP_ENT_LINK(ID_MAIN_ISP,	1, ID_MAIN_POSTPROC,  0,
 			MEDIA_LNK_FL_ENABLED | MEDIA_LNK_FL_IMMUTABLE),
 	DCMIPP_ENT_LINK(ID_MAIN_ISP,	2, ID_AUX_POSTPROC,  0, 0),
+	DCMIPP_ENT_LINK(ID_ISP_PARAMS_OUTPUT,	0, ID_MAIN_ISP,	3,
+			MEDIA_LNK_FL_ENABLED | MEDIA_LNK_FL_IMMUTABLE),
+	DCMIPP_ENT_LINK(ID_MAIN_ISP,	4, ID_ISP_STAT_CAPTURE,  0,
+			MEDIA_LNK_FL_ENABLED | MEDIA_LNK_FL_IMMUTABLE),
 	DCMIPP_ENT_LINK(ID_MAIN_POSTPROC,	1, ID_MAIN_CAPTURE,  0,
 			MEDIA_LNK_FL_ENABLED | MEDIA_LNK_FL_IMMUTABLE),
 	DCMIPP_ENT_LINK(ID_INPUT,	3, ID_AUX_POSTPROC,  0, 0),

-- 
2.34.1


