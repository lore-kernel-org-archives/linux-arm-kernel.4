Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85355606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=chj6VlZ5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C/WCbSqs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CKnzZenG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=; b=chj6VlZ5mwl2lm
	pG+Amyb0JOxoFtbXmJkd4Tk65YhCrLKLE8sephnA4g/hitHJL2j2ks66JENBpcswWHAligwy6M9XS
	5ltXO27kUB4fzOFjOPJBhe5XqlLVvqDRGNVkTPVNHE9N2wN4CknikE/HXj/WBLlSjJGD0KiYWB1Vu
	he5S5wgqF3AOJFxar757Z4XsKPxJbD3xNFdI34jkpG3R+UE6fn6ceuXvlq+KMuKZur/m9LwqkDQzX
	9Psve6Iw9kfvgIxczcihK9SGphiMipVdlpXjU4zq68M1K64w5yMgpn0aVJ3yz/QQ9TkPi696fw/UG
	fLAYpjVo/DBptf9ly0gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUiU-00000001v8r-2B8d;
	Fri, 18 Dec 2026 09:57:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUi4-00000001uf7-269R
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:57:13 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4fg3189002
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:57:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=; b=C/WCbSqsB+Zay4rb
	QgD9x3mDssnGfESDSsuV9PT61yTA1raAFUDevvpUr7rDzk/opSh7OHfbKpHwowK9
	xTwSHcHwrUEVz7Rnr02h/8PYnDFredTXKOKYdsr/SW4OheCj5aiATibygI+iA3k7
	OmwaPdXSNV8xE06ETrJMyq+cfVRfABq+LxPX7py891SUnweWIfQ1DPZGUyc+lufW
	kVnC3J73KygeY/GBtwbcAXbICb3bFmw5xL63uUdJoBYHn4tHjbv5AjeMvktZAykz
	fwbDsvxLyz03TtEQayKxLESLHp4qjMo19JgC9zCR5/3LVshK/M4DbXvbkW9XxKhG
	TICL0A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:57:07 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20fbb4420so7398735ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587826; x=1798192626; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=;
        b=CKnzZenGEA4rJhCJ6eoRrbLq20Gtkq5UuVNv/a8EOJ5uD4Ofza6MFBdGyUt5xRvxNR
         0xXwJLb+UMFS/6PlNk3T41E4F5hOIuP77lJZ3E1lSdfpgSZ2mMvVv7sw/qpTVmXPsbNC
         6rQ8kXvjdoc9fjhkXeD5hudIG/S80VwXEjStG22Wqf3XUE+vh3gDngTahwyAntHSB00e
         uiTXO3n+v+UmaMujxpRowKPkMc1ZKF5adkSYofRZs+pbmS2LabPoiIj62PKJWdHtEPqD
         R1u/XtTktzkUcfTWAdhAFwq878q4Pf7arydoDEe67crN+RM24bKlFwXhs5b3KkOdbwp4
         RXFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587826; x=1798192626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVdZtiaYKBwTsn72KWPLiwkrlo+HdRSd1L/9mI70Or0=;
        b=oNAkEwEPJcergAUJrbp7yFJ8bKx53uv9eqq7f+MjJpvDEz01XOumaHWoRSiBLIsGRb
         wNZTCv1J1ObO67VnLP7Q7Not+iMmOtSNdSJEBMWMSfDR7kP2KAWL48Lhetx05XBFtZXK
         05drJDaRhi2qaIKQlQtMRikYQEGnxUNUd1JJQ8VAjs3mo1VMbv9cUGMUVAocTn4UzDPa
         NkRhpuFMz25Q++MEVtjbtJ4R4mwkkTYnPvl3MQ3BcQUVv6Cyv5t9OlbxHcqmNYd7MZKC
         0evAEU1GdPeqhRPEZtIUY7lHVjWMdyoUAOJhEjX0v49pxpodgnMj9AlKeU9Xrcgj+Fk/
         vPCA==
