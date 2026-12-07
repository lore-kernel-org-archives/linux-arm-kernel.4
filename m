Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DD7606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e3NsUx/l;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vrh6hOSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FKtc+tuV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=; b=e3NsUx/lSk79I+
	bGn3bbxHfQ0y1hI6/T6zlB3SaIWTa4T3pCUoBQoqXv1ZV73bsxditkssboxJ0voYQuavqMdM2IuDf
	1tdehwAi7UkrC85E9ucichZU/2+R1usXqGC4AvIeLUTwEt6CS9Uk8gjlOT9TqdHsye9lNVcO/Y2oX
	gDHC9UNxPX8gKpPRGn5IRv42MA0h0lZ+cGUT6gYj9Tm46A7PqOEoIGwTmOboMgCPzmvfoGCVa+MXG
	ND6oCOnMnQtKxKf6eQ5D7alrrNmC4XOwqOB7doQrGPZn6ZbGUCXxsqhpOMCIxazkZPM3WoyjIrqUX
	LMHXWws2+XuhTI22y3rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXae-00000005YeM-37AM;
	Mon, 07 Dec 2026 12:13:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXab-00000005YdC-3kFP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:13:07 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APq2l1527210
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=; b=Vrh6hOSguzMzM4a6
	8iZo5ZsQyCYEcWD19XTmsd+XeujOiMDu8DF19BUG4qjT5SY7+PBohZm2aN7WxWsk
	C/RGk1r6pJjUdRr7kIfeh03QbPcPcjhhvHKW0JWIbrWWYvRovv/vwr1x68ryyiH3
	re/n21XnHoxvGAwNN1E9WptSA7ewU1Ei6cGlKCs9tuwbizqtEUm+H9xclyDWFWYc
	mA1C+ugYTh3GDvgTuxk5LIYtV08Tvaf/k6ukNlMwcQBcnkytVQaJhtynVip66fBx
	EI6//pGnYszwgUUqUbF/9j7bfQXSOciOFNcp7VwpdZoHruCrIwn8sSaE1xmUihnr
	3vBKkg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgen7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:13:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso3194814a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645585; x=1797250385; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
        b=FKtc+tuVpUPomB0RNoBOFT78BDL0deP05fy9E9sApPAzcMQxM6ZusDBpBFGMzs8VQL
         7dx72K0qps/TQSyVA6YNwKTRFL9DjbwNTLAHJ4QuTotW7w2SFVPyjcejg6H3jH1P6WlM
         +/SATQgzRNwTF0m2trdYSyPV955Vuof8WJy3ZvGxBBGw5zQG2bbrwff/BiBNsOAK1hbf
         gbatiu9BDAOuKrhLGFUxQmbwbx4AYKp/6Vo1aJcKWbMwOfyAUcYnnthVFqiheGJK3BKp
         SdCGeftFnrX6Vc/TjpcgMPVxp/UC+0TgK+Yyud/X7/Bg9rK0I8YNJQUNUEdvVHr5RjXf
         sajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645585; x=1797250385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
        b=TbpfMVuWHgL4N0mt1FxSzG6LGHxYPf7RczSMvyiUl9Qgu9jopUe5VD667em38JoLfq
         T7E3fKtFZ5oR2Usw0aupSEikoD/Mmu3QHBCROVoKtCLrpUWMGrn7PYtC+CdRojFXT4dC
         UNIveZ2Ddw676VyaqOItZUs8W6dBFVxcOocbGhBzgT/lWbeE2i8ycAfOad529s0DvWB2
         gZBr3cKbWt1SZNz3xcZU+wsTW1eczlftDmBJcGN+d8xtGgdxgWQ+5nCjnXPp2NruXIFP
         D1XOzKg1rW0xgVsHlg1syBHUJvkP7VAWevpwDyvf0Jh87aCAeY4bDFB0nXs+v2ZXbg07
         cMHg==
X-Forwarded-Encrypted: i=1; AL+hErES650zKjojNJcdvEale3BXZt/N24q/z7FYFsBXEH6dlTLtvjTlL3kBTygQnECY1j5sEf0Af/qptzCK/khQdOZi@lists.infradead.org
X-Gm-Message-State: AB4q+uFFwKfrVssC1dFiqlc7pUHyaLe0ZC9cWbUIe2x8BEvtCYaxTUjb
	/HjeZQYP1Nm0/xIaFi06qXMT6nYha+c6FYu6n8q2Dz3r3irRUs/EzY6Qamn30DmY8hryNbjA7cL
	myS/kuQjab0hnasfqcbpngxS+99MziFxSVeWjZ3PpNqLd8Ixc4Ek/a83srtQH88evD5i+A11OXU
	Am8w==
