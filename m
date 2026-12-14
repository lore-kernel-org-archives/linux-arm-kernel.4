Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F1E606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KIyIvqH1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZgalRBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJ6npkrv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=; b=KIyIvqH1Z9qE+U
	UtHVAmz9lIhJHnaVkXfAiobvP3B4WTk8c81OiVH3t2ZUaynGzAvghPFzKYiDU0OXXLpnpOcwwyp9F
	jNxLp5QSNtqK4tTsVpBLHvSQ5LsaJYrV2pLJj2+KNLV+bqOx6sOF05J8Jwbm8AtLQbVoYHZ/YHPKP
	46iaqNaGY//3B+mV+RBXL06y/HzRoFt8FgRQmy5PuEwLyKsfA1gPRL0sqGj8nG9zi3gSB6XCJd3eY
	DrX2JGfHjKR8VDFwIYparqB2emnowOiY6C8TWGdrouctKYRUiofcBiyNoMUhGvHPoWra5tKFsUiCc
	dJZgJHBR8NF37/Edt0rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Rw-00000007vBX-1NlP;
	Mon, 14 Dec 2026 14:54:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Rp-00000007v4x-2zRW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:54:47 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9hO963857
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=; b=gZgalRBjIfjMRzCb
	2mf24R3F72rt48xYj1Ki7gdYvZaRzFG8tNqej3E0zVS9QHGEU7w9EbfM3roogWNd
	BvWtCfwh9DzUsDvikmNO+GbJ7y1e0opIMEr/9xNiC/ciYZWJmWJC4Cl1iV+K1RAf
	4KGFh23XAl6LA+Cv2Mnb9IoipLcYU7SusGuSXUTTgBfdEbsrhu7Xfn8v9BWFpndG
	RoWzlkqzclSzzBpe57ptBwVHfeYXS/uS0RFTC50aap0LpulG+S7x0YKbTpTXcYwJ
	YmDnKfZP7tt1XOiYOY8H3OmHXI6qrySgHHXgrYI7zmMwMPZ+zuwrijpONRmY3IZg
	wVy22w==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjqcp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:54:40 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso1914003a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260080; x=1797864880; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
        b=AJ6npkrvcH2WpKb+QYgNWPqgMNWz2adSa9aGI7vCTlliRQMGksu607lUZ+ZoJBH3JO
         Ro7q6XrfvxgFLefatpsZSofM0qihGaVPM3uh3eR+HALZhFJOBOSERCtdItpLzDk4RzuE
         CgC8+tnzfE1539Cfmn5foFvlT+UufEPUQ/40PFheqmyFuhFyuTWXUS82TTSVMkB+WNXM
         vmbaO7BYsVnhAXgB8vmfNKphKOQsTxkW8d/XIYFlNeRMSm3Pw8UsLTA44I4XihXrm3i7
         l1swBtVPGCdSyyjBU1lMjVeOELB38pvFptUICO6T2zZTad/trdw2nBQo+cDhpYJdLf+r
         k2ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260080; x=1797864880;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2PrnLrnRhP3mTGhU3wpkStIGmQ8rQ+oRWpLy9EY0bE=;
        b=n1ZC2YFch31LGQ5cF0XtY3QJQij1nTrBUGVmOQBlVpHw6SiB8vDYvgZcQYK3cNSSJn
         Fh2ySEM+isTH/3Krn87X55xHyIxjljxMRWjkVKQFHwBDXRrw0DmnIh8aaH4K/VZhUXD3
         mZxG/1Ag3ght2NhJkpfNBf/2Sm6MaZd0Ki8BTHgSqYt262ZJndEouIB16TUE+Gk5QV2+
         cH+DfT1M+5ZuKZEAX51lhiKdtZyuKMO2B8tvEgnQwgTAiKO56yIzOw3pvZ3MT61rwj9k
         mNEsamR/IBGxFjdFg+tx1NxMF075D/COwnR45BuCeEZ6FpaWlLqtX9Va4AksX8Vx7ZvG
         NUFw==
X-Forwarded-Encrypted: i=1; AL+hErGN1vmdrzoCAbJmakIaWfJgR4wiU3J6uObQQU4wLMWiMvSG7sWq+zBxVlc8Vg6gxIKIWcf0/p55neFFeKLMHN1p@lists.infradead.org
X-Gm-Message-State: AB4q+uH4jiW6foY9ogbhKgZ6mNss0Ost1xZ3Ho60JUWSgIXwv8HySrCB
	SdmQHdLDvBOJ5m8HZPYLof8Y/rpuxwF5a3zcxaMBsfU+Gt8CEvLpH+RWbX5ChHUIMRgfkiBFwuT
	9Ttfw10J85mlng5gKROgLKuip8OI8KAGl/3ky7kI1x42MxDj9Snf+xFm8dSZzsJPaeapu+7baI3
	4CGw==
