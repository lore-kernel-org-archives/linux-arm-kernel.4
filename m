Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B04606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RO4OuAy0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ZHMeXHou;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=1i1RKMhU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q+VYjfr59PxQOWVyGVSN19ptv6/7SSKOfIOrCpwukrk=; b=RO4OuAy0SnDdPY
	eFLzTjARqujmrnMUK12/zDHO4bCgHOS4biJD3+0bP78M+cj2ufhiZtmKraxXzm8xXY2wRFb6BuG+Z
	XjjayGs7SAkC6TKef7mEQYjpZlZMETPsjqZ5XssuKlQxlFMzhYIBSdm/lbkK5dt+c9+gyCnxmEGw5
	fIXc0yXJvTz0W43nYD/skMB0MLE3KWTatOJk360s5dDkiDbZlwwXpCFNYDkDLlp1X0R6eoH0mbkTL
	hRmHuBsC0EULjUpBav/bypfmIcV5zy+izBXNEqa6UX+lyMVI85j5ms8Yyv88+0hzMy/16pd26x/jr
	K9SZ1dwu34F9imyTYQGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeU-0000000By8n-0vBy;
	Wed, 09 Dec 2026 12:20:06 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeO-0000000By4V-3Yzy
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 12:20:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=Q+VYjfr59PxQOWVyGVSN19ptv6/7SSKOfIOrCpwukrk=; b=ZHMeXHoukt6gsFdxdxr+ye6Oxh
	YdAFNE5+mzCh9BTgkAdgqHs8N0tPmZfYYtLdXYd+NWzaWJj0yIScjryW+GOrSYqCrbgW5SH6k7aK+
	QG553PNt/fwebUPd6bEj7T6mGiPJweFZncl8C2D+wiQ1FFDkN14pNgtx6qepNTP5YS1P5aNo7xveP
	gah9yfyDb6LSQZavvSw8hietsPeCexXOUOHrIXeL8R4uD+GLSwfMUYEtTqtqQ1pjb8dJJ5I0gd9Qk
	Mssgop5f1QbwcAnnPo+9OgCJY9ynGzg+d3IeISb5ul5P9/bENhcEun7DNdBYN+gpsK76ln1hRVs2d
	DE/joi7Q==;
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeL-00000000fth-1fn8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:19:59 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so7143745e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818794; x=1797423594; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+VYjfr59PxQOWVyGVSN19ptv6/7SSKOfIOrCpwukrk=;
        b=1i1RKMhUUJkl1Oic4Y6i1sF8lCiXHDKlOMSaviL7m/w5w6i/u6p+5mlHYIvJTOX0L0
         5fUGfVPTLohCHuoUiZICJ9iSTHOOwB/nclhWF3Al+ErBr4QM9kB/EePPXE2BakmockQX
         yGBSFH18uEUqTM+hmEs5lPEQQyM5oUBelk/EM83WgxOIpVXWYhQ3AqkyoolIZlA00OxM
         JolJCk/zvNEg5dQc88Se6AesxJVPRF9QaOZE2harEy+r6vYPsYUYu3RPgeK52gb30zRk
         MUHNShrFr0kjzmOZJxdMJxSXDMnfh3O52Ekiy6KikVokXEu8OY6zoJywdImENBSx3+Cq
         RfsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818794; x=1797423594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q+VYjfr59PxQOWVyGVSN19ptv6/7SSKOfIOrCpwukrk=;
        b=RFK2yUIuZx+jGwCaceV/SYxqEbzRaN/enmkbbvHjDzN5E8O9HQxN6kLpMQT5yzhAl3
         dYmWy62iofJbDwp4020gjLpt+tCAnjMQQ3GkrF4sHDlgfTvf3mQfNUfYgwx0jZBAhg7M
         48v6JRWQaoVXQkIYni7i9JbE5jByOTMw3kdMH7VAfxp6py3a6MEtuZ35FLCuSzC4yPqC
         zzgScDuNsexeI3qxgTiGRV1oAb4aJuHuZ0f1uLKPJDPG05/uL0d6IMVnnz8GRYwDlTko
         yluzld3Vhsg+rZ2aL9ImJlOCCgQZrtR9VRSyAoEWR0BOgCVSAqC+LoHGbOyDOh3dCI26
         JzoQ==
