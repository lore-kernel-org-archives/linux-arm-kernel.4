Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8AD606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WhQredJs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=cXXQwpnC;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=xqlyqjIl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zfiT49FrM7UWgpBMicTPSUEptvzXvBg9fJNkY46aqUk=; b=WhQredJsvkioa0
	VhOmt4/MQmyLS3epiRf8teuYnbjmFLgDyVZWT2LMpNMpyY4M8K4O8pwsmDK6ejz+MmFkE+YFA7ay3
	MfFeuFXBNb3wHyBUSj8LYfYxTHQlZcc53nMMfmoqbybv5jfMsw4IRnFlMKcYkyBABBmfOiPUrFqZN
	+ZtZox+o5NArpV1hJHorKXeWqY8LBgiYVs+cL3+anwM6gRbRb9P8p+pGDIohSC+KTnRXR1v1JnT+4
	aI/8RxUidUfVDRzxvpkqd5VAz8JM0snRV2Gpu+TOO9CLAK+uzJszJS1dnbDO3zAWu0XZl9GQdweZM
	gnqDSXv0bXI8xA/23Bog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeU-0000000By84-027D;
	Wed, 09 Dec 2026 12:20:06 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeN-0000000By4M-3Y9p
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 12:20:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=zfiT49FrM7UWgpBMicTPSUEptvzXvBg9fJNkY46aqUk=; b=cXXQwpnCwm/9CwumBHrYDn1wOF
	o1PSRxODVv26AhECdmhJwoB1+/0GfTe0xuH6IprlKz3A1puLDIMvX132xyO8x8D2GWoLMeaVtDGt+
	q4awfM7CVu9AlzeatHiq99Ba2VbDHPSf2lHOnlY2+L6K9DfHv/Eu+I4fV4fV2zCSi9lrmNtUqTqed
	5bi4G19mkn5v52kchiqsHyHJQVTxJBERYW0T8+0fIVmFYwXondTfq+GqLLfZSsZqrMc0ongNl+Y4b
	0+PGhOIW7FoJkRR7VMdgf4gBvv2o2nOqIppu8qoMG4D4yvUlKAjsUpfx7+1iuDCbJgwe3tn92AJyO
	9vHMhOlg==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeJ-00000000ftX-3w4z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:19:58 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso466121f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818793; x=1797423593; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfiT49FrM7UWgpBMicTPSUEptvzXvBg9fJNkY46aqUk=;
        b=xqlyqjIl1Ub0Rx8YXmJ1cp6Z61k5xb1BCQy+CMNJmMOzIAALIV4beuAnTWYSX+8Nlu
         SMf12zGdyUATo4Hu/SdfMxuk1eyv5R33+9xrAZKPl4aw8wN9qmWrRLKeeRoewmWNggw7
         m0XQAkRVDIFMm4ZuGfDuh7LZ94i57fIfbq7Gp2Z5qae3PLEF8UKk5rLNmBbcaiLLHXvv
         ncRJaOKiCnkzgeSCxR7qTT5gVidgc82Zo4dK5XsbxB53xrNcwxGNQucW38VOfud9kA8s
         LnwT7eCVJn13dDbnbCtlggZMI4WcyQ5EJfpK2aFiexLWDsHMmUIrQhLEqCtSqi6SHTCd
         UB5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818793; x=1797423593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfiT49FrM7UWgpBMicTPSUEptvzXvBg9fJNkY46aqUk=;
        b=JTJ8XKbHOaID++lEhh420DEPZmMLLEzOKDMlTEmw1Jt2n9fiH6b2AXj7dh1lE39+sx
         mIB+27zhc1J82jYThs4pSzI9X+6JKjTLiAxACAajxoTFGuTYcUGXCwjpdt33SU0mo9nE
         eLRUXgCGV+AwlvQzlT3CuShp+h3Q/LmJLjQGpfEOKW+BAKB7dh/P2l39E2qgQ6GCCFPR
         KAFKkie7zyHIsi5OxKzxzPEYa+oGDlhhYyU8CmnQi/OA0HlRuJBA/dH4WTTtbAXmjfI6
         9n2sgXpnigpo2FSBV7OUHoJKQ47dmCfVacXWM+CMDuKM4y0CAjDDJ0eMUJ7KmRAUe0Vj
         dZVQ==
