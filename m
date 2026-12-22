Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F714606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r6NFfBe5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGsVUlyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLOjYHek
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=; b=r6NFfBe5ETzL7w
	xEw9+zBx0kTOys4CNHmNL/QrWwShO5Y9uIWCcpDxI713PsPV8P69epS9POdu7IpxS2BZT9g86wCQA
	HPe+edvxz/uuKamjBWtelt8HA6OTReiURDYmv+jj2qyiRhVQjFTviy80uEH4bVPG3ODyMrMLmgrX4
	P1Ye14pxhoAvMq3b6tfSyvQnainZO7uq+o+LkWvQiguQc0GN+3pxIp6XMOKgXU6JiHJSXvfGv2pt4
	039a0+v8CvTabGvccSNJumBYesF1s4KdZSYy1aPZbsJIyYjx5rdxGNYW7yxn9I7KX++LY5tnw8d84
	UU0h6d9fuGadlM5ojrSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3ZI-0000000BDTX-1Vmn;
	Tue, 22 Dec 2026 17:22:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Z6-0000000BDKV-2YFC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:22:30 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4XkZ833671
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:22:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=; b=nGsVUlyCrZcn7ZO/
	TWdPSrl9v+yxKed7FRAY7tg9nFYj24ZraPv6koAAoQvzBgrd+2O6izg0M/qKGeuP
	RKpvvKgUX5zA8zZJlaIgEVQk2avgqrz4LZQ+6Lifx0yn3wX4pWm7IL4xCkzWsNPl
	X+9cxv7fHexAgyjcTIEB0Glc2bsEW8c9EbtSFPCLcUq4tXtkinaGRahYaUblUM8W
	UEUKR7xRNku5GiqqirddqLg/Mglx6d749kC5YhQUQVqOWNiWToIDEyuc4sW00ROX
	1Lut3chVWumO4DvgbvEdNsK0BSKx/EBspSyH3UlTwZG+D25ZiLBDsYKIXIas/Zof
	k3f8wg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tj8ke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 17:22:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so923666a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960139; x=1798564939; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=;
        b=OLOjYHekr16creZsncABkh5CTXIlrMxNE4eAp/rrV35s/NUdRAfir+Ijb/XSXWTtKI
         kVeg0ylJJ2tUjFXiKd2ROUeDTfMWgNbTSc9bKOkDUbp7Oj0KnFOaKFpdlpngdShchxEG
         g2BuMF4LLI2f+8IKiYnB79CPw+wB1JzJ3cGzK2GRHiq2Q60IsuZuQdYFWmYhKRHL+3Jg
         6WhN17jKKuipDjt+oKhuVfcCOp9PBVeqrg8nu7K2nWBdrv117hXwnOOJaGG/pA14rzfP
         Jsj9jX19ozcJ4K0f+zkPSmLASCPmAUGuHcmbxRmpck9d+ffV2MCjQtujFCh6sqAMx3kM
         0NWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960139; x=1798564939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XOmwR8TJozphjtNlRsdmZJDxMfSKyA5OaEKgOZq+cws=;
        b=UE46gc7JtIGzgelMrPeXePoT0HZQGSKA2v2ubfgtgylMa/xYfcgi6lIJxIkObRilwc
         vg7IN4V29gCfgB5ATpBHj7ib9R8c6Whp2ddnKUgUYeUniRHpmJxCr7HAwwHfxZJgkOZ4
         /jAvUxb6aOtNMKMUyxD4Zx519gn6rAkwaBM5quFz/GW6+7/5Zxcg/KdPhRk5FuCkWgzO
         AsSAfSLL0gTlCvyfD5ZurzTKIfNqnHlYyXVaw2WJ5i+Qwdv/WqL0Xn75KBjt/boBYfp2
         H7W3gUY5KrfqNS+K21t3j3pceFPIdsqhDGQYUt/qsOg+Hj9fu5vX0/Vqf1QTHm/7PWia
         OYZw==
