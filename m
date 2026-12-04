Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67602606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O7zVQE9s;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jrVMCAjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=; b=O7zVQE9sAf5dWW
	UZGRFk0kAxdZadU9Yryf7BYqTSoeuSWUzWM7icAzlQyXicryf1soJo1kpH/1oNjoGiOwXMiIMt/Eh
	xvxaw8QFyMzwLYLql/znmwuUr/Xq3ByOHJmrL/hAneeoFs7InCDi2jVaDia6TMzu6SE7CA7uX4ibE
	wXa0G7mHE6iScNMyO1dO7u3ihvqFunaeat9yLeTUzja3vM0w1EhEEX4fRSi2q1BvLjtL/q5lKm1WD
	CN74e6gjMrEHJ6MrcEmoTVhpFMFHOyrRpaLvqrH2Y3V6dVvsXwsVDY6d5MiFqT7Voelv8/U0Bzg8M
	Gcri4m4RVmdLvWHe6AEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRD3-000000005uW-2S80;
	Fri, 04 Dec 2026 11:12:13 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRCx-000000005nv-25GM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:12:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tpen+U9WHlutjHdsLwcZPb6T6d6HdbCYYzoIktg7Qo7a9uUQBvoI9NZyAwrbRYdKQxBlJfeTx1vPu++3Y9QHzJ1HiBwDY6Pks2Q4z7bh61viAe3AiNTkTYWpbFzINxdTD2N5wXlc5G8ckx7VKcCOgG/kTEAIoQ+M6Z9KSgXgGGLhab8yafo8cS+0Kh73bJzi5PZ3vWIc2rBMtv2r5rbz1WgRrIMOU97zFQ66UezR1LQc/7i7nDDdx/e5s+iAGhC7WlVdmIW7o9fMqjFso2FTVBQwSaY3px1TSx0DjCoS39Nh9aqhpEyJehVj9uq9pjEOul2+V2UzLcnsN9DCNBTWpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=;
 b=qZHoSdzEFz2QM8aXSMxGJX3Kf/q5ov+aKbcBeSQ0FNJxNNeFOBnfpAzQU+UuUAXL8DnObogy1IhtEcBXbkuDZ489ruQjp0edgR+OJXwEUAtbo5M7mB0tKYFLQOE6VIMx/94QYxLFRHvpEISp2Ls4d1IGpg75lG/J0GKb2elZn9LGIUKyZPggfDtYuJUGps5BYl6D72BV0UtB+PcH0qOSf/B1JDOlXOt0HPOi3H/cwMWcBcLRU6pDUJfXEnp8EE+ndTZntj4aaw1TxfG2JGYcPG/9fksYwZH8HoxSK0H/0MqbQOfU5l8DB5bnoF+tIId4Z8B07FyHP5jzfLGwRvRy0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/s+iBpDYtOkrEkTPjqDz8Edqq7t0CYJA2rKWSRhOkEU=;
 b=jrVMCAjP5R7ELnnhSNqgVKPUBn5fohX9BKO4dA5ouwK4KuefdnDYF55Rt9I0mp0VztfVDcsRamPArs7ZaV9iC+kaiHDwajjMG8HSizY5wZCK503je79yffyVWNombXmttMvW0Hx0UOrwpKgMGl77FJ7AxAPui57x5KBc0n/eTuTBC/526FpTM29IxT8ZDUIXOy2jzor0iLBiOtNrK41ufAJJpSBHFga79Zvv93fYqRsp2TFnmasxn2B7WyFK97G5xzr3vg7HvI99dkYpW3bLRt074Lol2w4NWwMFx8iMgiLlFYgEYTD5r1tWU44XMgBe/HrdY6YKMOoYjGeddUB41w==
Received: from DU2P251CA0012.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::8) by
 MI3PR10MB856389.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:290:201::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 11:12:02 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:10:230:cafe::a6) by DU2P251CA0012.outlook.office365.com
 (2603:10a6:10:230::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:12:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:12:02 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:13:05 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:11:57 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 12:11:42 +0100
Subject: [PATCH 11/11] media: stm32: dcmipp: core: add isp-params & stats
 devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-11-e809f8c193e6@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|MI3PR10MB856389:EE_
X-MS-Office365-Filtering-Correlation-Id: b3603ce5-a336-4c51-0c15-08df51f76c13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|36860700016|1800799024|11063799006|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261022105027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: 7DsbkAL4n4B8o710pLoJvn7NDJwl2dH8v1VWDgKpOn7Tfk1kA5AvK6cmQM5Re3GTQRs8uAB5Wk8k8p1kX6JPRPpFu2D/7bnn8zs7YQUuigtRXB0sf3Xs/qDnGzVnFCfYBv1nsgGkhowCKcQgqaU1YWkjNjDbzKKcHvIJGRmXVh6YnM62tmd6CMGCsH3EIgzyXi9BTzgZJuchfNGF4xJAPDI4eBpIJPNQTHmD3uIncW6e5V7raOvIcOms1IGWfoJ3u5zQYVaDZvZkae06dluoFnokqR3FuK7QGx4MUTguIOZ4N/yVHWtRoGEIo1EMaR+W09jnzZ2Q79DYiuDNfAhoRRPVA+EKs3a3MeY+9HsjvVrxx0vVMbcnk5cVjGvw8p7f1LKQVEj4rU3R76xnofSVUkZpZHQG8qDJ4Sj996j1dYmkShFjzW+9zF5f8sz53nlAeTfwxOTd7MbKFuNH8MBC4KnANbKrEghBlOrGEePt8xDTyKaRsqnpZ4JCdr4yx34qI8LgmA66sClAYrw2w8X5a5KF0wYJAHqp8LomulFRxc37t3INHiT0p/BYVJtyMkSdCQrgxLrotTe7RUc+T6QTmF5KHPThjqFqyRwXLq5xWJGLY4+4V3TSh87l85F9ClL7uCgpTq8ytaBK7OewVmRM2/W6FiBUklZcv3fInC7sz6/n67gMR65OSybhkRM514XMAtjsgjZHaHznZLBpK6EY/w==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(36860700016)(1800799024)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GChv4PxBkAJwBBDD9j3wIynEhpKrK5ZBlifpHjqB+d53fo4pvP8I8GdnhbzqEnDCScTh1e+YmIA8YX8XMtKFtJPOeZdyIL/D/qKZyNnr5xZN3UQaojVUFVBhSYevLHXXXRDXG7m8rh10c+GnVBq1vhnQXHZrngmJ9/+4PFfp1H/TxngRrzFwOPqidtGyaQTQ2EMrL5Kz+dtV08s+0qXIJZ8myuXxupP/+xWJutPV3ClIj3RInM/Z9dwSWIkDth8yQnXoYInNl0yjfOSCSkQ1vW3dCqiXPv9PV/v8M+PMpGuLbbVub5pSHClyM56FjbM3HZRgRMgB09OWabDXtnsuRlUCWpgatdPW/4Lp+lLGZnXkZHLrmQaOomFIdKjcYk7hS+yiNPcNj1Udeg4cvCA9wUxskNKeoOqiEHtWctKtDP54yMy16eaNVTZ1snRfe9+w
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:12:02.0704
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b3603ce5-a336-4c51-0c15-08df51f76c13
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR10MB856389
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031207_563346_60590DF3 
X-CRM114-Status: UNSURE (   9.81  )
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


