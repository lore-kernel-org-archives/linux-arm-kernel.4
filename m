Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78B260A382A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UFdbRVPK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq/z0w06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSo3GwJs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=; b=UFdbRVPKaCZnwm
	/61QdlVqKvbWHv8XA59gDjLK8ybns3Bku3Uy56jO8xPSo1VEDSFwur6riENU8UfPPk0ezh41klgHC
	H2ikK75DvWr2ggPOU8+QVaudC036JipRmsLUhOiQfbFapdW6zynVhftsIMfIm6so9QRreIgv75ry7
	MLXTgyi1/a5MESRn4Fp0TvTbsSDVGP3wlkqjGf2/PxIKSoTEZnmuRK3j/YvP7w+XQwQLyFZF3fbAL
	gFDonEvfQJEd6AUXXS4iqfV1qioAb+C8zjBGjednVI++U3Ky1T60ci/QtvMnZoWmKOOAFmtkl5KsW
	k+WMraZ4zDa9B3LWEIfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvst-000000002r9-15Tf;
	Fri, 11 Dec 2026 08:21:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvsk-000000002kQ-3e6Y
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:21:38 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ua8H2576751
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:21:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=; b=fq/z0w06JTyewcKa
	ZG9WWbKrqSTkmUzg97jCW8lXrtc39cVz4J/eTtN4OQxuj11usgFAduKaagfccwpj
	ZP6Uakz2oOhs8HPY87aUH1SKjT5BOlCd3qit4tXqbMenT2OtPAOUouwl8xSIqa3I
	umMFGRPKoVK91Uki1PJH4VrirOdYm4bbIQEfyVJLJukS8U7asU+GCsCcIItTpNkR
	nKdohioNvJ7YVfPJqqnU29b5dKf0UYcNtYEgJA61dD4XwUxTVGYwVzA9q1Y87cM7
	g0iRAPce1Fy5GVsQQPWQR9aFhcNbuwAMxJQTDlaG5wPnHcNgyFsC0hJ5B8O75+KV
	TsbmlQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htj4rn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:21:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17b9759d2so10336965ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977292; x=1797582092; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
        b=FSo3GwJsz5Q0O602B6K7MeDIA2cxHALESO2KexNLnwvvHDSoWjYXBOKRf49Ml7iYgU
         N5eVgbnA8EUuFu4KbfnKYIp1miWs6/tYlKDBxDyW/v9AHN7gmK8KAMVvCPL71HxT24un
         4toJkz79tINoiFXHDNhZBY4nnEPdGIIoykeCgz5NAHov4zC1Hyw6GqCe8fwWUENpuhzP
         h4yakCS1kH4ei3xT1F/5w5BiDpOH/wbAe0XXfFGhLylqUSiRTHO2mWwEdw/g7NbG8H4L
         4zH49o9WstZKayhWjOASK5dDWMfGtDn4Jl+zUVlh224kzQ+htEytws3vzlysFBepN7cI
         yg+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977292; x=1797582092;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huVykbw4WDIcuce0jQ1gudLw2Fmdg+uNwgcV6wMq8YE=;
        b=xdjEgP3bQgFppB3V9ta+TCHqZADS39eJRf6scZi/AT5SMmZFoRaDgarQ3yYfp/mM88
         n0tcF4/8kV66lzUzcwwxJOhgt6bgKrURr2lAebdU1gLxjcvUp/cEcqNb2x5V5NOVAnst
         NDdvda3xswmL8v+cUkAi4+jpXPLUy0soXvME3cVhyh3ZNsVXn6ZP5wydjEferFI3TQAf
         d05N/WzYquhxnVWoBfuUFy0YWptYddRvm5tK7jJh+BgUpeTkMQElJDadBkblwhZOQQv9
         /xpghbnV5LS5yHjA9L7QKD5y10VUbEpp7F8uM3Dmok7Ztf33nW0QH251VsmN7ockzlU3
         VQvg==
X-Forwarded-Encrypted: i=1; AL+hErFEqdBJrdQWX/NCDzQDgybX8LLbtQPepsGxj36hO97dGUdYP0WmGhPlym2PjB5Vlvy3AcLnYe3CH1mVztfpskQd@lists.infradead.org
X-Gm-Message-State: AB4q+uFlIeuiDvgqk+fBweyZFaX23GQMBfSgUM+6do74Xck4QA+7l7Ni
	n4MYVJSz4MFe6kivnDuRh+6001PrdcuLmcNR5FhlKmjp27PUBwPp8SDdxdobuELb2MEctlQYqF7
	4ILvu6f671Nem8JmqP1s4dLmHhO5hC51EpOrWWuU9U+m1DaXzjMCoHyTPSOaQCslb0meDX9Vo5k
	Ok2w==
