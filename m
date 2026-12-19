Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9F1606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vGtQDsO8;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=OthzPRRj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NV5OQO7HbHSYwmWQKUwDz0ZE+uHFNAUW0NTcCPuuprY=; b=vGtQDsO8IpAsZW
	OjvFgMDS+LYiXkP9a8Tqd9WgA4FXRN6mV3VYog8bMrzUL8sJdpePZrvyENHcPnxMNoDeUYBO5ROTm
	ELzUX1NTrsddum0dZ2rsyT95g5zZUG3FBHR4/2jGTvRMgdFsCiFIJh6r9AO8CvLYmGPL2ozlRdhJf
	hHaW8Tn4p/QM1yIYKXvpGzfW9vK6R5XpdtZxPp/fbb0jcSqb9SKAI3oZ47Jxlcdznq8B4wyWzrNs/
	vd96ziWnlvj9G8Ac3N0Vo76eYfdNjp+38gsoYuFfPKlJxaHBq8bzj6I5TFRPy/hXi22zCY5Jjj4CA
	ENEzxoN8w1CA7DxcMHxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesgW-00000004gx9-32KS;
	Sat, 19 Dec 2026 11:33:08 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesgD-00000004gnA-2tI0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:32:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680087;
	bh=NV5OQO7HbHSYwmWQKUwDz0ZE+uHFNAUW0NTcCPuuprY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OthzPRRjIA2RWVEselLxPiianfcUhHF2PjOf5uymkMPDFa9+eMgRjZMEEwh93A6DQ
	 qNxm6/0/48ylK46uV6D1G9GM6ZuFBtg7CSmiNfm45r0euTq4A+y59wi/PF5TgLl7I/
	 eHVhEjOddpAhTDIobM/Ze3DFxeK1TG/J/ZnGdaNmK7UTSZh5R0tbw7RnBxlQJ9uYm1
	 7pevJGi7M81giBHhqArm4muD3PgfvuAvA/smms19jd1m0A8AgVVNKvxJK7WFKXtnr1
	 zyLTNzYY7WGsN8Pcyf8GaVt48kI4ywEilfZdnBDnCkVCG1jxON42TvaZ4lnZgJtj3p
	 snXEhNEJUD03A==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 11/15] dmaengine: arm-dma350: Configure peripheral transfers
