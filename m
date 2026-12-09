Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111AF606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NGgHAsb5;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HjZMLAzh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n6RVfV5ELnrK1qvLiUnwwi2sxDXgAe2omt/fxGVF63Q=; b=NGgHAsb5QGnGXm
	Uwi81N6/FcOYyAKfNOHtgjYGF6fQXO+YrVh7U+TRJOYgmqFnO7EiZx6K2dyqKrVo5CLcUGPfp2L/6
	iM/bGPE2ZPeYYqThw0kBz+cxgD33Qgb4o+x54m2OCbjUe270Ltcls8FMVPnAeB/rTBCZ05DWXTBjs
	aExn50aEHxrvnXjIOKixVgo7Fq7ZHRcEctZzLb89wqfHUJzgLsBRPS0BmBGSRxQiRfg6Qze0CuWtH
	4QqCmAtTBbdVeIoIxvbotE0dPtODE/2CsHZTh2j/qQvedkNUw5NIF7EM3uxCBGpfY9eduQLEEtDGm
	OwhmrKyUthHb6IcHoTBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeU-0000000By9S-21B1;
	Wed, 09 Dec 2026 12:20:06 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeL-0000000By2r-2oUI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:20:03 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-498f5fa5103so436890f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818791; x=1797423591; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6RVfV5ELnrK1qvLiUnwwi2sxDXgAe2omt/fxGVF63Q=;
        b=HjZMLAzhr4HUE1FH49bi48ABp9p5ZVJ/JxqmhLPTmBL4bbdTrWtYsOQyMNngxz8GXG
         Y6FukMWH4mjNDC8r37p96naf6HKmZcsZHKx5LZVHAP10IYwxBfJ3EGXmAsAPBt1CjYhT
         TNWR1yBgYyEXxKEz7sHfYpVsgqiQ54YRqdMFGddEEUJ2KjSKBALqBcIbaCWCn19xa+7w
         4CmbnJB/y5GwnwDzUY3qj96PQASxNYx10OiH8jlvAY9nzvZT/jBauhtZ5cVvKGDZnh98
         JpxiUZC4AJgmYbD+BAO5fkuwL5ReeuqMeL+YhjxN+P8/+CwkQZFzUFMx7VV8fcGXBvAh
         jBLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818791; x=1797423591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6RVfV5ELnrK1qvLiUnwwi2sxDXgAe2omt/fxGVF63Q=;
        b=uwMCEFuRskUlJPLdhGx0dSW45szcwGd2Efsy/W57Jd/Q4C7jWUKgMiS+BbVotbbxf1
         BtCLCxr8u7BBKLig42qLN4L8/dqBfdW+xbr/pZiGiYndZbHrUdjO8oLOao+MkoOQu5ec
         ocKFFVkehh/LHLNqK4BJm7zHatCGqrWDADd0CzR2ik+krkjL/bx46aaNcB8M5gzi+8xE
         Nrk4b7+fHGQzPOll7+H2Q/3DLQ8I5P/gc7fmJcRjJ2pT6Wu3nwqhoCBJM95eq9IlYFxc
         oKtN+RsTdiGODwB/5e7YB5z0oeCB6JLDaWRxGJUFLt1fSjwndgHsO4ozPp0vkgnmsl4/
         OcBg==
X-Forwarded-Encrypted: i=1; AL+hErH+7IaDHmKD/mdCYDChejG6por+TczToXewqMFvOfZdreLhDBibfhG51IYN7ezZ7jvS2aKzRCP2Xt4xNgMKmY58@lists.infradead.org
X-Gm-Message-State: AB4q+uHcDnlI79jMlA4B/tc1tNyEM97y7COCwq9NY4tFZ+gNd/ZBAkTJ
	cihWaW3bVp1mD3pUH/fkzLtd2SlvjCWkN6NsWRc9/ygbGH4Dbit6s1RN69fXfcQOp68=
