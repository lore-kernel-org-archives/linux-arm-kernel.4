Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE21606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHk1u5Ib;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kV5ZdBxL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVfJ7eFf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=; b=CHk1u5Ibf4fF1Y
	AyHsM9Z09pBRH4kJK0CeZNr5ohRxhmHsXyUFS/5bHwtv8m7uqarWCF/71Wcc0zbG8GxA/W/0qZrpK
	hZQE4w78j1MGRiLtJhinvkJC6hcqfwGCHLE/8KLtfNeLike8JprpXia7fQ4Bx63KPA2HfSSAdduV0
	sPGzTn763GEygXDewMoS+FCqXUoTPnQUUGMwBBBPUT720qnF4gO5b4vbDyre98YL7EULsVf8g8tV7
	mu9hJHbttoYaw/S620wsCzF/E0vuQ0Xmu2qKp8/yZomlFlouMbU2wTijrhYACHbIJuDAMpQX3f7xO
	4SAm0YRqukjl6oug9Luw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc2e-0000000Egrh-1wHm;
	Thu, 10 Dec 2026 11:10:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc2b-0000000EgpZ-1brY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:10:27 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA71fPR3135497
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:10:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=; b=kV5ZdBxLadCGiHut
	9VRuQmPYslF242x2TFjT1YXNETyUhR2q6gMX+7mNQMtd9qoMAnJ18fj+d9k1j9+K
	kwp0k5SAujjok21gaKK2xl4OH6TLSGgHlqqTyMUrm0udji7vLCYVB4x9uiohHfwL
	JuBeaLSy0ph2AmimRB0SGSgtG7YphBbDZJ2O4/5Mhv906Fb46Dd2kLen0g1/2hNG
	YjBJIt2WhqxtQeUVAilUF3C4SOHab6eb1UZENLVQKIMgr4nOJ1ub3utfAtaFlYlA
	tSzVVq2oScxW/KkY22ZXMbGYbMG+Joty09MqzOEpJUrtBZrcTc4itD/CqaZOQGt2
	mEcVrA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523uhv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:10:24 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so1608335241.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901024; x=1797505824; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=;
        b=UVfJ7eFfrM6bJP0Q3+84Oytb+AJaM8itwh9TeLi+DS1oOholIGENQJcthxI7jMD3nV
         Md2hMsDNuLedSDWpBuRmN6+lTuBrG+UtrOnin1/ON0wiy5oBgcjalzsOhI07ipN9WTqb
         G/BHVFWZbNvMop0WgJQYbU2gCcHU1/2uQR0mtxmrwBAdKeFZEgJske5gog+Ec297fbCc
         mstxOFCcASQPNzbxmlTN8rXnuyaJjJ/3bVd7+sYTDSUxWvsKrI9gvTKuyXMC3BiV/nDt
         NA0JQ1LVhsoRTUcljR2xD6kUirZ6oivUfSFxR+9m2dD220+ciwI4SUL8vpxYj3AJHmJP
         lDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901024; x=1797505824;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UgCruzwTZvnt5SGWyvXB4wDXgroM6ysOSeCJNSLaP/o=;
        b=R97dLt1jOtHnRbmMviBViNzb55FQ06/WJyHaKV8qxTZtVq8x0qN4LdxLr+TPmJ1dk5
         8CVVLB1ncmhfgAkWSe7coHlVw8tCpgrP0SY5tKvdMvxpzIgl606Y2B5Hmk5MEU7FDr6i
         uoLXX8O3r0WEB1lSmIxFk2OOHGSofxS0mXmczSegH2zy6MZO9FZ9ZV16VBGdxVajq47D
         fom6M7Y5eW1AIOiAQQL444cz1G95deT47Qy7WVHKmagyIit/ZyuFrJFsQ3cSKdac7HyW
         2CHkV36u8h8dCvZniFsJHEz9K7X05FxLxuLz1cjZ9IZXIIybbsh8yGVwP9YBG/uIyb+E
         UIlg==
X-Forwarded-Encrypted: i=1; AL+hErEUHD0q3Lj8gwzAsdzvuDSy3QREMALF6WlTnHLiAwC/kJSBnr4WiLhjSBAD3/M91Ug6KHuQ8fOVWyiyAx5PR+iY@lists.infradead.org
X-Gm-Message-State: AB4q+uHCaEvaKyuH10rD/9yewrr6tUg3wNjQdqT+5n8H8VzGht0HUsXo
	zmYu4eavVhvp06KTKnSWngGodjOv2x2cxBxWUV0NDb29TXE/I7atsgBI20b3irjfdIFzu9f5dt6
	2comFyA+vnzm6Q//GdrljQnAOMCF1bWYo1vytXRfcaBuVzZZLuCy8l/P65t5ic9zf4qR4guIR1P
	vF3Q==
