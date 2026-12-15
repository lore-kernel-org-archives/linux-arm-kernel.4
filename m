Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EFE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R1fCSI0v;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wwrcjy8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ge2q1d+q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=; b=R1fCSI0vT0UDQO
	GGLCm9D/If+bY+UmQeR0lS+iHOzLjJev5gJNFrJSNUYtkHqTdUehnd8xvxBdd3ug10s2XDoEfOmsB
	J8QLa0SLJh89EyD6ufIudzxvjy/jGtU8LGYE+92fOzrP+q1RZOh/two6xqwcWO8vSQ0ZJKa/T3BbF
	9I2ALVtdM94s9pIqxAud2hsC4O4dLhGcXUjEubjXdgcQpQ+m4Ki6hfkte17Zmvife7D7iIS9Rc1rR
	30Dx6R7ONEmmMRQ4Tf2tP7nppnQ1MbFvNVioPsVk3CuWfL0EZu7D+H29ZFNK+T8xL+9QoXyfTd9qM
	79Vpf7YKId3sXoNGQChQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ3C-0000000AEyO-3aJ3;
	Tue, 15 Dec 2026 10:46:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ34-0000000AEuK-3q1b
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:46:25 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cuX23917717
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=; b=Wwrcjy8bd5A4aMIt
	fs9vBWWrGu8lja6+iRdRy0Ps414jh9hk5g7DGK8xcT4HFZp1UN2l5SXyUszPVgZp
	UPGZ6i7pDJXx0mHqZa2kbBZNQQ03IO3aDwka26XN2LWqhiagvMffqGJtQvJn1ekh
	xLoZZFDQlfXTpqYJ+ZGRwT3hXyeCpH0GWELcmUE6GEhiDmTbIRpuTCzVEyyQOGiP
	X4alfzeBrIemDzRcSxGmOk5zyrpv7pE8hIH3yl8hMz00mW5RZgBPB6Cf4Nj81r+Z
	ykjpbI27DdiSwBe60I3Hvvj+obVDcS2f7c5o6p9/UTDeHCGOM02+Lspp/+llmf6D
	GM1Clg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrw0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:46:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so9262501cf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331581; x=1797936381; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=;
        b=ge2q1d+qntVXYYBHK3lrL5+tfjHqYjJjAkBnLwXSu6Skk38ci12UXLI5uYuGeoI2uu
         CB+jyk8SNbCC/qOPzBzoLDEP5ZO5o8k2ZrtLqf1GDWk/tDUMqM5G4/kRAP2hieZWhMC0
         B3xxehSOWF+NE1cAk9uW06ZH269E9LdirDYNiY6nQPortTXs6eksvp6xP1dj6Q2aHwOT
         EMDVeoW1kM4ePuy2GEdHa7lmiiuTx7xi01nYPRolXqZDHdz7hXdD4E7xvEZd2oRxHI/L
         otnc1JCkrQWC1HLcW0NfGMMsM3XXzKJqtr7u7UGl8DkGVk12IOL50eBRKw6wKbHYuAem
         xgQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331581; x=1797936381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNU1tKorxlS1Yxu0SwiiaqeL9W9UjjvQYKiLtuyiyCM=;
        b=b9wfVsrFRbH1hZbkMRAN5FGbVglPURPcFPbPzPkiYRoiqTrjfRsGJXjqj79gInKQew
         HGZS4sqSmdkOHeIgPJ+orJ8nWdFTUD6bbzlr6xZt4IOFHDc8wV4gWj2sXt2BEDd5Cjlo
         8HRtEwLiTrr4OFBKg9+zsbiU/Tb6QKDAO4GahSJkWtyNZdWVjCjmujPuNbqd4PfGvFPR
         BXLTmVmqotSrpQzliNnhslQjpADF2XnfbgQMcM1Qz/P4YhTx9/3ZNzXK3RmOWB8KTPwP
         h4vV9wJFM5i4mxzci8ugvAxayBlSM9LgNas1a+YDUTgbgVvIumJS0QPtI0ZmANbeSaDL
         8dbQ==
X-Forwarded-Encrypted: i=1; AL+hErFHYVbliPUPqhhJ7sSx5AOij4sZsQN5pVWrqTPOLrJdXrePfAr6XgxvOJgWiCts5dMZSu9nQYcOkMjO1/SEp7oq@lists.infradead.org
X-Gm-Message-State: APuU4Z+P3WUwmx/MU4B1c9/VJGMg+6xx5U4i/no43ZwtlfZ0MIRp6gUP
	MbP7OPtb5D8fYmGT3SQsZaVoYeFFNNhvPSeQ2KjQmyUSMwcc5G2Pt+NL6nQ+NbqFbtG7o4riOTR
	2wb25DwDFwVXPIGExMvIBdgrXg+rC+/h3nUsbchblpHrwToahNUvhOoi1uaJO0tOhwtPMjuoifs
	fMmA==
