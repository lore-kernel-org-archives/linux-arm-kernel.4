Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935C0606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KOajPLk+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lSwlY0kl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iwy34yfI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=; b=KOajPLk+K0tElg
	ffrpKHeMtQu4ErWBH8QO9r3GByvVuiaQuuXPtqOqDZyRAElSsCXNOXJVRhPr90/JTgNvWXkf0ePsC
	TW6nf/1+rwvh3VVhQi0gVFSrW4wQfSsHPD7uXICZV2ks/xEuVPNa4151IDrMevR0TCi6ZNr1QqaPC
	fcEp5vatyw18Luggd7dbHY29QRUZ3JN+/KLqIaWvgGkidMEV592IGqjM2YDzd2d+y6j9h2Rl17o/3
	qAf7eaWvHAWxDjp5tG3nJD5H0f57yArzRQBwrQi6M8KvtZWsn2jVnEMeJiEv4eE3tgiw/Gq6bez6V
	vAgYG4V4XvXGSOkPenOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Rp-00000007v4y-0YTy;
	Mon, 14 Dec 2026 14:54:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Rh-00000007uzs-3EsK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:54:39 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9hH963857
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=; b=lSwlY0klYZ8HjMxR
	OxjTQaGZa1VVJ+8ZWMKRzY6nLgibERAES0necZEDu4x8LzegbLzZuXH6qcZUfPbM
	xGloBlpGGnubtozwalsU++u6bg0+rmU4zciROLcp8P4ItuOnguZX9Mci3VA9714B
	oyoIP6k7GLHHyB9EpafgKEftJHYgR3QtRDM08F/sf78TkMieqrV3A7fGtRKRM+Gv
	8+lV6GwdBIbKQ2/9cPNKYJjhWCRVHxU2sEd5A8OUzts0AfD+R7qO0UWLXctVJ6ZK
	KnyTYW0aGX5CfFIoAEuf+PYsA/oBw67yRQ+R0IrTH+D1p3s+neRTMbHiBbGESOoB
	tlt+Ug==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjqbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso2171108b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260072; x=1797864872; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=;
        b=Iwy34yfI5FjMljvXhOmRj4T+14rC30aLlmHDTw0sGzxbjWkIEuMY6jdM344bXxzvxG
         /YeLeBKKU0enI/xh54gq7R2fWh6xEgl+8LZbNeSYE56JkkYGpJggdR8EWjWU0QTXDUsa
         mgdYWSlNaw3vCAQnRKHwsk2LDPz0UZxeRKxhE5pGI/Q4XKOZL9ncIG6gbOoZxugFBh+F
         tzWNQVfdK8R7x6+qSMEOPbXd+UnN+SYUB5jfs/ce6ZQh9yn5Jo/okacU+ozlwO0Li6CU
         4u1DQNYEMez5PQ1fR99gnmFGMQK404iCCwrJolUPCphNgUONyrxEmcFYeXnAMGZQbrji
         AH7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260072; x=1797864872;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1BkIwGHzv3Gxbo9abq2H8DkyW4TO+zneGrM6p26LP4=;
        b=zOavBA9CknFc3fSsyjnhko1SeGsHuCRCY9wQNx2THP0z3dvvs20TH2Qq+yjcmh2cMe
         Jj2K9c7QgNJYREEJg6gnO2Ynx1UmU1pxBO/1WU1WViXTYbPqRnuorBdtZ1Qc8jSuGg/z
         i721P6QwJFSCSDsxo1wCHf1k+Heg+Dz/9HWG9da+lVh+MRBX+Kp8kdYlHsOHDIJU+tw4
         MtA+rbshVtRFhThyPeZi/cuJ7sHhUsTMnybzNJsCO/AwlSETo74snj0ICLMpSWAhdS/y
         Z9HxrEHlh8U7Smk76f2zj2SKOYDUH+c1y3Xd/yWPQZ1aFdCKlWLuRSO4m49bbgpC3oKL
         tZXg==
X-Forwarded-Encrypted: i=1; AL+hErHpXfZAO2H5DJXpjM1Jg76MMxbM/s4Dm5WmgyQI3DpgPaJRE6osNsiDcZC5KQfpg4fuqrqc/q+bl4AF2sqsv6P5@lists.infradead.org
X-Gm-Message-State: AB4q+uHjmP7/w3wLPloS0bCdYep8K7ms9DYyAupk5jF5fNHHhXnT1xsG
	sIEprFlpqjpsuIV1n7i9JxEbQPnKMoSRuwP2XMe1fjrh4gbDpiKKjJ6cqYW1+kr6y0RczCebFcg
	AdeaysA6V6gHM+AouN5ZTZ8/kWfoJ5/i0Ek6VoHTw7QMuihJY2lnynURp3UAWVj7HEu4T5nME79
	8wrA==