X-Gm-Gg: AZFdTZcnHXFKN2pDyK/KVi0y3DITwOf8CZpGKW8QJxGbv/QRG8gy55xkqqN3dmBuFNV
	4ALj7AjN8NvPMyFNswZOdXJOBPsigrMJkDiu7soNZH1sqxW/wKdmP2XjN18tOWHB+WXwK1TZXW6
	3Jvmd8MGiVx8M11YGnhgCTsY+He6cLVvzr3yzCag6TAQQ3r+rYQAE+mYzUu4iEOPiwZnLI/PVCI
	FcOK6Te3aFQpf+bJWFl07CHOeOC4tXxNQJ7xSCjF6x6pcCOrR7cZ76I0fNXljsIwL+pxjhnyh28
	PIwuspNLf+q637oD30lSZXhUSBCdb6en/jhqmqrgjstzbB94DrB4P8biF8ih+SYyw9qN8NJ53mz
	HTUmnrdpjk6+2awKcxEmNud/d7kQk+UYbhPgyVMq4OViKswoCjSx2YTuY5nHZLNGwvG2WGq38vu
	qWx8w=
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr5287629a91.12.1797260079498;
        Mon, 14 Dec 2026 06:54:39 -0800 (PST)
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr5287593a91.12.1797260078910;
        Mon, 14 Dec 2026 06:54:38 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:38 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:16 +0530
Subject: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=2927;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+j6tfZ7EAHoRCVu41rJua9cKtiL7rQjTy3QLwBuFbdU=;
 b=QjoKw2EDYU5uHehzjDflJsiMfFTx5l4hQK8EPFP4TloNwEnFDh9yB0ppk8GJsmbIAh2FWzP4Z
 c3Oq1LBMlK1CckHZ17j0G8XyGUD8k09ljBKEXZFD2HS+Hmuj1New2n9
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3xfckG5BTeYL
 64SUOIYhZATP/w0lXRH0ojkS+Dq29OYSzK+gUhR+VK05C1XpeCwt7RGQPgab4In3rqtVzau5YRq
 V0b+YNNCBxprLfebBTvQEhaYDvBOZK0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXwzjl5SsOvbKJ
 6rlKvJ3T2asgzxpR03G78gzuansLG7Pp5CQWItLU9j7c6TO+i42PmpupaGU7iKOkos597qa2HIO
 HTgGRe6kurHXttvNPszu1z4eAS1lTae4UhGl00EgcCsDxq+FJ6PUd33oRdC5Og4XpgPbMJuRnEm
 vc5q3urAdiJ2H0GnWMALdcrrOjLQa/3KIQ4Rm6rK7ZWW59YeLKx5gPxdqIvBq51pabpxmMsLWNS
 DOiSWXsiUpfg3bEWgCqnnVIKPIxiDQxEM85H7XvKHKZ9yLdh5bBjZNEgS/0ji99FgnBoHPWpxnU
 g4g8mhKAKp+fL3g4zK0PTC+bsPZ19/dlL7QkxEGeVJRDJmDS+drGTekr6S2bkgfe0RSnecLGB07
 j3vsi2NzaM+TlJ28C2Z80YCM97PhkZWsmIo5rB3VEax9ckF8U2LLm/ZE/t/c3r8dnn/9F7dhVQ9
 V+14x+hZxNv4un4ll2g==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200330 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=vJG1We8OY9V4yim2nlIA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: uFEnsxlb7C_JMgSPVFTe8VLRzoO4GKCK
X-Proofpoint-GUID: uFEnsxlb7C_JMgSPVFTe8VLRzoO4GKCK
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
X-CRM114-CacheID: sfid-20261214_065441_914897_EC746958 
X-CRM114-Status: GOOD (  17.50  )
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
index 1da727fb8c59..0201ba2e3158 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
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
@@ -1109,6 +1127,7 @@ static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},
+	{ .compatible = "qcom,shikra-ethqos", .data = &shikra_data},
 	{ .compatible = "qcom,sm8150-ethqos", .data = &emac_v2_1_0_data},
 	{ }
 };

-- 
2.34.1


