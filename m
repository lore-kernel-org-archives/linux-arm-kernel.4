Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6BB606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=42UZQ6hS;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=UqVbmpjs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t/7g2y2lM2WYiye5wlSWN78CqAiRxewstPYWeZS2Bgw=; b=42UZQ6hSCLOY8I
	7NPKLHvzQtC3kf1lhFdHTVR6Qf3desP8gs7mupk1P39K/ByMIaqTUlJNcVkv8T9iKcBPm1hnIIkne
	Hji5rhAElshxJuOhIo58Jw+xX6c3yjGR52I71TzVSepXYgofg9WkHfT12vIOaJ8Puc56C8nyCBiNR
	o7W1VxuuZeALjRVF7aIdhhfZuUddzYii+7X/Xls/Q0AlBAGtnWVcn1okyufWvj6GVB1t1mzT6cFwt
	0GIt6HTKHGc64kQwNeSJ5u9D2ogtKHpkEL9mU/oRifoS3C9K7F1G7Uud3dF1hDjLzufLQUa9bzH5O
	e95NJYV7J/c2+KcixB3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeT-0000000By79-2hZQ;
	Wed, 09 Dec 2026 12:20:05 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeL-0000000By2j-2o0n
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:19:59 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso565834f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818787; x=1797423587; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/7g2y2lM2WYiye5wlSWN78CqAiRxewstPYWeZS2Bgw=;
        b=UqVbmpjs9d5CkuaH2JkwpjILyH/UKiKp/QWCWijRyvGKTDDAaHLINztBKWJzl9v1ZD
         XQDQtDsroCbu4ndWuUtK31T2unti1XBjdLYQzKr5ndKMssEf/9VNjMMyKG2FEINPQCTt
         KGmzRGcMOvrd0eySUDiEU2256SLQUsSP08DLtjA+7+tu1EkQoEdguV99MXob8w+vLGnP
         8BuB6a6MKuaIeHpoRVC3LnsMEnbq3F5CwnVXV4DvnEe6ntHC8dNDwQ1g+3XwaMhJcxlc
         ThWNBguOAzfnKyf5podibRUi5FjanNuS+9WroPsi8AR7tXt/oi1z76Ki9b0T95E3txWf
         trzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818787; x=1797423587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t/7g2y2lM2WYiye5wlSWN78CqAiRxewstPYWeZS2Bgw=;
        b=zJITY2OrLvPDU2cgwHP2ES10WFXhDl8+olYpT/eLAAIIvsyaao9nGPXv5f/L1A2jXE
         6IOOVplHuYbEu6pkSAUQnDX0lKoINIvlKvzlCQt4GV5aEcq/JyxVYsC+6BDy7LvlNeW3
         SQvgQnRtoPPoPDRtF+B4PDFZLgfm3d14p8aW3A0xY+21cfbvZr8IpzdQ9I7jjBZrblb8
         5Bashqt11T5koy1aL9/NH7aProOYFQdR0wEnk4L8hzZWlQChXjntzcazX/UtRUnO7FKc
         eVGM1HlDjzSM2D5MVhnoj3qotSjGoxXFdIE6qkBAqPd3VHOKdKaif8xzDlHat+bSoz+j
         oI9A==
X-Forwarded-Encrypted: i=1; AL+hErFrrgTfj+th5BMKnv+Q4nuSQJXnJS6HoLyRo1blS3UDqkJOSXAyqViIJjQfqJv9JFnZFKIL1iBUnY0yMqDv4ogQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGouA67VRsGXvfdPmhth9V+2MStOvIIjUf1z0rZ2ozm5dUcV9fD
	uiwZV5bXfPzK6P1db6SjAKC2ujdfag/vDIiziQABVhd8S19R8+p0KJbe+Fd9tSLm+zQ=
