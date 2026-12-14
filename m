Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27892606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G22XiI+Z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SziHvl92;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dtIit8lD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=; b=G22XiI+Zl52Gcl
	wrF85LWHOHgGtpBH+nSCF/cnRlntw0A1RAWYE3pVAjCfZjjY/ESv16kx7z1xGRCJsioSFUkp2jzUI
	GxLDExNviQ+OB6izDphfhu2/4yfQ3s3C6MQ17Ud9th/y661I+gC3kT8oMc0LCSBB/it43/6Bpu80q
	FgWZj1tRF4KhcsNP1e6IQ9Sl82ixXPZV/lPgHQMnxYMp+T1t77RNxY2WlwcQLZ/Fm0fHXECHBuT6S
	//abYFLar/4Iz1R/74rTJqkVjBGEAmt0cYNt++XZXArNS9eA76dic4PdteGOjb3ylu2VZXhLvKVw7
	HBpXt8fDKbmevcO3cm5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7RL-00000007uiH-0IIN;
	Mon, 14 Dec 2026 14:54:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7RI-00000007ufs-2RVJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:54:09 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvjc1132233
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=; b=SziHvl929jhptyVd
	BANLN2xtr5gsKqNBhXkXpv/bHIq5KCDFx7/p5oy96CMWnQyP6CUdI5HVCcQ0IX1p
	vN3pktE3M/oEjYFh3Xp+CSxQ2EtSrH88HZ/7PQF9idpzUMe7PTr/LkdV+GJ3SAj5
	6Jg2eSd9XFLdM31kO7BwGC0XVLmNmBIzm4g16TZAr+gO6Vz7HBGSPy1vM4x9yylo
	fzkC/LqfLn5J3uwkrW756p3iyohqS6HL3FXO3pkfCqUlTdXPys0KKZtJq3J+Ep9K
	fKd5mhj9EeWWplxfIbNwgPxXp6FGoc6uKCATYwdNiESPs/H51R1IzwLWUs0c4ZiR
	ElyMfg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphc31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so4519322a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260046; x=1797864846; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=;
        b=dtIit8lD+a14+baOmamFVkRF5Ff+0+3MI+2ZJVWsaecdOFUF/pn3Ofbt1W0yEi3pJM
         kem4MorcTN91eyHp0WnPSBwyMJzsDwSKXJRS8iG/hBiR5wGA8Py7CRgEZ0tJjqpwHiej
         xcz0epB35L8BKoy5E1eRl99IOiKq8/CxARPa392jc1LJWMcWckb4+bdf3To4FcospPHX
         OJygRzKExr0Fr23TWaaRMq+QjjJeUGI+/TJYlq0CPJ1RLToBBEpqqMWBsBpgC6F1pvjG
         Jqjwm61zeDgzTiyqDxuWlkqG9CRqMuITIHyhlEgp3aQwwfuHn/XwKrvCW/Tf+ITnW52E
         /WDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260046; x=1797864846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=;
        b=eYNb0zM/rLzPO32Auck2HX1oW84zX3F/9ZE/IB+6ERgLHHfr9Z4UZ6NGdZvY1YbzsE
         Uqal5IDrzgH1Sj/8WrEsxQKnj9zUqNzBGiMp19d2D6vGZSzzudpT4oEm6UDNEbqq9we/
         56WRpIn2SgNUq2dAU++UtvMpPOh3MdSdxzuQzNVfdDLLzfJxLL05LlxsL2jCjVCo8vCM
         JrV/pxdW7ZVa4Qedfk4IfYsofQ2t5Wg7ep/ZyKNy6BEfyypuPJbu/eMOEIbxGs11Ewb2
         c6JIxBOa21JHHRWqRtjgmGxU7LUl8tsXgdXypIWOIOPRKYKAmpj3ntU2Sr0trFkKns7y
         TN4A==
X-Forwarded-Encrypted: i=1; AL+hErHn4waJ7uHubDigACY4ImQYOG1mK5ZL368QSowxRqwX/V3/8ZTWH/SQzbwOQHwf67EQslM/+OuUtUhwPQr94ONC@lists.infradead.org
X-Gm-Message-State: AB4q+uE9N/vJVk/TqmEjw+iLa9xs0+OtvkmZOWpM/Vaili2cEP6GlZi2
	O2mL09tQd+0bAD1U9gUyCXof+onMkfuUcaAyYJ6Atmg5HE8BLSbrWndIsbVgW4dzEPWx9MWqQ8O
	n3dbVpu98haTc4crnhDMq9Nf2o5PLCCWJH58lwNVpkUtYmDiWAaUt1yeS3ab8pXa1UZ/HM5wmrJ
	AE/A==
