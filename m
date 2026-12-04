Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F84D606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QcWMYgSo;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KC/LEgHg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=; b=QcWMYgSohJ1qOI
	pvkKQoIUWZNKW1hcgrjYzigxj1Q5lz4ZcCoo0YuNW7+eML09UCQUi0zwTuFG1ia/qfLKrV/H+M9vu
	+EpX3ZvHaSaOB5Gx8RcbQxSREPw8HYgvoCmxB8xcnEQzJf068U5/ch7sK5h7y/tWKUcU3I/yi/6L3
	o1jEy7bWR/DBh0fPPZQ3x8JXk3hNZtV+8SeOEZeLnPnmk37j7sou3UuMMi32N+LzjcQRY5UFqla/s
	AIR2SYqbLbqZ9PcsIBDQMRTTJig2ur4TtcwMMpdJ56qLQYD8tlFfoOEMPVPoXMXNEpyD8AJppWBC8
	S+lLg5pT40CQcwmfoXrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTat-00000000SOs-32f3;
	Fri, 04 Dec 2026 13:44:59 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTaL-00000000Rvs-03iP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:44:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HuqRd6bBJWH50VXf04Qqz36VJytA3KqApTte0pCVShlwc+aIZyg0mMinnYL+8al4XAdCj8oVgWR4Jxb1YoOA9ocONgDCDPBNH8R3FyvFSe68gVk9M0Q8jRi5K5UJAsr1QfuwHqwLUmMidjsNiSDzCKOwIGsD/ghX/xdAcnjKk1ug3/CsYiwkNqLGW0oYM2qzG5vu+2Z9HC6JsLK/zTdrQgfa4BZEdCmceAzRO+RemS9K+NPignnHjZLqrMvM6c4BsX7xj3E7ERCfV04tB9lcP/y2TlSwj1GwgTciPWdAkZzia+JA4A1nw6kisbBmEYkYSNg1fgw8W+t0IQVgxvE8/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=;
 b=Nfqp2SGtgPTaQXUd851A4965BkOQj33mCQEt8KDpXrSSIBzdGCUs5KOhvM3poea3M/rRv5F1F6e9S3npja/fjpH9KAsKQa4BYyBh50GMv88NhOjCl90r97bRPI7wMiz9VDdo/89A0catqVAKGlWsEC93DUpGaQeuKKwdPLCT8QJBz6+sl5ceKkwKLT82UCgT7d1VJQJD6Fb0/TksJ6Es8FaL7kXYd98EleJvkhxUzXDJCNTchF5xu73GuZSI8DNsitwpHcz4ZRwdeJWTjF1o1OWo8DGcxW3Tbyn01uay3vyCEsMg+CKDTwHIgNXS3YjSjE3tLKOXNCTkhCh9E9gE2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MEGuCdRUAmbNesXOA90f7wTWqIxn/zAgcj14q7gjH3U=;
 b=KC/LEgHgJlHOcWmikYgbLa/qQtHXEzvXEb5eWNi5AuyfBBY3OH0ResaSz3gNSrQ0dXfH3YaTmI+pksGIOLrC/xWqAM/2EUAUUt2cluzYHCxqdPrBjI4Hqw8/tPJtu4oLSnmU4OZogA4HdXNcvyhp2CdfrkCuk0CSVqMJ6xbnnYpvGUd6Sepl5DTxlafY/iUH0JagMJ633Ne+gBT1lmkPB0/6bPNQc3J4gSM9NfCRNIs3cjgZqhD5XKP++vJxzV50sV1mBhrT2PBoPTGd58k9qMAliNbDC/kWVNcVQVswqPifra1omD1ydhb8/TSxVZ9etbE4BUpO3waYnEqkGxBOLA==
Received: from DU2PR04CA0088.eurprd04.prod.outlook.com (2603:10a6:10:232::33)
 by GV2PR10MB6233.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:78::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 13:44:18 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:232:cafe::45) by DU2PR04CA0088.outlook.office365.com
 (2603:10a6:10:232::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:44:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:44:18 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:15 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:54 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:49 +0100
Subject: [PATCH v2 07/11] media: stm32: dcmipp: isp: expose active sink
 format & compose
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-7-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|GV2PR10MB6233:EE_
X-MS-Office365-Filtering-Correlation-Id: 21efdf70-932c-489f-2497-08df520cb1dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: rzCtp7G9WBYLNj1brBtrAtJSlkgqcBYit5lwvEz6LxHHkyQ2XVb73JirT7Hbd0ecRhabpgeMmT5DwkGFmFYvwDHTNrQn534hPqg2crEE2wZpsqe5glvMIt1hehKJ08j0dwLQZGBPYMmC+elRsEfR8suQoQeyZSHiFUN4V1E83SDzQ69zK9Tju/PBStC5rfGbHu/IHXyU8d2SQZNxi9ce3l/o/S/MzxlCx6/HtXNnjUPENzS7FftAlgdg0/svpNJ/2Xf5PDuz38uGgpiLNekdipJGxs6AB3LjweZ6h+XnJpkivu0stU4peO+iqlofEiXP64TEOUU3dRnnFElQDjitQeGdv4ZHMwKChngtAxanv2RZf/w7dqYrLCCdNcSQH3shCF/ti7wzoXP8O9XCkdCpOGKj3SpN2zEgoKMOOKKS5KWtOfBbw7RnU+7FWS81vejWyn/4f26zWJjlED34ZCvLlLfh5NeV1Ql1Y2Tx6QWVeQCVILm34HogNBTaRhI0c08/YyQZQboAdns/Ch1Ik1/BBA0g4HqDihxghZGOcL79t6irWJxNMJ468nSm1pW+HauwmHAsTh3x0IJsrvXDaazv/4WefIydGKCQLB+sTbANiv99KX7lGKk+9vNemLQSn5mjVvpetwYriuo54AYFRt1/G0jVOgpfCqmVJfIC7lifAMx6wcFly76aCiQ69xirVph0EvYo9n3z94K3O+AzN+abnA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Y6Sgwx0oQH8G4qxvqxNAuBpceHgPd1Fwig7My6d4C/dAqFcJchDxnEux90a91akzUzfzWSyNMNdc1Qvl0kHgIxjQspwxdyjnx6Eo56CU2JLBU1E2kdtpcIE5EVcRsxwaE+effiS9Zhbh5tpGFSGPeWVu59uHMOcvrBy5vuSMuV9Po6T8CKTFpTCLETmWqNlE6Y3oyivc8mAH+qp1KjwvqJdGqvBA2besFARugg5YZACSoeN3M+dntAqPqTWjB4+nEZb16tKlH7FYmZ5Q0+1V5v3Bkavwgj6aETaLdHXQsszJD0LN1IU4g7bltbzq1i3iYvXTKrnNR9PRB0GeTTVtjvlEkLAjZaFjJOGb+tmJiOctHDvmtwU9NwK91nP2Fm1YncC0T6iNLVM+CI33eUPjJJDu8ihAnm5owjSbhSaAlz4HU0V2I31lXh2YdG7/QUcI
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:44:18.5904
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21efdf70-932c-489f-2497-08df520cb1dd
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6233
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054425_145650_E3304829 
X-CRM114-Status: GOOD (  10.86  )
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