X-Forwarded-Encrypted: i=1; AL+hErHz6zojp2TcLinuE1b5Mf1QskvxvMDiRNpiTveYqxPptYXWxDCRD5/Jb1POuzxijiUn3UQAU0p0fQ1LnP9G8dpY@lists.infradead.org
X-Gm-Message-State: AB4q+uE1ciZnlEUdJNlnbyoZX9B817pBbEz+Y812/fRV/MEb2U8ED516
	t2NNYTXo7uL96jSWyi5WyZlohoTKbEMspcbSHVnQZ4XwSjYfjIOnBOS4bDSZQGnZ6Aen8mdUcng
	WGrh5PvCHH6QfJi/bqRBcXZqbCXrK0AkJv1Mk5XKLgNKfwJHZoiZWMgqLu8/G3g0GDEFk7kO1tM
	XOtg==
X-Gm-Gg: AZFdTZcOfCnSOtSZt8lkNnzQP17/2afHwrbm76Eibh2ZNG/5/iWLGjtdnyRB5TprisI
	cLlyhI2tQhxdSSUTdxqErOJtnGQTAHrtPyqslktCOOI1AhLgSDk4LPnmqEh25DcF9AmNBZ5K/zS
	vD+R8RMkXirJSZbXi58SKKNU0XUVqa1JQVFy3Y77RdXgoZX8JbFz6HofvG7cGEjzynQsL9xuV/4
	ZnoSngUdaB3O0Xs2Ons20VTgTri52Dh6Li+H4l9ufGTarEEYzzkYZZpUKHrT+O6iHpoRTLjdk62
	i8c5tmbIAMlcU9m9FbuJ1agim/UqR1r6iEPUmf9Ygdcq3Ek2RMiYQfEpNMC8TOG9i8RE5mKta6V
	P31sWptks0G3AoHfgw9H7ZjjN+godhqukkekrqysF6Sbt1hTar6yffxQUk7TTmcippI5w4TvAWv
	wnOUhcrUjRpuqSJw==
X-Received: by 2002:a17:90b:498d:b0:3bb:b709:bd91 with SMTP id 98e67ed59e1d1-3bbbaea045fmr2444352a91.3.1797960138979;
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:498d:b0:3bb:b709:bd91 with SMTP id 98e67ed59e1d1-3bbbaea045fmr2444320a91.3.1797960138453;
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:18 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:56 +0530
Subject: [PATCH RFC net-next v2 10/11] net: stmmac: qcom-ethqos: Select
 SGMII loopback through match data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-10-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=3908;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=Sa5wt6zOsHZLcLn3pql0V6klYYKJvHm2MJ5hI0xbjxM=;
 b=2ySRL3iYSJU98u8F5aGcSjM1jGvXBT1BovIC2X+tjQJkjiOVN8CLhHVMqTpjfLPyvRn9ZkjFV
 qmg37HakjtpCU3PTXCpkYkl2ImphSleOw6/4f9OJSTiKcxTjuxVYcrp
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX/rGR1YDru8H0
 VH7Wu6k4ToZ73kaqBxjJa4PcDDzLLSicB6DMYXk0Gt/na2wX7VinyI9J6bof2W7Hdon4D8aIDp9
 X65nV4KL1pbECMyK3l0FtndDufooGkA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX1TjVwbGXT3xE
 l0yuobru3JxN51LVOC625YONOwC5d+rF2JxAVHF5M53Bvf+DsfNX3mAlxyy+Po2fcGlo08xnO+S
 to1Z2ys3P3ucSM4g+elD8ZLNhiPM9ACvYZeBM7Zq+qa89WQUAIXNZhk6kZF4cxdW7DlRzLvJtNI
 PuXZRP1ZaNPYBX6PumUeYQl4BjhIM6DsGvu+rHjnMXxn/9tdC87xcTHD8Jjkt+tkYc9V9RVJyPT
 w45jeAxmoSLaezhmk7+M9NANROskPxttex5euX5fh0FTg1yy6RZ0/GMG1a5lP6VGQ66ZdhA4Eg/
 UaXMJEQ8t5+vy9fTd6kG3viMYxNut1LFOdIPrIc9pwcRpjRDXtgw8uN6Rnwm0yrMuCFeK9sOAON
 pxqBG+vTnO8ojy1b7WRp/NU1l313i2PDHxw0E4DHXe/TYG3EF83sxyKM6eP9vzOhkV6WevUY0S3
 fj3LyXJBgB3RTHe32GQ==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2ab1cb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VGhPvRUtp_pjF-3u1b4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: xYQFMhRrulEf93Niu4BpfsWr2IOlPbg5
