Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9855606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=om+SYyQX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l/ixPryU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHHi6JiY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=; b=om+SYyQXfWvVzb
	CBkZTz1axTrsCYCW3NAUQSLlIUT835jQP1sMWlQEwnKCixwesHcjBo/iHS612795pzqgvka4irWn0
	fL+Ql7T5VO5V7TQm0tfkWjIIEmnOMypP/3w7aO33gN+VK53FVD8SW2lL2MDQXwRmqH+kAzlG+uVsd
	r6yHkaen2+6qaGzX0ELN2QBPOOZDZCQ1s35+y87ecBXf0H46KkLWRx657AvvdNF2MBMp470IfoypW
	BsKhlRNN0oYX3x4zwA/ihb0hi6h7dE7SR1VjRbDr4sfc/YNWd3XdwDSjU5KxOiulhQf0YGrlfYgvS
	EiQpclkUvT/LyxhlDrJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Rg-00000007uyv-1g4t;
	Mon, 14 Dec 2026 14:54:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7RY-00000007utS-3XTV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:54:30 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjs9V1411983
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=; b=l/ixPryUzXCjiYMF
	otAQCgNh2rei5iY4sGLn5wDCsqgojYuxrFUeLwAuVzjeVshkpI9mg37OG7QDRSXr
	38Swa4RzdnwXyARpsSuCST82KpZvoBIy/QhFEGUjIBGokQm55HVbgAlfGSYSrebS
	xaRxnd5YXEUnzn1Q40+CBbCtKKy3HyubVptxkwGKYVtUG8yZ9Kb3QL/YYnZpIPLb
	5dVp06BP2DGwf7BuMDjBJs4RZGQHoMSgKhwJn379ePID9sKJIcu8JdTdvqegbVoL
	aboIx39ebSS1uvC7PB0+8c6xri4HogAbtcy43ShDuRXpTjqTM1rcMFtJUf4nNxfe
	87HD6Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grsfv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:24 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2718219a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260064; x=1797864864; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=;
        b=IHHi6JiYOw894dsq/gA9p4iXNEiH91Jq4ERBlzfXWYRC1YDV54h2igqvWDchVFMFQS
         +PYPeTFtIfN7bCvdLc6g3FpsmCU2Kz9771PcdmOSuTuJ+5UUwW0PAI9OwcG7VO0qXIRI
         AdQ9aDVzs+Znnowlxs46c6RS2HeIN6HvXLDPnEL/t6idX32XJom1LsVN0me/Iqw6w+Nk
         1NS5rzF2pcAgeikB6p6zqgkVlZvGUsilPpCBOcaQfexo4YTHVx23eYTvUvbSqzRZn5Ou
         DqgL6d4Ywqn3rCqmBtjrkfwNe3E7c9OIfD9XAuPeZNjm+1EiinDySC2ZkgPWnBEc14/u
         NCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260064; x=1797864864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GRSndjH0Z+SP96AzoIDv4vWpaIrtaJIhhSDL1X7BsRA=;
        b=YLzxDqsrY5Y+ZhZk2aTOTph9s0mMwZMU9QJrYk+AECuEyOnwz3cTNHNloXcfdnK+Gd
         StH2YtOAMa1jErdh0gR3a7OIhhxs5IGy5xyfaicSPEtT2Hlz5+DCYHTNN5SDIhXZ/uhZ
         vGj5ik3ScpUf6kDesOpS9NZ+00QruKDCiHl/1uk6TJc5MmVqmYAjGPFgNckklKvWjCNd
         OhPksq6gmrOunWhGJMJeqEXNPMFe8cZDGHTylWMeV6LUHtlkl9c753gZ2eeOfYH9BORN
         8GOzhz8jMawCHsC7rYWHy9rWka0fPw7Pw87p5AEfSroPEEeKfKHlo3l00Ok3RU32ECKV
         fASA==
X-Forwarded-Encrypted: i=1; AL+hErGSE3XRw4fNOISPp26/kryYJ57bqMHEAqT3JtVnDTwUN4cf+NPCPYvtBn/LUvJV54kqlr/I53Adj075aUI+OTXg@lists.infradead.org
X-Gm-Message-State: AB4q+uFB53TNn9TqBCM8KO5KqZiyZRJyIpieYuNSTIUVD3bApP5z8LRa
	z5VgynVDfE4w0W17V5SUdK+Vuhovx12/XM2+J6UrgEBB2RoYdwPowut1M6bnmlXI2KICipm0B3v
	NvXdkfZeFicMuLHliaYuL2JPwoZUWQSgvf4HrBoFiiNyXzuCGFw28arXUvivYcaa2GqclEFOwCa
	IhZg==
