Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D8F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=waErmsvR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2WNep+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=; b=waErmsvRJI8K6R
	/7HW8P8aMh+a6U4M+mWl8jGniu+4q/O+TMJ+exIkpyjhcdQCM7tWENUcSl5e+bM22fEhBlBHIsDDo
	0BLP1nNzInU4cWJxnuWpcXuXEDXyNJnbyzzeDaBUgSyrepkuSMTnilSMoGwsntJT8fTX9a4UWqQs8
	1mkglEV7qyzUEARyXIWEzu2CvQR0puosc8Na66o3lbXkmxRMRv69fEAG1JvJs/qkV+Z+OscVzEdO4
	eBaYlQfzOT8nk/QfrGvcfI0ahdH5dgpzgRcqg95pgz2zrXgU+T8Y/8QGAFOeCQE1FqQhe1GXsko3A
	i7uH5H8zlLl2DN5iCO6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpX-0000000BPzS-1zXA;
	Tue, 15 Dec 2026 19:04:55 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpO-0000000BPvO-2L5X
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:04:48 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-86103aaac12so928471a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361485; x=1797966285; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=;
        b=f2WNep+bECYJx4WtPbHyHXQEwCK9ZQqYJ3obkBj1Yb768yTzNpPeICY/TXypsThNn7
         qRyP0A3B+ZSoVEdsoia7vVRYnrYCcytIqQzq0630jYs8KPiXxmmAlUvVlGDRk0u2NJ4y
         hHZMRRW84Dd9CBpuqLfvXbKw/YcAE9+DAMZ75fJT0fp+k1p8Dwr23b+NkJ9m9EOsf4vI
         h8OLaKgMCTcS7m6O5pMbRMkFr0K+fs6gy5c4n5oerGFv8eDsB8VUhkpSnetRQad6WhR0
         orn//98dbPM5k1PPWOB2jZi4VUOIZBXllPoxeZTKHMzx4Ua6v+JBjyOsPWKM6OB1UREz
         pQdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361485; x=1797966285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edj/3i3j6PUkr/azOiaK9o/JNMfczfntrhyW01Ys0vI=;
        b=PwSIdPEuXSQeBnMAEbsv+XEImh5g5/3CGSOdMLJWmUFX55GdrzKkivP3fXEKHMCL87
         Ctse4LKVeSiUQzw0M1/vkpoknyqLXRZEXStp8hs8YT5R8AUtiB/XpnliiWZSeLrAH9cV
         zRacGDwsuppXFhF+rK65Dcb6wZMZMFsU0woeMphFlO2Y2lTlc3SuZ5QC0a+qRJmDNKpl
         KMfH/yd7sG3V5yCkOZee6DossqVrbrL607m6Ie2u4w4G6CWfT7epd48Wq00uFGvst2nV
         45cMoK9ZXRuzmJyx0T2tDUgLmQNNzX9AI4S99Ncp6x9CRtZU5rTtF4uE2zvKlAQfNzyY
         t5aw==
X-Forwarded-Encrypted: i=1; AL+hErFYqG+aRdsNGvAhjjAzOWGw47c39w7Y/bxian+Da+uKjv/6z2Z1oE2YnVi/UNfK73c8Bsez9l0aeISEno1RcjtO@lists.infradead.org
X-Gm-Message-State: AB4q+uESSoEiNvW/uElL8unrS5Qp1qO3/O5U/ws9BoX+v+GBQDVbQ5r7
	D3ksZ6CMSdAShVioZ+pA79/z9V2/mGhYUYLeq2Vp/O14Ozw4/S3thjxBvt328KU0da4=
X-Gm-Gg: AZFdTZeTQXWRi1ev37xfDBTeeZAnQcwDJkm3gfhYWr8gVYhpYeLH+khbvgiK/MoIIwH
	sJ0FyQn9OBeCJ1+OSks7Z1oEccIzIl6SAcn93YAXTtNCDOnulrK3+L/dHmk2plmVUxcrJx0IDkO
	kzZ2lvkjz8tExcCu8ejlN/nkJ1LfrxmTJsjQNYWm9dm9qxCr3MFxYz030k3AgkZvnIvtJm4jQ/n
	U4NmRRpG0KBDOIXPQOhTvbnz/aWXvk0T7kAx2z9oX3jpfDRs5Lb4e9dpyMhpT1Mh2B0oX49WcVS
	61+2JTTmFnmMIYJYl9olOcmohhBblTXGuuhAA8o7i9SLonE1YMdYn2HIH6badhGWuJ69M1m6gMa
	Dd68No9VaKIDRwLJLWAbvseYsaHjqJYPBnRAsWR4En/DggGQaNQ74o/jIverCnzSnEdjO73pu6S
	EcE91tWaW6s+XCiqszzLCauh+ung0ZN2Xf5AcpODy/52RnzgGZfvsUTdEgfqTBJkTHlbo1cED1q
	5Byd3D7/gQMbaj+GpmIN/yQ1JD6J+vxw2Iu0IEcsiv8E3X9HWQqA1nAz73nWx9UdPXbhDSqRjsf
	uEG2dbjCbpPi0Pzy1/2Nhv82oNVxOloOZOn9iEffiPV74tcg84wSvNkfUr3DH663bi14i/80P62
	WPrQ8+MELb3TVznx4masw8x/ZIYZCAOZXmQEa3RMgpJ3fiqE2p57/cbKyGG1Uj89xtq3XwVJPD5
	nAWe1sgYWr4ojBcKlUqH/aZ7Q1Kq/3kqHj1OFJIKzGiRezhID7voFtvR1tmcX25WbRvMABbFZrX
	UnJujGuZKacAs1MqZ9HGCd/Rw==
X-Received: by 2002:a05:6830:2695:b0:862:eaac:1738 with SMTP id 46e09a7af769-8654befb16cmr2160218a34.10.1797361485233;
        Tue, 15 Dec 2026 11:04:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:35 -0700
Subject: [PATCH net-next v6 7/7] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-7-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_110446_947338_3FA9CE8D 
X-CRM114-Status: GOOD (  16.80  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow packet captures to see complete frames that the sun8i MAC
forwards with wire errors. Mark these frames, including runts, as
errored with an unverified checksum so stmmac can deliver them when
rx-all is enabled. Incomplete frames and DMA errors still require a
drop.

Set runt forwarding from the rx-all setting at initialization. On a
running interface, update only the runt bit under RTNL, which also
serializes RX queue reconfiguration. Phylink changes RX pause in
RX_CTL0 and no longer writes RX_CTL1. Keep error forwarding enabled
in both modes so checksum failures still reach the stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 26 +++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index deb83bc0fff6..8c55e5e8765d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -193,6 +193,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -656,7 +657,24 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct mac_device_info *hw, bool enable)
+{
+	void __iomem *ioaddr = hw->pcsr;
+	u32 v;
+
+	/* RTNL serializes this with RX queue reconfiguration. */
+	v = readl(ioaddr + EMAC_RX_CTL1);
+	if (enable)
+		v |= EMAC_RX_RUNT_FRM;
+	else
+		v &= ~EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(struct mac_device_info *hw, bool enable)
@@ -1080,6 +1098,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1153,7 +1172,10 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		/* Keep a complete Ethernet header after stripping the FCS. */
+		if (len < ETH_HLEN + ETH_FCS_LEN)
+			return discard_frame;
+		return rx_error_frame;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0