X-Gm-Gg: AZFdTZciYVmoe/g0xrBb5O4xRvsgHe3gf6Rd4Thh6cHTdZNoyGRc9mIFJ5XugjgPuny
	l0+w+Z+mwUsNoCUrbPYRG944vo/xJHu2899xswteWUFQWqd9jMkQ8tK4aT0CF0sqtPcNT92dCuV
	sv/5J3vRgLxjD31AP1v4oOVyIaly0w5b5HrYCXWAH2OLVTsEV87qzSZMNPfbOAfzvt+jMtRST4M
	B//n8dzT3dPgJreSgHfVypGdJ8xALNYO0B8xkI7iNm7RFfbyZitdEQO+eAXz73Wu0QDBOKwSfI2
	BcyQvrVvJ9g80x70HpuLGJQGUVnRr6emTjY9QJnn9xvp4cbkgfjfv5focXks1Z7HVK8yQpQk7kY
	0CbpomqIBnWNwA+qXW4oohimZYVkIfgUD8dbFcN47NKuslBp+pWlYPMucO6h+JCATINcRHKcZR8
	e9JF0=
X-Received: by 2002:a17:90b:51cf:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b8ea027c4dmr5118097a91.52.1797260046218;
        Mon, 14 Dec 2026 06:54:06 -0800 (PST)
X-Received: by 2002:a17:90b:51cf:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b8ea027c4dmr5118042a91.52.1797260045608;
        Mon, 14 Dec 2026 06:54:05 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:05 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:12 +0530
Subject: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add DLL-bypass
 for PHY-managed RGMII delays
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=6167;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=M+h8o4yMHPwzOgXm2MLysBZvHeq+CUeqTnzgJduTtzQ=;
 b=XjfDUzqt6a77WYQE6wYz/jPn1XZFySkI62WB713eaxH6ZVZamG/BGhHEpd+TTt7Ibds800Juw
 XjeddSv51k9B0UmhJx/3Duby5OeK6mF+SNEAemiOc+ZpETpCplmEZMA
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX+6s1CxK+cjUT
 4mQxxiZU9guWOWfnP6T06f7kBkKQLh3WFpPsbP/uUaGdqzBc0hw8Wz71fIcTn3LuxcS0Rma6/Ln
 urDcR7zUW6rO22xqBvrFPT519qZ65Ny0yczaDunJyUBGAw78VJt73NhLsOb8pirCOihbm0GYum8
 6JE5ci0TRfrENj8IUQNdwufCX0PhAiVdZ/lP4oSdikssVY75x1118UohwEiul5cWA0cSmcradjJ
 Pk7WfSFnZOwYiFORw2bm5RRrhhSpKSN5d6ZTnzWvvTXBUb148KmiE19Wdfv90XlmFBsIx5PuguT
 /ubBFai/Da8fWiPhDyIk0mm3t7GU7EnDHwhnMA6kLrInkVT1hfrVJsknYenB5PT12UBwB6FTg1D
 GJniLap/6uQ+KE/w6oebHEQPyEy4j1P0KhtwmAX43Rm9OhEWNwdIwJ2jTxX4YH4Ue7kFSSmqloS
 fJkIsdypwNYFu2fuE/Q==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b20030f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=mTjhol29f0GPCsxqinEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: j16xRr9u2JlfVIAL8toYXVaiZTZecKw7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXzzeFIY3Fvyda
 Tz5K7+BaARABLsrj/haUVohjJcMPQr2RjqeaNE1D6fH2QdcdSo0XHxNfRukF6OpKgrsYQEtHMkw
 Q5YwlRj+lrRQTrs9cAbQPy4TsjTJ+G8=
X-Proofpoint-GUID: j16xRr9u2JlfVIAL8toYXVaiZTZecKw7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065408_807213_E2E2F5B7 
X-CRM114-Status: GOOD (  26.26  )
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

When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
the MAC must not add its own. The driver currently falls through to the
generic DLL initialisation path which programs it to add a delay.

