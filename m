Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E675F606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m48Zj/cB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRr0jioq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu6pgG/V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=; b=m48Zj/cB6sgVVJ
	nyBFrS8I32uuptnUhNXE0LPRSDJtT1i/Cf46k0O5eCa/n+Cb+W3JKXQUdecN2xRwj0uWvNhbZkbNd
	83sqUNOvObLZASwsVhcu+6SnFUkcEaynPxL4FKiU/2ziWKeeTUMB6E02mcvRs8rww10QtI7ZnJF0o
	C02PcYkPmCEv40rd/JTm2M73/Pgnj54PyEUKwK6MnCcN44HZGbBzmR4e08wbNVIYiHxG7OCZa2oDL
	kLY6y+NyOaW4L8BTs2sgwikS5vnVLX5QatT2HyMQzjHo0JTiu+LrUkP2Htdg3a+SQ/gc4zhc/vPCY
	Ai/5cpjk5jlWc5z7Me5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7S3-00000007vHa-3Mb4;
	Mon, 14 Dec 2026 14:54:55 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Rw-00000007vCG-3nlx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:54:52 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkEKA3637823
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=; b=JRr0jioq6WDINneq
	s6ikYQtt4BJ59dI7KI9CxHx4cokA3O1TfCD/LNSCJHolIdzLEOFHv2dciGX6YXY/
	IjA4Mzeu/zHGQ3NTWI9h+CbhZZ+wvanUjVv6l3sCI1dqjsHwU5JfptCCzM7G0VLs
	LCuqCkVNEgBuy47jNCiSByfsnH5TNPvu0bD6jpewsMea+nHmpDcQ0HRHDl/ElJas
	70C7mBIvap3kgkz5PyTOTw8GP+liQr24kD+Af9NXONHsaT+wENQImDJkOsSmGcNE
	qi8A1uYPWCDSXQC/gNQjx7OLvsZ7es93wIJuuxU6XZyWNPcPMFL71mZxXF8JQv8o
	8O8exg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99a7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:48 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b8eb2422e2so1295054a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260088; x=1797864888; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
        b=Qu6pgG/VlNHemODAyfPK9CTDjKzEZGkijrMGDcLHJR1/7KNjn2jJd9b4fTt0Sw/Wte
         4WfU/n9nFdXxhWlIzjyqv2HeOYfQ4Z4wq34Fc8vrEnH/mgS0g0JSnleArF/Bg9PU8jPr
         oO6N6xqnP7UfitTW0/szC9pwzMEZWtfnCND/SWoccu407ZtfZtO7refMSUCx7xwEFc23
         HKL4eA364x6Uto+tPhDl+uxo/PpQl/0z/fJLW1ufMKnxsPfn24RSS47Mj8G9NqX/rHwO
         vbGAhKLJb+IvDxTg0ENbi5lMCGlarM5wXzDYy/NnYnc6ylnlPmwZ3/vUThn/0TXJhMxo
         Lgrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260088; x=1797864888;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMpcDczKYzVAmulceJx6HoqviLUuAf+mIxItaPtmGNM=;
        b=KlZjpiiwtxedLrqXvSj7hYUAjE/MozXzsTZvJON3YUC2QAGajZKCZ0+cHkFcU/Pr27
         7MVDhj9j5y7JRNmlbCjgb1EEHKs3I/lwFDo6eEUe1iBLvSdaTFrbJ00a8XCyEdC1ydPl
         55Su2CD6RMcHdJRY2Ya7qa7oI59JQv+f0KMBDitzT/gR/42rPL1DyBcDsUSbZg7tdJ9E
         1mG4hUBp1arRKlVAbcUM+XsRpOxvtt6nAt34XBr6O/6A86Fgs1Q7QlBxK6LRkaaUtePC
         ovO1azhIMKaxdRXvdFxJdAs6DSQUJg4lvxOxB9Lce0wVUI+9hQ5Vepw5/KUVcdNxt9Y/
         CnSw==
X-Forwarded-Encrypted: i=1; AL+hErFPEk8fzpxF9Nqrzftvp5OZDmc9XKx9jeaR8s2hjADm+QViEV14KwHDu1kO0h2pQH3s/nI49PtMkHOh3yhqRChC@lists.infradead.org
X-Gm-Message-State: AB4q+uELyeSw4TkoUI/1/QF/po9GuAZcjjpcMTZHcN7U1/W//OZKkYEq
	Sm94g0oL0HxncRTa8b8DPTIeRLQhguoFsd6jl4Hv8IlAriE0Bm8Z3iigeVyIbYm6JIAvCCOEJQv
	VpoDxTbCjtxZdOLBJBJ+CRZslVJdqHzJEoCwCO+3goVJkP7SdWXi7lpB8SqmnzyMsVQUIz7sks/
	4K+g==
