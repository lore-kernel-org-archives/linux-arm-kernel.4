Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4838606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ump9R5kZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=My0MYJaL;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=eBALzCPD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TWeJTpXyAP/fRHKIvGXMCj5an+4HdBteq1KpzW07Vlg=; b=Ump9R5kZ9RJhzd
	n+R/aoBHnkJlwLMMWXeDRc7dArKx3YAubJHzksyitxrWWEHBA4//6oZSHZHjhIeDpq6V6hyT553CJ
	LNCDyqJvNgOG2Os6CGN2E3sA5d8j+Sv6p2XFy2ye/0uYvznWKa/fOcZxVxvCdfOrXqdtycCCWThAA
	MxPnNwwplripCGV27LKHAA5zpMU/H0jmt7AIRJ0qaQdGhlfuRJ8g3zZwrILVKR4qpeY24PzFy3P2i
	jlyNXq/9Ad/tasHgrFd5uyAl+39ve1A+xYlig+9RXspR6srqocJ3QhLxTvucs26GEp8tplk+ADxSm
	avwAhWyH1WaRqtguNzQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeT-0000000By6i-1s0Y;
	Wed, 09 Dec 2026 12:20:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeL-0000000By34-0VMA
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 12:19:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=TWeJTpXyAP/fRHKIvGXMCj5an+4HdBteq1KpzW07Vlg=; b=My0MYJaLYcF12qxf7i3Y1YqIBa
	Hwzixwzm4alOPzhGk6ci+VyLNqZ3uEJy5vJZw4p1PzPvUX7qgM1nwh5JBHq3BxrYB4n4gpaqwRBpE
	6WfNoEMnhHPo97/FDfZIzcuOKPesQuiek2Yx4Ax5jMlMe/cOqOqgBWjvwR+ixgfAraxztIYeSfNTM
	nOJqJPOEkiMksqLJ0UJW82tlSS9r6OP2vnQU68OLKSfU73r2sCUdAsfP+RvWI77eFMTMVj/RshJtw
	ZE2X+kXf2/bY7UR6IH0fZNQjCG/18kNHOrn6hkDE6+amBfhbEHsu5kc2QUWaFknUU+O4ZfSAYlXIk
	xl5GVbTw==;
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeF-00000000fsm-1OEy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:19:53 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso483925f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818788; x=1797423588; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWeJTpXyAP/fRHKIvGXMCj5an+4HdBteq1KpzW07Vlg=;
        b=eBALzCPDhJ5iOKylhIAir6LeTxIrSZflCSRsQcmLYhgyx/PgJ3ADxNwSaVYEpLn4qG
         DMmjt7gi8zkpuTp14YSnbmkp4QPAn48DF+vLZo9zcdFUXXl9yp49zjwvFr+xn18QRwOV
         BY3te+FqVlNwasbYl0m8a5B1cQ0uRRv1a9pE3dg70/3yTHEpvBbdCqDzJRjXlxRFxeo+
         uCJCqRVOHQwku3sveiv9yCbj2cqQJs9mw1+UJ9/rmZrV++QLyLCHSpMTylUlfQTyR9aj
         1EKDDUtZ9G++5jAlx6daitJDcyM8WUOwJX4b1WFNEQzI8mQ9SLE+gj8+rIZHE2HYjivx
         0Swg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818788; x=1797423588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWeJTpXyAP/fRHKIvGXMCj5an+4HdBteq1KpzW07Vlg=;
        b=iLcDxLkw0e+BTt41h2fSRjMripv4DyR2Mv0Gdq4Oi/YDEL5Wm+4ltELumBRuCUlRlZ
         U/IvgByj76k5oq2SPoX4s2HBo6uE6lKDi5HlReCbKFBVtjTOjJDB4cfsiL69SGhGX6vN
         8YsYJKUoeIDeVcMZtWS4tgPxTtnmwjoZJ9o3lCNa1DwxGWT2awzv5XP45Ljxl1lf8dc0
         OgSXCVp2Ju7hw7x0VJDni96E0Wx6GnsMaxyMKO06dpSZULb/SD5CynbsnRf9GOuJrAbS
         uVxQkC2iw+i6Kvp49WoBU7WQGZtxZHH8SHHI0orz/3Xpau/7liTjVp6ONX7YvveQ8Qwu
         rFkA==