X-Gm-Gg: AZFdTZfox8nSr8a3G1ZVHNJJM4+7XzKnqnSX+Z7bh/BMrHm5Bd+NKMI7hxlsE2rZPuv
	PZQEZP5vTHAuK5Qwmulx783N273YwymsEMvrDJbk+dDFZ2GQBJdra3uAOz41MPNPJUH9Et9T4AS
	sbiwDR3/G/EIvaCnyF2ToWOcLRHgx3L4v05S1vMPU9CEXLleZNInVVQdaoLn1bng069s2KlzuBZ
	oKl7V5tmMBaeepVbmIA6uHjyoRL7vknygUZs6wSblJD0p+4D0OLdqRQxM+xpXAkR6Sj6WrdRIxS
	VQdRZuU/AtUOdhQvGqjB9IGXYb7TO8K3h5pG6kWCaDOO567YFzIU46dIa92XAKOXhkGsnArWADP
	4O6v34K52UO3Q7g/bFfYUi757IsCSxVCTi60AreyCyEzSS3hxRJjtHX2Z9cOHmKP2vggJne4OAu
	JIwoYdzwd35UVZSEXajkbggk3Tn+cgJTOGA2uPsiNrCMQkG9T/WhCPw6eIedZyqn4RMYAjqkzv0
	NBn/kosPeVORHnuSQ4mTBdGIiKnEcJ7l22XY29dganDhpq/06Kox6uazuO41d1+q4r+evS7EwCi
	8m1i18ZlC9jFrBg76HPU6TOEzZv8SX/6caxfrs/MG6rub2lJuIhM8hhf8CW7ZKoQdyK3xe2H8Hr
	OsK70isLEI7YUv8PG9BiQaGBzFEvlb9tE/Jnf0YUNdm4fgmUrW8eJrwKnK02p1ldiDM/zppCOZZ
	4BSbhy9ib4nHJCPQ==
X-Received: by 2002:a05:6000:1847:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e0496ea9b4mr4932353f8f.27.1796818787039;
        Wed, 09 Dec 2026 04:19:47 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:46 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:06 +0000
Subject: [PATCH net-next 1/8] net: stmmac: reset priority when a VLAN flow
 is deleted
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-1-f3b1ba984b65@riscstar.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4772; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=WCIwqQvR9wdcNH6lTN7Rkf8imOStIj0E/sS1IE4Fy5M=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUcMQtgXdJLL+E7dDu4fuMvWkq1IWAbOE15mV
 etRQf3uwBSJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHDAAKCRB84yVdOfeI
 oVWOD/41I0j2FUFawPqvYMyD6Kk58KPvdIYT73r1abkShpvwo3ufFgHt4WnG5TkWA+5477c+Ck7
 w6HGZk4JUjigPliLAHgoSawm5DuCoApgZrqgY84JDbCaOKxR4HwUhVN5xjsMlm5QDimoLJOOu+O
 uefPUBEaM6E2kd0LKGZDY/FRlQppdTDgIZm5VEDWo6gSaEJopCbDS2It1++tJRTaK+PQA4IoaIg
 ThX2AF6Gpmqld7G5wX6sLsKw3LfVhuGVVWtDx2JLSqpqGaJr67yq8q7gbv6GRg2q43gsHHzn+p2
 y2YydPEM6yUWMKLL6EN5pG+QbDy3ZXjC9vevzLqgYD6VMs/N1wz3RDx2LWcsYlFslncO1D+wn71
 ICjyjc1IGdjpB0aA70DkxKDP4LJWGqxBcxY1c0waWXhS+ZdcNwVT+ESiS7+qqHseg+YluB7ChMN
 CGGOwTO/F3OKZTK/k9nq/x/TCv4XMI5CC1C7fQcC1Qj79nU6OXW7uTrw+KmXTQK8njK4uX4th6n
 TczIFbO3/bEQYv6vTF0YUfcpZ7cAnUXVi13EorTj9I3O4O1rsLqt/ang6JjByZRUjSuzMUXQfN0
 KimWG4t0etHk4R4aPNPg+e8CYxxo2Sik0V+L60QJm9Bk5EaYEE3P57TV80uu0OfLwtg5fKxYFBA
 upAL+wvcpbwRKSQ==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041957_964878_087B9582 
X-CRM114-Status: GOOD (  18.47  )
X-Spam-Score: -2.1 (--)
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

Currently, when a VLAN flow is deleted, tc_update_vlan_prio() rebuilds
the per-queue priority masks from the platform configuration and the
remaining filters, then reprograms the queues to the hardware. However,
if no fitlering is set up in the platform data, then this has no actual
effect on the filters programmed to the hardware because the hwif does
not offer any interface to deconfigure a priority (writing zero to a queue
is a nop).

