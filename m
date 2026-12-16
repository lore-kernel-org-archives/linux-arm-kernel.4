Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA99606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Poggqxa5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z954Kk0o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=; b=Poggqxa5RSKYJ8
	uv/FfwGjS1fWQWmQrClRSqbqjJ7lIZKAZtF+H8NVKf9GJOzcSHPeREZeF+pEDTbJYm1z4RPc5pcfH
	32nUMIHs+XPz55I75zP8T0JQ8Fc0v/Mb75v9LprOFhtNyOFOo+U7gRNnac6soeXVTzgrCntpLVrlm
	9kOQi4QxplDRKSh7ZJrddhZBlukzRu1+B719JynRUeMxLA4mxj8rbIx5Fb+gpN8vNQ29R5Sn1iGHC
	A2ckHVMBsBAOLKm9vHN/Ty+4n/RU5TAIiU4fgtC6JCSMDc2tzgFGeILXrw/krXfQZ3qxPJbFgn7F+
	17dM8+kSpc1ao6WT8kCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhN-0000000CFxG-0PoX;
	Wed, 16 Dec 2026 03:29:01 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhJ-0000000CFvi-0MF0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:28:58 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so704251b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391736; x=1797996536; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=;
        b=Z954Kk0oRl8CgmUJZVl4BPRsmJtKVA/yPxd1ZYgkx7ht+zQ/pIoeqwVLrlpcn6i7Su
         GmEHXfKTa+JA4JdEZsLr9Ek6DO+N/sZzs/q/sFSgMRPVQg7Vg8uSR/W2iGnwuh2MF955
         DGkHm9IclSQW/lBT5HBR2DaNDtNGC1L7PgZR5dor8cSo+Nn5ZNvsY9Bi8/uHgagBeYYj
         xO5Nfj13fSGDopNgi+SMxuFZPYiXghYcvm2HKNU4z/wHcDpodsjcRuWhs3CdpSoxRs15
         hXa+Eht3clF3ym31cHvO/3gwz3CMahCzYZUR+VnqVYZomT8EYioJAc8NS9nLZBStDAlJ
         Snrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391736; x=1797996536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5yOYGW6RTt/GnfeESe7fCc/VX6XM0i6DZys6UAie7AQ=;
        b=DH3NuBv13ZPBGNn7uSZTaLF5GLn02dNQpyBtPvVjg+M2pj98rX50dfqkYnngneIY7D
         RndqbpOk1iWZbgWKR1fglbLAgXl7AojOknMtp9SPi0jZ9WEeid9nLbRNzWXaDkVoi3XQ
         3x+qOj5R2FjLfOIfo1Zs0MIspCDVOKApnN3urLG2MPkmJLWwOy56Pen0tzyvRoSUzm/e
         u90WPpcE/lXq/CD4j2RmovPrxpQi5vVHIL01IIlH7dGfEOmdJ7bB23Gw0UjOkPoU83AF
         pfTusp33psuZRO1hFW022n9KGnw6cm1sCYW8AqITYV5LY5eON2DwLXzsWJhuIFoc/nSU
         L0jw==
X-Forwarded-Encrypted: i=1; AL+hErHEQ6LuigAJJMmkEguwwQ5f5euRDs9/Cf784mQBQu+2Ow//T7Y4Lw7MxLV+9suzPspbXX4UIhBiAEVJBloFUMjQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHitKpnV+LeeIdyKNFu0WUg46Om+VzUqAwORhyoJbnLEYWKAWvn
	mf5JbnEaebpQLByuCugAiD87oL9yc8Td2uHh8jFZ8pWvqvCAuq3G2J8K
X-Gm-Gg: AZFdTZeUjaXq18eiJS02Kx3OaAKrNRvT88h0zqD5sDsQPWtFb8WgmnpeRtWwPRdOKer
	va7XNrPyvx06kLpGp2nYK/y9JbVci5vFFMb3IQcxXHx8c7wbzKAXV6qGaqocxu4VAlwFy9hgSg3
	DrHkidOJNTj+Yy5t6gNuqz0YdBtsz7mAHbm7diG/CBECwm+n6pUx3UnzAYqbxS8ZZc0hPkv0epl
	q22e4xt46fO5aD+ewmTgw9bXMu7uZe9ldkG6gJRR6luewl6/MHOKjWQuqw7NhZhx5C3EgQB9VK2
	I08ngi6V55J7cXHll3A8+qHherGWIaOcpupXsGvko1pRafY4+pMt/iW+VpftqVkhny19uZnmxGS
	GKTm1Rla4fbJCy5uWwZHfs6DIdYz3XnnYhJ536UzTI1tiU/tTBimG1ngXNrdIZxSUGUSpMIpnEt
	1Q/veoKSzdR2QAPaDq5sa/SFMjRkBDPqHObh+dK6shgD041PnTCiCO/w9NnGRAgUosSsrvWWmG+
	adyBvcVhpK8BHD8AKHNvnRbERtoq0Ln0whylhDy7Zs/+XGtbOVIbdyhmbz86TQ0SQjZ0/75oJGI
	+jFUga0Jk+rEiogQa43bunJDrAFhtlTFbkLYn0ZZ7IgVRmpNxxE0OTXofW3yLVJiul7m
