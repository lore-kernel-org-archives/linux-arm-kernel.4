Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35682606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NtWOoG2e;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LSxJQHV0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eqVwinD7Rcz6PmsLuiVBUVHx+WI3zLkLfXTtERQqIyY=; b=NtWOoG2ejKIMQk
	qMxSlrqzFknML78Qqm5HkFRSIbQPXoSKE9nfWZ3ze4pfJjqo01kN1QG6EoFlNmDK0akMSYq9h3mHW
	BGtThdBuowZgP25axWFn6YGyG/dNlHTciDS5IgccjERMEqY/VoHxqjd/Ndzmdun2ulVFUSoua+Xgg
	BqERDYov0bgkoKlhK3YVXz8ooha0j1XIv7F47HRF7Abwrof9PM1mylDpwI001CwkLTB0fnkBqo3bv
	lRqPesqPiJuJaDD20B84WYlgpkS0FI6Kc8stP1KMZzbwHc9hhv5K8bbhhnE85hZD64QglJOsrMYti
	kcYcQ7/m9x3KQCR23OtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTap-00000000SMR-1Bh9;
	Fri, 04 Dec 2026 13:44:57 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTaH-00000000RsH-0zFw
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:44:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nD7GfEGdCOQOJGVzaHR9RvFYrmb0+pWbMb1JSczK6wWXsJ59SwQoiJjE04h2NOMIQOyLd/tk2zSvHp5IKGD3PPj+EJJZTPJjylkbteZ/dzUxkdFeCuUpaUJJeXADCOH/NC8LWK9rphf0H8bHbQX4agbdFfw0IVDd/l/BM8HFD7+O6neX1ja/ucbtRsxTymtggg7dU80iwI2FkKu1xxMEy1kTjUun/K7EBKi6vWGS8r5TZdvB+oZCwMK7GLd7GyrvUKOTxjDmkYfnIvRgQ7/sjL4an5YmAxq6rgwIIUuZvk+LuKtqx1fi4SKKrfcOtli7ZqZWudxbxn7n1PANd78mTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eqVwinD7Rcz6PmsLuiVBUVHx+WI3zLkLfXTtERQqIyY=;
 b=yMhMNfrB+xDjPQvzz2X5BSmvXySTzwa+EIRy3phawyCFTJGP5umeg/6KI/Qr/qcOE8mvEK1GpjfRQ8/cjKvG0H5BVOdG90B+AK4uIQt/Y4kAbA+5pfqfxWSmbIeO5SGUx0J7AQJrz7tb/H7EVAZJobF7kxNzfrXYoiKP8ov9Hj1h+UtPlUrJ9s7CkafHwXPNun5er17qWaVYL+0MzYnVXRgdPEegMeKoDLL4QLpdi2mxpTppWPvtepHCQ/M6G/F4/BfSQKu7O16w7XbNnHJIhZjKaJMrrki5952dSOx5Gbxb2NbiAA2DobdfqV0lKHEMdsDYvQ6uSOatbhAY9lFsrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eqVwinD7Rcz6PmsLuiVBUVHx+WI3zLkLfXTtERQqIyY=;
 b=LSxJQHV0lwouffnKTPm3iobYO/FyVW4QaIorfJOlKThYscSAIKpUDMJHV8X6cLxwIF5hJ7BycHt5HYZpXXOyu59y6bWmm0FxXDDnJQYphwV2TY1qXdejYuD5yGdI1q91rHYobCDqvjzv1EYowKr2lbXSsZ8vGlpgLEncP/39rsRYHDZQ1wuO/f8j9T1uBC57J55C+NTsqjGkW5KeCIRs4SliCIDFhQyArLb2GCejlBYBspoxkO2d4Fv8tMjUJtGmXTcQ9d867CkTFQltOhCHs1aSPjSrEtvLwdZdXmbPSD+hvuNsJiRnBUPPvDwLdmaDAinMvvRfKXuy5POnh25chQ==