X-Gm-Gg: AZFdTZcH52eQ9s8uRqEHHlL481MhrFSU1s39S1SZuttcUXCv8MBqtBnKOtI8mo57/UK
	CPbGcZKGaIbbbMTUOKQaCOSjMNtP+1ddYPMfTZSc5oTAg8kluYnqo1NRWgNv/uUh3vhWMWOpWBl
	Tj+KN2JYctVgVLTsMx6ZYAn1dEJgBTDtNFPkccXa5sMdK3W0HXedyAs0/fyDjLznOz3jvmpTw66
	jtj2F4VBo8o2eRDmbiOD7J+5SLpj0ef03ggQqRqcfd3jquw84kS/ElG4/qanAI4Xc3fx6OM/2hh
	LoayXusTf1SSR9Av9p+0VVv7hwTIY24N1TJfSE0QocPZ9vnMsYCTlpWCzJmrf8WITZhBW88c0K0
	HyH1HEEXv2U6a6w74ZWObUAUs1Vbr7ppUvsn/8d0qnmryHznFvY4WtkzslQrPt9FqrA0O+b10kv
	A=
X-Received: by 2002:ac8:5f0b:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-5602fe0f227mr40043151cf.62.1797331581196;
        Tue, 15 Dec 2026 02:46:21 -0800 (PST)
X-Received: by 2002:ac8:5f0b:0:b0:53f:8b6e:5380 with SMTP id d75a77b69052e-5602fe0f227mr40042641cf.62.1797331580594;
        Tue, 15 Dec 2026 02:46:20 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm63112065e9.14.2026.12.15.02.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:46:19 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:03 +0100
Subject: [PATCH net-next v3 3/3] net: stmmac: keep RXC running while
 accessing VLAN registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-stmmac-rxc-clock-fix-p0-v3-3-1abd8c0394ad@oss.qualcomm.com>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
In-Reply-To: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: X7_cNxqzQEwZVjEGUulCBeDj3YCXXTtY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX5cpxH41QMZtm
 8J7LpJdAHUF+yIFujdQQd0IQpm6Z+Qt1B87rzvbYqLq0LU1HkpdBfZQ1vY8dun0xu3dgzkaHkzH
 zuNdyXQuLyMJ/smG0PaR3c+6PZxGBmc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211a7e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=tbja9Ao7gvFCYPBMrzIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX3YQ2VEJJFZSh
 f41B9UXAnSBPWmegMx6+Ix1poU0nVUpdz+H0zFra6xUIae6eWM1RbdNIfyFBJDFZ0UJU/+hzvN9
 PI7jkd3zG+4l9CF+TecZHCoenHeNafg66MY+9agWFBAvCp5nrYW3NqGb0Lt+Fcp+RBViCxeDX0G
 FlO45Is6LUm9JraN024XTTxisV/076/iLqGa/os+Tgk6Z7QneVzgf9pe4V03BCluYEzHfvjyVUu
 BS4Kyeh9ecoA637phEwWvRePjX2JgNH+LsHQYTl56aHOWscGEF3IJ8MBbyfAT5YWeMRbaAdrM+i
 z6TGPXnZGxUmNdL2+PQ4YDt+dt/ndSQfCqnIS4G1cqqfkT4MxgbBZpeJeiCSj1zqkq3E/tLHU4C
 Rg1zxO4aWPZ8Irf+bGMsNfTCnK1CEw==