X-Gm-Gg: AZFdTZdFDk4qCzIGTHNK9qtl424LiyqILqiXlaTFbJXVQ20XZxZgktQdDBTWjW7iwrm
	H7qnfxR1Y/HzHhL3q80xACk3ufQluvFJ0Hi0+aRyIwpdGv9RxF0aKKHwst8P4wLiOeQYGrPJuBR
	8qCCO37mqeRgzVuIMdkANNgdba4ZoJtfS0i+xwhmxHY9MZxTjgKUIVdWYiWmh3wxP4p4kog19G/
	t19Ye6nry5xjHi2CvCuvYV31DfIJF0KeXlpttwbtkEmkQ/iEwfMqGRISs8OMnQ4ov28KUwTWoM+
	fpJXm4R9xGxsO+zMVTssxlEAGkdskdryT2sqsSHhqe+sb9mTqFclyNN34IEUn81KIsopIFWuJrM
	+ySJqos/tfhHvONhpfkP0I9ZUhS54cUD0ZyUYOzaoYVFrXbiGCvXPWPcBlJiJykVle2gN+RUxoh
	1Va+lbNk+LEvxekwSRcJQcjdk4NZ9+i1CpTFnmnUGAo0saMtu+l5ag46Zdnc90XTu/0u9T8X+wE
	FtGC2S/nOG0EMsaU0QNbCaNCcYfB/Foo0Hyoxq3xgXwtADPcKz6j9Y52DtAk618RqV5LIqSvKl4
	cAbAUupaGDY9eCh+mAaNsaJqwqTXIOm8XlkzwJNe4XvLNZUTjT6gdLjp6ZXKmzZpsZ4nP6JUTbC
	S8WuYDrQ1FxGFNOEOJerZrFzIVlkrUyZoSXS/k7vCDMekaEtlnjTqeap9wVUgcWwcKqCSAAl0dK
	IwyJ/4pfvxRe4Aqw==
X-Received: by 2002:a05:6000:1887:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4e0484b875dmr5133762f8f.35.1796818790932;
        Wed, 09 Dec 2026 04:19:50 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:50 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:09 +0000
Subject: [PATCH net-next 4/8] net: stmmac: add strict priority dcbnl
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-4-f3b1ba984b65@riscstar.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16739; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=Rc332QhWz9a7QGlDsLquUjaD8g+s9OJuQf8n2uWq5yI=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUcrBU2PtL8+fUwVBc2loY8Uqenr9woeECitO
 UR/3+EhgsCJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHKwAKCRB84yVdOfeI
 oWXBD/4lHxWhi6NEB8VQZ7yZs0Xy0ZwiU66iO8IXDgaYeWTgwwdj6wZeFYx+8NPcN6HLB78aT2B
 FIENJlcJpbSp0nLrua24Vm1c8emHpxHCKLp+v6HOV89uuwip1Irs1puA9dSvGlAKoxaebtVJsQ+
 lYtICjqX7ZXdARL9RRl5E+/NBa2bLwqC2YPcEfvgMcJdQ84Zn0ew0g80dJ+Lqn9QgRuGfvfA45m
 hYrjVfR5H7X2NVI4z5DbIJvT6KO2ahO5Bh647TqRHXsr/pSEza2DOxRZ2juW6wdoUaGPMWXxObl
 iqhfb7TEv+kBdVoKHjhnBStP2lInfQR3rUcxnVg6DWiMkX3/4ubkrxGj59Z/SCkoYi5a3DEwzmY
 vhlbdhqdzipf5fIJhceZhkwPs6XM7wbZDsIpeNVQamR4S7m5QwTsgq+WiDf5goPGdxljzkAF/xf
 uffhvDd47vKstC9ZLC2NdjCSfBkJT0tt/nnwXCJh2mMItDthR0ucGBOZEuC9sbsQ/DE0VL/yCsY
 qSFMT3OQZGHtZzewfzKCs2t42LAtIT4i9nHO0yclYL5Zy2461dXBBYUF5R+U48DJviX8jN0AvaP
 KB0JcErW+CpWrY4tkL3sb7qcj6/ekWbksT5QFQUsUEvVbEpGUtobQBFbdiV2Tm8I84YFqb9ADM+
 L828ggADetDI/ng==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_041957_980570_A3B5F019 
X-CRM114-Status: GOOD (  31.86  )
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

Provide an initial implementation of dcbnl ops.

Since there are now three sources of configuration (platform data,
dcbnl and qdiscs) we need to take care in allowing these to coexist.

This is largely taken care of by copying the ieee_ets structure into
priv->dcbnl_settings and introducing stmmac_dcb_ets_configured() to
check whether the structure is valid.

Then "all we have to do" is find the places where settings are taken
from the platform data and modify them to check dcbnl_settings as well.
Where possible this has been done by adding helper functions so we can
avoid repeating ourselves when setting things up.