X-Forwarded-Encrypted: i=1; AL+hErEoyx/cmq/CUQ+3JamroMZyzCJZ9/i6CwmoaOD9/6encTqZ7Z5SAx+i3xY7iMuO0wz1RINa2ZNGLD+ifINZJgAs@lists.infradead.org
X-Gm-Message-State: AB4q+uFrO/891JN4rZhqWOczqfzvVKkrEXH9DDf9bBhic4p3kNF+6cdW
	RSP8pZ0Yvjb/XP9CGLC6fnmTP/3nmSiN6OunmLHDPC1iI/anvsEx6O4nn1RELNOhQo6vTrxY21d
	WwStik9w=
X-Gm-Gg: AZFdTZfZP7ywItOswQoJf6qjmRpnTwQ3kVLBcZU+ZcZT76UztY2x/WTu3m9lHBNGNYv
	ne8ypN5U7rqwxUIGELLRDpG8ovKoyQqASUxgZBZrZtP1jwkSAOjXlDvLwPt5KRxpREVUYY6FuN/
	bjkdFtRjO84xmzHbkb98SrfoA8Ppf7QRGgwjpUiGB+fEtgdef0hMVSNQuLAsmE4np6e/gzAyYG8
	6aBnIaFg94prq5m4+KAHUXTW4fA6r//bxJKbHClpbxDJDB5WajwtGWUqpe9/TxFclfogkIIKzAj
	Jv6V1Sp1DShin7ak8XWsH334gwNZbfDdHiPs537kng2Vm0hgG5kX/0zmH4SC2pJWkgvP8o1kXfq
	nM954b6A6yP6us4j7OrbH8J8uCWryQlhmtBmgCfL/BNboKuIvIFCNPdmx1D+gv15YhA72maqf5R
	lG9dtoaTgoLJN+kESze0mchflAnNqBIlxM6JdsOoTtFhxTdSsOz9eR+zTUt2XPXnAw3mWbLxyPJ
	QEnOiKD3d69BosChPfq0gN1owj/OEz8MJoOzI3VAHMMaUkIwcMD7DCzurkSh3vrwVqwGGis8EuB
	VkGfl7MXSvZNHnxgyufLM0MB/Fq8347ajdOrSJEqeG0vvMrUHG5e+ygiWX8xri1tZmvyjdGL+Sb
	W84tDBSF4bKB/I2zbqgmOLUMNmP/4iIFoEjy15KrZxAVbD0/ZLXnpE9hlFgRTfKcisl3S/8U7Xr
	dY9Xs6U+Fv/9oP3A==
X-Received: by 2002:a5d:604c:0:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e04793aac9mr3600857f8f.21.1796818793178;
        Wed, 09 Dec 2026 04:19:53 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:52 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:11 +0000
Subject: [PATCH net-next 6/8] net: stmmac: add support for mixing strict
 and ETS in dcbnl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-6-f3b1ba984b65@riscstar.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9003; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=g7dUhVTOu1QaDy/0nl+5uGPq/YUrzX9C6S0OD+x5+Tk=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUdADUwDk1+CQGJYrGYKAqfCzg54Y7x95ib0C
 EprI9mrbdaJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHQAAKCRB84yVdOfeI
 oWZGD/9fjPEEdlYb5A46nZwc+S9zFz4S8M8mAcicM0zWO5vGhSXqb9oRC/STysoNqDNBJpYH8tr
 9Q4nReVjekGf6Caggo27c/k0/CSbjBuzGJLRg94d3r34Us10j5fy00nIJb2+5Q5r0fKtruUAU3h
 ZeFrk6gX16Rd8sFzbo9dLHBF5wY8kq4HQSj86/CvcpIrY6Sm8NTy2OvyU28JlUFGGvpRLPEHQT0
 nieCK7w4iZdZ30UTuXbCa2u2+aat36YByo0XrYOtkPjmBTwUunT4TxqEcgghyQnxH7XrmG1oN3+
 EO6Q5lOcyciZPI+Fw0rKRWVtjpBxwIYk1h6ZSBXF9xi0QCdHHR4QDEawq0Xg4SLvWOvXnnd+qzO
 bXPH4OjLux2DsDXWzBCf9IZ2Q9obmz30kNfKnNPPFiwZRue9jJlg9XQg+ztIKEtl1GpBP2yHA4J
 My7W4tb5LdJIvBp+zjAn3+ja5rS3jaZcxQHDejGHW/duO5LcNu7WZjp+4nwecCj7JJqwc0aXe+q
 Dev2mSbHY53r+gBrF9lupxXOj1jYp4QqHRURNIt+SMdxN+aLMZRFl5tYNxEZsBP1RF68Cw/iJsS
 2++IqX/RMq2NkHOSyA8MwLTsDTtbE7Dx1cZwGau66Iy8rUPUPJj1b1CDq0fGGwNGXdm29FEp8bs
 BzBSOvVTnCnV6fQ==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_121956_643870_3FEE5849 
