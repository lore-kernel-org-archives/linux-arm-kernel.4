Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA60606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gV7tojwF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m1vc1oMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HqiY6ZcV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=; b=gV7tojwFUuPO2k
	xyEv2+f4OnjNhUH2QJvmbEg/arhZtOozZVIyc7WFk495k5LeHFvGKEEBsZj8bA7RzM2eo+zJCn8sc
	Uo/9Jm40qQsFChDSGtozSb3/m5XuKF9aPhrObM8uMjX6jMPSoUL00c5Z8AH4xZOT7tO/mRb8qFsvC
	nVuaqmoTJeiZr64Kl2Ed7dl/s2jXCVBkDR6TXSxj6VPa27u4764sHxYYoEB6i3sddpu96SLasTmjk
	86EP3idj96QrZ/kfdmkn0EJST2kQ4ZbRsuaIKoj39diCefHZ8uVUQKB1Ixpz2Gc8cbOqfrVG6OzJj
	bd3KSOHwhG0V91xH4xLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUiV-00000001v9Y-187A;
	Fri, 18 Dec 2026 09:57:35 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUiL-00000001ux6-05RI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:57:28 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7BV479559
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:57:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=; b=m1vc1oMTn/riV934
	8lGOClja4J/WV2DZ6tvLMtXPRS+myrm3xL9NEXXSOxBpTGqAymy9Y1ofDo4WFdca
	ZPJTVUmKdDJexMBfunP7r2JqTN2RqRd7HNR0KBYmfO4VwXeqji41q9HReRTTRUab
	diG21/aYgov+n4FPEyDxblL7s+2gXuni0ApCxxNgiK2VumGL0MJw1gktGT/blNTQ
	zC20dUkmk7DEWY2VDxJbw6eXxGMbR4FPWEZeXAJu3yM1IeuyM++hUnZrWmLKhlpi
	k1rtw2ZQwjobSwDpAcqrB0r17dZArb7JZgnboxz4XA8onDwe5nTyT/NscFcWKYVD
	FxkMZg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb2yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:57:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2445239a91.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587843; x=1798192643; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=;
        b=HqiY6ZcV9UbJet+SeYwTBHkARMsEq3M6SE9q4DDPcvPERZ+6pSfpV6noD2WWU1aU/e
         2zyLR2U1Tz4IGpGhd9J08ME2cSfxGaKI0pB15/gAkgVsES3+IUp0tQ2n7EIaO2SL6vtw
         eoSMHjJvUdgtN4SM/Y857lU/gFkYua8h685qRpsbivwmxfzyuFqGw7fjTOJNpVPohiLs
         sL8vc7Ru+F6TJE6IjRMsesUSnC3Tr0JL7vqhC4P4XIrp+AQpwCT0A3iNhRvEUMdXSgFo
         GYG6OkjSOOD/ghwu8MAk2FX1fjtMiRrc3CdETRKl1/smJEXtQcxYZ0pXnK+grPwR/z1Q
         cOWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587843; x=1798192643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tkxtr8BkFpJzSgTZJW6UzR34ptBjpn8X8ypItRaHps=;
        b=sas/n38PNn6C5z2y4zwEd1Tp0qvwVQXd+D2PzdWFW24ojm86+bCKAH4om/a86ZO2dd
         N3LpsimYzYdqA419DRcsC9N2+YPLHHdH7rHNDc5YfG4CM4Vzxu8ATdAZiDXio0MuNw2I
         LX77YhA9vWZ5br3oRcLH7eNkM1Brxj/pN1YgeDXpdM7eVamVpF2dtDB3KhDw9SzzxNam
         LIl9dH/SqeHtrWrjT/d6c9p/RncnRKL9JfSks22l+v/mpGZ3Oja24j1quoYO60iX2gZT
         KGaw3i5hifRI85BK2bqVYdtgIzupXWBiCXC/za5QmUWzgD0RXpzp/gVCRUZukDsHJp2I
         FzCQ==
X-Forwarded-Encrypted: i=1; AL+hErGk5UQTjLR4jNS+3mmmSWk6+RrmIAMXqvRhfvIbenQY9Rl7eyGQwT30vT9Lg5juH8/PrfeaDztc8TnRJdP5FqiG@lists.infradead.org
X-Gm-Message-State: AB4q+uGkifphKYNeumNcKOtQIxZPLF5Bg4oJgxvn34TZt9rKIcfhOzMS
	uCzZmOlMqVWePQQMVoVYKoBCoRqSjgKtTrAKPvRq7Yc3/1PJTFPv9UFY2JlhfNoDPLhOntlz+Ch
	96S0KEY3UVjFlJhohS+gFVXF1hzvh/3VtCfTnv3NPVCGg2oSdLfE9hZ4ON/k+eHy17k1UMNmzGR
	k2ig==
X-Gm-Gg: AZFdTZeD/el5i/0ULtW0FHxjg9XBsIatGncpxOshDKPIc0r/Sei8FhMoelANmnyNOKd
	xq0x6ttexDGlF7m70PfxI0FTZG/Bdyus48I1LRaJ7stAutYmEXQak5jQndp+fieVYo8tvaHUsKq
	zoR+/AG58N7XfSwbNHdKICu3iBmvjThalE3KsdENxiKdGZvqepNDwAIYJ3x34AL9ogNdAUqJaD3
	EoZ/71lrqkgSPVKcX6iWIqbxTJFjkBHorQH9wClr4AIAEL/pWo2MhBgqrR8Aoo7wmU2/Gb6l+Zs
	zi/ICu3H0I2KoEYcSpUYYRgpEBpxS9r5UDFWGiUTZTVo5/WVB7ChdzmcBTdZLWXie7Eo5nE6YDj
	U0ehXiW31vsAfMCGx9snZwG5HmDi+hCgDuwN+yXBgPf3vYTxee/kZ+XAXQIUWVPcI7c9JMmEjUG
	gRxkBOuwVj6kZz