The other thing we have to do is make sure the new code can coexist
with offloaded qdiscs. In particular whilst qdiscs can be added and
removed by userspace, the dcbnl::ieee_setets() is a directive to move
to a new state without any natural way to undo things.

The primary way to avoid problems is to forbid calls ieee_setets() when
there are offloaded qdiscs. That's because it would be unclear who should
"win" when settings conflict. However we do allow the opposite: we allow
qdisc offloads to be applied whilst dnbnl_settings are configured. In
other words we define the removable qdisc to always win. The checks to
forbid ieee_setets() when there is a qdisc offloaded ensures the world
cannot change underneath it.

The only other significant detail was how to handle changes to the
number of queues (c.f. stmmac_reinit_queues()). This also could lead
to confusion, especially when reducing the queue count. We adopt
a simple strategy of treating changes to the number of channels as a
revert to platform data defaults, avoiding any conflict with the
dcbnl settings.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/Makefile      |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  19 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c  | 201 ++++++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |  88 ++++++++--
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c   |  22 +--
 5 files changed, 298 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/Makefile b/drivers/net/ethernet/stmicro/stmmac/Makefile
index b16a456b730ec1f4cbd7aba59e5209b2a0b2b5c1..5f0577b7c19090cf90ded4b4144a981812b2ce8c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Makefile
+++ b/drivers/net/ethernet/stmicro/stmmac/Makefile
@@ -9,6 +9,8 @@ stmmac-objs:= stmmac_main.o stmmac_ethtool.o stmmac_mdio.o ring_mode.o	\
 	      stmmac_xdp.o stmmac_est.o stmmac_fpe.o stmmac_vlan.o \
 	      stmmac_pcs.o $(stmmac-y)
 
+stmmac-$(CONFIG_DCB) += stmmac_dcb.o
+
 stmmac-$(CONFIG_STMMAC_SELFTESTS) += stmmac_selftests.o
 
 # Ordering matters. Generic driver must be last.
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index 74949f34c2ab51ef005699cb4ada733071341353..c04076930270905dd1408f5a1f96453a842d8075 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -12,6 +12,7 @@
 #define STMMAC_RESOURCE_NAME   "stmmaceth"
 
 #include <linux/clk.h>
+#include <linux/dcbnl.h>
 #include <linux/hrtimer.h>
 #include <linux/if_vlan.h>
 #include <linux/list.h>
@@ -312,6 +313,7 @@ struct stmmac_priv {
 		u32 num_tx_queues;
 		u8 algo;
 	} xmit_qdisc;
+	struct ieee_ets dcbnl_settings;
 
 	struct dma_features dma_cap;
 	struct stmmac_counters mmc;
@@ -448,6 +450,23 @@ static inline bool stmmac_xdp_is_enabled(struct stmmac_priv *priv)
 
 void stmmac_configure_cbs(struct stmmac_priv *priv);
 void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio);