Received: from DU2PR04CA0082.eurprd04.prod.outlook.com (2603:10a6:10:232::27)
 by MRWPR10MB9811.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:501:86::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 13:44:15 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:232:cafe::7d) by DU2PR04CA0082.outlook.office365.com
 (2603:10a6:10:232::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:44:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:44:14 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:11 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:50 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:43 +0100
Subject: [PATCH v2 01/11] media: stm32: dcmipp: add entity pointers into
 dcmipp-common.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-1-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|MRWPR10MB9811:EE_
X-MS-Office365-Filtering-Correlation-Id: 03829eec-076e-4dcf-1b3f-08df520caf82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261009223027099003|261022075727099003|261009221227099003|261021123027099003|261022113327099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: MPxQuvG62+QvISlh2tmPXJlIeeCCxdundkQ1bKGpcUuerMGc1HNqNVpQ1nZZniPe5cQOVjzam9eIw1dbMyCk1GxI159goB6q5hbJ7kH33NfAKLp5xI2BJ6J9VXtKdwDDkRhTaT+IK1OSec6E2ZigCG+OzOLfpMY79/L5Lyy54yTTzahjxYQr+vxnnK1d6q88ROwboG64Xv5HV9tywkK6zVkYQdT12P8R07HzZ4f1OaeA1gXKWmBhsjHwRoUcg/4zwaaiE+SmP4jNbtLDp5WLIlq1rknBGD5rxIMhqJbnQwQPaE9oPhr0jLSnr+d4/ZAvgqwOk+m8w2I5VZQrzXtY3W/njR3Nmi9QOjry9RGzdw7jQ7Go61OYUxPBGqYOAE/0HLD+lElE4hfXfOskka5JmfEhB1PPP8bZKAUizalD4JR73LINb5qEUYfIkSAkb0shnbM+CpymslZbfmDkYOGlit1kr5u2Ok4LiAAfsMJVMMqc5PPFef2QlRqsPhVB4Ez7tik8prF1eaAdvvWOh/kCIlzwqg+h9hU1r5jEHO1HGpn2y5Q0DYcJ4G2THJDj2ilGm0V5isE/1Zh2G0YPuFzkvK+DQvaiqL116SJ4Ol2Yhed3fNBk8zvQvlDWbWCMHvbSSHRBR83h3QZZv+HWv85RxgCkhxBQAI3ZU4xOYTbopkEtD5ehauy5Cb42cGCFQTZvPv+/B0oRlxb75BLYUKXjFA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261009223027099003)(261022075727099003)(261009221227099003)(261021123027099003)(261022113327099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: H8aU5NKiS9KTIoyuoIrx+avOgd0sckUPpMIuhs0B6XXM1zImFWmFI87ecYFOpcMsttHgRQjMOSK3zSgIdkkeh04mIDfGMtYAh2494m/YK7Ix9tbFivVWZ0H5z9TBSlgQ7UmXJdmFfUJucFqbEnSNjBbTtnHVL02PvC8W/woDQ/inYX/KQAuZErdMs1AaL9T7D6fajapgIf/EICMPe3ExTDyq/nTLgXHzo+BmzkBo9Auh0QV6V/v4f10CCMIgQQwOVCKNJZqU29VX5h6MKlHwpV+OnBqejIziOImNld/lOpE2+W8Rs5KTIIDFIBomtH+7YJt9jPnge0WE9PCmv6ppR1L2k1BzVP/+/hzKuNYbawhhGLl7nwibcA2uLOZfM71Hmsrm1pEAZWmHsUL6p9qOOK/mF4TNihflnLTV8JJiE0E0gdfTvzCOHrAogysCnND+
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:44:14.6429
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03829eec-076e-4dcf-1b3f-08df520caf82
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR10MB9811
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054422_824993_EA40892B 
X-CRM114-Status: GOOD (  19.15  )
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

Add typed pointers to each entity private structure into struct
dcmipp_device. Each entity sets its pointer upon init and clears it
upon release.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../st/stm32/stm32-dcmipp/dcmipp-byteproc.c        |   9 +-
 .../st/stm32/stm32-dcmipp/dcmipp-capture.c         |  53 +---------
 .../platform/st/stm32/stm32-dcmipp/dcmipp-common.h | 110 +++++++++++++++++++++
 .../platform/st/stm32/stm32-dcmipp/dcmipp-input.c  |   9 +-
 .../platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    |  10 +-
 .../st/stm32/stm32-dcmipp/dcmipp-pixelproc.c       |  14 +--
 6 files changed, 121 insertions(+), 84 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-byteproc.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-byteproc.c
index 346cfddcf229..94488c3b9cbf 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-byteproc.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-byteproc.c
@@ -96,13 +96,6 @@ dcmipp_byteproc_pix_map_by_code(u32 code)
 	return NULL;
 }
 