X-Forwarded-Encrypted: i=1; AL+hErEIS3lSoG4QiVAsaZOPfXY4x5UzLYBm0aZHG4s5rRKPhVJD60LNMG9IIpYWFOVGQxq5UeLNya3rQPnOTC8pjVLK@lists.infradead.org
X-Gm-Message-State: AB4q+uEyhjwz71zdaqzrcPWVmXk5b5fBNJuLENqp7UrG2OxEX9RgGOXc
	xZEgx21UWKqPWybJGWn1a2ZWpq0ZHGu2cZGFMlkaxsOp1VbQFLGssn9msdsWJUKDkqG4RCcTzZV
	lt234aBdG9y72bpq9z9gntuFS1cada/W7WS7s6b2u7e+j+Fsrd+ReJgrfcu4OkJfpJGyBmPnCji
	KYOw==
X-Gm-Gg: AZFdTZeOH5Xgd5s/ZU+8HJ/paurTavPzOsvg6XvvqW890bedzlXXoWUWFwGcDwnOjI5
	IztntxvBvfkkzQ1g27BZqmedSItqc+68gGG2M9QX85e+XPJrz637fLi/N8PUiap83Nr5uM24JFK
	rtWF/yT7GwONg2Jz8UNlRh9g8YtAkSA5VNkuY+miD1kn2tTZc6TGy9CSEZtqDhu5eac816mDbZO
	EiNFWONtkykid2gWale9iyOTMLB/6MrqFJ/xW1F+heC/bsm3yAGVzTRhnbhr7rI6UiwRWg3tCqc
	cI2nBOyxukkfutW1LfQURoDvRoRDoizpvWxWtl04K+NspuyVPbGvjVYyheroFP1J31u7LX+1jGr
	gJDnLK0evKn77uckOEta64SdkV8FnLQ45/rofE3y9eBDJ8OX3XWR1hI/QveCvBlQoAnEeH1K8Rt
	jrQ0LRzkFkd2DP
X-Received: by 2002:a17:903:196b:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f54887fee9mr36549875ad.3.1797587826367;
        Fri, 18 Dec 2026 01:57:06 -0800 (PST)
X-Received: by 2002:a17:903:196b:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f54887fee9mr36549555ad.3.1797587825688;
        Fri, 18 Dec 2026 01:57:05 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:05 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:50 +0530
Subject: [PATCH net-next v6 07/10] net: stmmac: qcom-ethqos: share common
 GMAC4 address table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-7-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=4952;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=hHkb45bNfzOQCDvu8hxJQAOd3KqFM8d4EW7Q+YgbKzo=;
 b=YKnHtOXE4ubmhhNUIUuMPpL/eiC6BuiadQFAkqEw2dMlGw1RLDBgFb8BvhdJf/jHnsP389ioF
 awzWeLwuf6TDH0+S7Yjfi/NpXjTTq6ytb9KCVzNYp5oMCidYLgX+eJg
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5XA/SO+ZTtAu
 wEe3FwVQs9aC5T97X46PyiAEwZoTh425kbTuwvJKO90ZZxt4ukdwOTOI7G2wVA2i2vcIqcf4jsF
 Hvcjk0J7x54YcxA3BciDYQl0W84K7tI=
X-Proofpoint-GUID: I31tpWuXgOe5KTmyv4b1pJwFhzG_E1fY
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b250373 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=koHM5ydvv4bFC7S24qUA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3+LOEnZEZf6M
 CSnEKNoKoDEBIq4fBU+bsc2gGNBpULr1fsFII/XEjtA/+FHG46d59jpfRqY2uwPm0fe/y8GgXhQ
 5qlVXij6KtTWy/lQGLH4ncXn/vr6IAqkOYdK7gaw6j/HbX4bhhSV8DxUOwE+WCuWD33mEM+UkhA
 lBrj23haPzcX2tM+X87V5yQEb5T2vd8+Ju5gC25gmQMMjJcOjeG71Tz/8npoqVLdAN3FUGZQeSL
 i+KGc1pFxsLS4/9f62hdqQo7X7BTO1ys9m+Y+FD6vpgjXsXItpQmofov5iIZQIiNvHDlzfrnXyu
 R3Ej/3Orp20+6ptQUlAkQw58XHYS0es9gKRYYUx4M+lGsFy+xplbU7Y4nvyBR0EaFtWZq5Da+UK
 zasByptXxy7+Ae5UxW+w+ZVt8VQEZelYXagHv/hpyzPnx4groLdhsIYxTIhJZAyAU5huiO4/gx5
 enMbLPsneI3L2rUVFOA==