+void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv);
+#ifdef CONFIG_DCB
+void stmmac_dcb_register(struct stmmac_priv *priv);
+void stmmac_dcb_update_netdev(struct stmmac_priv *priv);
+u8 stmmac_dcb_num_tc(const u8 *prio_tc);
+void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc);
+bool stmmac_dcb_ets_configured(const u8 *prio_tc);
+int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue);
+#else
+static inline void stmmac_dcb_register(struct stmmac_priv *priv) { }
+static inline void stmmac_dcb_update_netdev(struct stmmac_priv *priv) { }
+static inline u8 stmmac_dcb_num_tc(const u8 *prio_tc) { return 0; }
+static inline void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc) { }
+static inline bool stmmac_dcb_ets_configured(const u8 *prio_tc) { return false; }
+static inline int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv,
+					    unsigned int queue) { return -1; }
+#endif
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_disable_tx_queue(struct stmmac_priv *priv, u32 queue);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
new file mode 100644
index 0000000000000000000000000000000000000000..24d6d7e8cb544a21b522f662b0d0fcd561d6a1f5
--- /dev/null
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -0,0 +1,201 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * stmmac DCB Handling - the 802.1Qaz ETS default settings
+ */
+
+#include <linux/dcbnl.h>
+#include <net/dcbnl.h>
+
+#include "stmmac.h"
+
+u8 stmmac_dcb_num_tc(const u8 *prio_tc)
+{
+	u8 max_prio = 0;
+	int i;
+
+	if (!stmmac_dcb_ets_configured(prio_tc))
+		return 0;
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++)
+		max_prio = max(max_prio, prio_tc[i]);
+
+	return 1 + max_prio;
+}
+
+/* An unconfigured ETS layout marks every priority as unmapped */
+void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc)
+{
+	memset(prio_tc, 0xff, IEEE_8021QAZ_MAX_TCS);
+}
+
+/* The ETS layout is only usable once every priority maps to a TC */
+bool stmmac_dcb_ets_configured(const u8 *prio_tc)
+{
+	int i;
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++)
+		if (prio_tc[i] >= IEEE_8021QAZ_MAX_TCS)
+			return false;
+
+	return true;
+}
+
+/* Look up the priority mask for a TX queue; returns a negative value
+ * when the ETS layout is not in use
+ */
+int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue)
+{
+	const u8 *prio_tc = priv->dcbnl_settings.prio_tc;
+	int prio = 0;
+	int p;
+
+	if (!stmmac_dcb_ets_configured(prio_tc))
+		return -1;
+
+	if (stmmac_dcb_num_tc(prio_tc) == 1) {
+		/* single TC can span all queues */
+		return 0xff;
+	}
+
+	for (p = 0; p < IEEE_8021QAZ_MAX_TCS; p++)
+		if (prio_tc[p] == queue)
+			prio |= BIT(p);
+
+	return prio;
+}
+
+void stmmac_dcb_update_netdev(struct stmmac_priv *priv)
+{
+	struct net_device *ndev = priv->dev;
+	u8 num_tc;
+	int i;
+
+	if (!stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
+		return;
+
+	num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
+
+	netdev_set_num_tc(ndev, num_tc);
+
+	if (num_tc == 1) {
+		/* the trivial default settings: the single TC spans all queues */
+		netdev_set_tc_queue(ndev, 0, priv->plat->tx_queues_to_use, 0);
+	} else {
+		for (i = 0; i < num_tc; i++)
+			netdev_set_tc_queue(ndev, i, 1, i);
+	}
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++)
+		netdev_set_prio_tc_map(ndev, i,
+				       priv->dcbnl_settings.prio_tc[i]);
+}
+
+static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
+{
+	struct stmmac_priv *priv = netdev_priv(ndev);
+	unsigned int old_real_num_tx_queues;
+	struct ieee_ets old_settings;
+	int old_num_tc;
+	int num_tc;
+	int err;
+	int i;
+
+	/* Refuse setets if there is an active qdisc */
+	if (priv->xmit_qdisc.enabled || (priv->est && priv->est->enable))
+		return -EBUSY;
+
+	/* Refuse setets if the platform data included AVB queues (there is
+	 * no logic in this function to support peaceful co-existence)
+	 */
+	for (i = 0; i < priv->plat->tx_queues_to_use; i++)
+		if (priv->plat->tx_queues_cfg[i].mode_to_use != MTL_QUEUE_DCB)
+			return -EOPNOTSUPP;
+	for (i = 0; i < priv->plat->rx_queues_to_use; i++)
+		if (priv->plat->rx_queues_cfg[i].mode_to_use != MTL_QUEUE_DCB)
+			return -EOPNOTSUPP;
+
+	/* Every priority must map to a traffic class */
+	if (!stmmac_dcb_ets_configured(ets->prio_tc))
+		return -EINVAL;
+
+	num_tc = stmmac_dcb_num_tc(ets->prio_tc);
+
+	if (num_tc > min(priv->plat->tx_queues_to_use,
+			 priv->plat->rx_queues_to_use))
+		return -EINVAL;
+
+	/* For now, only strict prioritization is supported */
+	for (i = 0; i < num_tc; i++)
+		if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_STRICT)
+			return -EOPNOTSUPP;
+
+	/* Save the previous configuration for the unwind */
+	old_settings = priv->dcbnl_settings;
+	old_num_tc = netdev_get_num_tc(ndev);
+	old_real_num_tx_queues = ndev->real_num_tx_queues;
+
+	priv->dcbnl_settings = *ets;
+
+	err = netdev_set_num_tc(ndev, num_tc);
+	if (err)
+		goto err_unwind;
+
+	stmmac_dcb_update_netdev(priv);
+
+	err = netif_set_real_num_tx_queues(ndev,
+					   priv->plat->tx_queues_to_use);
+	if (err)
+		goto err_unwind;
+
+	stmmac_mac_reinit_tx_queues_prio(priv);
+	stmmac_mac_config_rx_queues_prio(priv, -1);
+	stmmac_fpe_map_preemption_class(priv, ndev, NULL, 0);
+
+	return 0;
+
+err_unwind:
+	priv->dcbnl_settings = old_settings;
+	netdev_set_num_tc(ndev, old_num_tc);
+	stmmac_dcb_update_netdev(priv);
+
+	return err;
+}
+
+static int stmmac_ieee_getets(struct net_device *ndev, struct ieee_ets *ets)
+{
+	struct stmmac_priv *priv = netdev_priv(ndev);
+	u8 num_tc;
+	int i;
+
+	/* The capacity is the constant TC capacity, not state */
+	ets->ets_cap = min_t(u8, priv->plat->tx_queues_to_use,
+			     priv->plat->rx_queues_to_use);
+
+	memset(ets->tc_tsa, 0, sizeof(ets->tc_tsa));
+	memset(ets->tc_tx_bw, 0, sizeof(ets->tc_tx_bw));
+	memset(ets->prio_tc, 0, sizeof(ets->prio_tc));
+
+	if (!stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
+		return 0;
+
+	num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++) {
+		if (i < num_tc)
+			ets->tc_tsa[i] = priv->dcbnl_settings.tc_tsa[i];
+		ets->prio_tc[i] = priv->dcbnl_settings.prio_tc[i];
+	}
+
+	return 0;
+}
+
+static const struct dcbnl_rtnl_ops stmmac_dcbnl_ops = {
+	.ieee_setets = stmmac_ieee_setets,
+	.ieee_getets = stmmac_ieee_getets,
+};
+
+void stmmac_dcb_register(struct stmmac_priv *priv)
+{
+	if (priv->dma_cap.dcben)
+		priv->dev->dcbnl_ops = &stmmac_dcbnl_ops;
+}
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 7b5f393c0e7948f9c803fe35a74d8f0e39ce65d2..7e92283a87e78029c9a6d92bee2abb47c5a118e9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3599,14 +3599,23 @@ void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio_mask)
 	u8 prios[MTL_MAX_RX_QUEUES] = {};
 	unsigned int queue, i;
 