To resolve this we must first extend stmmac_rx_queue_prio() to allow a
priority to be removed from *all* queues. With this in place we can update
tc_update_vlan_prio() to revert any unclaimed priorities back to the
reset state.

Fixes: edf10f5c2513 ("net: stmmac: rebuild VLAN priority steering when filters change")
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c   |  7 +++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c |  7 +++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.h          |  4 ++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c     | 12 ++++++++----
 4 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
index efbe2ec4c213f35b5b1f7516458c46f926863cc5..824d60040700f22a010ba80c6bf9b86fe9dfa628 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
@@ -122,6 +122,13 @@ static void dwmac4_rx_queue_priority(struct mac_device_info *hw,
 	ctrl2 &= ~clear_mask;
 	ctrl3 &= ~clear_mask;
 
+	if (queue == STMMAC_RX_QUEUE_NONE) {
+		/* Route the priorities to no queue at all */
+		writel(ctrl2, ioaddr + GMAC_RXQ_CTRL2);
+		writel(ctrl3, ioaddr + GMAC_RXQ_CTRL3);
+		return;
+	}
+
 	/* First assign new priorities to a queue, then
 	 * clear them from others queues
 	 */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf00282bd61d819828e3e45f64ed86..d87943ca40505b8e817e08d066b5eaa81baaf05c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -116,6 +116,13 @@ static void dwxgmac2_rx_queue_prio(struct mac_device_info *hw, u32 prio,
 	ctrl2 &= ~clear_mask;
 	ctrl3 &= ~clear_mask;
 
+	if (queue == STMMAC_RX_QUEUE_NONE) {
+		/* Route the priorities to no queue at all */
+		writel(ctrl2, ioaddr + XGMAC_RXQ_CTRL2);
+		writel(ctrl3, ioaddr + XGMAC_RXQ_CTRL3);
+		return;
+	}
+
 	/* First assign new priorities to a queue, then
 	 * clear them from others queues
 	 */
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6895ae21f91882f8670668631e1a8dd51fd71dbb..f2d3c54aa7a071d5745ef9ec999aa219087a1925 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -310,6 +310,10 @@ enum stmmac_lpi_mode {
 };
 
 /* Helpers to program the MAC core */
+
+/* Route the priorities to no RX queue at all */
+#define STMMAC_RX_QUEUE_NONE MTL_MAX_RX_QUEUES
+
 struct stmmac_ops {
 	/* Initialise any PCS instances */
 	int (*pcs_init)(struct stmmac_priv *priv);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
index 5df6ef1dd4389de7d8528e4ad3e9108aa88cadf1..1189d3132f4dc49c28206057628040f839eca90a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
@@ -686,6 +686,7 @@ static struct stmmac_rfs_entry *tc_find_rfs(struct stmmac_priv *priv,
 
 static void tc_update_vlan_prio(struct stmmac_priv *priv, u8 prio)
 {
+	u32 unclaimed = GENMASK(VLAN_PRIO_FULL_MASK, 0);
 	u8 prios[MTL_MAX_RX_QUEUES] = {};
 	struct stmmac_rfs_entry *entry;
 	unsigned int queue, i;
@@ -714,13 +715,16 @@ static void tc_update_vlan_prio(struct stmmac_priv *priv, u8 prio)
 		prios[entry->tc] |= entry->vlan_prio;
 	}
 
-	/* Install the new assignment before clearing the previous queue. */
+	/* Track unclaimed priorities */
 	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
-		if (prios[queue] & prio)
-			stmmac_rx_queue_prio(priv, priv->hw, prios[queue], queue);
+		unclaimed &= ~prios[queue];
+
+	/* Update the hardware */
 	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
-		if (!(prios[queue] & prio))
+		if (prios[queue] & prio)
 			stmmac_rx_queue_prio(priv, priv->hw, prios[queue], queue);
+	if (unclaimed & prio)
+		stmmac_rx_queue_prio(priv, priv->hw, unclaimed, STMMAC_RX_QUEUE_NONE);
 }
 
 static int tc_add_vlan_flow(struct stmmac_priv *priv,

-- 
2.47.3