X-CRM114-Status: GOOD (  22.33  )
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

Currently the driver does not allow mixing strictly prioritized and ETS
traffic. However XGMAC introduces support for this by changing the
register layout (older dwmac implementations have register maps that
structurally prevent mixing.

Add support for this when stmmac is running on XGMAC.

This change requires a new hwif function to program mixed scheduling
into the hardware. We use the presence/absence of this callback to
control the sanity tests.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 18 ++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.h          |  4 ++++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h        |  2 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c    | 17 +++++++++++++++--
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c   | 17 +++++++++++++----
 5 files changed, 52 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d87943ca40505b8e817e08d066b5eaa81baaf05c..01fec3ce5bde79da4c5a679df1bad49924d4060f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -252,6 +252,22 @@ static void dwxgmac2_prog_mtl_tx_algorithms(struct mac_device_info *hw,
 	}
 }
 
+static void dwxgmac2_prog_mtl_tx_ets_mask(struct mac_device_info *hw,
+					  u32 mask)
+{
+	void __iomem *ioaddr = hw->pcsr;
+	u32 value;
+	int i;
+
+	for (i = 0; i < MTL_MAX_TX_QUEUES; i++) {
+		value = readl(ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(i));
+		value &= ~XGMAC_TSA;
+		if (mask & BIT(i))
+			value |= XGMAC_ETS;
+		writel(value, ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(i));
+	}
+}
+
 static void dwxgmac2_set_mtl_tx_queue_weight(struct stmmac_priv *priv,
 					     struct mac_device_info *hw,
 					     u32 weight, u32 queue)
@@ -1447,6 +1463,7 @@ const struct stmmac_ops dwxgmac210_ops = {
 	.rx_queue_routing = dwxgmac2_rx_queue_routing,
 	.prog_mtl_rx_algorithms = dwxgmac2_prog_mtl_rx_algorithms,
 	.prog_mtl_tx_algorithms = dwxgmac2_prog_mtl_tx_algorithms,
+	.prog_mtl_tx_ets_mask = dwxgmac2_prog_mtl_tx_ets_mask,
 	.set_mtl_tx_queue_weight = dwxgmac2_set_mtl_tx_queue_weight,
 	.map_mtl_to_dma = dwxgmac2_map_mtl_to_dma,
 	.config_cbs = dwxgmac2_config_cbs,
@@ -1501,6 +1518,7 @@ const struct stmmac_ops dwxlgmac2_ops = {
 	.rx_queue_routing = dwxgmac2_rx_queue_routing,
 	.prog_mtl_rx_algorithms = dwxgmac2_prog_mtl_rx_algorithms,
 	.prog_mtl_tx_algorithms = dwxgmac2_prog_mtl_tx_algorithms,
+	.prog_mtl_tx_ets_mask = dwxgmac2_prog_mtl_tx_ets_mask,
 	.set_mtl_tx_queue_weight = dwxgmac2_set_mtl_tx_queue_weight,
 	.map_mtl_to_dma = dwxgmac2_map_mtl_to_dma,
 	.config_cbs = dwxgmac2_config_cbs,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index f2d3c54aa7a071d5745ef9ec999aa219087a1925..4d7d921914d2474083bf672c56f536a68d6ede65 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -340,6 +340,8 @@ struct stmmac_ops {
 	void (*prog_mtl_rx_algorithms)(struct mac_device_info *hw, u32 rx_alg);
 	/* Program TX Algorithms */
 	void (*prog_mtl_tx_algorithms)(struct mac_device_info *hw, u32 tx_alg);
+	/* Program the MTL TX ETS status (a set bit in the mask selects ETS) */
+	void (*prog_mtl_tx_ets_mask)(struct mac_device_info *hw, u32 mask);
 	/* Set MTL TX queues weight */
 	void (*set_mtl_tx_queue_weight)(struct stmmac_priv *priv,
 					struct mac_device_info *hw,
@@ -443,6 +445,8 @@ struct stmmac_ops {
 	stmmac_do_void_callback(__priv, mac, prog_mtl_rx_algorithms, __args)
 #define stmmac_prog_mtl_tx_algorithms(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, prog_mtl_tx_algorithms, __args)
+#define stmmac_prog_mtl_tx_ets_mask(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, prog_mtl_tx_ets_mask, __args)
 #define stmmac_set_mtl_tx_queue_weight(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_mtl_tx_queue_weight, __priv, __args)
 #define stmmac_map_mtl_to_dma(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index 9f351f61e7f646c605509b58913e407ca8561f06..ea51bd1f97af7121859a8ae131a29a7351885e42 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -458,6 +458,7 @@ u8 stmmac_dcb_num_tc(const u8 *prio_tc);
 void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc);
 bool stmmac_dcb_ets_configured(const u8 *prio_tc);
 int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue);
+u32 stmmac_dcb_tc_ets_mask(struct stmmac_priv *priv);
 void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv);
 #else
 static inline void stmmac_dcb_register(struct stmmac_priv *priv) { }
@@ -467,6 +468,7 @@ static inline void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc) { }
 static inline bool stmmac_dcb_ets_configured(const u8 *prio_tc) { return false; }
 static inline int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv,
 					    unsigned int queue) { return -1; }