X-Gm-Gg: AZFdTZcfHil5C0ocMQlGfPC053Ci5qeROnCs1yJUHFQKDBKRAr5pCnVehmUgJo3+nri
	gzOqv4qKpjVRz77TUySHxpTp2aRiExsmJHIcVOR0sLARGzVzMrQRaRK3i1JjweD9oJglXe4e/uN
	/QtTbYN741c42cOpYDGjgJkE3hMLIuGSSIRm0ktMrbCfh7dRvzx8FUCjGsAk0rwrL9HeA6KqdCD
	XbJ3YCyvantu0tlpOInjuYYouP/JoobhrBR3TxSOHmTlSCqb0L85B4nu73atMCrfNCMH/c6SRxr
	3Hxnc05VQxW8JbSEfIPcJY5au1PfaaLR7Wg0TnJcIW3mpDZ8ZyH+iRSbgyk3yBQPMdYXsJFL+sd
	nrmA7X89sEbIcQaDwXQM1gKOtRPHkUVPRACU6Wqu8UBkh/bd+mF6tGBreaww2+FlZO/mKZPmKCL
	olYUNbQw==
X-Received: by 2002:a17:903:3708:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f47bb20719mr21974055ad.49.1796977292515;
        Fri, 11 Dec 2026 00:21:32 -0800 (PST)
X-Received: by 2002:a17:903:3708:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f47bb20719mr21973765ad.49.1796977291971;
        Fri, 11 Dec 2026 00:21:31 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ae52asm11764615ad.66.2026.12.11.00.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:21:31 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:21:12 +0800
Subject: [PATCH net v3 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-safety_fix-v3-1-b083bfdba935@oss.qualcomm.com>
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
In-Reply-To: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977279; l=2641;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=OlFFgokJB2gP0Eta6VsOf+if33xfSLQrA5NPzgGk1iY=;
 b=Cm7QahEMe+YwXEguyCQCWZAJiOdqpntMvItLhAvp1O6xneM7DLEvoIp6yjRYXcgOit9hJPsWr
 R4kD1FvFuZUD2q5EwFopwydU4XMJxcsXZ6C4DNt4neo8ErC+DH2nFXE
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX6ymewsIsZrIO
 gKBYPWxaVeSqNrGRjRnfdct+zrJnReu1S9PGacskB+iAxvPhsG5d23qTWQuB/QXHp1GE/6bgojf
 jmtSkwve3Pt03fCSTL91qbtNg7g/9uxn+zxiJQjcpBRRDH7pa8/3mNdMTRog3AYOIUB6yWPGaEX
 +wRAgfuR+8dHr3aAVCneWH7F+frt6jDrOeGBVGs55WT7Qwj4Sffkm+VH0IJksMU9XhsjqmuEVxQ
 d5RaoFuOSYtW0gp9CHGxgMZhwSI5A8T1fIzam/V+YEFqLLtpUPFpwgXri5FHIFzIpOEZXNhXXl3
 xyIHTnnqZXVzC0skVMLpGTrO9FoJln7Jwr9okH3zFWakI+Fp/c02s8E8cilnVF/NyU5zh8xrsgb
 +Oeue3Hb/dhTpMSUpJwVnHMpfnxUSZdKu35JGzImh47Se7SjSDe0y/pbBSovuS1xlV0I1TPmrcz
 XBM/GJPfK5VxRH4HBpw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfXz6eh+p47ZV8U
 Ii0MBGlRWR1ipQJvzLKQedCQNFCzRQvAPJqa24/mLWPTJrCDXRifCVo4jdQ5IMZ28k/kZXdJQE/
 HQjmsoM+qAm3FRXJk2b/vwcAMFrPerA=
X-Proofpoint-ORIG-GUID: jLwCJWq_D7RGYytvVxECMvGMVZ3q5fEf
X-Proofpoint-GUID: jLwCJWq_D7RGYytvVxECMvGMVZ3q5fEf
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bb28d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_002137_036373_8468C801 
X-CRM114-Status: GOOD (  16.61  )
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
via the mac_finish callback on subsequent phylink_start() sequence.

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