X-Gm-Gg: AZFdTZfNNkPtXSN4uKcWKnbrcCNKiAgDiUjqHkQALyToKB0CaOk9koszPjWnifY7e8T
	HN/awIUTeLzjVVAuSTPRVTOjjHoHwCcRPftiZBfue8/53d7a6dkIN1PKNs0ola/12HPMCjjdgTT
	9xEXfD8Jl3sQTaWs475A+qGaHiO0NQrspCIoNhj/RCPL0gBJfuVilCWvwXfxuvP9E12cz0msISM
	7bkDEdC3fMcMwACtmWl8bBb54dQ43C93uJO9YPH2UTWUEroGm1r7I7FDVSEEzL1LDtm9ONY7INO
	5Aqm60khgTCS5USBDSFjzUF6MFzg9NR5Mfrvl4VtiIRc+nFG5Dx9R+xcAWcP5ZrsbNF0s0LT6pE
	WNC3n27jJNTY+2yk3f+4vZ5FPbIEdrPFOz7WrTzBVx2+yT44g9i4TRUqj1TiyrAWN4XQZgPjI7V
	1PTahN41EMVKIlJXNCHHa+W5IqI2ZJR0Fq
X-Received: by 2002:a17:90a:d88f:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b5e069fb97mr9286936a91.54.1796645584708;
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
X-Received: by 2002:a17:90a:d88f:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b5e069fb97mr9286911a91.54.1796645584278;
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:12:46 +0800
Subject: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
In-Reply-To: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=2647;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=FcvqKX1chYU5FLs7cS365kxAn94URHgmLKka7AzInIk=;
 b=sETJYTj5tqmCXP3bNX8+rHY1pDyukFsQIQXU96xiuOHs0/51LuEBDRM3ZcRvPX/jL5MgpCMb2
 jx+Rs3q5OpKB1A3CMyJnq5dq6YJyzBzBdVgq5mIptPy9uGhdbiXa1Qm
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXxdhOKdb5dpDX
 uatosXKrsgNINZupulhIMHqAcltT3E8sYQvfD1R+s/Odbs00A4/GO6jmHaJH+iZ9sqHtUs/ZitX
 S0hXG41KECMw2WHp0XRI4xM3gHA7e4Q=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16a2d1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: c-RO7xQBOVzqC8NJRD4lW9eJFhuYUual
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX4bZ2UNSeL5cR
 Hjf5dYNt9EECvRPfzGFvgWHEEN1tSvBdh8U15goi7xvO6iw7uVY0SccuRyZi468C+IwX9zdSK+J
 5oCAeNvVkqarX1ZY2McG4wLKXHObcEXx5W3ADb7rDlNSIZcMR48Cpf9Kb56PMQ18Mg1C2jXKpmY
 pm53SC+2wTLaRtfnEh7I3HQ9nWvfsEP0xPjruDFde25qNO5Y95MqYx2QlX6hN1jsd2ujseHBczu
 xsEk8QodskB2xy3TQ/bq7bwRYtEmukyvfhNs2A6BOQtdHICS6yhZC3TTNoQKWHA7tNAf1X0u4Pa
 Ou6rpb0M0+IMD9jKl/8vn2BPAAkG6aMJvJkI7GIV/obAfH6fOfIZRUBjHa+8niTZrG7hIPGS2GL
 nPwRYqMlURjrHpHqJX1sEGX+uXJqUIJYbrDUr0rvy68WlvU/j9a+5jRq71y035gfDMd83XDcsm2
 1eKN/8slzfPwB3yk7+w==
X-Proofpoint-GUID: c-RO7xQBOVzqC8NJRD4lW9eJFhuYUual
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_041305_965587_433F9EF0 
X-CRM114-Status: GOOD (  18.07  )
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
of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
on subsequent link-up.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..e1c8451d5371 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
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
+	if (priv->hw->dma->reset)
+		return priv->hw->dma->reset(priv->ioaddr);
+
+	return -EINVAL;
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
+		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1