X-Gm-Gg: AZFdTZd/BCNRC+xQ5v5Y4r34vvJWHRvLXNP+PqYbFfk6CM0/iS9sTeCyYT7zT3gJ/ca
	rIVUV2ZVnOvcgrhqusLrv41bD9BvcR+I5B6js8wSDrEsED6KfF4I3tJWX4MrTygmKlM8FI3t4ra
	5A+7ibwkS4TD9QKThDILU7RqKVAMAl/o1N4/Cl2t8uwQHaarXzCQwq2OJBIUocgh344DA1+I9/C
	KnlQB7lAH19vA86kbESIhhBPNyywH49KdrqDuGWae7QsILrxChd7uEbO1gxHKkczgXXMP24aAWi
	QcUwtLY9T4AxHC9/zr6puivdjEFKr2SqzKW2dgvHdHDn/IxyfRIzdCQvA1OwYL6uT98Hl8LFkNa
	AT6NWkA1DGN1O88SjT/wAYopD0srgjFbv+Oy+IgqdYgQgmPzGp7Gq4wLBVdRq+fdWDW+SAEDU6v
	9jV8w=
X-Received: by 2002:a17:90b:1fd0:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8e0426514mr5905828a91.1.1797260071539;
        Mon, 14 Dec 2026 06:54:31 -0800 (PST)
X-Received: by 2002:a17:90b:1fd0:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b8e0426514mr5905766a91.1.1797260070870;
        Mon, 14 Dec 2026 06:54:30 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:30 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:15 +0530