-	/* Restore platform assignments with the same precedence as setup. */
+	/* Restore platform assignments to either platform data defaults or
+	 * to the dcbnl_settings.
+	 */
 	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++) {
-		if (!priv->plat->rx_queues_cfg[queue].use_prio)
-			continue;
+		if (!stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc)) {
+			if (!priv->plat->rx_queues_cfg[queue].use_prio)
+				continue;
+
+			prios[queue] = priv->dcbnl_settings.prio_tc[queue];
+			for (i = 0; i < queue; i++)
+				prios[i] &= ~prios[queue];
+		} else {
+			for (i = 0; i < IEEE_8021Q_MAX_PRIORITIES; i++)
+				if (priv->dcbnl_settings.prio_tc[i] == queue)
+					prios[queue] |= BIT(i);
+		}
 
-		prios[queue] = priv->plat->rx_queues_cfg[queue].prio;
-		for (i = 0; i < queue; i++)
-			prios[i] &= ~prios[queue];
 	}
 
 	/* Apply any vlan flow priorities */
@@ -3638,6 +3647,52 @@ static void stmmac_mac_config_tx_queues_prio(struct stmmac_priv *priv)
 				     priv->xmit_qdisc.prio[i], i);
 }
 
+/**
+ *  stmmac_mac_init_tx_queues_prio - Select the TX default settings
+ *  @priv: driver private structure
+ *  Description: Select the TX queue priority masks and the MTL TX
+ *  scheduling algorithm from the platform and dcbnl settings.
+ */
+static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
+{
+	u32 tx_sched_algorithm;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(priv->plat->tx_queues_cfg); i++) {
+		int prio = stmmac_dcb_lookup_tx_prio(priv, i);
+
+		if (prio < 0)
+			prio = priv->plat->tx_queues_cfg[i].use_prio ?
+				       priv->plat->tx_queues_cfg[i].prio : 0;
+
+		priv->xmit_qdisc.prio[i] = prio;
+	}
+
+	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
+		tx_sched_algorithm = MTL_TX_ALGORITHM_SP;
+	else
+		tx_sched_algorithm = priv->plat->tx_sched_algorithm;
+
+	priv->xmit_qdisc.algo = tx_sched_algorithm;
+}
+
+/**
+ *  stmmac_mac_reinit_tx_queues_prio - Program the TX default settings
+ *  @priv: driver private structure
+ *  Description: As stmmac_mac_init_tx_queues_prio() but update the
+ *  hardware immediately.
+ */
+void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv)
+{
+	stmmac_mac_init_tx_queues_prio(priv);
+
+	stmmac_mac_config_tx_queues_prio(priv);
+	stmmac_prog_mtl_tx_algorithms(priv, priv->hw, priv->xmit_qdisc.algo);
+
+	/* Re-configure AVB queues if necessary */
+	stmmac_configure_cbs(priv);
+}
+
 /**
  *  stmmac_mac_config_rx_queues_routing - Configure RX Queue Routing
  *  @priv: driver private structure
@@ -7927,6 +7982,15 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt)
 
 	stmmac_napi_del(dev);
 
+	/* Changing the number of queues may invalidate any configuration
+	 * establishing using the dcbnl interface. Let's treat a change in
+	 * queue count as an implicit return to the platform data defaults.
+	 */
+	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc)) {
+		stmmac_dcb_invalidate_prio_tc(priv->dcbnl_settings.prio_tc);
+		stmmac_mac_init_tx_queues_prio(priv);
+	}
+
 	priv->plat->rx_queues_to_use = rx_cnt;
 	priv->plat->tx_queues_to_use = tx_cnt;
 	if (!priv->xmit_qdisc.enabled)
