Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A65606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C/tCQsQX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAxtyJE1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IpYnhzK5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=; b=C/tCQsQXv2ScSt
	Iei2oFJnaaz5bQwq3KG5nkK/hjr1n548AEdr1FNkvPbncidhrlkaH9aamemaEgZE2nl3i9jVldM82
	3AzVD3bpLxg8bVieXHTtPYQ0A/Tjg+u2UCwEuc88MoGtqC6/elNSIuW1vxgVKXeZVTA48kW6NWNfW
	ijxlLk2ob5DDyj6hN//56bUj0z9zY5jIC7R65PaLKGLcDny/x8+R/i+16uQXd0BlLdu64txOHt/SK
	fDmYst1pMc0BQrIMsNWxPfLpGB+P7MIr6eOUBKQ2aGDU/ekHAotwp1vqY0KlOTMUnlkHfEwBeOWsG
	4e1BfoNo+3UnF981idrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUi8-00000001uhl-0MoK;
	Fri, 18 Dec 2026 09:57:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUho-00000001uYZ-0Qky
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:56:54 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QSpR2018270
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=; b=iAxtyJE14XO6Blw8
	rAJLtIL7gYvXR1sjY0lCvnkVdGUC3Utw8N1t827ETe4r0xdH5QWGIabbNp1InTIk
	txlhOCk9UvcsIsqHyLIkcLXO3yrbHMky1ywSFlDiGY4q5n/O3WNqNSdfp++RVJQX
	KnaHQ/iIgc6C3tm1R4/wOlfdaHzEBXsOH+Fj5xoRoZIVUAT65BvzopQxe1PUQ0Tf
	/3i5JQmZsjBLCNVKkEMF3XnD+83/yci1Kiw+Z1DJZ/WaLoh66ZkHcJXgxY0kUisW
	sQ0D6FVw+OGB3bZHMG+ajKNhgJ5LkWpFM0m5Vin85KklkgGU98frlZhYqXbM14/R
	sBsPbA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab2jk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f531930252so24646685ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587810; x=1798192610; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
        b=IpYnhzK5RQfz6ozxGbGlv2JOLswOQsxBO/hOg+w5In0423JEw+cognTnfQKWugyQh8
         0OUL8p+48/+WzFBODMuTcvveJ7vP/IRYrlP1+WM5Og5rso0rE1VSy0rNQRHM7eOcQ38K
         1IuWxj5e63Y2y/JN/RpqQuQ9S2mfBziVvkYV3Rcsp7tWF7Mc5bM3fZOYNqqIV3qNkBHL
         +WYzjqKh4Z/RJ1N8X9l1N6iRHUytXxqZ+E/Gnng9FRYlrGiCjEOA/bPzdZRaAo0v4ten
         XHiwGW7RNoU3t337wChl/RRIHekqKRVtX6doSyehA4hTb1adEjn2EWB7r8YVOrpICXVL
         0wjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587810; x=1798192610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
        b=KgmzomVYlLRyZzB+1GLkjsPXKIE5sEGxYmuC8unuM9yDfsk5wvfZCeAicv4gxVzt8P
         zEuI8YvkCfw88Av7Rw4DqngJkzp6zWj7BVHrNTxFdB9tlWo5KYkNOFUexfGAPJ4bxV0h
         PBVa5hD/WuYGpgQu6GPnZJS0x/77KjtGWGxxJyriVYWCm4+Vkvgq6ZYsURQhKjrdWFEj
         du43noGDcndQWqFNFdDoJRm4gnntqkbuPJcbqA6Oj5ASzr3kswkKvFMhBLJ3q4K2RWNw
         bCMVpeObPeRLB1xeX/8x3UkOnmV9d/Dm0ts8K927ccvRH/8d423aP2L/iVVsYiIDgylo
         oxgg==
X-Forwarded-Encrypted: i=1; AL+hErEOfPreUceRLO4MaRH+2CsvwgQMAzgpl6Z4XTYr/Aj24CAPhiVx8pHVcG1lUTnrTG3zKNvDeKUJO/ckTYFBarjw@lists.infradead.org
X-Gm-Message-State: AB4q+uG/xsq5ZjjsHsej9Ho8fVSCRg9zny8143DwuKBR4qO30X4WFKR8
	gipLYeydaZZreVlM4pD70FDaz0Ho5e9KxqjzlXJBGYv+NJP0hAjp9OcLkR54SDfYoaXSw0qxquL
	jCDEWMCyQgNezbyP3xrHyIxD0crmuQSgDjJ+oqWeL4hkp/7vM5ct5E5u/OVEBbpJ+Qpk/LgAZT1
	jA/A==
X-Gm-Gg: AZFdTZeQgme6ww1afF48PTmbJ8zB2I4FYVvVwT5xxYLda5aAo2yRzPtHrcrKqNlwGqG
	lQ3+xshIXtmhumfvucj283Xpsg77zCA3zHx9Qx4dPS/KMhjM6KQSZf2b6h0gVclZNhK1iir5i/K
	AbhcoDYUrICy1pNwd8h94AkWw0eSPy+TKPIgtFdXhbRYmFPf1LSZHEq3EG9jxa7P27Bsk6mJg1z
	6JczchUvwor5viQZU1RQJJnfZx8Uevo5QZpZ7D3EE+K1tLkOksv9fYjEJTB7JjD2E62BLJDf1Dd
	i3cmB2Q7AqMczeSmI3aFKpMi6F6NqAktP28caQCHzL+in2DaJuTx+suCP8/ihNmvVCqA75mS1Gi
	YQKP+7Kg16/lXVEwax64gSU+oMbhAXXDxshOQfB6KVazQ3ngfqmLZVDBE+hP1m5UubnZpGkMGRE
	aY1D2eyysAatH9