-struct dcmipp_byteproc_device {
-	struct dcmipp_ent_device ved;
-	struct v4l2_subdev sd;
-	struct device *dev;
-	void __iomem *regs;
-};
-
 static const struct v4l2_mbus_framefmt fmt_default = {
 	.width = DCMIPP_FMT_WIDTH_DEFAULT,
 	.height = DCMIPP_FMT_HEIGHT_DEFAULT,
@@ -584,6 +577,7 @@ void dcmipp_byteproc_ent_release(struct dcmipp_ent_device *ved)
 	struct dcmipp_byteproc_device *byteproc =
 			container_of(ved, struct dcmipp_byteproc_device, ved);
 
+	ved->dcmipp->byteproc = NULL;
 	dcmipp_ent_sd_unregister(ved, &byteproc->sd);
 }
 
@@ -619,6 +613,7 @@ dcmipp_byteproc_ent_init(const char *entity_name,
 
 	byteproc->ved.dcmipp = dcmipp;
 	byteproc->dev = dcmipp->dev;
+	dcmipp->byteproc = byteproc;
 
 	return &byteproc->ved;
 }
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
index fe7767f908b7..4d35372c292b 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
@@ -187,56 +187,6 @@ struct dcmipp_buf {
 	struct list_head	list;
 };
 
-struct dcmipp_capture_device {
-	struct dcmipp_ent_device ved;
-	struct video_device vdev;
-	struct device *dev;
-	struct v4l2_pix_format format;
-	struct vb2_queue queue;
-	struct list_head buffers;
-	/*
-	 * Protects concurrent calls of buf queue / irq handler
-	 * and buffer handling related variables / lists
-	 */
-	spinlock_t irqlock;
-	/* mutex used as vdev and queue lock */
-	struct mutex lock;
-	u32 sequence;
-	struct v4l2_subdev *s_subdev;
-	u32 s_subdev_pad_nb;
-
-	enum dcmipp_state state;
-
-	/*
-	 * DCMIPP driver is handling 2 buffers
-	 * active: buffer into which DCMIPP is currently writing into
-	 * next: buffer given to the DCMIPP and which will become
-	 *       automatically active on next VSYNC
-	 */
-	struct dcmipp_buf *active, *next;
-
-	void __iomem *regs;
-
-	int pipe_id;
-
-	const struct dcmipp_capture_pix_map *pix_map;
-	unsigned int pix_map_array_size;
-
-	u32 cmsr2;
-
-	struct {
-		u32 errors;
-		u32 limit;
-		u32 overrun;
-		u32 buffers;
-		u32 vsync;
-		u32 frame;
-		u32 it;
-		u32 underrun;
-		u32 nactive;
-	} count;
-};
-
 static const struct dcmipp_capture_pix_map *
 dcmipp_capture_pix_map_by_pixelformat(struct dcmipp_capture_device *vcap,
 				      u32 pixelformat)
@@ -888,6 +838,7 @@ void dcmipp_capture_ent_release(struct dcmipp_ent_device *ved)
 	struct dcmipp_capture_device *vcap =
 		container_of(ved, struct dcmipp_capture_device, ved);
 
+	ved->dcmipp->capture[vcap->pipe_id] = NULL;
 	media_entity_cleanup(ved->ent);
 	vb2_video_unregister_device(&vcap->vdev);
 }
@@ -1243,6 +1194,8 @@ struct dcmipp_ent_device *dcmipp_capture_ent_init(const char *entity_name,
 		goto err_clean_m_ent;
 	}
 
+	dcmipp->capture[vcap->pipe_id] = vcap;
+
 	return &vcap->ved;
 
 err_clean_m_ent:
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index 007912c3a7f8..aa32b64acf52 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -14,8 +14,10 @@
 #include <linux/interrupt.h>
 #include <linux/slab.h>
 #include <media/media-device.h>
+#include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
 #include <media/v4l2-fwnode.h>
