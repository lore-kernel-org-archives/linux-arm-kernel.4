Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BDD606A337
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j5uIeplb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0HlXQMm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BjwRKS2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hCuiWSXuIw/ekO/CPxCy8u4vCK2Pl1AtqIih+V+LW/4=; b=j5uIeplb7JR5Af
	w9Na4Jsf4PNn3M+dsoxBDeW064tG+f7D+JZPI0QUINTxTFeyaJ1Vsah+p8ubdzv3T45CZKnWgB/3h
	QA/qTCTQG2gXYy1vxZUgQX/XtQ/r8AI7vDe0GX2FxAT7dhDPe2++ONOgtyi14QL8ew1K4Bf2PVUdb
	W+tMa++e4kFg6SKOsvD7B0ovvmkL4ntr8bYOi+e4Tc22CsSZ2Lnr6EB+HowuShRJ8Y6Ae7V1pB0Q9
	3xreLvBQuFfetXjIs/C9iBA0pIiczTwFL2738DuWTIu4QTW5A7yJvt5krxQ2Q8jViMDljnWAF30Yw
	w50jV0oNQCvx3j0V7bWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXaj-00000005Yfv-3Z0f;
	Mon, 07 Dec 2026 12:13:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXah-00000005YfP-1xnH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:13:12 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBlL2404885
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hCuiWSXuIw/ekO/CPxCy8u4vCK2Pl1AtqIih+V+LW/4=; b=U0HlXQMmsirmmVGp
	TOGRYZKKPmTvle20EnetBoFEA+7a5MqQWiMeRTKyWnTVLVXxJ6XOVWkc5sNBFxNu
	2u5YnHUk5ZZ13rvzbgUbx5OfMObowIiUADTz7UrY3f++P3rYzd0G4/dgoHwhxXOl
	mxCZBbGmCy1k0VXUhzGLdGtDn6WA+I3fK+HUsUsLTnKH5TfSeTLfV+rmAdt9CIzX
	IY79UVMRAB7wlE6ypxAJ/0iMq/0/WH4jjDTaUlm7pt0wynSZBYRoMdXiGrSzD6ij
	c1zBLHmjk4M5I3pkFFJoK3iUaPhuJPmoeZwEBS+E9/Z1ElQ73hoURLJXfSCX+9Qv
	MM36PA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sp63-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:13:11 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso3017822a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645590; x=1797250390; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCuiWSXuIw/ekO/CPxCy8u4vCK2Pl1AtqIih+V+LW/4=;
        b=BjwRKS2C6z5cqdYd9LZ+hD8bPNe7FWci6pMVZRbX8Mopkou6zU/7jMn7GhDATuezRd
         zufkbMVSMrYOv6q86FLP5E3G3YmOB3+bs3O8YAKqy+1C5OLmK4li8Vpe+Cci6Vzv0qLx
         yFwd8m2iikpWCXr6naKhFXNB6y8uUW5PCDgiFleS8PHw6qlNO7CUtaIechAYABoQdJAW
         rLYkadM31ZDsNzvwbapVYtElHVRGvEyKN3wXNgv75x4NgFHApUYhLVLj0YqdNTPQkeGs
         IMNnTfNdxwAGTeXn7i6maC8aejA8/kLfz20ZDkVkPO7uVrz/Nj23GdWHXfw1WsDiJVXX
         GFYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645590; x=1797250390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hCuiWSXuIw/ekO/CPxCy8u4vCK2Pl1AtqIih+V+LW/4=;
        b=qxRQcfNnDZ9pxF22rfHc4ykXr/V+qlj9MGsDTmCiLJo4cVs3cKqrF6WzHrtAToEIJ3
         8IeVs0sM9d6/AnxEhd899fXKkHCp8BjZL4Ovt/g23nUv9OG6t48pv3ASSsvFxgDEtHJw
         5dW2WYYwXJk0Xcn/RyA2Xpsu1rDzRnVq7fxdVjyM2J/c+M0mngQPSlTnmC3QD2D1w7sY
         S8Frmtn1NS5zhWqJx6JNCxC8849fWE6AzOgwbRgT4XBkY5RDWzhWlhxOuc/4xjnuffkV
         7TN96BMEifse8Lgh+wWxJBKFskIYySmghni1JLuYM49pw+2PbXbefbFKdL7DR/QQ5+8c
         PsMQ==