Subject: [PATCH net-next v5 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=6787;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=TUHGnUQdiFCPP5I1K2tg78X+5dL4GL9Un8k8gwfPLzI=;
 b=mspS4HJGP1THdiPxUvTGkBCaGq4Vc05F5auYLREHpyOPng1c6oO6yl6onYyzvAvayaTo2VkLq
 TLSG7APwJssC79J4PkUMahWrOKARW2lZH+0A6ojyHac4onqF26/1h72
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6wDrlBm4yQg0
 uUTt6W1mqFI+W1wY7cRb+XrskP6QEYbtL83mNaJbqSTMazHwrAiWyXfnD3Me3AbELEKkDArqJt3
 OBrjkzcZ7Q3+qJUWJgoOkCoVI4+sE+U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX7NyKKezdk/0F
 FsRjVIfP6184b0+O88TraAylfTpJPfPtbmTaEsGz8bZfj6TOOJQ52+8edvhNNOsYF/QVwCwg5yT
 YWtLKrdnsImgPMm2gmEmDWzIIF3r9SHmrRtSCm8UlFv3+Cs+2FHoqKvLlMN4QLGqlSSzH6TAyII
 Th/rY+JZdjvQrtD5iqObk7801syycVssP8ATaR46aS/s80q66to5j+GPfjH9YZ6/Pxr3x5hFy8J
 aQRVah2U42sf8nVVaYcbV5FPL0Wpvy3tjUVB2s4hQEzCUVQ3Mri7NLzv5oDROG1x12kiFdCbHYr
 VwLt2iiPM8wFl7+Li44a6uwf33ecePffMJ/bHR3VxdPTjZ5LkNSMS3IXrdqVErpEa2c6MwW2DU5
 pX8s3d0OK9LhNg3sKLcrYLPCI+FMnK5plKgs0XpqGo9pHrJBf78s57EE3v1DFpoegxik7nfa4mB
 pt65Ww5d/rMW4bsGJyA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200328 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=k8d0eEfT8buLz8A-5AEA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 8aVhkwOm--YtAV5DrruJg5-_L3NBOZFN
X-Proofpoint-GUID: 8aVhkwOm--YtAV5DrruJg5-_L3NBOZFN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065433_999562_B83E9645 
X-CRM114-Status: GOOD (  25.50  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some SoCs gate the EMAC DMA path behind dedicated AXI clocks. Add
per-platform clock-name lists and configure them as a single
multi-clock OPP. The OPP core programs every clock rate and propagates
the required power state.

Select PM_OPP because DWMAC_QCOM_ETHQOS calls PM OPP APIs for
compatibles that describe AXI OPP clocks.

No functional change for existing compatibles. This will help us when
we add support for Shikra.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: pass the requested frequency to qcom_ethqos_set_opp() and pass
ULONG_MAX at the caller.
---
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 104 +++++++++++++++++++++
 2 files changed, 105 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c6559e749c0c..15639666e837 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -146,6 +146,7 @@ config DWMAC_QCOM_ETHQOS
 	tristate "Qualcomm ETHQOS support"
 	default ARCH_QCOM
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
+	select PM_OPP
 	help
 	  Support for the Qualcomm ETHQOS core.
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 0d626247c61f..1da727fb8c59 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -6,6 +6,7 @@
 #include <linux/of_net.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
 
@@ -102,6 +103,8 @@ struct ethqos_emac_driver_data {
 	const char *link_clk_name;
 	const struct dwmac4_addrs *dwmac4_addrs;
 	bool needs_sgmii_loopback;
+	const char * const *noc_clk_names;
+	unsigned int num_noc_clks;
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
@@ -119,6 +122,8 @@ struct qcom_ethqos {
 	phy_interface_t phy_mode;
 	struct dev_pm_domain_list *pds;
 	const struct ethqos_emac_driver_data *data;
+	struct clk_bulk_data *noc_clks;
+	unsigned int num_noc_clks;
 };
 
 static u32 rgmii_readl(struct qcom_ethqos *ethqos, unsigned int offset)
@@ -726,18 +731,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	return ret;
 }
 
+static int qcom_ethqos_set_opp(struct qcom_ethqos *ethqos,
+			       unsigned long requested_freq)
+{
+	struct device *dev = &ethqos->pdev->dev;
+	unsigned long freq = requested_freq;
+	struct dev_pm_opp *opp;
+	int ret;
+
+	opp = dev_pm_opp_find_freq_floor_indexed(dev, &freq, 0);
+	if (IS_ERR(opp)) {
+		ret = PTR_ERR(opp);
+		dev_err(dev, "Failed to find AXI NOC OPP: %d\n", ret);
+		return ret;
+	}
+
+	ret = dev_pm_opp_set_opp(dev, opp);
+	dev_pm_opp_put(opp);
+
+	return ret;
+}
+
 static int ethqos_clks_config(void *priv, bool enabled)
 {
 	struct qcom_ethqos *ethqos = priv;
 	int ret = 0;
 
 	if (enabled) {
+		if (ethqos->num_noc_clks) {
+			ret = qcom_ethqos_set_opp(ethqos, ULONG_MAX);
+			if (ret) {
+				dev_err(&ethqos->pdev->dev,
+					"NOC OPP set failed: %d\n", ret);
+				return ret;
+			}
+		}
+
 		ret = clk_prepare_enable(ethqos->link_clk);
 		if (ret) {
 			dev_err(&ethqos->pdev->dev, "link_clk enable failed\n");
+			if (ethqos->num_noc_clks)
+				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
 			return ret;
 		}
 
+		if (ethqos->num_noc_clks) {
+			ret = clk_bulk_prepare_enable(ethqos->num_noc_clks,
+						      ethqos->noc_clks);
+			if (ret) {
+				dev_err(&ethqos->pdev->dev,
+					"NOC clocks enable failed: %d\n", ret);
+				clk_disable_unprepare(ethqos->link_clk);
+				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
+				return ret;
+			}
+		}
+
 		/* Enable functional clock to prevent DMA reset to timeout due
 		 * to lacking PHY clock after the hardware block has been power
 		 * cycled. The actual configuration will be adjusted once
@@ -746,7 +795,12 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		qcom_ethqos_set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
 	} else {
+		if (ethqos->num_noc_clks)
+			clk_bulk_disable_unprepare(ethqos->num_noc_clks,
+						   ethqos->noc_clks);
 		clk_disable_unprepare(ethqos->link_clk);
+		if (ethqos->num_noc_clks)
+			dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
 	}
 
 	return ret;
@@ -774,6 +828,52 @@ static void ethqos_ptp_clk_freq_config(struct stmmac_priv *priv)
 	netdev_dbg(priv->dev, "PTP rate %lu\n", plat_dat->clk_ptp_rate);
 }
 
+static void qcom_ethqos_noc_opp_cleanup(void *dev)
+{
+	dev_pm_opp_set_rate(dev, 0);
+}
+
+/* Some SoCs gate NOC access behind dedicated clocks. Acquire them here
+ * and set up an OPP table to vote for the required rate and power.
+ */
+static int qcom_ethqos_init_noc_clks(struct qcom_ethqos *ethqos,
+				     const struct ethqos_emac_driver_data *data)
+{
+	struct dev_pm_opp_config config = {
+		.clk_names = data->noc_clk_names,
+		.config_clks = dev_pm_opp_config_clks_simple,
+	};
+	struct device *dev = &ethqos->pdev->dev;
+	unsigned int i;
+	int ret;
+
+	if (!data->num_noc_clks)
+		return 0;
+
+	ethqos->noc_clks = devm_kcalloc(dev, data->num_noc_clks,
+					sizeof(*ethqos->noc_clks), GFP_KERNEL);
+	if (!ethqos->noc_clks)
+		return -ENOMEM;
+
+	for (i = 0; i < data->num_noc_clks; i++)
+		ethqos->noc_clks[i].id = data->noc_clk_names[i];
+	ethqos->num_noc_clks = data->num_noc_clks;
+
+	ret = devm_clk_bulk_get(dev, ethqos->num_noc_clks, ethqos->noc_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get NOC clocks\n");
+
+	ret = devm_pm_opp_set_config(dev, &config);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure OPP clocks\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add OPP table\n");
+
+	return devm_add_action_or_reset(dev, qcom_ethqos_noc_opp_cleanup, dev);
+}
+
 static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 			     struct plat_stmmacenet_data *plat_dat)
 {
@@ -781,6 +881,10 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	struct device *dev = &pdev->dev;
 	int ret;
 
+	ret = qcom_ethqos_init_noc_clks(ethqos, ethqos->data);
+	if (ret)
+		return ret;
+
 	ethqos->rgmii_base = devm_platform_ioremap_resource_byname(pdev, "rgmii");
 	if (IS_ERR(ethqos->rgmii_base))
 		return dev_err_probe(dev, PTR_ERR(ethqos->rgmii_base),

-- 
2.34.1


