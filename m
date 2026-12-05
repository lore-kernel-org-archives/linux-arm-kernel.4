Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35646606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q54JCLWi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IRGUEAmi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NQPTAd3d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r0Fe1o1iMZPmsFUe/4ReCYbcm56dH0U9p6QOZcUko54=; b=q54JCLWiDITGBPfUGcrhwicFj7
	sDnG3BUKa/Pydy+fX7LiFD0pEg59D3pgO4ED8s5ZD67yeMRd0ssN4KU7iv0GkZX8bBUzA/WQlYFoM
	wPEjFSv/QdxP3VBPl6eL4C9TpUZvCBjmRAZDGwLYYoe8sVr1Ve70EifCTc0BQKTKAJsWVfKJhy4XA
	plXwyv2SLGmDAGC1qCCW+d43iE//GVfCPXu76ssKaVQgIy/jX/pNJmqngKYeULLn4Fgs/KXjzQrdp
	T1Uj4i++hC5B1K4mSC/uUXFVKMxBMThFBiWGbUqdGzaNn/Ou/BG5u4N8oRzzDWhwVotNv01qN8ls8
	LSfs0C1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtbh-00000002itV-0t7R;
	Sat, 05 Dec 2026 17:31:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtbe-00000002isw-2VBy
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:31:31 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GnExR1986080
	for <linux-arm-kernel@lists.infradead.org>; Sat, 5 Dec 2026 17:31:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=r0Fe1o1iMZPmsFUe/4ReCY
	bcm56dH0U9p6QOZcUko54=; b=IRGUEAmiS55mE1oILDdUt91xD4sfFc3ZKxVOWw
	ZqQRVGSs4FWPJrV73JIIRCUB9mz9WU64Jg4k2ER+V4F8akQJaAG0/jdmVTh0dqZ4
	Lm1VkfaO1WFsHkPt8vs+1j5z0movoD7wTIvK6c3MbxnilZfrIQ91epik85uh8U7o
	bx2my3Pso4nCnlJiOhf6/d3Vrnps21UwChJiEGUYSd2CultDdjz2+/1JcS4S3tO3
	doCf84pbO9YyGqudap3qGCjfrmQVQ2K8VXbfsbhqqu1DSWXluNY3iDC805PeA6dJ
	i/YIndJxTKdvN/n1XVElLBaHuHkb8oSPoLGRDo/js8/uDKVA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjthhnx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 17:31:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso389491785a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796491889; x=1797096689; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r0Fe1o1iMZPmsFUe/4ReCYbcm56dH0U9p6QOZcUko54=;
        b=NQPTAd3ddYZP9RQgP8Q6kZ/XCxndRZvyOk1w5sWNJswC4rDzxvKUYmbAUA4Mut2n5a
         0ODn67sSsbkqs2faoQ7ET3nHaxlT2C1voxfn//iKzwYWi53whxKIaSVDH3PRfkx8aQ6I
         Jct71JXgj9hL+t1B/GXZ7xHkkTToFbRFHdfXqbMR4+FadbRLSUSW2jyWFtOwpWhk3r5n
         bEXsUUL3/HaqPr5WDw87r2HdCEKIXg1MQNgeO4vKYeO9BZo8Fit176AP36/i7tCs7Jyg
         1GAMQ1HSvRAGrrJLFK3effNklTCtNFyN804Dpq3Ij0J8XBKb4W7pcioEcyV/HyDJXAHz
         i1Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491889; x=1797096689;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r0Fe1o1iMZPmsFUe/4ReCYbcm56dH0U9p6QOZcUko54=;
        b=JgurceBfrzY389Ip7Akm7sAVREFmuzoH5hUMxzWx1AquIWRPduzs0H7+EceWflCPB+
         qTUweugrksjJHrk3MhKl2BdzsX5FflVa798KWsUgouTzRggum4W++U6Rw0Qq3a5Bhz8B
         A9hGR+EFBBuAV92QQBxdUzeOxx+ear++dSkBUco2Sb/+NiPqHtuQCWARLr6bnrYBKnfI
         FDGR1LwstsHmkL5+FIudCqTC6GZVzLxufUxalJKoc5uBzRIxENGV5y7k4hLyR5C4cQU2
         sQFOYNh02PDm2tiOgokF6TrvgNf7jUhgWhV8QTV9h7l31cQ0U5JRTR6ziJ/B5wypmfR0
         ln4g==