X-Forwarded-Encrypted: i=1; AL+hErGgNV9NOjZVOHetS+ccRQY/ixNifaB3D5pMaHVDDLd8W+O7seN3oFLUef2BiORq4FzZnab0mX4nR7NKEP/DrfEX@lists.infradead.org
X-Gm-Message-State: AB4q+uERM+yEkLfpbWOHkIvwP6UiPe9dovy5u0rSp9P3FPPTqRLUuLX+
	OfzkfjvHj18KEUPsW2myw+yS4yqkEfnd2mpU8fkSYj9QBNaf65UCnH0ffx0KNEpvpcDlCFZLVot
	neB1uKmG1zrWfOUE0LLyo5BFj9MqHgbKy6JERCmzihKLunmenmK+n3T6Mk4kZYEGBcHRUgiujbv
	7CKQ==
X-Gm-Gg: AZFdTZduoxtoMI0G/rjcNSBHCZqBmMXkVbPqHROwcE8owIWiVn//v6g31VNeYPUMaY0
	RUcPJa2dftDSlUDx4rI9rFOE24Lmq/62iOab2ydLhwGPmYvme2MPgzyO1HlIamhiphw3D8VyGSF
	FixpeIxPv3/nyl1hQH88ADnos9YtcDz9F11C/u49/GKi2Cxvw9SUsfQBTewKHYw4j8cnHulTHVw
	Ht0FJJTQqCBUIkde4hp7otcL2qwz1ohY6zm7yImBgUMZg2lUnDRRAp7PX5ir3kTtUpTuiUDpN53
	OdnJ/r896Aa40TXyQ4ATf2HN+Znp6WbhgrQ4FmlzCB6f928/g7WD+CFIOJb1wSe54i87s7ysqL8
	aNDYyuRctWozpr4spxehXIzni8OWz9YgBr1BFz8PkI7O+tXy9S6OrvSlA3ykDkz1T5GX5jy5hN8
	ptgpiqK78m+JT2/Xdt9C0vbB5TMZlV4PjV
X-Received: by 2002:a17:90b:2dc3:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b5e0539987mr7797161a91.1.1796645590219;
        Mon, 07 Dec 2026 04:13:10 -0800 (PST)
X-Received: by 2002:a17:90b:2dc3:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b5e0539987mr7797122a91.1.1796645589644;
        Mon, 07 Dec 2026 04:13:09 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:13:09 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:12:47 +0800
Subject: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
In-Reply-To: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=10199;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=ruos5OHqIZQl6jzXChHLvzvo/Zs+Vb979GVK3GmaSpc=;
 b=mcdpi3b2NfWOfsamqhQDn7r0xhPK/w5hXbHKCgEBx3MhEKU48iazMNlqcOqSGJAvyWmLrt6nd
 bltyuZbGrNWDF8HVK3eRTIkfQuoDkwhpSSBfUVuGxI1DJs/zu0bvH2R
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX92Jta+WlWlxl
 wpgdZQdCq+puVroxZ6w5VPFZfoe7sFk1oRPP8U1dKP/oDiM/0hg0evQ20y/ykyNCaUaP7smP96y
 mM2sUbRVyafU1myNgQpRBG6zCIooRYy8bqg/MMTat5E0OoDYJsmaV26QeOB8dMXhKLblSUXKWND
 5+zOdkX+8VyempU6VnnNm6LD1djRIIhY/iLTdSQkVO7td+F6xGxf+PpYCbbJpeZuApmQUaQnXdn
 jWBC9Pd2apZEtiV+i+p4cKzCvsTF3h8PE/jr78Mq1+3WSabsqG6TsdID5CGVCwarHEJIwsBeKx4
 YZENC/aPWx3N2PMnhANFnxsCxFQutZW/jAZsF7pA0Nm03Yl5DDa4LSWYsNRSew1dqiAidP1Fq8z
 JcVbhj8g95GL2lFGhymUiEJ2mtMGDt/YC2Sz1fqd6LKD/ucPnOfnsAM2SDrWpQhwtPp+VQa+XHk
 LByheo9A/jJNnZpCZJw==
