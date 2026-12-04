Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10859606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z4iZkSGc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJ4KflOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=; b=z4iZkSGcPewF53
	hGfAQFJmiaHSiXheSQDcwhsRvqfAVVYvM9NrGOWszQlbJSxH30csZvQcUdKk+PfkZz5TWQwed4L6A
	KkFcsuc6c6Q1AwmvW55hfOGi5Hbx4Gbl82Ryk9/At8HhwT68CyHS2rTi4QaEIB666uCPeH/Ane8Cu
	mlHE6uTWGBeVWCmGvMtwAubDj+9WncFmeC/y1ignNatMQePViORkn9Y51esCvMfoWtLptt47TPCjk
	ppxYN8LAQxTa1Ohe6u4U4GGGp8Beyn1bjlv/+3FNG2Fp/H8nI7RWwHL6Al2WysaTWGc06vIL55ZAK
	50bMcf0zVywEpBoBwcLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJC7-0000000GRQy-11dS;
	Fri, 04 Dec 2026 02:38:43 +0000
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJBU-0000000GRI3-2uRM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:38:14 +0000
Received: by mail-oo1-xc2c.google.com with SMTP id 006d021491bc7-71b30ed75a1so254859eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 18:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351883; x=1796956683; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=;
        b=VJ4KflOat6TGmCObEuMiPGLyPK3RFmhqeO+ejM7Cl7Ce6KOqEdSJ9FpE3JKgnIXT+B
         iv4/YHQ1uMxC6/ybVqVu6qiXl7bSfFHjyjkN3Y9cT6n6xmO8HrZ4O3ptw3Z4p42rn8Vl
         8NLdys6h+XC/UdxYY2OVHk1tejfP7esI2lQr8AdXOLffeiF8bYQQ0ukl0iP/rkmgZs5i
         WWoIH184ayGMhv83Pwv1dLSSc01t6dp3ZC2RJyBRQ9k2eC/t7zkPEwZD6nwWXXRQHTil
         QYAK6/Ygn/o8rNncMjo3cB6+XdmNZNISQVWKWtm9NOASE5BHyiegasB6V3O/kDH0XRFD
         R8pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351883; x=1796956683;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4A6X2LXBlDQ3vLoFU2UPY1gkkJNVt05qC4nVkJeI3R0=;
        b=c+CVumPHlDE4A75etv94w3sVr8iYVVaJKmNf0XQo9UDIMREO5cDEuIinYswFNVFYm1
         lzebamAeyhasO3UdQW7vNMWUd42ub3h8FVK0dBPdfORjLKSRVjlGe6GJr/8parVgNR4M
         dfbiIDMuVGdV/Pmw84p0YizjmeBGG4dh3rEAjzgoJMGvZzuEe/RtaQnjzGECL3o/WAMn
         HCUSejZPgjWhRNjcwQQEVyu8VpoheVAepZsGZahD/cFm5ce8OD4XYZEiurk4yOc33pXC
         xX4lJlj3/8C1O47KG/xrKZAIK52pYZ09voa6hJwNzp4ZrzrTH6eINeDuzORtGlSVXVta
         a15Q==
X-Forwarded-Encrypted: i=1; AL+hErFxYM4mBpRlW+lnvGS47BRjOSQy60qdsoMMgY0bYvQhfZPR97Wr/xcgBoIasyI0FhzahXeiiJf3LDPG+yA+Hpin@lists.infradead.org
X-Gm-Message-State: APuU4Z9nXdQNE0Z3ppZpLsn81Xcbqfg6xIijc5dImbEYbHuEzunrZl72
	NDLHVX1RfJRacLaOAqhBGEU5EBhwPXd1+y0+q+/CaayFr5XfBjEnFqv8
X-Gm-Gg: AZFdTZcQNrY8ZAh41vWSq0UTAUzTzzaEqIKPs615uSBJPGJrvzFhP6i4rdN96VNExDq
	D8GRRVdgy0paPLryCyX06EMPnB1Ei6r7N/SxCVQ4SXVGXAlAV7PvbbdR5gktvOXNtL6rF1fEDVT
	ehXaFFBMrihFLeqLFHRczZ12WnkYYuASHeWzIL2IpVqepQXrg89UgUPejMm1VxJngQaZuMrW1ol
	x/6s2DjLFovvBA6ure0d61iGX0pGcH3DBSftO9P2yvPVzoe78yAvDKRs/4zNY87LNw5LUmvsv73
	kCLEVjTRfK32lTONKYfbWPUEM8+0xQK/m/mlSTE54b6LkqILJTpRBb8KVamU+Ta4JW94TdEQb2a
	rAe5k5M5K0FE1dfGze+E9sNoL/BhT+JTs8NZveNFasf2yJE5358EO5S4O4v5wj251a4YKISnguM
	UP7lH7BMnhsNDLqA5ofgSp8tWl9/GEVZdReH91eZ1K5dlTGGfaddgeva6jI0k0EM4ENaE8OVS44
	bg9EM7au0xO3keBWwswe4KwHo0zzKiu2CjY1WuGoes7staOueUn86idirIK0XLD0vOIlRUukQNS
	qTNkPWgxLIfhFwDtAFsF1fzySG6fcYpGQBY3Q0B6zXL5YEuVU8AmZFBOa4ClfPxCdgr8VGzY9HY
	yE+cdSlndO4hwHHCPjI1Be8kO1jG7cnQR6iBFPUwSlIM1ktkEOvRuRrTfftILVNbZgkA9Wd/xks
	kgQbNSsS85ZHqKsJsQAiC0ApXN91a2CV0M3oCFe3YBLb5Ud8FjSg3eCUGhRl6wra3hK5u3J/YH7
	Acg
X-Received: by 2002:a05:6820:1ca9:b0:6da:3a3b:5270 with SMTP id 006d021491bc7-71bf21ac25amr617250eaf.61.1796351883455;
        Thu, 03 Dec 2026 18:38:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:38:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:48 -0700
Subject: [PATCH net-next v4 5/5] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-5-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_183806_631796_7BBA2B4C 
X-CRM114-Status: GOOD (  14.79  )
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

Set runt forwarding from the rx-all setting at initialization and
update just that bit under the RX_CTL1 lock when the setting changes
on a running interface. Keep error forwarding enabled in both modes so
checksum failures still reach the stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index ada927fe943f..51209d8cfbe8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -194,6 +194,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -653,7 +654,16 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
 	writel(v, ioaddr + EMAC_BASIC_CTL1);
 
 	/* Forward checksum failures to software before starting RX. */
-	writel(EMAC_RX_ERR_FRM, ioaddr + EMAC_RX_CTL1);
+	v = EMAC_RX_ERR_FRM;
+	if (dev->features & NETIF_F_RXALL)
+		v |= EMAC_RX_RUNT_FRM;
+	writel(v, ioaddr + EMAC_RX_CTL1);
+}
+
+static void sun8i_dwmac_set_rx_all(struct stmmac_priv *priv, bool enable)
+{
+	sun8i_dwmac_update_rx_ctl1(priv->hw, EMAC_RX_RUNT_FRM,
+				   enable ? EMAC_RX_RUNT_FRM : 0);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -1067,6 +1077,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1140,7 +1151,7 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		return rx_error_frame | csum_none;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0