X-Gm-Gg: AZFdTZc4gJDP8gp3eww/IJxfE4feEVoljdvybXAilUlpnHWpsT+pm+6y+PmpM38nwQW
	tJVxwG3owiQq7xRp1nDd7dnuPzWmQAoejLqQNMQAy9BImfmhmsdMXG005hN/KG2HhrL7tl51C34
	F1kQGlM1Hr4uCwlgUAF/JUurCw5XfLs7CZhhwE4FvRcKVQyKoiON1vjDTLemYJX9wzKmIMu3MU1
	roNYA40L/dZl+uyH2ijPjei5B/u+JPBkY9RaEkgiA7LouSxpQd5qUgC07t7jeyGCTmR0G9uIk6t
	Z1P2y+nTUT1szVHk1CtMfON+f0nVDph2Tn2MCkVMuYynlEpUTH6sGrrNcu1CurF3HY93Me09zHA
	mIsf1WrRYUHsgWwkHZVKmzYo9p/rsDkz+QDNcZoqtq+Cc93rfF3qC5gydhtCf8Xs=
X-Received: by 2002:a05:6102:54a4:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7db48fc0872mr3126686137.26.1796901023514;
        Thu, 10 Dec 2026 03:10:23 -0800 (PST)
X-Received: by 2002:a05:6102:54a4:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7db48fc0872mr3126654137.26.1796901022918;
        Thu, 10 Dec 2026 03:10:22 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm12568730f8f.4.2026.12.10.03.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:10:22 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:10:03 +0100
Subject: [PATCH net-next v2 2/2] net: stmmac: keep RXC running while
 accessing VLAN registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-stmmac-rxc-clock-fix-p0-v2-2-eded2a70d723@oss.qualcomm.com>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
In-Reply-To: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: WNjH06alZDqnH-DpVQjvcIUmzblBqqm3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX/mRy5TWQQnBq
 MApBfPijUjgFOXRZN/nm1ufQ6rBFr/yB7lVlUMBkcHL+j6t8lCtjlLO+IQY+xOgsY0fz4pB6o6n
 VciteQIQxGfhW7mt591XiHVfYXCMD4EIqWMD4cUezov9CzbicjQxEawRsu9ftbDl4joXQbPZrNZ
 0/IvIo8VDwiu8X+X3Cz5acTZ2hTJ2QyE+rFpkorPux6dYiRcuQPuNAUXtwxgOkPu4+Hx0OkdMfH
 UF4/uL/9IBz0Xt/eC0uCSbhnB8uaxGrGDLUanio/V+ItOfWDvIYEbplPcRTHjiqQ681CVq2ssYI
 qKIYBBuWyRo4XoAmaPts6yfEdyGsaHOnArNpi+MVABBuJ3ORHG4LEyOGTmgByp+0kTjR/KW3YOX
 OynYhn5WgEn42M47mybs10qZ+bVlhbbH97M+6F8QkczDFj0jB/AOH5Fq751kKI3fyJ5iUSVBKL3
 8HYQ99x9xh428VB+lvA==
X-Proofpoint-ORIG-GUID: WNjH06alZDqnH-DpVQjvcIUmzblBqqm3
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a88a0 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=NC2Npl3w7f36wP3xWMcA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX1jekSMXXyWWF
 BysCNNmg53E485kteOxmCKEPrj0F+uSd/JD4EJSIeOFmOzClhJRjEAL+eSIKN5+rZwuQFnBsZSW
 VVKV204hB8ryToB9VDJ1b+r16HtOgSI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031025_574962_223F5C48 
X-CRM114-Status: GOOD (  24.70  )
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

This is preparatory: the VLAN workaround in stmmac_phylink_setup() is
still in place, so the new guards have no effect on the PHY yet. It can
be removed once the remaining RXC-sensitive paths (e.g.
stmmac_set_rxfh() and tc_config_knode()) are guarded as well.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 42 ++++++++++-------------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index e9eda9235b24..79f9d5f9c567 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3772,15 +3772,13 @@ static int stmmac_hw_setup(struct net_device *dev)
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
@@ -3793,14 +3791,13 @@ static int stmmac_hw_setup(struct net_device *dev)
 		ret = stmmac_rxp_config(priv, priv->hw->pcsr, priv->tc_entries,
 					priv->tc_entries_max);
 		if (ret)
-			return ret;
+			goto clk_unblock;
 	}
 
 	/* Initialize Safety Features */
 	stmmac_safety_feat_configuration(priv);
 
-	ret = stmmac_rx_ipc(priv, priv->hw);
-	if (!ret) {
+	if (!stmmac_rx_ipc(priv, priv->hw)) {
 		netdev_warn(priv->dev, "RX IPC Checksum Offload disabled\n");
 		priv->plat->rx_coe = STMMAC_RX_COE_NONE;
 		priv->hw->rx_csum = 0;
@@ -3863,12 +3860,11 @@ static int stmmac_hw_setup(struct net_device *dev)
 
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
@@ -7115,9 +7111,6 @@ static int stmmac_vlan_update(struct stmmac_priv *priv, bool is_svlan)
 	return stmmac_update_vlan_hash(priv, priv->hw, hash, is_svlan);
 }
 
-/* FIXME: This may need RXC to be running, but it may be called with BH
- * disabled, which means we can't call phylink_rx_clk_stop*().
- */
 static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
@@ -7132,12 +7125,14 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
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
@@ -7145,21 +7140,18 @@ static int stmmac_vlan_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid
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
@@ -7174,12 +7166,14 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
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
@@ -7187,13 +7181,13 @@ static int stmmac_vlan_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vi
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
@@ -7204,10 +7198,12 @@ static void stmmac_vlan_restore(struct stmmac_priv *priv)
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