@@ -8168,14 +8232,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	priv->wol_irq = res->wol_irq;
 	priv->sfty_irq = res->sfty_irq;
 
-	/* Default xmit qdisc configuration */
-	for (i = 0; i < ARRAY_SIZE(priv->plat->tx_queues_cfg); i++) {
-		if (!priv->plat->tx_queues_cfg[i].use_prio)
-			continue;
-
-		priv->xmit_qdisc.prio[i] = priv->plat->tx_queues_cfg[i].prio;
-	}
-	priv->xmit_qdisc.algo = priv->plat->tx_sched_algorithm;
+	stmmac_dcb_invalidate_prio_tc(priv->dcbnl_settings.prio_tc);
+	stmmac_mac_init_tx_queues_prio(priv);
 
 	if (priv->plat->flags & STMMAC_FLAG_MULTI_MSI_EN) {
 		ret = stmmac_msi_init(priv, res);
@@ -8236,6 +8294,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	if (ret)
 		goto error_hw_init;
 
+	stmmac_dcb_register(priv);
+
 	/* Only DWMAC core version 5.20 onwards supports HW descriptor prefetch.
 	 */
 	if (priv->synopsys_id < DWMAC_CORE_5_20)
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
index d498488bc87989e33c82ced329a1958daef6c468..a9f525b209be41273d988f7e683453131fa52a86 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
@@ -1316,26 +1316,7 @@ static int stmmac_reset_tc_mqprio(struct net_device *ndev,
 	struct stmmac_priv *priv = netdev_priv(ndev);
 
 	if (priv->xmit_qdisc.prio_offload) {
-		int i;
-
-		for (i = 0; i < ARRAY_SIZE(priv->plat->tx_queues_cfg); i++) {
-			u32 prio;
-
-			if (priv->plat->tx_queues_cfg[i].use_prio)
-				prio = priv->plat->tx_queues_cfg[i].prio;
-			else
-				prio = 0;
-
-			priv->xmit_qdisc.prio[i] = prio;
-			if (i < priv->plat->tx_queues_to_use)
-				stmmac_tx_queue_prio(priv, priv->hw, prio, i);
-		}
-
-		stmmac_prog_mtl_tx_algorithms(priv, priv->hw,
-					      priv->plat->tx_sched_algorithm);
-		/* Re-configure AVB queues if necessary */
-		stmmac_configure_cbs(priv);
-		priv->xmit_qdisc.algo = priv->plat->tx_sched_algorithm;
+		stmmac_mac_reinit_tx_queues_prio(priv);
 		priv->xmit_qdisc.prio_offload = false;
 	}
 
@@ -1344,6 +1325,7 @@ static int stmmac_reset_tc_mqprio(struct net_device *ndev,
 
 	netdev_reset_tc(ndev);
 	netif_set_real_num_tx_queues(ndev, priv->plat->tx_queues_to_use);
+	stmmac_dcb_update_netdev(priv);
 
 	return stmmac_fpe_map_preemption_class(priv, ndev, extack, 0);
 }

-- 
2.47.3