+static inline u32 stmmac_dcb_tc_ets_mask(struct stmmac_priv *priv) { return 0; }
 static inline void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv) { }
 #endif
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
index b877f38c10df6823c7ffc0fe776f9de8d16f07e6..e34d53b3cbbd853c0ae7ad466df01e85615e6f71 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -64,6 +64,19 @@ int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue)
 	return prio;
 }
 
+u32 stmmac_dcb_tc_ets_mask(struct stmmac_priv *priv)
+{
+	u8 num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
+	u32 mask = 0;
+	int i;
+
+	for (i = 0; i < num_tc; i++)
+		if (priv->dcbnl_settings.tc_tsa[i] == IEEE_8021QAZ_TSA_ETS)
+			mask |= BIT(i);
+
+	return mask;
+}
+
 void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv)
 {
 	u8 num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
@@ -164,8 +177,8 @@ static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
 		if (budget > 100)
 			return -EINVAL;
 
-		/* At present, we cannot mix strict and ETS classes */
-		if (ets_tc_count != num_tc)
+		/* Handle dwmac versions that cannot mix strict and ETS classes */
+		if (ets_tc_count != num_tc && !priv->hw->mac->prog_mtl_tx_ets_mask)
 			return -EOPNOTSUPP;
 	}
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 1726c352f2b79f033107ec5cf64a139c25184feb..19bd70c8345432dedbefc80df66ef481e239b8d3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3660,6 +3660,7 @@ static void stmmac_mac_config_tx_queues_prio(struct stmmac_priv *priv)
  */
 static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
 {
+	u32 ets_mask = stmmac_dcb_tc_ets_mask(priv);
 	u32 tx_sched_algorithm;
 	int i;
 
@@ -3674,9 +3675,8 @@ static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
 	}
 
 	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
-		tx_sched_algorithm = priv->dcbnl_settings.tc_tsa[0] == IEEE_8021QAZ_TSA_ETS ?
-					     MTL_TX_ALGORITHM_WRR :
-					     MTL_TX_ALGORITHM_SP;
+		tx_sched_algorithm = ets_mask ? MTL_TX_ALGORITHM_WRR :
+						MTL_TX_ALGORITHM_SP;
 	else
 		tx_sched_algorithm = priv->plat->tx_sched_algorithm;
 
@@ -3691,11 +3691,14 @@ static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
  */
 void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv)
 {
+	u32 ets_mask = stmmac_dcb_tc_ets_mask(priv);
+
 	stmmac_mac_init_tx_queues_prio(priv);
 
 	stmmac_set_tx_queue_weight(priv);
 	stmmac_mac_config_tx_queues_prio(priv);
 	stmmac_prog_mtl_tx_algorithms(priv, priv->hw, priv->xmit_qdisc.algo);
+	stmmac_prog_mtl_tx_ets_mask(priv, priv->hw, ets_mask);
 
 	/* Re-configure AVB queues if necessary */
 	stmmac_configure_cbs(priv);
@@ -3757,10 +3760,16 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 				priv->plat->rx_sched_algorithm);
 
 	/* Configure MTL TX algorithms */
-	if (tx_queues_count > 1)
+	if (tx_queues_count > 1) {
 		stmmac_prog_mtl_tx_algorithms(priv, priv->hw,
 					      priv->xmit_qdisc.algo);
 
+		if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc) &&
+		    !priv->xmit_qdisc.enabled)
+			stmmac_prog_mtl_tx_ets_mask(priv, priv->hw,
+						    stmmac_dcb_tc_ets_mask(priv));
+	}
+
 	/* Configure CBS in AVB TX queues */
 	if (tx_queues_count > 1)
 		stmmac_configure_cbs(priv);

-- 
2.47.3