X-Forwarded-Encrypted: i=1; AL+hErGXD4CJbtCjFzGfqZCOriyseiuSLNSSeoFJqwtbrmTksMjqTx94MO7K9ds7ULzSTdTMstc+Y6TUfANPY9i9cSY4@lists.infradead.org
X-Gm-Message-State: APuU4Z+CRUz94mytr2OXvo2FUh8MrxUt5LzaTUCgwEd9ABLH17agNevu
	ksv5t5cJFTDJu1NjlpKuQTGuupVZXPgvKiKvJb2tLPKAYPfNVCGCI8v8qrEElAezt6c=
X-Gm-Gg: AZFdTZfRfxK2STTqeaazVlCK89RIuQHiqlJwWr5KV7UmsmDIB8LYq0L1LgGk83oF9uC
	FdjimHN9VRW4CRHKYaoKv+3/vm0V3zCt2NjXK2AK/D36kgSm1Huw4VaVtzSZsCs6j4Osm4/0MEi
	NPyCyicJkkp59is8hZUjLdXsz6mS4NPo/eOwc/o6NUpFCbq200iTRq59iXTitVEii5h9bCApOcw
	0/zAg66k+syI/dW9p8ihzyVnOH8kM9UCiWDOni3mcRQQ0Fo1qHT6Vo9rZIzBi5Zil2dL7ytzABE
	Qi6nj5IGrjGAcdXsAtr4EXwej+kSqctxW82L8Z4hIexQvbPWXaN0rcK7ifdoPmqAKzEyX8o/4ne
	9rIDvm6rmLJJPxfVLzZAL4lJqKTqyOcsJpr/BmEglZSSmbDJR2CXt7RWjJB2CPtjOrklzN16lYd
	Qd8MENYvQmW5WPyVpBo7SBOkVLyTEK4465cfpvWAUhhbMHMs5PbfqrG7x3zNsy5TJc48BgGgSK/
	E6Pu8f9kwoH8uBs5E3zCWYUG+AmzEzvKdDMD0mXkJqhic8B4olbl3GwDQssRTD/3qvmfGGj/0bI
	0ovLQaBs4eo7HY7o6oD1HeT1dfwTI4RohwLZ1p0oi4hvTRVdYl7jvOQ088mQOQlwk284SoKDS2h
	jBFEmW0iXx6nCtTxgNEXoKkwvZojMW+k6qHP5VR5xkjDnuVv5hhQB8BRAfNv8VEePBn5+pmX0PP
	L3vt2o+rkmqevDsg==
X-Received: by 2002:a05:600c:4e12:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bc0ed4098cmr49425055e9.9.1796818794318;
        Wed, 09 Dec 2026 04:19:54 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:53 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:12 +0000
Subject: [PATCH net-next 7/8] net: stmmac: add support for PFC in dcbnl ops
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-7-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=11875; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=8fiWekFSqvo9fEMfMS6SHOAW39EvuRoBkGuFU+GSlxQ=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUdLBPi+bn4zgTV8YQf3Gm4WNZf0r0aKJhcpG
 /QHgU+O48WJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHSwAKCRB84yVdOfeI
 obdED/wK3DCHLiXvnQivG0fzpCrRdg3+YIK373dzVyL8T6jClQZAS4QBPPZHsk+cxx7ujXAiaFy
 yFwLJYySVdCPDp84GWnj3I90h60W1csSR06jLhTp+LAiUsHdYX73sHFFidP72y++VZW/jAtYwxU
 yahGVJoqMnHrTvxVcASvJiGMXUoF20FvtkVUwDCvIXjedCeY/PVTgvpY+ZH8a+xTQ3Bs3g1Zxyd
 CwUXKePKzewxsYL3yZCVP8wLR5AolPfIcQAoyvSo+592GtboHHB7RRC/kunPldnlv+luRl6KL7r
 QaT1ADvrBQmYul6Qq5QxgqZKkiHAYgJI7Dbt1XmOpj4WdMHaLMht4cS9USjS5BjlXIMX7JJG4NA
 8LjoRxk83LJF8JerrpFObEcP34XRXbvsaTSq689IxDDxS6vg0Mb1uhs7ATF2abqfcfzc2d2WEOs
 DqNm1D60XvaXjkpkE6/E5b5MLMNsQhoyzkUtybwPevzocTJsYZvj1C+aTEmP+lFUveDYIVxmwMs
 roTnWaTPsrhm+yAk7E1fXI6w0zrJYY8s4UXEvny7LmRf3BL/3OHbJBxFzZw3miGF0a7xbr4hm6C
 XUee/xk4u7aAc9aVdzfszEc7qikf9/yt05iXbQ9+KB1ipssgJ3e+SO0PxNKbga21zk/fRfb+P1p
 AJqJHV1avg18hfg==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_121958_010359_04116E55 
