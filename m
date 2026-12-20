Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCA8606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 02:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u87zee7O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyaLFOI4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=; b=u87zee7OFzP4t3
	4EdgjOIiZqI7karqTGWzJknBCUgrSDa9m6zKev2HQ/n4sCSnjCEEYS7OG+BVm0rWryv45wtbltlGZ
	w3y4ydVIYHo8OMSWD/2ZeEC/6MdqVS9pw3Z8NfH6hOSesuKGfs0jFBdJQ3PH2wWQVhwmwnzqmY07f
	4OINB0bNQDmfb09oZ9acJ4PETBD/pd/aKuHy8hA0Bhd9xgpL160kdKkdloxaWaQMTf3lVv28EEB5X
	eXZ+5vFLyu+2E/MYo5ed82+uulI6dOMfQGQBF+EtHBFK81NXKqNJf3utBYtE8fBkODUS/u2H9owH5
	CDs9cjKJln91YFYgDFow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78t-00000005dZ8-3YoC;
	Sun, 20 Dec 2026 02:59:23 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78n-00000005dXK-2PkS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 02:59:18 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-86473d9d91eso1413142a34.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 18:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735557; x=1798340357; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=;
        b=yyaLFOI4VdtgnNlpMUW33fz2NPZg4Mr5C82AOjqSvg2G+rGM1q5bzh/fTAnlp3AvpZ
         8mq6aI819iOQtSHF9jzmPwBGL8i18CjuAzbqhd+mndgdxPl2b7pjylOBqp8/vG9G9Yij
         XQhO1vB348685lQUAr5keCytlpRu92lk5Efv9nrZPFti/NWWI4d3o3sPcA/YM4Vmw11k
         62dLvOS7RCRy+3Ozz7+Qzk7WJEoeupxB5y1vrVmdET0dLALnp7ag4H65770AR+SGRI3h
         9Zv6KVdE/24VhMRcu1mIYeAJG54MTobYCo7y0LuYTcIYGI85kwRbD7QjqoEVxMmUUHDT
         4orA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735557; x=1798340357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+IhuyAM00QDryX8Xl8uoCla0M127yZmhU+VxNl6gnMI=;
        b=DAmP3OVbmof4fGx7vsPM6fP0DoUBTi7SOiEUw/5Se0xgbwky+gLQJV04a3Sh0s4RHB
         nwHuOhgiyFKBRx5/SIUj++EFuC/pcAyEiAJYeUSt1c+NP52qc9cpC2AQOSx0TsewLuaF
         KhsFOEfrzlPBChG8DkCLPLdCr/wdqNuHOFdzxgVFRd2XY6TcFaJqZZBWSSuT01Zb/9TF
         2C0Qo915Ph5UygMiXsvnge/t+VXQH/aLkK6gluffUE/D4mo5d6iShTvQg1NrHg+lKmz0
         YOaM1ibU8hO3fbnIZ3gE2FQK85jLe+xZ1R7y38pc2npW9b2JuL9zVt2ta6+09tA19z7a
         qORA==
X-Forwarded-Encrypted: i=1; AL+hErGg8jbLG6reZlkqNn5iRxGoqORW80NUTjwkSrb3I3KOkfUgn56UgFB87Zt3TZnPz/WqtrCpcGo+jIgkofTw2Yy2@lists.infradead.org
X-Gm-Message-State: AB4q+uEoJmFqN0+RbO5RUJdqyp/D20G/8OZFsP3ZdSUmsyQBEKO2+PO+
	4ppt58baqY7WMXF30kpzAp76xwqrGPef7oLU+Y5pUGdPc5qjCpIglHgO
X-Gm-Gg: AZFdTZdT2cKA+LdoVsqd/fZR4nsvOKQovFBpn3A6Fq0ziqYxaBsgmppQ2LdTRNDb23U
	RyYHjyeU0Rt1lF23PZEIXphguue6xUfM2jHgFdwpxzxkrTXXwPJG4+QoTnOBg03vYvFN45mOvod
	vPkOKgUXhZ40zPHnokCox8My0ZWTpWiwX3t3wnpZqENOeFjt9GuEYHxMEVkzO4PAB0vGzfhQWmz
	6dvWe34dRMMPBy83uPTiAlD72w+ZW9Z9RSIIHYS4O/p9jriH3+Qb/SstqacmK80vbuClZ+U/JK9
	VhkZ2ALVSLz0x9kPdXchPfoHLSDROsiNz+rNowmLAtaYnHVb6Ol+9jLEqr4wDjUI5qAUPN0e6ST
	+PFs7B0elNY06z4adXGTF4N2zpJrvVRZnvEFa6y1VUHJ1hXTnvb0GLl/dxCPP7y8epW+k8xUNEl
	F02lKGnFdeWYEzVWSTtUxREEk5ER4+b1l1c64OLARE5uBtN8G8VVBOi+y00p6iPBrTHLnQyS9aM
	IC7IHPdxOfKiUVZc08flp/hXJ28t0MODfrEXDFuJ+2gXxOlTuDiAxspAVzknr7Q+/FlCt5ou9nO
	oKbtGhhx0Tow5pduRBMM3u2r7EEjLDvTuXydWCmuQxNqoLGqdkSnrgYRGxuFen/fU9253rjTZp1
	koB81dcShnGGskIlkx70PPkCCwz9wO33Wz5O8BvfxFd/WFNp0xMYwPAE9Kt7jMAg0H+I8NclY+G
	XaC4fAhcpz8xk1mGBBvZBg1LXwFBNH9jzvI7lKhtjKp6t5n6CKP5RaAYrqpn/pBkqG+NAqGeu9d
	PNU
X-Received: by 2002:a05:6830:6764:b0:866:5e6a:95bc with SMTP id 46e09a7af769-8665e6a9824mr103986a34.22.1797735556827;
        Sat, 19 Dec 2026 18:59:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:02 -0700
Subject: [PATCH net-next v7 7/7] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-7-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_185917_676263_8B4613EE 
X-CRM114-Status: GOOD (  15.98  )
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
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 29 ++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index f01cbf56a537..ad6ffdc5b293 100644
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
@@ -1152,8 +1170,12 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 		x->rx_desc++;
 		return discard_frame;
 	}
-	if (unlikely(runt || (status & wire_errors)))
-		return discard_frame;
+	if (unlikely(runt || (status & wire_errors))) {
+		/* Keep a complete Ethernet header after stripping the FCS. */
+		if (len < ETH_HLEN + ETH_FCS_LEN)
+			return discard_frame;
+		return rx_error_frame;
+	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */
 	if (!(status & RDES0_FRAME_TYPE) || (status & (csum_mask | RDES0_DRIBBLING)))
@@ -1169,6 +1191,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.rx_status = sun8i_dwmac_rx_status,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,

-- 
2.53.0