X-Received: by 2002:a05:6a00:92a9:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8f0a313aef0mr763615b3a.46.1797391735998;
        Tue, 15 Dec 2026 19:28:55 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:55 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 2/2] mailbox: Add ASPEED AST2600 SWVIC driver
Date: Wed, 16 Dec 2026 08:58:18 +0530
Message-ID: <20261216032818.40643-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_192857_220245_E14330F3 
X-CRM114-Status: GOOD (  25.78  )
X-Spam-Score: -1.8 (-)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2600 software interrupt controller latches doorbells sent between
the Cortex-A7 and Cortex-M3. The receiving processor clears the latched
bit. Use the latch as the transmit completion indication because the
controller has no separate transmit-complete interrupt.

Keep channel ownership in the mailbox controller so clients need only a
channel reference and can share the same controller without sharing
interrupt handlers or touching each other's pending bits.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/mailbox/Kconfig        |  12 +++
 drivers/mailbox/Makefile       |   1 +
 drivers/mailbox/aspeed-swvic.c | 168 +++++++++++++++++++++++++++++++++
 3 files changed, 181 insertions(+)
 create mode 100644 drivers/mailbox/aspeed-swvic.c

diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
index ab869769e278..3fcf364df849 100644
--- a/drivers/mailbox/Kconfig
+++ b/drivers/mailbox/Kconfig
@@ -36,6 +36,18 @@ config ARM_MHU_V3
 	  that provides different means of transports: supported extensions
 	  will be discovered and possibly managed at probe-time.
 
+config ASPEED_SWVIC_MBOX
+	tristate "ASPEED AST2600 software interrupt mailbox"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on OF && HAS_IOMEM
+	help
+	  Enable software interrupts between the AST2600 Cortex-A7 and
+	  Cortex-M3 processors through the mailbox framework.
+
+	  This driver can also be built as a module, called aspeed-swvic.
+
+	  If unsure, say N.
+
 config AST2700_MBOX
 	tristate "ASPEED AST2700 IPC driver"
 	depends on ARCH_ASPEED || COMPILE_TEST
diff --git a/drivers/mailbox/Makefile b/drivers/mailbox/Makefile
index 45dc59bb3e7f..20e9c4e6e060 100644
--- a/drivers/mailbox/Makefile
+++ b/drivers/mailbox/Makefile
@@ -11,6 +11,7 @@ obj-$(CONFIG_ARM_MHU_V2)	+= arm_mhuv2.o
 
 obj-$(CONFIG_ARM_MHU_V3)	+= arm_mhuv3.o
 
+obj-$(CONFIG_ASPEED_SWVIC_MBOX)	+= aspeed-swvic.o
 obj-$(CONFIG_AST2700_MBOX)	+= ast2700-mailbox.o
 
 obj-$(CONFIG_CV1800_MBOX)	+= cv1800-mailbox.o
