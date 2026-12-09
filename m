Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEB5606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D41WCFdP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFQvBYA6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=it/grY9E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=; b=D41WCFdPl4x47e
	tIsBoV98XLA8qY+QrGKeSejKHlVr8KZOpxI1bh+45UQNNnqgJzdDGaUeUV/56+nRWoqC33SP7zA7I
	bdfGxjQOrHQeH1ehvZmlTBL5LOrf/+LtbJbz2No+9ssm/kEjfSuyQnR55KsgI+MTX0ITqTsXvdYwL
	hNf6VUODw2P7VmwJfv7AK5dz/ijvJDananvjlkCHOuKiqUAevTz4Spm9gKEBUj58qs4IFyjioQ8Et
	6oogF41plkdPZzXZtWjiIew3vI2oz/s3dKL0ciJ+qUC2GV8yziEdL9sT1C4FOyAtphWPJWT2exNsU
	/8cM/WH51Yw1vM7UExfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH3K-0000000C2Cl-1MCf;
	Wed, 09 Dec 2026 12:45:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH3H-0000000C2BU-0pVs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:45:44 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASIau2324485
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 12:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=; b=AFQvBYA6AKg74Zm8
	dmDiuP9qz24BpcwLMRat18eoU6BmOzn9CLZ+l/ljOy5Wfq1U9K/nbA1guBpTQ0bm
	KltU5phqlhEqufE41oIdBsWKquq9acLmAXzPHNYtK+iKn3UbHxXRM737IZxCp/wL
	pET6i2UHpfZqLjRC1OaGumsSI1t7BM5hN/O2NmwQ3b3tZMHbIH8fAUzML3LjB4Mu
	Zh9NFPxFizYRNKB6hPCtBujWowjToAmqqcLn2fCiO4H386svwNiHnnheoHbaNoix
	VDIue9q9/c38FDJOGBR5MWSvMlJvPMl7KsIo7VQoEtZXfBo7WGQWjNT/kvnG2fUl
	mBWWAQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhagr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 12:45:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso13297235ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820342; x=1797425142; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=;
        b=it/grY9E60pCWsv970uxWLOokErzWwZ/lg+5k6Ve0dkUAWY5AUlDf4vIK8ZS0udVfw
         pHAZ/3AO8G9OETN2DBU8ZQ5B+vEN+oBr4XWzkH3pOv/mj1kL5BDXjmD77KpianqWfVJp
         aUPzMNekieGRKDSUmtf/Jpi/xH0RqAKJJ9o6u2WrUx4/UiU08B31qy+4usr/YsN5OSvl
         4LynJ8RhhssQ8JJ5vQ980mZZkxyWmRjqoZ+shCErmqxqbg+n/NY2/WSLOyabbY41qjGF
         7zyof6BUzDleIz0N4gVww5lZZSutO5pmfRDhW+CjJLhdtt7NQ4BKXo6FZtvZORiwVD7Y
         u+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820342; x=1797425142;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=;
        b=nciUaTSzPi6sLMCInnAUnghQFQeMVxM2z4/rA/DPFfLP4neF+k9XkY446BZ0yJKKyi
         cLDPt/GCYa8bRO1c9ck5X4WR1L0LInXyhp49RwHKDX+Dg9R2oKz6KBSXXtrXGaEzKVUW
         dw6SAn0dO2K8gdiO2oW7sseAV+HOVuXro2KldjtvRhagsVQR1VoJ2D/gf8rxx84iMgul
         D51Pn4/sdreWfylpJ3tWzBEL9x+KO2X6ZfuiJDB7XtYxJfw8SekJWfbX57v+7y6hB41U
         OmOguP9cll/jDA9eg0e4HIjZQt7CYG8QcsgCtOV5EXRfQhBcIl94g7cr3byh1QPvT1Ms
         Egyw==
X-Forwarded-Encrypted: i=1; AL+hErFctOPPWQZSXiOSOfsN/2wm4d1LuxNSSgcax/pJDPzfA+0ftTkk9xu9dJahYzlcBjfQX7/2yK1ciax88Gm6dUwL@lists.infradead.org
X-Gm-Message-State: AB4q+uGvuxjpNnCQtiYwOhHO1+1N9C1k8s20uHbMe+Kx+KYQBCTYi6qT
	3U7U0hevch2Qy2BeQwKWPkibd7UFBjku4incLq9lVyx2R6XVyphD/z8nNVDOqwGC08pIY+Z593o
	7qtXX+wJUFgcX02DFPQfyijaParvr07ARZdonXZbySzmbbT/o47C8uBDR3uoaKJw2NJsnlHa5cB
	um/w==