X-Forwarded-Encrypted: i=1; AL+hErHzr+4TjIOZIzuXAziF4d+R2rDrFx4wliNGH4qJdI4wc5QLkHnKrdtGegREWxhJU0GICzVVerkfaNfMQzAP0f4C@lists.infradead.org
X-Gm-Message-State: AB4q+uHr9cUYMrtPJIfY4y4EYrGkJmq75HHhzpXNsDX+tplJS62IKWRC
	Ak2FXAsAfSS0FO7s2Jr1z2+RD3naCsaRWuO0t51oKPL8/N9IBn2qn1H99nFEMiWKWGg=
X-Gm-Gg: AZFdTZdoIGTG3f4F2zxlg2AQqc2g33MScHz5wwEQokToN+prShgcSaIaOdg3OvO57rg
	wgpIx7RKYeQ2iIceKJ8TKtaw5MuMfSwCkxj3bXgLmym9bxoCt8PRUVnZAI4BFBttI0Jacmz+iYn
	TlLt7OQgUhdeumvAa/LHhjXKvv0WrPpeGitiQco3vnZ2WkSUgyCngOAppzCxw+irQaR1lhm52/T
	VP0xWBa1NB0yqoWxgegiLjXL7wtRcGD24mEajcKuQMSDVAkUTR9kJ3Reuj2S8O2RVeDL8OXNnCb
	Z8sKekD99mfjGQHimJcAwhqez5c1S6D6aBxP/olbRyCWPoEkX/lcTuJFe7cfHiuqZPT5aoAJP3/
	i/sDGqDq7OrKUsy+ye4qxM3uzUl4ezwdoPfnPZQAEMHHcYO6ES3pk6Q2yvixUlRugzUo1UY36Ia
	+LvK3N3QTnvmwrWOQgFhj6NTv5qOClZSTp5CVjMG7lLXW/fyCgrj0VAeB735J+XV+W41iLEHqot
	LXrhm8ojbsiaR1R3UV4gD1hTs2pHb45X7aY98yp4zBshfDKjBZVKmmCAjvNzAxNnfGPjeGS7mPO
	9GcAunr9Cr9Lu/6o1upxZD+DddGj1lhaX3UPazyms1JpGPcS588hz0R8TlcZDX6QxIt3ZD/5bLp
	H8Asg+YB6KK2O1l18HLUedXYW5FfadpTMG+cG3fCPUTKdjCxX3h6M1Ws+KahvyXtVgocLRV+b1W
	Iry8cCfCFDq1YqZNiX++bL+FyG+yy4LOcMNfc=
X-Received: by 2002:a5d:5888:0:b0:48d:f4ea:49c9 with SMTP id ffacd0b85a97d-4e04d62710amr4496913f8f.54.1796818788118;
        Wed, 09 Dec 2026 04:19:48 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:47 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:07 +0000