X-Proofpoint-ORIG-GUID: I31tpWuXgOe5KTmyv4b1pJwFhzG_E1fY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015711_186173_205F26D2 
X-CRM114-Status: GOOD (  16.46  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several ETHQOS versions use identical GMAC4 DMA and MTL address offsets.
Store the descriptor once and let per-compatible data reference it.

Use its presence, rather than has_emac_ge_3, when passing it to stmmac
core. This keeps address-table ownership independent of the feature
flag.

No functional change intended.

Suggested-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 74 +++++++---------------
 1 file changed, 23 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 48864b9b06ff..d66acc0ecc03 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -100,7 +100,7 @@ struct ethqos_emac_driver_data {
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
-	struct dwmac4_addrs dwmac4_addrs;
+	const struct dwmac4_addrs *dwmac4_addrs;
 	bool needs_sgmii_loopback;
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
@@ -261,6 +261,23 @@ static const struct ethqos_emac_driver_data emac_v2_1_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct dwmac4_addrs ethqos_dwmac4_addrs = {
+	.dma_chan = 0x00008100,
+	.dma_chan_offset = 0x1000,
+	.mtl_chan = 0x00008000,
+	.mtl_chan_offset = 0x1000,
+	.mtl_ets_ctrl = 0x00008010,
+	.mtl_ets_ctrl_offset = 0x1000,
+	.mtl_txq_weight = 0x00008018,
+	.mtl_txq_weight_offset = 0x1000,
+	.mtl_send_slp_cred = 0x0000801c,
+	.mtl_send_slp_cred_offset = 0x1000,
+	.mtl_high_cred = 0x00008020,
+	.mtl_high_cred_offset = 0x1000,
+	.mtl_low_cred = 0x00008024,
+	.mtl_low_cred_offset = 0x1000,
+};
+
 static const struct ethqos_emac_por emac_v3_0_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40c01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642c },
@@ -275,22 +292,7 @@ static const struct ethqos_emac_driver_data emac_v3_0_0_data = {
 	.num_rgmii_por = ARRAY_SIZE(emac_v3_0_0_por),
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -311,22 +313,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.link_clk_name = "phyaux",
 	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_hlos_setup,
 };
 
@@ -335,22 +322,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
 	.ptp_clk_rate = 230400000,
-	.dwmac4_addrs = {
-		.dma_chan = 0x00008100,
-		.dma_chan_offset = 0x1000,
-		.mtl_chan = 0x00008000,
-		.mtl_chan_offset = 0x1000,
-		.mtl_ets_ctrl = 0x00008010,
-		.mtl_ets_ctrl_offset = 0x1000,
-		.mtl_txq_weight = 0x00008018,
-		.mtl_txq_weight_offset = 0x1000,
-		.mtl_send_slp_cred = 0x0000801c,
-		.mtl_send_slp_cred_offset = 0x1000,
-		.mtl_high_cred = 0x00008020,
-		.mtl_high_cred_offset = 0x1000,
-		.mtl_low_cred = 0x00008024,
-		.mtl_low_cred_offset = 0x1000,
-	},
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
 	.setup = ethqos_scmi_setup,
 };
 
@@ -999,8 +971,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	plat_dat->bsp_priv = ethqos;
 	plat_dat->ptp_clk_freq_config = ethqos_ptp_clk_freq_config;
 	plat_dat->core_type = DWMAC_CORE_GMAC4;
-	if (data->has_emac_ge_3)
-		plat_dat->dwmac4_addrs = &data->dwmac4_addrs;
+	if (data->dwmac4_addrs)
+		plat_dat->dwmac4_addrs = data->dwmac4_addrs;
 	plat_dat->pmt = true;
 	if (of_property_read_bool(np, "snps,tso"))
 		plat_dat->flags |= STMMAC_FLAG_TSO_EN;

-- 
2.34.1