X-CRM114-Status: GOOD (  27.05  )
X-Spam-Score: -0.2 (/)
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

Add support for PFC in the dcbnl ops table.

There are a couple of foundational changes needed:

 * Firstly we remove the assumption in dwxgmac2_flow_ctrl() that the
   hardware has just been reset by explicitly setting all pause related
   registers to known values. This is not intended to change existing
   pause behaviour but makes this code useful when disarming PFC.
 * Add a new hwif function, stmmac_pfc_ctrl(), to configure the hardware
   for PFC
 * Add a new state cache, priv->pause, and a new function,
   stmmac_mac_config_flow_ctrl() to impose that state on the hardware.

With these foundations in place we can migrate existing PAUSE code to use
the new helper functions and we can add an ieee_setpfc callback to
stmmac_dcbnl_ops to enable/disable PFC.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 41 +++++++++++++++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  5 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       | 10 ++++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c   | 29 ++++++++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 52 +++++++++++++---------
 6 files changed, 112 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 1fd501728b1840401e924a115ea9ea1197f2f637..05380c44417209875172c3db41e56ecb5b5fb649 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -93,6 +93,7 @@
 #define XGMAC_TFE			BIT(1)
 #define XGMAC_RX_FLOW_CTRL		0x00000090
 #define XGMAC_RFE			BIT(0)
+#define XGMAC_PFCE			BIT(8)
 #define XGMAC_PMT			0x000000c0
 #define XGMAC_GLBLUCAST			BIT(9)
 #define XGMAC_RWKPKTEN			BIT(2)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 01fec3ce5bde79da4c5a679df1bad49924d4060f..f317a3baf58fefa3f33cf426ed9ae105a7afac73 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -388,15 +388,46 @@ static void dwxgmac2_flow_ctrl(struct mac_device_info *hw, unsigned int duplex,
 
 	if (fc & FLOW_RX)
 		writel(XGMAC_RFE, ioaddr + XGMAC_RX_FLOW_CTRL);