X-Received: by 2002:a17:90b:4c05:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3b98f6aa1c1mr1444661a91.43.1797587842869;
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
X-Received: by 2002:a17:90b:4c05:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3b98f6aa1c1mr1444624a91.43.1797587842323;
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:22 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:52 +0530
Subject: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2994;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=fRMA7iVlyE0Aotl1z4iO20EyPbXqJjmmTJuBaMIflUc=;
 b=bYVQnG+kkq3iwostH3mgNrXyT70G6wdheN9wkhZLaOIbwoM50uWIFG3iHY0DRwbrAIRJ7bJpp
 4DxEkM6KIVIBSEu2OUZ9zNwfrcZ4D5vylfq/5CnxUsqsHahQlUKO9vz
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX6nr0Krgrxrin
 HBRThOhNDzYvqr4qFaGXQKWlljWMlf+FN3B9dEbVadGTNLvcBXVWT2Nlsug7ewj1MFBJeq9DCiB
 eQrE+ltBaN2GKC/w9/jVc0JweTzbh0INbPXs6XgjAREHSv62Nc95rmTfwnvtLqkwqDIkn92KDUA
 urNhvAY7x9GDHYgCqq1hnkuJibUBbwiQG2lCYADlAliiEUhJ+9e14F3+hsOerV1tvlJA+/A/xj8
 0Nn0zQaQXcqpeApsKpEPFqzoikq+wpmVdhwC1VUVh6rEBf/c51ZJdRb0GPZyoUNisP6Y92+eXWx
 WdcrNjPOTIB48yFoA1mrNh4NPAHiM6OqfrAw2cFd42j5cNz4nPikIoiDIHzxaUa3xs+m74brdMu
 maLTzfSyqg7KG41BpCPDeJrpuHWmHiZgpqJ7fx/7yT5lf8SwctYN+rlgubu6nmXUNCiCgvQgrRn
 cy37gBp2V7gpFCRIBgg==
X-Proofpoint-ORIG-GUID: 3Xx5fQpkrgmJDjkdxHkLEY4AW5wu2lV3
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250384 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vJG1We8OY9V4yim2nlIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxp6aReXsMrgR
 ChHbcEeaH5NnEINaTDuL+5Sni2lnzmRS6ogM43anGj8/uhVWXMDl8pkugQEOXiuRXp40LYBgdj4
 8jftFS/U8e0qT1ZnCw0SqlWT1tX5ifY=
X-Proofpoint-GUID: 3Xx5fQpkrgmJDjkdxHkLEY4AW5wu2lV3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015725_298432_8D44ECC4 
X-CRM114-Status: GOOD (  17.25  )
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

Shikra integrates two Qualcomm ETHQOS controllers based on the Synopsys
GMAC IP, similar to previous platforms. Register qcom,shikra-ethqos
backed by a new shikra_data descriptor that enables the three NOC clocks
required for DMA memory access (stmmaceth, axi-noc, pcie-tile-axi-noc),
and the 36-bit DMA address width.

Set the NOC clock rates through an OPP table to ensure proper voting of
the VDD_CX power domain. The stmmac core enables stmmaceth before the
glue driver applies the OPP vote, both at probe and on resume. The
glue driver selects the OPP before enabling its link and NOC clocks,
and releases it after disabling those clocks.

Shikra's rgmii-id configuration supplies both TX and RX delays in the
PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
sequence. This descriptor supports RGMII_ID; no POR table is needed
for that bypass operation. Other RGMII modes produce the shared probe
warning and are not supported by this descriptor.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: describe the OPP sequence in detail in the commit message and clarify
the implemented RGMII_ID support to address queries raised by Sashiko.

v4: set phy_managed_delays to true for Shikra and reworded the commit
message to clarify concerns raised by Sashiko.
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f3c5090a470d..73ae0797ada6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -331,6 +331,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
 	.setup = ethqos_scmi_setup,
 };
 
+static const char * const shikra_noc_clk_names[] = {
+	"stmmaceth",
+	"axi-noc",
+	"pcie-tile-axi-noc",
+	NULL,
+};
+
+static const struct ethqos_emac_driver_data shikra_data = {
+	.dma_addr_width = 36,
+	.has_emac_ge_3 = true,
+	.noc_clk_names = shikra_noc_clk_names,
+	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
+	.rgmii_config_loopback_en = false,
+	.phy_managed_delays = true,
+	.dwmac4_addrs = &ethqos_dwmac4_addrs,
+	.setup = ethqos_hlos_setup,
+};
+
 static int ethqos_dll_configure(struct qcom_ethqos *ethqos)
 {
 	struct device *dev = &ethqos->pdev->dev;
@@ -1102,6 +1120,7 @@ static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},
+	{ .compatible = "qcom,shikra-ethqos", .data = &shikra_data},
 	{ .compatible = "qcom,sm8150-ethqos", .data = &emac_v2_1_0_data},
 	{ }
 };

-- 
2.34.1