X-Gm-Gg: AZFdTZeRrn0BUYiiRr8PAuicfHUe1DskPJuaOzsSa4dR67BDpE9JISlBtPnKGTy2c9u
	2dZFVumhERuFFuX+hIjFBVgt7Fz1x2mQuGikCr41wAsr4U8wyuJXcw8KT+qlarVY1HErQQUR/2B
	uYb67deLPN9xZZqTWmKnh1oSZebzxlIK+5sBcFx2WIkQo4QG471LDBznsg7SzhaULLxJB0v1MmK
	Xr76zHYRK7gXKjERAOncZIUAuG4spxZs2blZvPAE45rKgtA/Yahwf4Tk+6nYBWpYh+LcDHPZ6Jg
	SXP+r0o2VCoR0rvWbjAVsSE9MhFZr9TwFM/J6OB/62ot7YMSrfDqOmDh4R6EqbU2Llrbj9LdZXn
	lAQSzBTPmg94LVixagIa49OvRlWO+m7nZtWBcPQOWQ5LSvH49BimJRf8qpmTi+cfzyuDK+PA49d
	kIIVi/dln/kYrs67WK/qffHWww0z0WeCIN
X-Received: by 2002:a17:902:cf07:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f42c34b569mr28738105ad.3.1796820341909;
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
X-Received: by 2002:a17:902:cf07:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f42c34b569mr28737775ad.3.1796820341308;
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59f9sm16029915ad.14.2026.12.09.04.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 20:45:19 +0800
Subject: [PATCH net v2 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-safety_fix-v2-1-4412819ed6ef@oss.qualcomm.com>
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
In-Reply-To: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820330; l=2624;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=RrTtYC1sJ67bPy8gf1KQIiDi64jSH6WFhGoXiQkUZPE=;
 b=vvKmiXB94Ga5vVis+JbftTkJ7F+Eonx8ENfyS0kEg6krY89WjnkUVH9ijWIMIgiqD9GLpN46c
 hjAg8fxKjOYCvfWkXQCEn8Ktv1yonmBh4aGIeKGZusYCeuu01F7FcXq
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: dwbPYoqxe12WCVb_SmLAy2zh4VJ-4fcV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX8WZOcaGu5MkS
 umNLE6dnvDj0hwgQ6C/bJabUHVK1EWDhnunY7eUCqz/RnGq7lpn/fIlCrx+f0r5sAD3t1XKGtNl
 kZqN/wZvDSnvGO8TzFwAwrtjpUExPI//Sr8/pjKgD9VPllP6HEdD82bRdXvgd/UTd6+CXa1uqrv
 OccGdPoL0YWlKf+0wvH3uNdYyBekmCtWxOGllLpCMhTo0/5y3kVdfYzvwnx4W6zbFDdx2JD9prT
 d5pt186lpNqMm9qQGhrPPtY1za4xLm70iuW2+eEF3yUo+SRTAxP/OtZSGCxIjzrhzswnJAaEbvb
 d9WDYa92sQoEGISCK5IL/D19RV36iNPfI/Q7LU/kkDm0ArlG+uFrmCZtkgmJlvxfG/CNDXfAMyl
 pUueOfuMLR/jysdG9Wy7vyVyI5UjX/Nlm42kfpLuig6og4yR29GJA6G252ksmQJkQd4Q1Goib3q
 yCfSSo7TugVLuZDuMIg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b194d76 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: dwbPYoqxe12WCVb_SmLAy2zh4VJ-4fcV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfXxwp6gUOQxSKB
 vmHPKVybx9vq87Fmn0qhpwl20LhhBlHlhYyjIxdy3d+YSwfEotCKzdzQ5ZygCjvBR4LyqnY6MZ/
 M6ehzrDVYu819EM/D0zs9ESV5E+/S/4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_044543_258743_F7CB5965 
X-CRM114-Status: GOOD (  16.71  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_mac_finish_serdes()
via the mac_finish callback on subsequent link-up.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..dbd3b53b31c8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+
+	return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +967,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1