Subject: [PATCH net-next 2/8] net: stmmac: reapply the VLAN flow filters
 during open
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-2-f3b1ba984b65@riscstar.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6758; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=+4ggGuVshLy6JR4/o1jk+3SpNKyBF0Su1bYzhUlIWW4=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUcXFg/ZyCDdviFiD8/yzFN4DQbzly4yVJclz
 wp96HB14fOJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHFwAKCRB84yVdOfeI
 oclHD/4ysYERP5aRnjw2WUwxGgkpJmSqp/Y4TidboGxl/sSuozVzppE7dOo74sB6bKWWfVzcamR
 3NyRedIrdyv+v22nzC+MkPiKeqoqQm4FTFZNa249eE9sF+eZ+rR8Hqe0AB4pJ/L8LMo9TYSwn3A
 NlwkiWexIU3bmmdrE1bOWD2gsrJDWP7H7sC6VtdkWUshM58bkHlh63D8B2LzGzAJVRj+LlcYVEa
 vMf3MZj6ltZyY+bsU27SVtTaY5MWazTUjjbMYP2T90BfWtdLLnBdOxGGSUXg9EJzCJbfD2vtVoP
 hNEeAnvLSFzbg9Mk5ZwTqBqUcyoSqrynuESljP1VcVE5OScDMOFSW3eYE7yu79ZksWlF6T+17Dc
 8fcwyEjl2gFeafBeNjsmHd+1dpyK21wABlwxMoC9mAyTLB8Y4mfS7aVl8rIPr8yTD302aMOjYWb
 HajdDDDO6jzJmyaIUM8H2ozVI759mkVkrX48i+V+o15YCUI6Mnmor29eOC/TpLwZ9fuqcfaEIXR
 22qFhPLFlLllIjjkq+192J+4JES/3L9XG1kTleBgL4ALXBe1KtWYZ3O68lvTKKoT8N8mPWhNYKf
 PkPwrlG5s8J81eYNKZT5tI+wF3HTqxkhy3N/269dqacdZqaPLW8lqdXBMKNK2syDblo5Aqt05sb
 ajGTCsWtcz78KPA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_121951_451436_B4DB6841 
X-CRM114-Status: GOOD (  17.94  )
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

Currently the VLAN flow filters are de-configured during the "DMA" reset
(which impacts MAC, MTL and DMA) in the open sequence. The state is
carefully managed by the tc logic so fix this by moving logic from
tc_update_vlan_prio() into the existing stmmac_mac_config_rx_queues_prio()
ensuring the cached state is applied correctly whenever we program the
VLAN flow filters.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  2 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 35 +++++++++++++++++------
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c   | 31 +++-----------------
 3 files changed, 32 insertions(+), 36 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index fcc395321816fd7b8c9788dc53e066ea4f2e86c8..74949f34c2ab51ef005699cb4ada733071341353 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -447,11 +447,13 @@ static inline bool stmmac_xdp_is_enabled(struct stmmac_priv *priv)
 }
 
 void stmmac_configure_cbs(struct stmmac_priv *priv);
+void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio);
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_disable_tx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_tx_queue(struct stmmac_priv *priv, u32 queue);
 int stmmac_xsk_wakeup(struct net_device *dev, u32 queue, u32 flags);
+void stmmac_tc_update_vlan_prios(struct stmmac_priv *priv, u8 prios[MTL_MAX_RX_QUEUES]);
 struct timespec64 stmmac_calc_tas_basetime(ktime_t old_base_time,
 					   ktime_t current_time,
 					   u64 cycle_time);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 15a3fa41879c230538aa50aff62374b84733c0a3..41cfcbed3ebf793a5f9c9f23f773e34dd16b2b3d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3590,21 +3590,38 @@ static void stmmac_rx_queue_dma_chan_map(struct stmmac_priv *priv)
 /**
  *  stmmac_mac_config_rx_queues_prio - Configure RX Queue priority
  *  @priv: driver private structure
- *  Description: It is used for configuring the RX Queue Priority
+ *  @prio_mask: priorities that require rewriting to the hardware (-1 for all)
+ *  Description: It is used for configuring the RX Queue Priority.
  */
-static void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv)
+void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio_mask)
 {
-	u8 rx_queues_count = priv->plat->rx_queues_to_use;
-	u8 queue;
-	u32 prio;
+	u32 unclaimed = GENMASK(IEEE_8021Q_MAX_PRIORITIES - 1, 0);
+	u8 prios[MTL_MAX_RX_QUEUES] = {};
+	unsigned int queue, i;
 
-	for (queue = 0; queue < rx_queues_count; queue++) {
+	/* Restore platform assignments with the same precedence as setup. */
+	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++) {
 		if (!priv->plat->rx_queues_cfg[queue].use_prio)
 			continue;
 
-		prio = priv->plat->rx_queues_cfg[queue].prio;
-		stmmac_rx_queue_prio(priv, priv->hw, prio, queue);
+		prios[queue] = priv->plat->rx_queues_cfg[queue].prio;
+		for (i = 0; i < queue; i++)
+			prios[i] &= ~prios[queue];
 	}
+
+	/* Apply any vlan flow priorities */
+	stmmac_tc_update_vlan_prios(priv, prios);
+
+	/* Track unclaimed priorities */
+	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
+		unclaimed &= ~prios[queue];
+
+	/* Update hardware */
+	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
+		if (prios[queue] & prio_mask)
+			stmmac_rx_queue_prio(priv, priv->hw, prios[queue], queue);
+	if (unclaimed & prio_mask)
+		stmmac_rx_queue_prio(priv, priv->hw, unclaimed, STMMAC_RX_QUEUE_NONE);
 }
 
 /**
@@ -3693,7 +3710,7 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 
 	/* Set RX priorities */
 	if (rx_queues_count > 1)
