Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C97606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 06:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Idgk53tx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WW1a/60c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=; b=Idgk53txdtc5g5
	h1OjVRJ2cRDi0fi2SWzLtPvu1vIBBzIVnhAXk6zAHUhpWqRCpfhasJVuWmi/1fzEkLuPCvntO6YlS
	gmXZO1YE/uOoJZEfE9OBktaaiFD151QqdqySUqSEhfskkYDCj/mQvbZM2NEo9B7fqKXWJCOvnkBoP
	UGWAbnvK+eg+Y2n6ku0Xc5xYNhRIvsKHIQEKLaiArtYxpYN9Bl0389Gm6YlO7fl5qRrmAET9m5xle
	uh19wIzziEjCmfUHJb107612BelQqhB/gjz/5alIV96MakOR39C26QTyRCs2SaborUHnu7B0QsbYp
	SSfjAsxE6VC7jCq0JVEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdn9-0000000ANwE-39xd;
	Wed, 02 Dec 2026 06:26:11 +0000
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdn7-0000000ANu9-0Xg0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 06:26:10 +0000
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso4011858fac.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 22:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192768; x=1796797568; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=;
        b=WW1a/60cAL8103ASFyw5rurWUX+ObUS31Q34sC20kjCWnftXA766n9I9sJxzsDt5AK
         xJ9vG3/k8W+CBTolMZxlJJ+dfxFnQd+TfWSYeRhYTOTClIqgEhR7KRYnrwZuMeccMDHL
         wRYAuHgzzV9QAf68w7PxyS5wq5O+sZrn25elgAzDn477P0OTFC89czIibCNBFP3jgdnZ
         a9xxGNX58eIXE+wV7CWnXJoeXm+c37qaZ3jVCrK3YPnT711FMPAckpejVaB2ls6XywO0
         skrf0OkNhyM2rZgjoAqupWXmU9rIyDOrJ14dYqSWyZy9v7xieljuXkp24TFvjfzV/Pwm
         RBGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192768; x=1796797568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM3RO13ifqj9KDUKO2ZuMnlvDfbukM8pknZ1f87zo6c=;
        b=SGKzPY3vGlHq/Q4AWkDVOprqG6F8s98qJELx4MF7Fvx3o2zpnrn4XIvnrS8DJ+xwsE
         zSoQL2u5JBGOTKzaFz0QsG4ZrKTHN9rYtB1syusKEMeMu8k3wmnac1KA6TFzMlLB/xgN
         lZ8hiAR8w0hjJHA7jyLNCjESpHHlUMW/hfgHgTde/6fn3kAXcgnI/zGjOFqBJ/mtJibD
         Yx+poSvRNbUCxjTZlylzfI3NLQgn1p3+QYwhgy+j5Ls0Zd3xD5FijsX8UpW5C1F8g4QC
         yC/2T0/99WuS7E/eDV8dI2MW41grw2YK/JYwrE4FJ097V5egInjjRpbLioRY6JBNjlTG
         H4Pw==
X-Forwarded-Encrypted: i=1; AL+hErHEw2Qyi3B4VUDOhn8t6jsz0B9sPTEhaTr+1ufzJW/j9iIT9D+q9qKN7RynXwkXNUCinI+zdmYRQ+W4wbzGYMEl@lists.infradead.org
X-Gm-Message-State: APuU4Z/VBZwyBnn+8c9wl00jJZHmMpuK4oCyNlcLhb+2EaYUXaxjkkxh
	ujQB+roO7C4aXkWyrHgM5wfIUobiA0orod4izSZyb+bcm8riGKen4Nls