Date: Sat, 19 Dec 2026 19:31:08 +0800
Message-ID: <20261219113112.2900649-12-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033250_105425_323F10CA 
X-CRM114-Status: GOOD (  16.06  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Store peripheral configuration in the channel and report per-channel
width, burst and logical SG limits. Select only registered channels with
trigger support for an OF peripheral request.

Provide per-descriptor configuration and peripheral-mapping bookkeeping
for subsequent slave preparation support. Reject peripheral-controlled
transfer lengths rather than claiming residue semantics for an early
LAST event.

Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 130 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index ed8272be8615a3b398009e2b9ecc11501db0aa6b..4585259f4e97b69041d72c1e1d689c57848ccc1d 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -12,9 +12,13 @@
 #include <linux/dmapool.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_dma.h>
+#include <linux/overflow.h>
 #include <linux/platform_device.h>
+#include <linux/scatterlist.h>
 #include <linux/slab.h>
 
 #include "dmaengine.h"
@@ -221,6 +225,10 @@ struct d350_desc {
 		u32 command[16];
 		struct d350_slave_cmd slave;
 	};
+	enum dma_transfer_direction direction;
+	struct dma_slave_config config;
+	dma_addr_t dev_addr;
+	bool mapped;
 	size_t ncmds;
 	size_t bytes;
 	u8 tsz;
@@ -235,11 +243,14 @@ struct d350_chan {
 	enum dma_status status;
 	dma_cookie_t cookie;
 	u32 residue;
+	u32 req;
 	u8 tsz;
 	bool has_trig;
 	bool has_wrap;
 	bool coherent;
 	struct dma_pool *cmd_pool;
+	struct dma_slave_config config;
+	bool configured;
 };
 
 struct d350 {
@@ -317,15 +328,117 @@ static struct d350_desc *d350_alloc_desc(struct d350_chan *dch,
 	return NULL;
 }
 
+static void d350_unmap_peripheral(struct d350_chan *dch,
+				  struct d350_desc *desc)
+{
+	bool tx = desc->direction == DMA_MEM_TO_DEV;
+	enum dma_slave_buswidth width;
+
+	if (!desc->mapped)
+		return;
+
+	width = tx ? desc->config.dst_addr_width : desc->config.src_addr_width;
+	dma_unmap_resource(dch->vc.chan.device->dev, desc->dev_addr, width,
+			   tx ? DMA_FROM_DEVICE : DMA_TO_DEVICE, 0);
+	desc->mapped = false;
+}
+
 static void d350_desc_free(struct virt_dma_desc *vd)
 {
 	struct d350_desc *desc = to_d350_desc(vd);
 	struct d350_chan *dch = to_d350_chan(vd->tx.chan);
 
+	d350_unmap_peripheral(dch, desc);
 	d350_free_cmds(dch, desc);
 	kfree(desc);
 }
 
+static bool d350_slave_supported(struct d350_chan *dch)
+{
+	return dch->has_trig && d350_chan_to_dmac(dch)->nreq > 0;
+}
+
+static u32 d350_chan_widths(struct d350_chan *dch)
+{
+	struct dma_device *dma = dch->vc.chan.device;
+	u32 widths = dma->src_addr_widths | dma->dst_addr_widths;
+
+	return widths & GENMASK(min_t(unsigned int, BIT(dch->tsz),
+				     BITS_PER_TYPE(widths) - 1), 1);
+}
+
+static void d350_device_caps(struct dma_chan *chan, struct dma_slave_caps *caps)
+{
+	struct d350_chan *dch = to_d350_chan(chan);
+	u32 widths = d350_chan_widths(dch);
+
+	caps->src_addr_widths &= widths;
+	caps->dst_addr_widths &= widths;
+	caps->min_burst = 1;
+	caps->max_burst = FIELD_MAX(CH_CFG_MAXBURSTLEN) + 1;
+	caps->max_sg_burst = D350_MAX_CMDS;
+	if (!d350_slave_supported(dch))
+		caps->directions &= ~(BIT(DMA_MEM_TO_DEV) | BIT(DMA_DEV_TO_MEM));
+}
+
+static int d350_device_config(struct dma_chan *chan,
+			      struct dma_slave_config *config)
+{
+	struct d350_chan *dch = to_d350_chan(chan);
+
+	if (!d350_slave_supported(dch))
+		return -EOPNOTSUPP;
+	if (config->peripheral_size || config->device_fc)
+		return -EOPNOTSUPP;
+
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
+	/* The prep callback, not config.direction, selects the endpoint. */
+	dch->config = *config;
+	dch->configured = true;
+
+	return 0;
+}
+
+static struct dma_chan *d350_of_xlate(struct of_phandle_args *dma_spec,
+				      struct of_dma *ofdma)
+{
+	struct d350 *dmac = ofdma->of_dma_data;
+	struct d350_chan *dch;
+	struct dma_chan *chan;
+	struct dma_chan *candidate;
+	u32 req;
+
+	if (dma_spec->args_count != 1) {
+		dev_err(dmac->dma.dev, "dma phandle must have one argument\n");
+		return NULL;
+	}
+
+	req = dma_spec->args[0];
+	if (req >= dmac->nreq) {
+		dev_err(dmac->dma.dev, "invalid DMA request %u, have %d\n",
+			req, dmac->nreq);
+		return NULL;
+	}
+
+	/* Only registered channels are eligible, including with a channel mask. */
+	list_for_each_entry(candidate, &dmac->dma.channels, device_node) {
+		dch = to_d350_chan(candidate);
+		if (!dch->has_trig)
+			continue;
+
+		chan = dma_get_slave_channel(candidate);
+		if (chan) {
+			dch->req = req;
+			return chan;
+		}
+	}
+
+	dev_err(dmac->dma.dev, "no free channel with trigger support\n");
+
+	return NULL;
+}
+
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 		dma_addr_t dest, dma_addr_t src, size_t len, unsigned long flags)
 {
@@ -695,6 +808,11 @@ static void d350_free_chan_resources(struct dma_chan *chan)
 	free_irq(dch->irq, dch);
 	vchan_synchronize(&dch->vc);
 	vchan_free_chan_resources(&dch->vc);
+
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		dch->req = U32_MAX;
+		dch->configured = false;
+	}
 }
 
 static int d350_probe(struct platform_device *pdev)
@@ -756,6 +874,8 @@ static int d350_probe(struct platform_device *pdev)
 	dmac->dma.device_synchronize = d350_synchronize;
 	dmac->dma.device_tx_status = d350_tx_status;
 	dmac->dma.device_issue_pending = d350_issue_pending;
+	dmac->dma.device_config = d350_device_config;
+	dmac->dma.device_caps = d350_device_caps;
 	INIT_LIST_HEAD(&dmac->dma.channels);
 
 	reg = readl_relaxed(base + DMANSECCTRL + NSEC_CTRL);
@@ -795,6 +915,8 @@ static int d350_probe(struct platform_device *pdev)
 		writel_relaxed(reg, dch->base + CH_LINKATTR);
 
 		dch->coherent = coherent;
+		/* Request line 0 is valid, so it cannot mean unconfigured. */
+		dch->req = U32_MAX;
 		dch->cmd_pool = dmam_pool_create("dma350-cmd", dev,
 						 sizeof(struct d350_slave_cmd),
 						 SMP_CACHE_BYTES, 0);
@@ -816,6 +938,14 @@ static int d350_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
 
+	if (dev->of_node) {
+		ret = devm_of_dma_controller_register(dev, dev->of_node,
+						      d350_of_xlate, dmac);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "Failed to register OF DMA controller\n");
+	}
+
 	return 0;
 }
 
-- 
2.54.0