-	if (fc & FLOW_TX) {
-		for (i = 0; i < tx_cnt; i++) {
-			u32 value = XGMAC_TFE;
+	else
+		writel(0, ioaddr + XGMAC_RX_FLOW_CTRL);
+
+	for (i = 0; i < tx_cnt; i++) {
+		u32 value = 0;
+
+		if (fc & FLOW_TX) {
+			value = XGMAC_TFE;
 
 			if (duplex)
 				value |= FIELD_PREP(XGMAC_PT, pause_time);
+		}
+
+		writel(value, ioaddr + XGMAC_Qx_TX_FLOW_CTRL(i));
+	}
+}
 
-			writel(value, ioaddr + XGMAC_Qx_TX_FLOW_CTRL(i));
+static void dwxgmac2_pfc_ctrl(struct mac_device_info *hw, u32 armed,
+			      u32 pause_time, unsigned int duplex)
+{
+	void __iomem *ioaddr = hw->pcsr;
+	u32 value;
+	u8 i;
+
+	/* Enter the PFC mode: the RFE bit flow_ctrl programmed is
+	 * preserved
+	 */
+	writel(XGMAC_RFE | XGMAC_PFCE, ioaddr + XGMAC_RX_FLOW_CTRL);
+
+	for (i = 0; i < IEEE_8021Q_MAX_PRIORITIES; i++) {
+		value = 0;
+
+		if (armed & BIT(i)) {
+			value = XGMAC_TFE;
+
+			if (duplex)
+				value |= FIELD_PREP(XGMAC_PT, pause_time);
 		}
+
+		writel(value, ioaddr + XGMAC_Qx_TX_FLOW_CTRL(i));
 	}
 }
 
@@ -1464,6 +1495,7 @@ const struct stmmac_ops dwxgmac210_ops = {
 	.prog_mtl_rx_algorithms = dwxgmac2_prog_mtl_rx_algorithms,
 	.prog_mtl_tx_algorithms = dwxgmac2_prog_mtl_tx_algorithms,
 	.prog_mtl_tx_ets_mask = dwxgmac2_prog_mtl_tx_ets_mask,
+	.pfc_ctrl = dwxgmac2_pfc_ctrl,
 	.set_mtl_tx_queue_weight = dwxgmac2_set_mtl_tx_queue_weight,
 	.map_mtl_to_dma = dwxgmac2_map_mtl_to_dma,
 	.config_cbs = dwxgmac2_config_cbs,
@@ -1519,6 +1551,7 @@ const struct stmmac_ops dwxlgmac2_ops = {
 	.prog_mtl_rx_algorithms = dwxgmac2_prog_mtl_rx_algorithms,
 	.prog_mtl_tx_algorithms = dwxgmac2_prog_mtl_tx_algorithms,
 	.prog_mtl_tx_ets_mask = dwxgmac2_prog_mtl_tx_ets_mask,
+	.pfc_ctrl = dwxgmac2_pfc_ctrl,
 	.set_mtl_tx_queue_weight = dwxgmac2_set_mtl_tx_queue_weight,
 	.map_mtl_to_dma = dwxgmac2_map_mtl_to_dma,
 	.config_cbs = dwxgmac2_config_cbs,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 4d7d921914d2474083bf672c56f536a68d6ede65..88075430db8830ba9c1ac4c6430df2a954564e78 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -340,6 +340,9 @@ struct stmmac_ops {
 	void (*prog_mtl_rx_algorithms)(struct mac_device_info *hw, u32 rx_alg);
 	/* Program TX Algorithms */
 	void (*prog_mtl_tx_algorithms)(struct mac_device_info *hw, u32 tx_alg);
+	/* Program priority-based flow control */
+	void (*pfc_ctrl)(struct mac_device_info *hw, u32 armed,
+			 u32 pause_time, unsigned int duplex);
 	/* Program the MTL TX ETS status (a set bit in the mask selects ETS) */
 	void (*prog_mtl_tx_ets_mask)(struct mac_device_info *hw, u32 mask);
 	/* Set MTL TX queues weight */
@@ -445,6 +448,8 @@ struct stmmac_ops {
 	stmmac_do_void_callback(__priv, mac, prog_mtl_rx_algorithms, __args)
 #define stmmac_prog_mtl_tx_algorithms(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, prog_mtl_tx_algorithms, __args)
+#define stmmac_pfc_ctrl(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, pfc_ctrl, __args)
 #define stmmac_prog_mtl_tx_ets_mask(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, prog_mtl_tx_ets_mask, __args)
 #define stmmac_set_mtl_tx_queue_weight(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index ea51bd1f97af7121859a8ae131a29a7351885e42..b8f4c1e8a9c7d9fa6d8d541a25d50a1d8684f928 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -291,7 +291,14 @@ struct stmmac_priv {
 	/* Generic channel for NAPI */
 	struct stmmac_channel channel[STMMAC_CH_MAX];
 
-	unsigned int pause_time;
+	struct {
+		bool tx_pause;
+		bool rx_pause;
+		bool duplex;
+		u32 pfc_en;
+		unsigned int pause_time;
+	} pause;
+
 	struct mii_bus *mii;
 
 	struct stmmac_pcs *integrated_pcs;
@@ -451,6 +458,7 @@ static inline bool stmmac_xdp_is_enabled(struct stmmac_priv *priv)
 void stmmac_configure_cbs(struct stmmac_priv *priv);
 void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio);
 void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv);
+void stmmac_mac_config_flow_ctrl(struct stmmac_priv *priv);
 #ifdef CONFIG_DCB
 void stmmac_dcb_register(struct stmmac_priv *priv);
 void stmmac_dcb_update_netdev(struct stmmac_priv *priv);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
index e34d53b3cbbd853c0ae7ad466df01e85615e6f71..b9d3d54311ca2769681a81879bb8edba8a504769 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -203,6 +203,7 @@ static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
 	stmmac_mac_reinit_tx_queues_prio(priv);
 	stmmac_mac_config_rx_queues_prio(priv, -1);
 	stmmac_fpe_map_preemption_class(priv, ndev, NULL, 0);
+	stmmac_mac_config_flow_ctrl(priv);
 
 	return 0;
 
@@ -244,9 +245,37 @@ static int stmmac_ieee_getets(struct net_device *ndev, struct ieee_ets *ets)
 	return 0;
 }
 
+static int stmmac_ieee_setpfc(struct net_device *ndev, struct ieee_pfc *pfc)
+{
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	/* The PFC mode bit and the per-priority arming are XGMAC hardware */
+	if (!priv->hw->mac->pfc_ctrl)
+		return -EOPNOTSUPP;
+
+	priv->pause.pfc_en = pfc->pfc_en;
+	stmmac_mac_config_flow_ctrl(priv);
+
+	return 0;
+}
+
+static int stmmac_ieee_getpfc(struct net_device *ndev, struct ieee_pfc *pfc)
+{
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	/* The capacity is the constant TC capacity, not state */
+	pfc->pfc_cap = min_t(u8, priv->plat->tx_queues_to_use,
+			     priv->plat->rx_queues_to_use);
+	pfc->pfc_en = priv->pause.pfc_en;
+
+	return 0;
+}
+
 static const struct dcbnl_rtnl_ops stmmac_dcbnl_ops = {
 	.ieee_setets = stmmac_ieee_setets,
 	.ieee_getets = stmmac_ieee_getets,
+	.ieee_setpfc = stmmac_ieee_setpfc,
+	.ieee_getpfc = stmmac_ieee_getpfc,
 };
 
 void stmmac_dcb_register(struct stmmac_priv *priv)
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 19bd70c8345432dedbefc80df66ef481e239b8d3..27346865ddf280235179a2191cf73f904b6043c2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1014,19 +1014,31 @@ static int stmmac_legacy_serdes_power_up(struct stmmac_priv *priv)
 }
 
 /**
- *  stmmac_mac_flow_ctrl - Configure flow control in all queues
+ *  stmmac_mac_config_flow_ctrl - Configure flow control in all queues
  *  @priv: driver private structure
- *  @duplex: duplex passed to the next function
- *  @flow_ctrl: desired flow control modes
  *  Description: It is used for configuring the flow control in all queues
  */
-static void stmmac_mac_flow_ctrl(struct stmmac_priv *priv, u32 duplex,
-				 unsigned int flow_ctrl)
+void stmmac_mac_config_flow_ctrl(struct stmmac_priv *priv)
 {
-	u8 tx_cnt = priv->plat->tx_queues_to_use;
+	unsigned int flow_ctrl;
+
+	if (priv->pause.pfc_en) {
+		stmmac_pfc_ctrl(priv, priv->hw, priv->pause.pfc_en,
+				priv->pause.pause_time, priv->pause.duplex);
+		return;
+	}
+
+	if (priv->pause.rx_pause && priv->pause.tx_pause)
+		flow_ctrl = FLOW_AUTO;
+	else if (priv->pause.rx_pause)
+		flow_ctrl = FLOW_RX;
+	else if (priv->pause.tx_pause)
+		flow_ctrl = FLOW_TX;
+	else
+		flow_ctrl = FLOW_OFF;
 
-	stmmac_flow_ctrl(priv, priv->hw, duplex, flow_ctrl, priv->pause_time,
-			 tx_cnt);
+	stmmac_flow_ctrl(priv, priv->hw, priv->pause.duplex, flow_ctrl,
+			 priv->pause.pause_time, priv->plat->tx_queues_to_use);
 }
 
 static unsigned long stmmac_mac_get_caps(struct phylink_config *config,
@@ -1106,7 +1118,6 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 			       bool tx_pause, bool rx_pause)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
-	unsigned int flow_ctrl;
 	u32 old_ctrl, ctrl;
 	int ret;
 
@@ -1166,17 +1177,10 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 	else
 		ctrl |= priv->hw->link.duplex;
 
-	/* Flow Control operation */
-	if (rx_pause && tx_pause)
-		flow_ctrl = FLOW_AUTO;
-	else if (rx_pause && !tx_pause)
-		flow_ctrl = FLOW_RX;
-	else if (!rx_pause && tx_pause)
-		flow_ctrl = FLOW_TX;
-	else
-		flow_ctrl = FLOW_OFF;
-
-	stmmac_mac_flow_ctrl(priv, duplex, flow_ctrl);
+	priv->pause.tx_pause = tx_pause;
+	priv->pause.rx_pause = rx_pause;
+	priv->pause.duplex = duplex;
+	stmmac_mac_config_flow_ctrl(priv);
 
 	if (ctrl != old_ctrl)
 		writel(ctrl, priv->ioaddr + MAC_CTRL_REG);
@@ -7994,6 +7998,12 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt)
 	if (priv->est && priv->est->enable)
 		return -EBUSY;
 
+	/* The pause engine is armed: the re-initialization would strand
+	 * the armed priorities.
+	 */
+	if (priv->pause.pfc_en)
+		return -EBUSY;
+
 	if (netif_running(dev))
 		stmmac_release(dev);
 
@@ -8238,7 +8248,7 @@ static int __stmmac_dvr_probe(struct device *device,
 		return -ENOMEM;
 
 	stmmac_set_ethtool_ops(ndev);
-	priv->pause_time = pause;
+	priv->pause.pause_time = pause;
 	priv->plat = plat_dat;
 	priv->ioaddr = res->addr;
 	priv->dev->base_addr = (unsigned long)res->addr;

-- 
2.47.3