Power down the DLL and set DDR bypass mode for RGMII_ID, then program
the IO_MACRO via a new ethqos_rgmii_id_macro_init() helper. Also fix
ethqos_set_clk_tx_rate() to not double the clock rate in bypass mode at
100M/10M.

This new programming and the reduced 100M/10M clock rates are guarded
by phy_managed_delays in the platform descriptors. Platforms without
the flag retain the existing 250/50/5 MHz clock requests.

The retained DLL and DDR delay fields are outside the active timing
path while the DLL is powered down and DDR bypass is selected. The
bypass sequence does not rely on these fields being reset.

Only RGMII_ID is supported by this PHY-managed-delay configuration.
Warn once during probe if a flagged platform uses another RGMII mode.
No change intended on platforms without the flag.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: guard the reduced clock rates with phy_managed_delays, add a probe
warning for other RGMII modes on flagged platforms and clarify the
bypass fields. All these changes are to answer concerns raised in v4's
AI review.

v4: protect this programming sequence by a boolean flag and reword the
commit message.
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 79 +++++++++++++++++++++-
 1 file changed, 78 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f2428f0467bb..d14bfbcabbdf 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -68,6 +68,9 @@
 /* SDC4_STATUS bits */
 #define SDC4_STATUS_DLL_LOCK			BIT(7)
 
+/* SDCC_USR_CTL bits */
+#define SDCC_USR_CTL_DDR_BYPASS			BIT(30)
+
 /* RGMII_IO_MACRO_CONFIG2 fields */
 #define RGMII_CONFIG2_RSVD_CONFIG15		GENMASK(31, 17)
 #define RGMII_CONFIG2_RGMII_CLK_SEL_CFG		BIT(16)
@@ -93,6 +96,7 @@ struct ethqos_emac_driver_data {
 	const struct ethqos_emac_por *rgmii_por;
 	unsigned int num_rgmii_por;
 	bool rgmii_config_loopback_en;
+	bool phy_managed_delays;
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
@@ -189,7 +193,16 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 	if (rate < 0)
 		return rate;
 
-	return clk_set_rate(ethqos->link_clk, rate * 2);
+	/* Clock Rate Requirements:
+	 * MAC added delay: 250/50/5 MHz for 1G/100M/10M
+	 * No MAC delay (DLL bypass): 250/25/2.5 MHz for 1G/100M/10M
+	 */
+	if (!ethqos->data->phy_managed_delays ||
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||
+	    speed == SPEED_1000)
+		rate *= 2;
+
+	return clk_set_rate(ethqos->link_clk, rate);
 }
 
 static void
@@ -515,6 +528,58 @@ static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 		      RGMII_IO_MACRO_CONFIG);
 }
 
+static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int speed)
+{
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_TO_RX_LOOPBACK_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	rgmii_setmask(ethqos, RGMII_CONFIG_BYPASS_TX_ID_EN, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_POS_NEG_DATA_SEL, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_PROG_SWAP, RGMII_IO_MACRO_CONFIG);
+
+	if (ethqos->data->has_emac_ge_3)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+
+	if (ethqos->data->rgmii_config_loopback_en)
+		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+
+	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
+}
+
+static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int speed)
+{
+	ethqos_set_func_clk_en(ethqos);
+
+	/* For rgmii-id mode, the PHY should add the required delays.
+	 * Therefore, power down the DLL and program it in bypass mode.
+	 * Program the IO_MACRO as per the settings recommended by the
+	 * programming guide for bypass mode. This will ensure that the
+	 * MAC core doesn't add any additional delays.
+	 */
+	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
+	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
+
+	ethqos_rgmii_id_macro_init(ethqos, speed);
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 	unsigned int i;
 	u32 val;
 
+	if (ethqos->data->phy_managed_delays &&
+	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
+		ethqos_configure_rgmii_id(ethqos, speed);
+		return;
+	}
+
 	dev = &ethqos->pdev->dev;
 
 	/* Reset to POR values and enable clk */
@@ -908,6 +979,12 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	data = of_device_get_match_data(dev);
 	ethqos->data = data;
 
+	if (data->phy_managed_delays &&
+	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
+		dev_warn(dev, "Only rgmii-id is supported with PHY-managed delays; configured %s\n",
+			 phy_modes(ethqos->phy_mode));
+
 	if (WARN_ON(!data->setup))
 		return -EINVAL;
 

-- 
2.34.1


