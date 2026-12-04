Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB95E606A335
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MnjYSBK0;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=VHeIqFBw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=; b=MnjYSBK0v/4qIj
	lJN5QBx0vwUKIFRcX8aq/fPRBm1lBQTu9GsqkTi4aDeUVLZOEaDUskw7Pb3/biNsh1AfVWTSZS+eU
	w0gIJfxpXm0X4K0RzwggdWiFZxcrx+JU5l6GRDm7NoL2f7b/C7VPbQa0jxssfDxQ3q+KazQyj2Tdr
	UBnVhAX4KdZs+jxA0/6bzg0wLU22eMVMlTtmB2p1+Hw0clVDFf67lQXWWj7R63CCvOfdaMPhlx3Cb
	Z55oY5jVgvkI19ZdjgpRylZtD1dvmP7AuGHb90ZejHMM1UifZd4YDxH60B8oJhTFzG0MDlUs6VcSp
	uujrrOHY0qhU3if4taxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTa6-00000000RkU-33VQ;
	Fri, 04 Dec 2026 13:44:11 +0000
Received: from mail-northeuropeazon11011071.outbound.protection.outlook.com ([52.101.65.71] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTZy-00000000Rg2-2tl4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:44:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tf1zymWf5yy0ixoA9vPIyjqdcQRw9XI746GkpgV4OWAq0o7cmnKP/gA3gmJV5lpmXz8+Fojco4rCJ3LpKrgUyHx5CcwUmIn9m8MdWvYAObqDIkS/vbcpNAc2W1eNQMRbHLqYhQ/5th8++H9ogIK/JsCt9Oce3KEqn1ZXULrjEgC2l0I0mQyb/zXbP9XkuqXdjxzLGSLyPeDyilDjSn3BoaHlHirmm2vd2V67XyN9lnGhHBtdsqnNokYBc9IqlTOtHjd4IQHynwBoGkm3JFSqbOj9OWobglPP3R8B6z3ealZuECmk1BpWqURQO8yszb8e9nwJbMg8ekBxNf4nJU6F1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=;
 b=GGbjGsc0+X1nDSKO8tqR9zGS2uosAaapj2m06OkV20UCrxpnYwGmPq3eJj3qlstpt1/+4DwDeg90HDsgzjFsjFv51WbyEpiQjXYo2DSaEC8KnrjB/6Ig0oJVdIc/yT3jPsnV5BYBzZHqIx2/3/wneMzdqDxtnT6hW/Ye5e6Pf0ozwYlhWTeu3dlbduPqufYtJOrXrgJLD9I2YnMfFUDAB/TZGqi02H2ASyu0tS1EcoErshHgFyw9RcUOeZuMWjul5f2vlB6JhqMcbKH+ynb9y8++Ojm7v/6STPvYBr8HMxFhy0S6b9PTqTKJsaKa8HFknezFbzcD6Oyn1yVFVLOFCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=;
 b=VHeIqFBwta4gSj28sM/DzfxeNNa2OZyQEaDQkA3ZHfCrQB93BhZiUkA5RBGVlCenXSxk722XmUs+Rkj/J9zfptrDmHOnDY86EpRmRaJaFIi4nARAIix635KZQkC3XPQ5WO3xTYy7Z0mdYGyv83gS62P61A01LW2guU0tNViLgLh2yiuXukcfvebHOqea+fSiZTDnY7roOkfKwBBvk29b6+SOae4SE/CbJ5AQKvtncthmaIcCdBA57x2saKJIpkyy7Db25cu+VNpI+QBBJZnTRIUsnyrZXONMfTtNYnD+GswFhJDm8lMeKY3mpgxvJ3kwSK9eUsGQR7YUaRH/3jn+qw==
Received: from PR1P264CA0144.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:346::8)
 by AMBPR10MB050352.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:6b3::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 13:43:57 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:346:cafe::aa) by PR1P264CA0144.outlook.office365.com
 (2603:10a6:102:346::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:43:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:43:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:45:00 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:52 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 14:43:46 +0100
Subject: [PATCH v2 04/11] media: stm32: dcmipp: capture: use ISP frame
 sequence for main & aux pipes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-4-73b25e8961d7@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|AMBPR10MB050352:EE_
X-MS-Office365-Filtering-Correlation-Id: 6de20812-7c41-4c75-0c65-08df520ca54c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|22082099003|18002099003|56012099006|11063799006|3023799007|261009221227099003|261009223027099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: KlgYOUBRESrnNuXHHC5c/MFLldV8ymf0err/79jYOLmDLCjtD30rCzdpoHRWhiN0b7zY+VgV0+Riqn3J8PfDpu9KlgDvmkx58p5xga8m44JlrQlBbTsSgPY6R9xifiaoO04EAzYAkFZfMi94cdsIkUK3HUce62yPT85nGMvH31MazWmeHuwaS4t98344EzeqQnEVR+NpeEvRGUHN4IAMGyvCBmZWxcW2KAwoOTIw0jr/C5i/xvXYU2rKA8jx7Gy+uvhjB+9NQg088uycXQTor8Ohg/CxauCrBJMPBwplFADvKDoiN6z6UFK6LE2AcvvQHMbXHAOIbxh/zaD+hCpNh0NAv8hPp2hEJIHvnnGGpgOqmnbNdauDIQxGTm5LV37D8gS8fwhEKOOi7tyAihqTFyudA11oFC8rgpAKBuCEv0bmlDSD3/TuLejBWCY91fEfepVIXkbH6XC7SQRcz2cYjeD2xPnC4Hv8vubXALrNzK1wRFen1c3neXj+ogaZANsO2iHq5n58P+ne5VEIMwZZvfn0pW8cKQSt74SVAucltyrtiA5COq9+3SBiIqgvPNbGdSL4b/hjk2+P3Kfs6h7K3NSTDUcjMPA27DyFOCnaKSLut9Mn8kSrQoDWv9k5APOSe8hAXgSrgbb5gqZhkTmwY0GWyjJSSzIH83zyDobsRIxu2Z3vhBpxjPA6MlaQfeArmGItO3UwLkrtNm6npz015A==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(22082099003)(18002099003)(56012099006)(11063799006)(3023799007)(261009221227099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: X2g4+uw44UiX/s/7ZqmT2D2E9t8kxEH/Nz/whRe7h73X2xXCeWIbiYck8OKAeAdCUVBtYCEKX21jDBOO8z0i3QyyZjKCUb3X+5CcwHE626XkTSojRpLdU5gw6nVZdZ1d7xjMXSgI1q3Fvc5Lf7urRqa2xMaIiYKr9ViL7VLxR/FqDeZtSSQtHxr84N2p4LoKMLjifeTgucNwK+RExv7Tij6/arOqiYUQPLSCyOF2cCd39w2qFUYeBEBMR/Kg+146cW9C/KtPZOI92HJTux4VnvJ+Hh7i7nRXVVQZ0e3gpwZALVweqKraFYxAiuXLV6CBTghz/WiSbb+W7BHHUiXCmjfWmkXVLYFWBCMSUY0rx7RI3tTOxdKe4eD5t7Ux0iKLP6kYPTh4XdROSIpxm9vvGCTRAAYokujc8beFjM2TChzV8GB7mjZdBhu1n+gDelhk
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:43:57.5863
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6de20812-7c41-4c75-0c65-08df520ca54c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB050352
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054404_466137_880ED96E 
X-CRM114-Status: GOOD (  15.23  )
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

When the pipe is fed by the ISP (always for the MAIN and depending on
the media graph for the AUX), the sequence number is based on the
frame counter coming from the ISP subdev. This will allow to have
frame sequence number matching with sequence number used also in the
ISP statistics / control buffers.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c   | 13 ++++++++++++-
 .../media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h    |  2 ++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
index 4d35372c292b..2eb0e1997f78 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
@@ -558,6 +558,11 @@ static int dcmipp_capture_start_streaming(struct vb2_queue *vq,
 		goto err_pm_put;
 	}
 
+	/* MAIN pipe is always fed by the ISP, AUX pipe only if linked to it */
+	vcap->isp_fed = vcap->pipe_id == 1 ||
+			(vcap->pipe_id == 2 && vcap->ved.dcmipp->isp &&
+			 dcmipp_isp_is_aux_output_enabled(vcap->ved.dcmipp->isp));
+
 	ret = v4l2_subdev_enable_streams(vcap->s_subdev,
 					 vcap->s_subdev_pad_nb, BIT_ULL(0));
 	if (ret)
@@ -854,7 +859,10 @@ static void dcmipp_buffer_done(struct dcmipp_capture_device *vcap,
 
 	vbuf = &buf->vb;
 
-	vbuf->sequence = vcap->sequence++;
+	if (vcap->isp_fed)
+		vbuf->sequence = vcap->active_sequence;
+	else
+		vbuf->sequence = vcap->sequence++;
 	vbuf->field = V4L2_FIELD_NONE;
 	vbuf->vb2_buf.timestamp = ktime_get_ns();
 	vb2_set_plane_payload(&vbuf->vb2_buf, 0, bytesused);
@@ -969,6 +977,9 @@ static irqreturn_t dcmipp_capture_irq_thread(int irq, void *arg)
 
 	if (vcap->cmsr2 & cmsr2_pxvsyncf) {
 		vcap->count.vsync++;
+
+		if (vcap->isp_fed)
+			vcap->active_sequence = vcap->ved.dcmipp->isp->frame_sequence;
 		if (vcap->state == DCMIPP_WAIT_FOR_BUFFER) {
 			vcap->count.underrun++;
 			goto out;
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index 442d4c90e591..b40ed25dcf73 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -223,6 +223,8 @@ struct dcmipp_capture_device {
 	/* mutex used as vdev and queue lock */
 	struct mutex lock;
 	u32 sequence;
+	bool isp_fed;
+	u32 active_sequence;
 	struct v4l2_subdev *s_subdev;
 	u32 s_subdev_pad_nb;
 

-- 
2.34.1


