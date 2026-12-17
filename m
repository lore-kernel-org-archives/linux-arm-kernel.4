Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295E8606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pCJnL3K1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZYiJ4Pq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CV1wmRzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=; b=pCJnL3K1rCDfyX
	iKhKvUF4iY6RCU1om82FcDGMLDf+ZUhVnHZGPwRJaBbADQZOxKguUf6YRTGZkIiFSfZiSz8wNby3T
	Hr57dKfFjNtQ5mD7uNdYE/RtK70sZITKmDvGJKYKfj8/ql4xJO7iRUP1rQB2mpRMjH/Bt+YX5T6aE
	mqEK7u6mKo8qDEkNK1rIJJ9CrCqUu40ymCiXgMV2rGDMRfWe0cvlf7KQFiDgVSD5+xdix24r660mr
	PmUQg0tg3BPgaspR0NPCB474K6RW76M9JBa5OJrGeeNGbJroLy/3BwG6TzHvlU90up/PAILnY68yT
	PJZVXx2gE8naHO5laOgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4eZ-0000000Fpqp-40fE;
	Thu, 17 Dec 2026 06:07:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4eW-0000000Fpq1-38qh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:07:46 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMKq4158328
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=; b=jZYiJ4Pq+fZoL6PR
	3krkQr1O+Gix2do1N32O380Ps72o2Ql5NMIK1nCu55rpw8LtTI3ELoajQOdX2VyQ
	QSpn6B0ILaUaVUDswY8UplxKOeuMoyhgDP3AqG1yioYwQ17tC3NtjHland3CetrZ
	qYAq2eC+UWpdMntUocx7CV1F9CkjTvc8PrXrwHtYMCNNl/BPtfSbsCcHdQos5CRu
	ubGwSr0XRwAlpNnho6TIuiRrUBkDB+Aa+eESV1OgZwPvviLKAlsxPCzYjVANZogN
	yMXsLJ14ccGDnoQ/pTjJnL7wXrk3RJ0plXkKKL6SnXSwfYqQhhYph5zugdhWS4zb
	fX+KrQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2624-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:07:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53522770cso3827185ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 22:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797487663; x=1798092463; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=CV1wmRzGW3ZH/telu0fOCK/YUxgzik053iYHmCvZFr3z2J/P/E/bACxd0bsNRcVUV4
         5wtt9bnnvTId/9mzVvV+b/v5a87dLAns9ZGMPyhFGjJfe3dgIyUFPmh4hVQn5E8shUZn
         qzFKeZpr3khKgcQvgEV4+xezY9kZXUmQcUqeQfyR18yd0r4qrGeF2c0+YXkxmgPIM6g5
         A1cwlvKuSe31cPIlr+eb9E4hlYazgtepHeSo6cG2Zs9uZY4feqWdxpKaIGKCQqIzqumO
         jSX3awj35XTjzDg7rAxSTwgOdtFQDGffMsxCg7Fotti1gOVi5GF4tzdlOpZMTc7eTCyo
         9tqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487663; x=1798092463;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=bEC5Pj0wNIu+ZLhQLMZcFGkzAXfeAaSqMo2b/m6ooWuj/plF05Ow2pdr74PveoYY9H
         IOhL5KoIQ79frBqIeDLoZd2TNEEr4nskO08C/QcDqsuK3XXgh0BQR45fa3GaNGVYftxf
         ukn/plvKezhlvT6L68m8k0iLZo7BwMIMcjEiPnVwe+TKDh9RnCa65ANRtwuYZo2vu4/b
         ZH8NpBVI0WNVqJHUwCfYS9O5VpwN7Z5D9K+QIjCWW0V0tL1eK4Xj573RsUrBIxNPSG5d
         ynOKB7TEfPr9+fJcGBpOsEi4iKzEfDCr2H/LCDm6adhXdfRpRVdxPNY8Tll2M70LT1/v
         THNQ==
X-Forwarded-Encrypted: i=1; AL+hErHx1sYlHE10WRVmZ0AYU1O3tqsBpz/lbOzh1zeB/70tRWH7rFBCpGSfqGeqemgbn4Rn+wMteZ2/h8qhhw5I51lG@lists.infradead.org
X-Gm-Message-State: AB4q+uEC+l+IZmBvxdENf1EpnKaaY6lttNGIFw7J92bS13BfPQFmIaDh
	tuDCTLDgJSQSTuzTrDv24k6R16onx/Rx+yuRQIpWuWadlyhVzBSs3xAGHe7jyPNFmV8StNGmpEL
	kVHDrAT0I4HRztu2wlK+6JlFE+sotoF1kfKyOb2+ssCVAOKaNxPxDUPf0XeTpmo6U8idtpdXw8V
	x8Hg==