X-Proofpoint-ORIG-GUID: niB-hNXoIMPlxRVb5Y0GByYFd88hnUti
X-Proofpoint-GUID: niB-hNXoIMPlxRVb5Y0GByYFd88hnUti
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16a2d7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=7pUvUFEsdrcunpLPbkgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX1oFLNzpGM/am
 kqW3xHNyXJKidwmV2D4wIU928oEGEcU+TyQfctQa1iaHoP/zXVlplYf8X9LWS3I91ZEqnJc8i44
 xooADBtuFct/iOqzX7yw4LTlUfOE76g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1011
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041311_519631_50FF0201 
X-CRM114-Status: GOOD (  23.43  )
X-Spam-Score: -2.8 (--)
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

MAC fault HW interrupt is enabled by default at power-on. Stale status
accumulated during boot asserts the HW interrupt line before the handler
is registered. When the safety IRQ is registered in stmmac_open() on
ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
is preempted continuously, leading to RCU stalls and a watchdog crash.

Rework dwxgmac3_safety_feat_config() to mask all FuSa interrupt
enables and drain stale status registers when called with a zeroed
safety_cfg. Add such a call at the end of stmmac_hw_setup() before
request_irq(). When called with NULL (existing call in
stmmac_safety_feat_configuration() after request_irq), skip
disable/drain and re-enable all features directly.

Rework stmmac_safety_feat_configuration() to support both HW fault
interrupt enable and disable. Disable the fault HW interrupt before
registering the safety IRQ and enable it back after link UP.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 86 ++++++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 56 ++++++++++----
 3 files changed, 115 insertions(+), 28 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index f8ab347f7b5b..b9c185c3bbbf 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -278,6 +278,7 @@
 #define XGMAC_MEUIS			BIT(1)
 #define XGMAC_MECIS			BIT(0)
 #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
+#define XGMAC_RXFCEIE			BIT(16)
 #define XGMAC_RPCEIE			BIT(12)
 #define XGMAC_ECEIE			BIT(8)
 #define XGMAC_RXCEIE			BIT(4)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 09194b9d8322..38de6ff94439 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -839,26 +839,80 @@ static int
 dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 			    struct stmmac_safety_feature_cfg *safety_cfg)
 {
+	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
+	struct stmmac_safety_feature_cfg all_safety_feats = {
+		.tsoee = 1,
+		.mrxpee = 1,
+		.mestee = 1,
+		.mrxee = 1,
+		.mtxee = 1,
+		.epsi = 1,
+		.edpp = 1,
+		.prtyen = 1,
+		.tmouten = 1,
+	};
 	u32 value;
 
 	if (!asp)
 		return -EINVAL;
 
-	/* 1. Enable Safety Features */
+	if (safety_cfg) {
+		/* 1. Mask all safety interrupt sources */
+		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
+
+		value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
+		value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
+		writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
+
+		value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
+		value |= XGMAC_DPP_DISABLE;
+		writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
+
+		/* 2. Drain stale status registers */
+		readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
+		    !safety_cfg->mestee && !safety_cfg->mrxee &&
+		    !safety_cfg->mtxee && !safety_cfg->prtyen &&
+		    !safety_cfg->tmouten && !safety_cfg->edpp &&
+		    !safety_cfg->epsi)
+			return 0;
+	} else {
+		safety_cfg = &all_safety_feats;
+	}
+
+	/* 3. Enable ECC control */
 	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 4. Enable MTL Safety Interrupts */
 	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