X-Forwarded-Encrypted: i=1; AL+hErHqg9uG/hl0VC+G0ZcL2GW3ypBEZ65Yz8IMD4N/EWzWmyZIsG0kutItIy4qkxqFAKbTz6MnzPJ6lQyysVGwQ43U@lists.infradead.org
X-Gm-Message-State: APuU4Z+jntp/e0Z6kRjO7keZ2M9E7gusBStDxAjWmL5+V82Mg7AsEdsL
	rZAOud279ys1ajHi/VSqoihGQr+vhjlZW6f5kZbXsr5Pfc4AyXhETcMMEUK88pZmYMnt4ddfQHa
	UYFe1XIDGX/bKRJ3pV5XZDHTywY779OzPB2M85TboVSug7xOH+WcAfxsUI2RVyHQXseRJzgydHC
	5kX1dR+NAfMg==
X-Gm-Gg: AZFdTZcH2C1bbTHAAKW53kLkPPFir4nzSXJVXisCAf8D2KmZNe3zAS9w1HtFhR6K/8k
	RpoJwly8YO70MrPcBWVCT7kmsaPP402JI/yI94BxgS8jBGh4bZx9krpQCuA/3ccTWb6Moec1pfB
	jEoUI57O37sOPW1t7ZTAzrdU8jNHO10KEDd0HTR8vXZ0e4x3D1RRRcHEmrPIEltN6dgyBNui55K
	Cy+cC0DoTwwS/0grIj3FK9aH4PdW8MyKYqF9bKlUv4oTBi/TV2IggVOoTpUwZPgcy8dWxaMnVsT
	NI156C4TdZwu46FM39Kw52gIKu/Mk9toz8ZrDEaRZkOY2LMTMpWzHLczPmaydiWjE1L6NePWTVq
	zLL9BjhV/7rGUpqCzRHPpQDWdzGUBRVjUVq+fCd8BYaYwZwi5pcrAJuov7FsOzh0=
X-Received: by 2002:a05:620a:4008:b0:949:66eb:77eb with SMTP id af79cd13be357-94a82698ea3mr938465685a.10.1796491888846;
        Sat, 05 Dec 2026 09:31:28 -0800 (PST)
X-Received: by 2002:a05:620a:4008:b0:949:66eb:77eb with SMTP id af79cd13be357-94a82698ea3mr938459385a.10.1796491888140;
        Sat, 05 Dec 2026 09:31:28 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm12135785f8f.20.2026.12.05.09.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:31:27 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 18:31:08 +0100
Subject: [PATCH net] net: stmmac: keep RXC running for atomic filter
 updates
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwG4KuE/9lA7ZhsvcrYQ0mjC8NMWh2Ce
 PfBvgN8B5pW04ZEB6p+rdnHkajvCPLKPilbQSLEEIc+hiu3dZ6z8Ft14boL183dfOL75RbKGEo
 WGdARlqqj7f/5AdcVz/P8Ab02fsRuAAAA
X-Change-ID: 20261205-stmmac-keep-rxc-running-9380df0dacc6
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfX6nAwDOCY/Y+I
 3A4sLs6FXrJBfVmpflRp09UJxby7RhGUrru27HjBViVGRT6KAbTjMw6KuEBEgmRXRvMHHzdWrOd
 DlYd8MiXV4VtD9PXrdLD+nu9GPlHgt2yIn1mxGYuwrnffmOP+zkU83fsoerqactl7P5Q83ONWl4
 oYa9Nlvrc24ctdn/17sgI/KsO1118cCdkjxF6QtOo4T+549/G1PlBH3869c5o0Hpw6uw4yTey4m
 1iWn5OjQb4z3abXlULA37WPICv8LB7f8MN5mEvOUYIjVTIToJWvPi4zDzn2hvxVfWnSx91P5UrJ
 T6h84P6VWa/+oMgHnjHEm1AsAxBb5HBW4cQdzfyTX19Dv6wwiFgMcAhqHNBsyZ4kO6HFEynAOYY
 eeGowPeKsOSUIRXZk86Tz7f0S0mksTgDhRl7p84K/U4pw43q9DE080XUMdxS2k2PJ8Y+0DIFpOd
 V5ky1uPhBEBWDMGsHmg==