X-Received: by 2002:a17:902:db03:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f56b6cc36bmr18737425ad.61.1797587809583;
        Fri, 18 Dec 2026 01:56:49 -0800 (PST)
X-Received: by 2002:a17:902:db03:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f56b6cc36bmr18737025ad.61.1797587809002;
        Fri, 18 Dec 2026 01:56:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:48 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:48 +0530
Subject: [PATCH net-next v6 05/10] net: stmmac: qcom-ethqos: add DLL-bypass
 for PHY-managed RGMII delays
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-5-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=5260;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=SwVlwRVshl2FEnOut9pw97eaInXtPDqRGf48hWhCSKQ=;
 b=AN7e2aHB96pDyIWignNVwXxxA9HF10d3k0RzdJRBr7fEet21cmVrcyZk39pIPcC2FRcpfbuNg
 JND4AoSYqRGDmOnDER4FxlWS9CrpVa3C6TpW63mu/oKHuDNclKX3z0A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250362 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=y9CSv5gv4jFG-QK-busA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9QduCWaL018Y
 DQvzTTSozXhA6F2U3rxcwIXTPZjvMa8WPwJfz0vqB4/GKfWon+N8xRE8rfm5gB9vDd6LrCGFiRU
 Qgjm4RWSCByItIs6tbhSqUo99jjeDiQ=
X-Proofpoint-GUID: kAcwZPOTdYkMt8u-B9C00-D3UShsDDqO
X-Proofpoint-ORIG-GUID: kAcwZPOTdYkMt8u-B9C00-D3UShsDDqO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5HMVRxEwOpxT
 eSrPBoeFzrLA1EOVztE2IUScIRs8uRXE5BAIWOxkS4obakum5YjvlBmjxdrFq92gvXxGCgG2FGG
 KVehhdugj4M/QqmWk78yNy9nfEcoqxReW5TBhsyPtLwStGtC/6PHAP8fJ8OEFNzBFSzscXZOWDM
 ioiJ7cIgZl0CH/F3Jh+o3Q9EuEOUJno5mSenPLr2dmUuRKtHjlXWF5BxiYxAQFkmxBUTX1uPIXG
 Irk+k8haLU6L6JLYtohk9gFbpeRfxsFfl329NNw7Y6fcc6JuCldqAPtwRKgeeW7Ym4xGTNrwy5V
 UNG2eDloJXnWTgQxVpIOgZLuB7VbcGci0MclrYDNyfqyqDxT/O6WjNxq09UgxiPLGq9Kn0ZcaHc
 p/bNIqKyD+7wJfIq7AVZqw14+Nl3DUGrshSGANpisvOmQEvD96WG/zMuKOPsMjzjgG2rALr1N9G
 UY6MJ8qTfKtYNVUqwqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015653_205334_25779FDE 
X-CRM114-Status: GOOD (  22.06  )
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

On platforms where the PHY manages the RGMII delays, the MAC must not
add an internal delay. The selected interface mode is passed unchanged
to the PHY, allowing it to configure the requested TX and RX delay
combination.

Add a DLL-bypass configuration path guarded by phy_managed_delays.
Power down the DLL, select DDR bypass and program the IO_MACRO for
operation without a MAC-added delay.

Also avoid doubling the link clock at 100M and 10M on these platforms,
using 250/25/2.5 MHz for 1G/100M/10M. Platforms without the flag retain
the existing DLL configuration and 250/50/5 MHz clock requests.

The bypass programming sequence explicitly configures all fields
required for no-MAC-delay operation. Retained DLL and DDR delay fields
are outside the active timing path while the DLL is powered down and
DDR bypass is selected.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v6: select the DLL-bypass path using phy_managed_delays alone, pass the
interface mode unchanged to the PHY and remove the non-RGMII_ID warning.
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 72 +++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f2428f0467bb..3d9117481639 100644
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
@@ -189,7 +193,14 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 	if (rate < 0)
 		return rate;
 
-	return clk_set_rate(ethqos->link_clk, rate * 2);
+	/* Clock Rate Requirements:
+	 * MAC added delay: 250/50/5 MHz for 1G/100M/10M
+	 * No MAC delay (DLL bypass): 250/25/2.5 MHz for 1G/100M/10M
+	 */
+	if (!ethqos->data->phy_managed_delays || speed == SPEED_1000)
+		rate *= 2;
+
+	return clk_set_rate(ethqos->link_clk, rate);
 }
 
 static void
@@ -515,6 +526,60 @@ static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 		      RGMII_IO_MACRO_CONFIG);
 }
 
+static void ethqos_rgmii_bypass_macro_init(struct qcom_ethqos *ethqos,
+					   int speed)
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
+static void ethqos_configure_rgmii_bypass(struct qcom_ethqos *ethqos,
+					  int speed)
+{
+	ethqos_set_func_clk_en(ethqos);
+
+	/* For PHY-managed delays, the PHY adds the delays requested by the
+	 * interface mode. Power down the DLL and program it in bypass mode.
+	 * Program the IO_MACRO as per the settings recommended by the
+	 * programming guide for bypass mode. This will ensure that the
+	 * MAC core doesn't add any additional delays.
+	 */
+	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
+	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
+
+	ethqos_rgmii_bypass_macro_init(ethqos, speed);
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -524,6 +589,11 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 	unsigned int i;
 	u32 val;
 
+	if (ethqos->data->phy_managed_delays) {
+		ethqos_configure_rgmii_bypass(ethqos, speed);
+		return;
+	}
+
 	dev = &ethqos->pdev->dev;
 
 	/* Reset to POR values and enable clk */

-- 
2.34.1