diff --git a/drivers/mailbox/aspeed-swvic.c b/drivers/mailbox/aspeed-swvic.c
new file mode 100644
index 000000000000..376e3eb3839a
--- /dev/null
+++ b/drivers/mailbox/aspeed-swvic.c
@@ -0,0 +1,168 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/mailbox_controller.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+/* AST2600 A3 SWVIC software interrupt registers. */
+#define SWVIC_CA7_PENDING	0x18
+#define SWVIC_CA7_CLEAR		0x1c
+#define SWVIC_CM3_PENDING	0x28
+#define SWVIC_CM3_CLEAR		0x2c
+#define SWVIC_NUM_CHANNELS	15
+
+struct aspeed_swvic_chan {
+	void __iomem *base;
+	u32 mask;
+	int irq;
+};
+
+struct aspeed_swvic {
+	struct mbox_controller controller;
+	struct mbox_chan chans[SWVIC_NUM_CHANNELS];
+	struct aspeed_swvic_chan lines[SWVIC_NUM_CHANNELS];
+};
+
+static void aspeed_swvic_clear(struct aspeed_swvic_chan *line)
+{
+	writel(line->mask, line->base + SWVIC_CA7_CLEAR);
+	writel(line->mask, line->base + SWVIC_CM3_CLEAR);
+	/* Complete the clears before changing channel ownership. */
+	readl(line->base + SWVIC_CA7_PENDING);
+}
+
+static irqreturn_t aspeed_swvic_rx(int irq, void *data)
+{
+	struct mbox_chan *chan = data;
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	if (!(readl(line->base + SWVIC_CA7_PENDING) & line->mask))
+		return IRQ_NONE;
+
+	/* Clear first so a new doorbell during the callback can retrigger. */
+	writel(line->mask, line->base + SWVIC_CA7_CLEAR);
+	readl(line->base + SWVIC_CA7_PENDING);
+	dev_dbg(chan->mbox->dev, "CA7 doorbell mask=%#x received on IRQ %d\n",
+		line->mask, irq);
+	mbox_chan_received_data(chan, NULL);
+
+	return IRQ_HANDLED;
+}
+
+static int aspeed_swvic_startup(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+	struct device *dev = chan->mbox->dev;
+	int ret;
+
+	aspeed_swvic_clear(line);
+	ret = request_irq(line->irq, aspeed_swvic_rx, 0, dev_name(dev), chan);
+	if (ret) {
+		if (ret != -ENOMEM)
+			dev_err(dev, "could not request SWVIC IRQ %d for mask %#x: %pe\n",
+				line->irq, line->mask, ERR_PTR(ret));
+		return ret;
+	}
+
+	return 0;
+}
+
+static void aspeed_swvic_shutdown(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	free_irq(line->irq, chan);
+	aspeed_swvic_clear(line);
+}
+
+static int aspeed_swvic_send_data(struct mbox_chan *chan, void *data)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	writel(line->mask, line->base + SWVIC_CM3_PENDING);
+
+	return 0;
+}
+
+static bool aspeed_swvic_last_tx_done(struct mbox_chan *chan)
+{
+	struct aspeed_swvic_chan *line = chan->con_priv;
+
+	/* The receiver acknowledges the doorbell by clearing its bit. */
+	return !(readl(line->base + SWVIC_CM3_PENDING) & line->mask);
+}
+
+static const struct mbox_chan_ops aspeed_swvic_ops = {
+	.startup = aspeed_swvic_startup,
+	.shutdown = aspeed_swvic_shutdown,
+	.send_data = aspeed_swvic_send_data,
+	.last_tx_done = aspeed_swvic_last_tx_done,
+};
+
+static int aspeed_swvic_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct aspeed_swvic *swvic;
+	void __iomem *base;
+	unsigned int i;
+	int irq, ret;
+
+	swvic = devm_kzalloc(dev, sizeof(*swvic), GFP_KERNEL);
+	if (!swvic)
+		return -ENOMEM;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	for (i = 0; i < ARRAY_SIZE(swvic->chans); i++) {
+		struct aspeed_swvic_chan *line = &swvic->lines[i];
+
+		irq = platform_get_irq(pdev, i);
+		if (irq < 0)
+			return irq;
+
+		line->base = base;
+		line->mask = BIT(i);
+		line->irq = irq;
+		swvic->chans[i].con_priv = line;
+	}
+
+	swvic->controller.dev = dev;
+	swvic->controller.ops = &aspeed_swvic_ops;
+	swvic->controller.chans = swvic->chans;
+	swvic->controller.num_chans = ARRAY_SIZE(swvic->chans);
+	swvic->controller.txdone_poll = true;
+	swvic->controller.txpoll_period = 1;
+
+	ret = devm_mbox_controller_register(dev, &swvic->controller);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not register SWVIC mailbox controller\n");
+
+	return 0;
+}
+
+static const struct of_device_id aspeed_swvic_of_match[] = {
+	{ .compatible = "aspeed,ast2600-swvic" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, aspeed_swvic_of_match);
+
+static struct platform_driver aspeed_swvic_driver = {
+	.probe = aspeed_swvic_probe,
+	.driver = {
+		.name = "aspeed-swvic",
+		.of_match_table = aspeed_swvic_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+module_platform_driver(aspeed_swvic_driver);
+
+MODULE_AUTHOR("Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>");
+MODULE_DESCRIPTION("ASPEED AST2600 software interrupt mailbox");
+MODULE_LICENSE("GPL");
-- 
2.47.3