-	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
-	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
-	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
-	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
+	value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
+	if (safety_cfg->mrxpee)
+		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
+	if (safety_cfg->mestee)
+		value |= XGMAC_ECEIE;  /* EST Memory Correctable Error */
+	if (safety_cfg->mrxee)
+		value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
+	if (safety_cfg->mtxee)
+		value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 
-	/* 3. Enable DMA Safety Interrupts */
+	/* 5. Enable DMA Safety Interrupts */
 	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
-	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
-	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
+	value |= XGMAC_DCEIE;  /* Descriptor Cache Memory Correctable Error */
+	if (safety_cfg->tsoee)
+		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 
 	/* 0x4: Only ECC Protection for External Memory feature is
@@ -867,16 +921,18 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (asp == 0x4)
 		return 0;
 
-	/* 4. Enable Parity and Timeout for FSM */
+	/* 6. Enable Parity and Timeout for FSM */
 	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
-	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
-	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
+	if (safety_cfg->prtyen)
+		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
+	if (safety_cfg->tmouten)
+		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
 	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 7. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
-	/* already enabled by default, explicit enable it again */
-	value &= ~XGMAC_DPP_DISABLE;
+	if (safety_cfg->edpp)
+		value &= ~XGMAC_DPP_DISABLE;
 	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
 
 	return 0;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index ca4c7fb11b73..86e022cdf6ec 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, bool en)
+{
+	if (priv->sfty_irq > 0 && priv->sfty_irq != priv->dev->irq) {
+		if (en)
+			enable_irq(priv->sfty_irq);
+		else
+			disable_irq(priv->sfty_irq);
+	}
+}
+
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_info(priv->dev, "Enabling Safety Features\n");
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg);
+		} else {
+			netdev_info(priv->dev, "Disabling Safety Features\n");
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg);
+		}
+	} else {
+		netdev_info(priv->dev, "No Safety Features support found\n");
+	}
+}
+
 static void stmmac_mac_link_down(struct phylink_config *config,
 				 unsigned int mode, phy_interface_t interface)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
+	stmmac_safety_feat_configuration(priv, false);
+	stmmac_safety_irq_configuration(priv, false);
+
 	stmmac_mac_set(priv, priv->ioaddr, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
@@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 
 	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
 		stmmac_hwtstamp_correct_latency(priv, priv);
+
+	stmmac_safety_irq_configuration(priv, true);
+	stmmac_safety_feat_configuration(priv, true);
 }
 
 static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
@@ -3705,17 +3740,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3787,8 +3811,10 @@ static int stmmac_hw_setup(struct net_device *dev)
 			return ret;
 	}
 
-	/* Initialize Safety Features */
-	stmmac_safety_feat_configuration(priv);
+	/* Disable and drain FuSa HW before IRQ registration to prevent
+	 * a default-enabled safety IRQ storm during request_irq().
+	 */
+	stmmac_safety_feat_configuration(priv, false);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
 	if (!ret) {
@@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct net_device *dev)
 			irq_err = REQ_IRQ_ERR_SFTY;
 			goto irq_error;
 		}
+		/* disable the irq at bootup and only enable at link up */
+		stmmac_safety_irq_configuration(priv, false);
 	}
 
 	/* Request the Safety Feature Correctible Error line in
@@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_device *dev)
 			irq_err = REQ_IRQ_ERR_SFTY;
 			goto irq_error;
 		}
+		/* disable the irq at bootup and only enable at link up */
+		stmmac_safety_irq_configuration(priv, false);
 	}
 
 	return 0;

-- 
2.34.1