X-Proofpoint-GUID: rdd4yaEf2d51-LFYwMzijIQZhQEWRGgV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfXxT/WHXGjwQ62
 H9JfsCSg1MdQ3K4O7qsABJSJZd07fAlMaitUc2exjixnyGXqmm6B4waFplQ9lyjw2wyzXH5hNrq
 99wt8iwDeQuuzZ2WLYbWCKnvNPlV30Q=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b144a71 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=PZYtC_A0ng-RrBA5IF4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: rdd4yaEf2d51-LFYwMzijIQZhQEWRGgV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_093130_764291_749BDC1A 
X-CRM114-Status: GOOD (  21.82  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stmmac_phylink_setup() allows the PHY to stop the RX clock in LPI
whenever the platform does not need RXC in LPI and no VLAN features are
advertised. The VLAN feature check was only a proxy for "the driver may
program RXC-dependent registers from atomic context":
stmmac_set_rx_mode() and the VLAN filter callbacks run with bottom
halves disabled and cannot use phylink_rx_clk_stop_block().

That proxy is fragile because it changes with the advertised offload
set, and it does not cover CONFIG_VLAN_8021Q=n. A filter update while the
link is in LPI with RXC stopped can be lost, leaving the hardware filter
out of sync with the software address lists.

Since the driver cannot know whether a filter update will happen while
RXC is stopped, keep RXC running and never let the PHY stop it during
LPI. A platform that has verified its filter programming does not need
RXC can restore the power saving in a follow-up with an explicit opt-in.

STMMAC_FLAG_RX_CLK_RUNS_IN_LPI is now redundant, so remove it and its
qcs404 setting; keeping RXC running everywhere supersedes it.

Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 --
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c       | 9 ++++-----
 include/linux/stmmac.h                                  | 1 -
 3 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..b5cc68fa4014 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -942,8 +942,6 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	plat_dat->pmt = true;
 	if (of_property_read_bool(np, "snps,tso"))
 		plat_dat->flags |= STMMAC_FLAG_TSO_EN;
-	if (of_device_is_compatible(np, "qcom,qcs404-ethqos"))
-		plat_dat->flags |= STMMAC_FLAG_RX_CLK_RUNS_IN_LPI;
 	if (data->dma_addr_width)
 		plat_dat->host_dma_width = data->dma_addr_width;
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index d32d3e7b1b8c..4199e3c2d038 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1418,12 +1418,11 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
 	/* Stmmac always requires an RX clock for hardware initialization */
 	config->mac_requires_rxc = true;
 
-	/* Disable EEE RX clock stop to ensure VLAN register access works
-	 * correctly.
+	/* stmmac_set_rx_mode() and the VLAN filter callbacks run in atomic
+	 * context and cannot block the PHY RX clock stop, so keep RXC
+	 * running even in LPI. A platform that has verified its filter
+	 * programming does not need RXC can re-enable PHY clock stop later.
 	 */
-	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
-	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
-		config->eee_rx_clk_stop_enable = true;
 
 	/* Set the default transmit clock stop bit based on the platform glue */
 	priv->tx_lpi_clk_stop = priv->plat->flags &
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 00be2df63d22..505337365d5a 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -205,7 +205,6 @@ enum dwmac_core_type {
 #define STMMAC_FLAG_EXT_SNAPSHOT_EN		BIT(8)
 #define STMMAC_FLAG_INT_SNAPSHOT_EN		BIT(9)
 #define STMMAC_FLAG_EEE_DISABLE			BIT(10)
-#define STMMAC_FLAG_RX_CLK_RUNS_IN_LPI		BIT(11)
 #define STMMAC_FLAG_EN_TX_LPI_CLOCKGATING	BIT(12)
 #define STMMAC_FLAG_EN_TX_LPI_CLK_PHY_CAP	BIT(13)
 #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)

---
base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
change-id: 20261205-stmmac-keep-rxc-running-9380df0dacc6

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