X-Gm-Gg: AZFdTZdkOqHd2gVI9wsDiCOHtO//JoYZo102iTQDeUy0FRk0eAWY2aXsGOz3ABy+HZD
	3iUjUaSXbQwX58GJ52hJ67waX1vgmLgYgDFOiGivM3kUrOQ7AR5DMIX5aJiCWj9zJLPbzKZu7nb
	s/QV+Tw32judpRyeUsLWNELWnv4vFERtwYgjD3+Nl0CSy+P9pkGmj7FpbG6mNHhojkRlSE89XBP
	1Md1QnmUZXCCiWbrafDbHSjQF6uBLaCY11DRXxSf62hwva87pS9r88UL4kKIC4RbQR0AHNES/F0
	bOATFmdOTb3RoQrfrVQ8bwz072JoD4F4Wft5WKd+xTLpJ06HGMGyhRmX/JIxrnUWXk8J5NUWaUz
	WWFWedvDNZ/Wm4qyspuzsBvFYaBMoU3ni+AXo+vzavvgJ9sGNUaJhwDAO/UfgyKYL8fyFCN43Gr
	h2rxAG8zB3YG3gsyFUnXkObFxkA9YDehUUYGsWhfw9qAwFonNlEou2w83YotLdocyXC60WMbqgi
	7iN07kP5sR/gST1AdsGEZbmH7hoEC7RXxzZLAB3no5UCM2bbJi2KeDitj/5C3V2XG0jhE2JXXaQ
	yrrZdoIlU6qwDu9kHh62aRVQ17L4FuYjIdTPKxbwd0HqJyRii9uwgQFMSY4mpPIxo9Ems7B/Ytt
	ZL2An3jNnEUJ+6WIhAMcWNLp/FgZaZDiWzpr9p35lDGgDNO/PU5cAT3OZMZ4S92pCFPlCaD8SfE
	sjZUK+VBbL5xNBCr5cp9ZqxcmQ4gjQT6HWX38trxdz4HUC88FH+V+Y8pLiigk5FtIZeUNM0qCKo
	2w=
X-Received: by 2002:a05:6870:611f:b0:4d3:8682:77da with SMTP id 586e51a60fabf-4d38682785emr11745925fac.26.1796192768023;
        Tue, 01 Dec 2026 22:26:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 23:25:45 -0700
Subject: [PATCH net-next v3 4/4] net: stmmac: dwmac-sun8i: support ethtool
 rx-all
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-4-01aa6280e6ae@gmail.com>
References: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
In-Reply-To: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_222609_183084_0D83AB15 
X-CRM114-Status: GOOD (  16.37  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
update that bit when the setting changes on a running interface.
RX_CTL1 also controls DMA, but RTNL serializes the ethtool update with
open, close and reset. System suspend freezes userspace before stopping
DMA, and the sun8i interrupt handler does not change the RX threshold.
The setter can therefore update the register directly. Keep error
forwarding enabled in both modes for RX checksum handling.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 8377dc798537..c1c5ab38022a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -198,6 +198,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD		BIT(1)
+#define EMAC_RX_RUNT_FRM	BIT(2)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0
@@ -655,7 +656,21 @@ static void sun8i_dwmac_core_init(struct mac_device_info *hw,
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
+	u32 v = readl(priv->ioaddr + EMAC_RX_CTL1);
+
+	if (enable)
+		v |= EMAC_RX_RUNT_FRM;
+	else
+		v &= ~EMAC_RX_RUNT_FRM;
+	writel(v, priv->ioaddr + EMAC_RX_CTL1);
 }
 
 static void sun8i_dwmac_set_mac(void __iomem *ioaddr, bool enable)
@@ -1072,6 +1087,7 @@ static const struct stmmac_ops sun8i_dwmac_ops = {
 	.dump_regs = sun8i_dwmac_dump_mac_regs,
 	.rx_ipc = sun8i_dwmac_rx_ipc,
 	.set_filter = sun8i_dwmac_set_filter,
+	.set_rx_all = sun8i_dwmac_set_rx_all,
 	.flow_ctrl = sun8i_dwmac_flow_ctrl,
 	.set_umac_addr = sun8i_dwmac_set_umac_addr,
 	.get_umac_addr = sun8i_dwmac_get_umac_addr,
@@ -1145,7 +1161,7 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
 	if (unlikely(runt || (status & wire_errors))) {
 		if (runt && !(status & RDES0_LENGTH_ERROR))
 			x->rx_length++;
-		return discard_frame;
+		return rx_error_frame | csum_none;
 	}
 
 	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */

-- 
2.53.0