-		stmmac_mac_config_rx_queues_prio(priv);
+		stmmac_mac_config_rx_queues_prio(priv, -1);
 
 	/* Set TX priorities */
 	if (tx_queues_count > 1)
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
index 1189d3132f4dc49c28206057628040f839eca90a..d498488bc87989e33c82ced329a1958daef6c468 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
@@ -684,22 +684,10 @@ static struct stmmac_rfs_entry *tc_find_rfs(struct stmmac_priv *priv,
 
 #define VLAN_PRIO_FULL_MASK (0x07)
 
-static void tc_update_vlan_prio(struct stmmac_priv *priv, u8 prio)
+void stmmac_tc_update_vlan_prios(struct stmmac_priv *priv, u8 prios[MTL_MAX_RX_QUEUES])
 {
-	u32 unclaimed = GENMASK(VLAN_PRIO_FULL_MASK, 0);
-	u8 prios[MTL_MAX_RX_QUEUES] = {};
 	struct stmmac_rfs_entry *entry;
-	unsigned int queue, i;
-
-	/* Restore platform assignments with the same precedence as setup. */
-	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++) {
-		if (!priv->plat->rx_queues_cfg[queue].use_prio)
-			continue;
-
-		prios[queue] = priv->plat->rx_queues_cfg[queue].prio;
-		for (i = 0; i < queue; i++)
-			prios[i] &= ~prios[queue];
-	}
+	unsigned int queue;
 
 	/*
 	 * Flower installs a replacement before destroying the old cookie.
@@ -714,17 +702,6 @@ static void tc_update_vlan_prio(struct stmmac_priv *priv, u8 prio)
 			prios[queue] &= ~entry->vlan_prio;
 		prios[entry->tc] |= entry->vlan_prio;
 	}
-
-	/* Track unclaimed priorities */
-	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
-		unclaimed &= ~prios[queue];
-
-	/* Update the hardware */
-	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
-		if (prios[queue] & prio)
-			stmmac_rx_queue_prio(priv, priv->hw, prios[queue], queue);
-	if (unclaimed & prio)
-		stmmac_rx_queue_prio(priv, priv->hw, unclaimed, STMMAC_RX_QUEUE_NONE);
 }
 
 static int tc_add_vlan_flow(struct stmmac_priv *priv,
@@ -780,7 +757,7 @@ static int tc_add_vlan_flow(struct stmmac_priv *priv,
 		entry->type = STMMAC_RFS_T_VLAN;
 		entry->vlan_prio = prio;
 		list_add_tail(&entry->vlan_node, &priv->vlan_prio);
-		tc_update_vlan_prio(priv, entry->vlan_prio);
+		stmmac_mac_config_rx_queues_prio(priv, entry->vlan_prio);
 	}
 
 	return 0;
@@ -801,7 +778,7 @@ static int tc_del_vlan_flow(struct stmmac_priv *priv,
 	entry->type = 0;
 
 	priv->rfs_entries_cnt[STMMAC_RFS_T_VLAN]--;
-	tc_update_vlan_prio(priv, entry->vlan_prio);
+	stmmac_mac_config_rx_queues_prio(priv, entry->vlan_prio);
 
 	return 0;
 }

-- 
2.47.3