+#include <media/videobuf2-core.h>
 
 #define DCMIPP_PDEV_NAME "dcmipp"
 
@@ -58,6 +60,14 @@ do {									\
 		(fmt)->xfer_func = DCMIPP_XFER_FUNC_DEFAULT;		\
 } while (0)
 
+#define DCMIPP_NUM_PIPES	3
+
+struct dcmipp_inp_device;
+struct dcmipp_byteproc_device;
+struct dcmipp_capture_device;
+struct dcmipp_isp_device;
+struct dcmipp_pixelproc_device;
+
 struct dcmipp_device {
 	/* The platform device */
 	struct platform_device		pdev;
@@ -81,6 +91,18 @@ struct dcmipp_device {
 	/* Entities */
 	struct dcmipp_ent_device	**entity;
 
+	/*
+	 * Pointers to the entity private structures, allowing each entity to
+	 * access data of other entities of the pipeline. Pointers are NULL
+	 * for entities not present on a given DCMIPP variant. Arrays are
+	 * indexed by pipe id (pixelproc[0] is hence always NULL).
+	 */
+	struct dcmipp_inp_device	*input;
+	struct dcmipp_byteproc_device	*byteproc;
+	struct dcmipp_capture_device	*capture[DCMIPP_NUM_PIPES];
+	struct dcmipp_isp_device	*isp;
+	struct dcmipp_pixelproc_device	*pixelproc[DCMIPP_NUM_PIPES];
+
 	struct v4l2_async_notifier	notifier;
 };
 
@@ -168,6 +190,94 @@ enum dcmipp_state {
 	DCMIPP_RUNNING,
 };
 
+/* Entity private structures */
+struct dcmipp_buf;
+struct dcmipp_capture_pix_map;
+
+struct dcmipp_inp_device {
+	struct dcmipp_ent_device ved;
+	struct v4l2_subdev sd;
+	struct device *dev;
+	void __iomem *regs;
+};
+
+struct dcmipp_byteproc_device {
+	struct dcmipp_ent_device ved;
+	struct v4l2_subdev sd;
+	struct device *dev;
+	void __iomem *regs;
+};
+
+struct dcmipp_capture_device {
+	struct dcmipp_ent_device ved;
+	struct video_device vdev;
+	struct device *dev;
+	struct v4l2_pix_format format;
+	struct vb2_queue queue;
+	struct list_head buffers;
+	/*
+	 * Protects concurrent calls of buf queue / irq handler
+	 * and buffer handling related variables / lists
+	 */
+	spinlock_t irqlock;
+	/* mutex used as vdev and queue lock */
+	struct mutex lock;
+	u32 sequence;
+	struct v4l2_subdev *s_subdev;
+	u32 s_subdev_pad_nb;
+
+	enum dcmipp_state state;
+
+	/*
+	 * DCMIPP driver is handling 2 buffers
+	 * active: buffer into which DCMIPP is currently writing into
+	 * next: buffer given to the DCMIPP and which will become
+	 *       automatically active on next VSYNC
+	 */
+	struct dcmipp_buf *active, *next;
+
+	void __iomem *regs;
+
+	int pipe_id;
+
+	const struct dcmipp_capture_pix_map *pix_map;
+	unsigned int pix_map_array_size;
+
+	u32 cmsr2;
+
+	struct {
+		u32 errors;
+		u32 limit;
+		u32 overrun;
+		u32 buffers;
+		u32 vsync;
+		u32 frame;
+		u32 it;
+		u32 underrun;
+		u32 nactive;
+	} count;
+};
+
+struct dcmipp_isp_device {
+	struct dcmipp_ent_device ved;
+	struct v4l2_subdev sd;
+	struct device *dev;
+
+	void __iomem *regs;
+};
+
+struct dcmipp_pixelproc_device {
+	struct dcmipp_ent_device ved;
+	struct v4l2_subdev sd;
+	struct device *dev;
+	bool streaming;
+
+	void __iomem *regs;
+	struct v4l2_ctrl_handler ctrls;
+
+	u32 pipe_id;
+};
+
 /**
  * dcmipp_pads_init - initialize pads
  *
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-input.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-input.c
index e66a9456deb6..28f1e63c5cad 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-input.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-input.c
@@ -176,13 +176,6 @@ static inline const struct dcmipp_inp_pix_map *dcmipp_inp_pix_map_by_code
 	return NULL;
 }
 
-struct dcmipp_inp_device {
-	struct dcmipp_ent_device ved;
-	struct v4l2_subdev sd;
-	struct device *dev;
-	void __iomem *regs;
-};
-
 static const struct v4l2_mbus_framefmt fmt_default = {
 	.width = DCMIPP_FMT_WIDTH_DEFAULT,
 	.height = DCMIPP_FMT_HEIGHT_DEFAULT,
@@ -549,6 +542,7 @@ void dcmipp_inp_ent_release(struct dcmipp_ent_device *ved)
 	struct dcmipp_inp_device *inp =
 			container_of(ved, struct dcmipp_inp_device, ved);
 
+	ved->dcmipp->input = NULL;
 	dcmipp_ent_sd_unregister(ved, &inp->sd);
 }
 
@@ -588,6 +582,7 @@ struct dcmipp_ent_device *dcmipp_inp_ent_init(const char *entity_name,
 	}
 
 	inp->dev = dev;
+	dcmipp->input = inp;
 
 	return &inp->ved;
 }
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index 088301c20547..2ddb1e27c5bb 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -40,14 +40,6 @@
 #define ISP_MEDIA_BUS_SINK_FMT_DEFAULT MEDIA_BUS_FMT_RGB565_1X16
 #define ISP_MEDIA_BUS_SRC_FMT_DEFAULT MEDIA_BUS_FMT_RGB888_1X24
 
-struct dcmipp_isp_device {
-	struct dcmipp_ent_device ved;
-	struct v4l2_subdev sd;
-	struct device *dev;
-
-	void __iomem *regs;
-};
-
 static const struct v4l2_mbus_framefmt fmt_default = {
 	.width = DCMIPP_FMT_WIDTH_DEFAULT,
 	.height = DCMIPP_FMT_HEIGHT_DEFAULT,
@@ -454,6 +446,7 @@ void dcmipp_isp_ent_release(struct dcmipp_ent_device *ved)
 	struct dcmipp_isp_device *isp =
 			container_of(ved, struct dcmipp_isp_device, ved);
 
+	ved->dcmipp->isp = NULL;
 	dcmipp_ent_sd_unregister(ved, &isp->sd);
 }
 
@@ -488,6 +481,7 @@ struct dcmipp_ent_device *dcmipp_isp_ent_init(const char *entity_name,
 
 	isp->ved.dcmipp = dcmipp;
 	isp->dev = dcmipp->dev;
+	dcmipp->isp = isp;
 
 	return &isp->ved;
 }
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
index 7d8e5f0863bf..883c6895de05 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-pixelproc.c
@@ -348,18 +348,6 @@ to_cconv_range(struct v4l2_mbus_framefmt *fmt)
 
 #define RANGE_STR(range) ((range) == RANGE_FULL ? "full" : "limited")
 
-struct dcmipp_pixelproc_device {
-	struct dcmipp_ent_device ved;
-	struct v4l2_subdev sd;
-	struct device *dev;
-	bool streaming;
-
-	void __iomem *regs;
-	struct v4l2_ctrl_handler ctrls;
-
-	u32 pipe_id;
-};
-
 static const struct v4l2_mbus_framefmt fmt_default = {
 	.width = DCMIPP_FMT_WIDTH_DEFAULT,
 	.height = DCMIPP_FMT_HEIGHT_DEFAULT,
@@ -864,6 +852,7 @@ void dcmipp_pixelproc_ent_release(struct dcmipp_ent_device *ved)
 	struct dcmipp_pixelproc_device *pixelproc =
 			container_of(ved, struct dcmipp_pixelproc_device, ved);
 
+	ved->dcmipp->pixelproc[pixelproc->pipe_id] = NULL;
 	dcmipp_ent_sd_unregister(ved, &pixelproc->sd);
 }
 
@@ -930,6 +919,7 @@ dcmipp_pixelproc_ent_init(const char *entity_name,
 		goto err_ctrl_handler_free;
 
 	pixelproc->ved.dcmipp = dcmipp;
+	dcmipp->pixelproc[pixelproc->pipe_id] = pixelproc;
 
 	return &pixelproc->ved;
 

-- 
2.34.1