X-Proofpoint-ORIG-GUID: X7_cNxqzQEwZVjEGUulCBeDj3YCXXTtY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024624_649649_A3F4B9DA 
X-CRM114-Status: GOOD (  24.90  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DesignWare MAC needs the receive clock to be running when the VLAN
filter registers (MAC_VLAN_Tag_Filter, MAC_VLAN_Hash_Table and
MAC_VLAN_Tag) are accessed. If the PHY stops RXC during EEE LPI, a VLAN
add or delete issued at that point can time out and leave the hardware
filter out of sync with the software VLAN state.

This is currently worked around by commit c171e679ee66 ("net: stmmac:
Disable EEE RX clock stop when VLAN is enabled"), which disables EEE RX
clock stop whenever VLAN features are present. That keeps the receive
clock running, but it also prevents EEE from saving power on links with
VLAN enabled. We want to remove that workaround and instead keep RXC
running only for the register accesses that need it.

That commit states that VLAN add/delete may be invoked with bottom halves
disabled. On the current tree this is not the case: ndo_vlan_rx_add_vid()
and ndo_vlan_rx_kill_vid() are only reached via vlan_vid_add()/
vlan_vid_del() and the NETDEV_{C,S}VLAN_FILTER_{PUSH,DROP}_INFO
notifiers, all of which run in process context under RTNL (vlan_vid_add()
and vlan_vid_del() assert it), and the stmmac callbacks already call
pm_runtime_resume_and_get(), which may sleep. The PHY RXC clock-stop can
therefore be blocked there with phylink_rx_clk_stop_block()/unblock().

Block clock-stop around the VLAN hash update, the per-VID filter
programming in stmmac_vlan_rx_add_vid()/kill_vid() and the restore done
from open/resume. Also hold a single block across the whole
stmmac_hw_setup() so that its VLAN, RX parser and RSS register writes are
covered, instead of the two narrow windows around the DMA reset and the
VLAN mode setup, and route its error paths through a single unblock
label.

The VLAN workaround in stmmac_phylink_setup() is still in place, so with
CONFIG_VLAN_8021Q enabled the new guards have no effect on the PHY yet.
With CONFIG_VLAN_8021Q disabled the workaround never triggers, because
the VLAN features are not set, and EEE RX clock stop is enabled on
platforms without STMMAC_FLAG_RX_CLK_RUNS_IN_LPI. There, the VLAN guards
are still no-ops: the add/kill callbacks are not reached and
stmmac_vlan_restore() returns early. Widening the stmmac_hw_setup()
window does change behaviour, though. RXC is now kept running for the
whole hardware setup, including core init, MTL/RSS, RX parser, MMC and
TSO/SPH/TBS setup, instead of only around the DMA reset and the VLAN
mode setup, and the PHY clock-stop setting is toggled once per setup
instead of twice.

The workaround can be removed once the remaining RXC-sensitive paths
(e.g. stmmac_set_rxfh() and tc_config_knode()) are guarded as well.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 39 +++++++++++------------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 38d34d6d47d8..951ff618d1a9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3771,15 +3771,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 	/* DMA initialization and SW reset */
 	ret = stmmac_init_dma_engine(priv);
 	if (ret < 0) {
-		phylink_rx_clk_stop_unblock(priv->phylink);
 		netdev_err(priv->dev, "%s: DMA engine initialization failed\n",
 			   __func__);
-		return ret;
+		goto clk_unblock;
 	}
 
 	/* Copy the MAC addr into the HW  */
 	stmmac_set_umac_addr(priv, priv->hw, dev->dev_addr, 0);
-	phylink_rx_clk_stop_unblock(priv->phylink);
 
 	/* Initialize the MAC Core */
 	stmmac_core_init(priv, priv->hw, dev);
@@ -3792,7 +3790,7 @@ static int stmmac_hw_setup(struct net_device *dev)
 		ret = stmmac_rxp_config(priv, priv->hw->pcsr, priv->tc_entries,
 					priv->tc_entries_max);
 		if (ret)
-			return ret;
+			goto clk_unblock;
 	}
 
 	/* Initialize Safety Features */
@@ -3862,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *dev)
 
 	/* Start the ball rolling... */
 	stmmac_start_all_dma(priv);
-
-	phylink_rx_clk_stop_block(priv->phylink);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
+clk_unblock:
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
-	return 0;
+	return ret;
 }
 
 static void stmmac_free_irq(struct net_device *dev,
@@ -7103,9 +7100,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
 	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7120,12 +7114,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	set_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans + is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		clear_bit(vid, priv->active_vlans);
-		goto err_pm_put;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7133,21 +7129,18 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
 		if (ret) {
 			clear_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto err_pm_put;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-err_pm_put:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7162,12 +7155,14 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 	if (be16_to_cpu(proto) == ETH_P_8021AD)
 		is_svlan = true;
 
+	phylink_rx_clk_stop_block(priv->phylink);
+
 	clear_bit(vid, priv->active_vlans);
 	num_svlans = priv->num_svlans - is_svlan;
 	ret = stmmac_vlan_update(priv, num_svlans);
 	if (ret) {
 		set_bit(vid, priv->active_vlans);
-		goto del_vlan_error;
+		goto error_phy_rx_clk_unblock;
 	}
 
 	if (priv->hw->num_vlan) {
@@ -7175,13 +7170,13 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
 		if (ret) {
 			set_bit(vid, priv->active_vlans);
 			stmmac_vlan_update(priv, priv->num_svlans);
-			goto del_vlan_error;
+			goto error_phy_rx_clk_unblock;
 		}
 	}
 
 	priv->num_svlans = num_svlans;
-
-del_vlan_error:
+error_phy_rx_clk_unblock:
+	phylink_rx_clk_stop_unblock(priv->phylink);
 	pm_runtime_put(priv->device);
 
 	return ret;
@@ -7192,10 +7187,12 @@ static void stmmac_vlan_restore(struct stmmac_priv *priv)
 	if (!(priv->dev->features & NETIF_F_VLAN_FEATURES))
 		return;
 
+	phylink_rx_clk_stop_block(priv->phylink);
 	if (priv->hw->num_vlan)
 		stmmac_restore_hw_vlan_rx_fltr(priv, priv->dev, priv->hw);
 
 	stmmac_vlan_update(priv, priv->num_svlans);
+	phylink_rx_clk_stop_unblock(priv->phylink);
 }
 
 static int stmmac_bpf(struct net_device *dev, struct netdev_bpf *bpf)

-- 
2.56.1