X-Gm-Gg: AZFdTZdWUxg6iq9cOkv6ET5jfnMpVwD7p5zZjGmM94IzHdAYlSxIEhLyv4Pb3LefFeN
	IdQHO9kt9x1KS+ZfKCVulQdLlXrK2Nv33PbcCwizkxKyHrBb+vCdwawsbkm4pngv9rBSUKe0AVZ
	8/huScTrcs4MLPlmoYnqsdpiIqXkHzyaY5K0ksyIxbz59Qk3X8Gn0j1tyaKlq/5IyRZERbJbhcM
	eewNOrDMa0P5e9vIp4EyHF93Jsk0JbuTd0mIYE4DqwTyA8MKScjqXUSU2kKr89eGT64vN89h1ma
	IhMhJBMxHecAj2N+Rjj6nWGPns+sIpO2H4KUAIDe1D0NCJxCHliHQShXTPTuPlCYr0P0iIfSNd6
	vM/lW6B6ERkus1iL7IgUVQwJPIZD6jFYUpFvUdr90uktZoqKP+7bd/L9ZcUI7QF+0K+n5GfsrW1
	rup4/W23cXr4N/hP9t
X-Received: by 2002:a17:903:44c5:b0:2f1:984f:5f18 with SMTP id d9443c01a7336-2f549271231mr6471215ad.49.1797487663174;
        Wed, 16 Dec 2026 22:07:43 -0800 (PST)
X-Received: by 2002:a17:903:44c5:b0:2f1:984f:5f18 with SMTP id d9443c01a7336-2f549271231mr6470985ad.49.1797487662655;
        Wed, 16 Dec 2026 22:07:42 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm60539045ad.45.2026.12.16.22.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:07:42 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:07:22 +0800
Subject: [PATCH v6 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com>
References: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
In-Reply-To: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797487646; l=3907;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=jl148LvMZbq4muGBWZT7y50pObcPYEa9kRMWzlo65bk=;
 b=GSTpsdkt59gKXxQ9kW7QAjuSJRU/PqRTVYeznsEkxfFOXTViCoGnCazLCh/15kpwrMpBsx0c3
 u/h4giw+PvMCXuAEuro+WdSoH4rv6BtqQPg1r6Jb/+jNLD62Ycak9pj
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Proofpoint-ORIG-GUID: F60RPTHCwQs3kPki12s56FjVKiXTI546
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX1d48EbKv8b3z
 m6viA7IKmbgYLRvicvOEkrsedUlDVB5OrDk40lONQE5cbwQZ+1c2dh+lPY1ukTqJwPygQYb51jg
 315YDL9/YDyHQxSGhIczmaDx/UFQKu5QtUM22nb1np/1HTSQhDirHE/Hc+2fYq0LI1EQIm7Sf3A
 tglWCCwvczndTfvKNKQqSZr+XeBo3rvfmJ8djJhNrWj1oc6cpa6TJqci6XGAk37ysFJpL/3jZR0
 aHss/FqzKmOYez8h0lPKAWtumWpm0PrHs+dODsuBWp65lFA3fWHl8EzwsRVfzf1/ruUsHE+fR8x
 vyAxlnc5cQGUFMQL5zuef07a56R/0Va//mPPfPzLOh3O787/zTyqcAJ6YDFt/+lPYGgARk+O2TH
 0rQRhlDjZyyO4IBMoytGN1XyTE0lsdd8jTZ842MotH/44yPaz+JepmntAYTga1uazSFcTxPoRsO
 FkeUWJEddMuNWEstHLw==
X-Proofpoint-GUID: F60RPTHCwQs3kPki12s56FjVKiXTI546
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX378kCSrVdIef
 BRbSyozt5LdecTrkhZpv5o3xjfape2BxEiYVGDrf2ec3D4Zm7NNTyTGbSXJTtmC4+4hce/ZLJar
 KWvPrOEosu8DF5+RU/x/f8IkQ02abAs=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b237c30 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_220744_829545_BC68DCF8 
X-CRM114-Status: GOOD (  20.05  )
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

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
and function clock enable), and performing the pre-reset check in
stmmac_reset() before the actual DMA reset in stmmac core.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 15 +++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c              |  3 +++
 include/linux/stmmac.h                                  |  1 +
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..6596b5b9d74c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +965,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..bfbbfa2aa0dc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 00be2df63d22..528da651ed7f 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1