X-Gm-Gg: AZFdTZfrZVACh8QwKXTWm6nk0VX+BBGaJPtrF7VyyMOA6PRpfMXGtYq7rsgkNmMvWHa
	ZUX/m2gan7Cc/bFioxRCFwXOQfZ9H+A5zEcUlNZjNgipD5DjRYCAyJS2hbvNvkpbxC5SKfyHvXB
	7AYaVuM9DmyFtZpUcbqvWpMZHhjh7jOnaVEtu4s66Bd5Cc0U7ZtuH2kA4wzU5XHRJHsGTla1sNF
	q532NzjZVQH08aXKiof8lJcMoUxc2voAEQSDijfLTRtAxmRU+W/40wPXMVEjHX5JPJ7ugAUBRVY
	GqYcPfizHYk/gc84zT7VSy2aP8PC7AL+ykgkAOfy4Pn5+5dNznkoEd0/nJ8UjU3Gpe0La3tFF+H
	Ar9YEqBBtumjfyLn5rFdT4mqVrw80boBP8DA/dTGHJng9o4qYOIR+DtmpM/Tpw38jZLF/n5aNQQ
	NDAmo=
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4574299a91.4.1797260087486;
        Mon, 14 Dec 2026 06:54:47 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b8e9d2c240mr4574271a91.4.1797260086968;
        Mon, 14 Dec 2026 06:54:46 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:17 +0530
Subject: [PATCH net-next v5 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-10-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=2581;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=AmQJ8x/iBSbu4fy4rRLJyhI7ZvUK+JhoXfTMdxM0OF0=;
 b=RziZucnilnl7mZfaiLIafu0fSJmsHyaPnQ+Zs4afIxJV7hVoE7dxhCp+VUa304wOrqN+5pVZX
 7uxEUKFyF1JDD9lSYSrJUWRiGyhi09zVs19qpV/D6KWIVr5v6gzimdw
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b200338 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=xWMM28fyptsBQFLFCwEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: PY7fRhwCU6LeaYzgpW8iQnhQZHf9DP1N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX68EXBCtlHYxd
 vLsLw1fc8quBr9IOqDozNvl9CW9T+mG61UrhoN2c6QrGKImZ7oCRYbhFrm0VsKTiAImvAFY7ebq
 lbxwzEZVcFoIKcXxVmRN88oAzWjZ1+LJ/ioHjaYZBEQMj9PLgZMHQGyF/5AMtXE2fh/WLAba9FA
 ViIhNmNTUISgg8BC8y2CCeI1FBhgdn87KogohgLaIHz99bWuhffAF+7IjsHZhELM0PrMvR2soYq
 Jo59i2iyNUk3Qh4bB/2kt6bDXtptyGR2kWdhmTlHNrR1S4em7NVYtHQb3Rvlurc0NXXa2OtDVYi
 TGSl1BvJpe7qjd50AkdRFnlRwa27DdVc+RWD3c2CgldF2Ke38wE3CRaOS1BAWBjUX5hoKSSSA8m
 qvNCKl3RHdf2GtJZcDgbIGg0ZhiljnaHDEA4yvFG48hY/erCBJx/RTH2imq8kya6R2CEAwD9ntq
 I6Vpscx5LE7MrzQlx5g==
X-Proofpoint-ORIG-GUID: PY7fRhwCU6LeaYzgpW8iQnhQZHf9DP1N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX2PrACiuKvndP
 dA8lqGxcpm7Gfz77oFj9pnUvg2VQwclWUgs2EGaZmcIs8B3TkQrWH45BJ8U+hLIfxVAUtPGy8Vb
 FXfS1nZ+341sCekY3lX+bE3Ufqbv+k0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065449_047995_CB671A30 
X-CRM114-Status: GOOD (  18.15  )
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

QCS615 (Talos) uses an ETHQOS controller which is extremely similar to
the QCS404 version, but unlike QCS404 its RGMII clock source supports
the 25 MHz and 2.5 MHz rates used at 100M and 10M with PHY-managed
delays.

Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
descriptor supports RGMII_ID and does not use the QCS404 POR table.
Other RGMII modes produce the shared probe warning; their initialisation
is not implemented by this descriptor.

The bypass sequence has been tested on three QCS615 board designs,
two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
existing compatible binding and qcom,qcs404-ethqos fallback remain
unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: clarify the dedicated descriptor's RGMII_ID support and POR
omission. Other RGMII modes are covered by the shared probe warning.

v4: this is a new commit which ensures that the phy managed delays only
affect actually tested hardware (Shikra and QCS615).
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 0201ba2e3158..d6dd0d510f09 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -251,6 +251,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct ethqos_emac_driver_data qcs615_data = {
+	.rgmii_config_loopback_en = true,
+	.phy_managed_delays = true,
+	.has_emac_ge_3 = false,
+	.setup = ethqos_hlos_setup,
+};
+
 static const struct ethqos_emac_por emac_v2_1_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },
@@ -1124,6 +1131,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
+	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
2.34.1