X-Proofpoint-ORIG-GUID: xYQFMhRrulEf93Niu4BpfsWr2IOlPbg5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_092220_696750_5460D07C 
X-CRM114-Status: GOOD (  20.81  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace needs_sgmii_loopback with a match-data callback. Point the two
existing v4 users at the current SGMII implementation, preserving the
same SGMII and 2500BASE-X filtering and call order.

This lets integrations select a different wrapper register while keeping
the clock and reset paths free of compatible checks.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index a5f0be3dbfd1..8ae1fe3beffd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -99,7 +99,7 @@ struct ethqos_emac_driver_data {
 	u8 dma_addr_width;
 	const char *link_clk_name;
 	struct dwmac4_addrs dwmac4_addrs;
-	bool needs_sgmii_loopback;
+	void (*set_sgmii_loopback)(struct qcom_ethqos *ethqos, bool enable);
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
@@ -197,9 +197,8 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 static void
 qcom_ethqos_set_sgmii_loopback(struct qcom_ethqos *ethqos, bool enable)
 {
-	if (!ethqos->data->needs_sgmii_loopback ||
-	    (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
-	     ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII))
+	if (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII)
 		return;
 
 	rgmii_updatel(ethqos,
@@ -300,7 +299,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 	.rgmii_config_loopback_en = false,
 	.has_emac_ge_3 = true,
 	.link_clk_name = "phyaux",
-	.needs_sgmii_loopback = true,
+	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dma_addr_width = 36,
 	.dwmac4_addrs = {
 		.dma_chan = 0x00008100,
@@ -323,9 +322,9 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
 
 static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.has_emac_ge_3 = true,
-	.needs_sgmii_loopback = true,
 	.dma_addr_width = 36,
 	.ptp_clk_rate = 230400000,
+	.set_sgmii_loopback = qcom_ethqos_set_sgmii_loopback,
 	.dwmac4_addrs = {
 		.dma_chan = 0x00008100,
 		.dma_chan_offset = 0x1000,
@@ -677,11 +676,12 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	struct qcom_ethqos *ethqos = priv;
 	int ret = 0;
 
-	qcom_ethqos_set_sgmii_loopback(ethqos, false);
+	if (ethqos->data->set_sgmii_loopback)
+		ethqos->data->set_sgmii_loopback(ethqos, false);
 
 	/* The interface mode is only known once phylink has resolved it and
 	 * may change at runtime, so keep it in sync for later
-	 * serdes_powerup() and qcom_ethqos_set_sgmii_loopback() calls.
+	 * serdes_powerup() and set_sgmii_loopback() calls.
 	 */
 	ethqos->phy_mode = interface;
 
@@ -710,7 +710,8 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		 * cycled. The actual configuration will be adjusted once
 		 * ethqos' fix_mac_speed() method is invoked.
 		 */
-		qcom_ethqos_set_sgmii_loopback(ethqos, true);
+		if (ethqos->data->set_sgmii_loopback)
+			ethqos->data->set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
 	} else {
 		clk_disable_unprepare(ethqos->link_clk);
@@ -769,7 +770,8 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 		return ret;
 
 	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
-	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	if (ethqos->data->set_sgmii_loopback)
+		ethqos->data->set_sgmii_loopback(ethqos, true);
 	ethqos_set_func_clk_en(ethqos);
 
 	switch (ethqos->phy_mode) {

-- 
2.34.1


