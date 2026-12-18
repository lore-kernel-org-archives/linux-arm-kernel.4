Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657F8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=027j4AuK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkfMueMS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlXk4Bml
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XV7csoZZ4RLlM+b5mGi/mzdNOQHJXYj/W4hfEnY9DsA=; b=027j4AuKM4RjIE
	xXizfEvQDHFoVgyGPY1JftDhjhfIuMOZoWuUbUvE+efhwDedMMhFd32Oo/XDGqbhcKX6gxMi39haH
	0kd4yq8gxjjbmdzucHMf1fiG1xjKMGBdNyXQUjrDNYz31vrsw/nyHeGRcmBmWJNonk+4TKAmFZ5Qv
	kM65TfySjo+vhTdQ6J7mI6NsrUyGx2qvEzAJN36uBrIg127LA3z2CfKbbkQRpEVaDiLugN+S8WRjq
	2U5KrFmFDPAzvmCbQG03dEUF5qLxlQnBoRm25n9tYK8xCrFQNEKbONIdX5ionovJNLlojyuR3u9oT
	dqRzsQO6VD9b4hROeHQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUiV-00000001v9J-00kA;
	Fri, 18 Dec 2026 09:57:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUiC-00000001unI-0HBE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:57:21 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pvg41470314
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:57:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XV7csoZZ4RLlM+b5mGi/mzdNOQHJXYj/W4hfEnY9DsA=; b=IkfMueMS0GZQT33n
	ksTNtiIjSZcy5iwVOO6mDCfMQFZ/hhj5xF8tso1EfzU3lah6aGBwjxE0bdunIQe2
	Q0WGpZ7VninpdpKtr8KW1UkpAlquqR2p71XwUrsXzCbzA5QJTQKVROPr0De4Ff8Q
	kOJOfcQTkGG44UrMzpxXhzSO2Vf/NxzkWUP/K+vHH/xcr76etnENqBv+7qpC3wSV
	WAww7a4/ZWpZdzcxdW+EOh2AvHhKQhm0MbOcjoHUZFrXuW+eElO7pUggQjm5DeCB
	nkVD9eHV1LBLR4QTa2rLpV1pSM9bm7QuMWZBTXNknIY2lqwdKp8qCzn9I6Vhh1Xa
	2u1D8w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59pkt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:57:15 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so32085185ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587835; x=1798192635; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XV7csoZZ4RLlM+b5mGi/mzdNOQHJXYj/W4hfEnY9DsA=;
        b=GlXk4BmlWzNm+/w4OOjj9dKf4+ZVfmy1gCao3xLldY6b7HxkJsss1wS+o4ZkZTmRh5
         sw5IvF15xP3pqilpkqBLB+Xae9EXiHd12lKBJNnDtpyzvDcaQl4Yhrspk3GwhPtg/7YF
         P4cqrqGHOEfgV7jYZZeUx3efM/YSkd6NpTyEMKY4PQhJ0xW5e9BT1WglciurW032rbIW
         PuR3JadpmhhIuk/1v8l7tU0IWRJDoJcPnulBwRCMWv4/bnzcMKahcVc2mayKpubpGroW
         8NWT4omo5poKMMXJQrYzu8q/zswwfv+OcjBlSNzunuxwZYR2MSRkQjvmCgcyX63Q2Uon
         5TZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587835; x=1798192635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XV7csoZZ4RLlM+b5mGi/mzdNOQHJXYj/W4hfEnY9DsA=;
        b=MPsmkUpFE0WkYTtTzRFaIIeZfSULIceJYeL8Fi6d586YERwaKcg2tGtF+Mvc10RRvE
         Y9y8PEteqkn2DYuo5Ml+bVhbh965w+3P2H2hVUVnVAkwsqa476Nq+7Drcgj4A38lsH1K
         OChSHGYQwJ9f++VuK3kIhb5K224xRPGEcH30MPbgsL7Az/vZ5++z34vzneqTWLOHWNd7
         0XuR+ZSd5vTQcEyU1xBxanJilSyCvZKlwAHSJyI4aGScByK1OkzxkDJWoVACzVghfdum
         L5XPIWlAnSfv2OWNowvGoilUL8xI3CI4E69gO6a0FhiM3WWzB+KW9OAMVMd/BpwLskWN
         rLsw==
X-Forwarded-Encrypted: i=1; AL+hErGBBzOoRKD4gEPcwbkcXz4F2c8DMPHX2EEVA4WFb/jLBhC2QHUev6a62n7kMZJVXdFV9SlCGeR6PAV4pGgnU6Rc@lists.infradead.org
X-Gm-Message-State: AB4q+uHgvP8u5ntt15VUJfWFfGFMX23duadNYz6jXMvhyx+YsKhkfXz3
	VmaF2K2MYuTewrLavGqE8nt306C/B9qaplyVhe7DfWAlmfKQ5Yb7gFM7bTveAGua2VXPo2iTX8H
	vZHHKlYNAbr18rilsrCEV+N9NdPlnvULIoa1Uuuld6DCKfYMe3AYls3rDgnsoceYmcVOEyykPbh
	JSmg==