X-Gm-Gg: AZFdTZfU8OeQjGSRilFgoLnCmByBBOyTKYqZvo9xvvwXBp6GFcsL2p1Upfxkk1WGb/2
	P0xNR38l6keIT19U8QWuex8PPlChtUkb/yWyyzMX+VFGwIUWueYnbFu2DivHt1wWzU7UBs/AUAn
	dKZOgsPAVUjCeQrRlIuKYpGJngLAnza2JzKlCf/r7sCoGyV0Jig46vehTYtkFyaaNF6EfxTDDK8
	pcUr+96wSMsA/W+J2z/aGEjX7cRQ0pNXAeaFfCgaaTJfe8rHd0ugR+AdSxbMmxzvO5Z3VqZp0hZ
	frMzKKKuqXzekDxP98fudvUkXC0u5SUeFetzsZFGZq4PsNQzPyT0J9DcoavS7S4kv1qUqEDxNuN
	DOAJwa790lcc1cbQV9tFInT6Gw8EKGTXu0M+6fwMYaNM3gl62dXO7WxSOOFAKOwEauTFiBbzbJT
	jQX0c=
X-Received: by 2002:a17:90b:2809:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b8e9fec93dmr5090835a91.44.1797260063443;
        Mon, 14 Dec 2026 06:54:23 -0800 (PST)
X-Received: by 2002:a17:90b:2809:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b8e9fec93dmr5090797a91.44.1797260062674;
        Mon, 14 Dec 2026 06:54:22 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:21 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:14 +0530
Subject: [PATCH net-next v5 07/10] net: stmmac: qcom-ethqos: share common
 GMAC4 address table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-7-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=4889;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=PLQW1FXte8IlsACgcutMivgNNdti0I/U3mjXWvdd6Hw=;
 b=/ifSkztFtdvbzwbov7wkpT+XvQDUxcR62rDpxgyAucuoJFfEdfuc2vCL4uVGT7hGLvRR2sw4T
 XA+EWGUYjQ9D98/v5gVOTaJfrJ0GGWHcfJyxv+piMBIga8VEhg9rgcQ
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX4D/4J27cHoCV
 fHhg5SGtYrh7MAqblm2FRC+Q6WnikLt89vOq2YWl55SWZIGCq5OY1eCdu/NA/DuPLgXCGjFZiIA
 S62UQmR/OTJc4kKzW8OZdjJiB7+aUs/QsPfAK5QzlPZST4jjsB39Nzx3/nYJy225JvpHKvvrAHc
 GSZjJS8Qxy4zd3kBQZL9vNPvfg9eSeMAU6mUUpd/ypbSCPl22fQy44tjrzeDrG0bpe0GFFoNi1y
 CM1C96kKXxXN5Wuq7DqSocmxxt1vlq/Mfi2OxLRoYpXdq8dkxXE4S8eP95urEpz5fDJjHRTkqjj
 iS444kTG78zWlRrmqoHwEOEFnTZL5Ks7qo+fHUHBh8fjUCv4j86GMxKvuFjwctgpfUfxwDvUdNz
 W7jCAo3cwu/fmOKOQDMUWZKJvjKFEPg+trkN63D5HcvOsZ0Rm+XiBxjMwQ4+NgN5FbdoVsYGWOD
 IlBHuZ86HW7OweD0icQ==
X-Proofpoint-GUID: Mj_DQ3lODyYML5F1S9F8Gu1q7gZojRRk
X-Proofpoint-ORIG-GUID: Mj_DQ3lODyYML5F1S9F8Gu1q7gZojRRk
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200320 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=koHM5ydvv4bFC7S24qUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX1sfJKDXMR5DN
 tKbUSvjygC/BDxnxuKjvQFq2/TFYWzMz105Rrz5yhkm2DqMaXmXnSm/vpRZ6JSwZEHu/6fAwXSc
 UX3OJH+0RYzZEXfvYH2G3GFwlE1w8Cw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065424_909719_88EF8CA4 
X-CRM114-Status: GOOD (  17.16  )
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

Several ETHQOS versions use identical GMAC4 DMA and MTL address offsets.
Store the descriptor once and let per-compatible data reference it.

Use its presence, rather than has_emac_ge_3, when passing it to stmmac
core. This keeps address-table ownership independent of the feature
flag.

No functional change intended.

Suggested-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 74 +++++++---------------
 1 file changed, 23 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 3c5b0acbb2dd..0d626247c61f 100644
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
@@ -263,6 +263,23 @@ static const struct ethqos_emac_driver_data emac_v2_1_0_data = {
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
@@ -277,22 +294,7 @@ static const struct ethqos_emac_driver_data emac_v3_0_0_data = {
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
 
@@ -313,22 +315,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_data = {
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
 
@@ -337,22 +324,7 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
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
 
@@ -1006,8 +978,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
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