X-Gm-Gg: AZFdTZfdtLyG3dIxzfAblFjI8E1gyj28ZqQR3MAFLPxGwIJ9EXwY1iuXgYSdKaI2xSO
	04btyMCyu6n6FXqLBJuo9hr6X8He4qiLoevi+xkTTRSfxUiz+6QUcREx3aEiWeApdt9BdFc3Ve4
	E+iGZ8JmJNA/gd7XcXUdOQjWOOengUzGKxa/RKU176VZQKbVrBwOo+DQBhWDoyZkztRfNR2ge7H
	Svqni+737sUTI5x6ZNoRdlR4/L7zgTTPgWMSo5zoV1Zz5m8/g4yYsJdb7TEQzT9CTU7gddBR453
	OY2NInNwpnT4Rzd28WYlhzXtckVts3n+ZWgD6sIRTLJDEA1xu3U9Tk+pK/6WnANpue7oQn/DgQ3
	yDIsJFsIYjgY258uRF53UN1Xx+fnbcB/q9bmLytOIbxMfJCXcyzIsUqEVeNLpL8Legoi6fHHL7s
	98h4VVEaxjo/k5
X-Received: by 2002:a17:902:ced0:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f5488e0720mr44636525ad.2.1797587834685;
        Fri, 18 Dec 2026 01:57:14 -0800 (PST)
X-Received: by 2002:a17:902:ced0:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f5488e0720mr44636175ad.2.1797587834071;
        Fri, 18 Dec 2026 01:57:14 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:13 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:51 +0530
Subject: [PATCH net-next v6 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-8-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=6787;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ifdqJ+1D6Q9/WC37Wfqr4PVmlN2rq1eH/WRieq4orB8=;
 b=B0RpFjbJ0W7BWywhRNpUdL4/TWSKryOT2IIoo4DzzlIt7m6jUFSW1m0s+9CSedNIebH2XOvJ2
 cs/opjW2i/aAXnQnbHkNRvEt5Ii973Gffxp0JQQGjM33H4gKZOsDH1s
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9H+9gDcVaQRX
 2Oqry0oQ2P+kW0aLketm73IB2vyHwROkc6g7ek81N9LdGBPuN0rhgqtenc3xHroDualaS9LdfvR
 wpGh2Qu56NWvaoMg68SJtze2qx8iiwYmZfe9hFMJ1CZcSXQDYcZRa6TlDbAwoZ3gwa48QGxM+zT
 5H8JGKy5nv8dukPtOWzFOcYKPzFl54BO0/n7g9fX4khzGmcMu3yjXiBCx9fT82YUBHeyQPcB2yy
 V18tSQnRAbofjpcMSOsDInEySo4b1MvLqPFjrcHUuDEThjJFtXy5/lnQhbWMy2R6aamh667S/Ui
 ikjlgXeSGZwzSEVtAUYYx88CTXBWVnfaGLFlFBuYY+na9cXd/C8AnE8PBRs5SJtNDNtG19mY4d0
 5E+45lMqZ4OH0yEkg7S/V7/M39j+odYolvOFVIdtOGDMDfR8RNQ4LNT6liDHWRPPKS/kYHxMA2k
 DnrzWqr58+gw0zIkmYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1Bl0SFkHSnwq
 CzHbcoTpRVw1CyJieBEVx82mOCwBrXM9SqUwFRNyWVUjbuaVkeC+PuGNPrdqMEKrT2A3TfJuHAC
 ixsRVOiLAvnILVEQgui0TqZAqoPoVr8=
X-Proofpoint-ORIG-GUID: bAHhZwF-EdFv966hwmwcThY35osWU8Bf
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25037b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=BDltIdSbfS-nrqkbZpMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: bAHhZwF-EdFv966hwmwcThY35osWU8Bf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015716_828269_78CE4998 
X-CRM114-Status: GOOD (  25.38  )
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
index c3346b686999..8c4a54dcc996 100644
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
index d66acc0ecc03..f3c5090a470d 100644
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
@@ -725,18 +730,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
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
@@ -745,7 +794,12 @@ static int ethqos_clks_config(void *priv, bool enabled)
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
@@ -773,6 +827,52 @@ static void ethqos_ptp_clk_freq_config(struct stmmac_priv *priv)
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
@@ -780,6 +880,10 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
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


