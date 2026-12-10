Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D528606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDWc/XgL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YWQkyo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZPGiiN1rSN3SIbJ8aXkrkTp8iUSKMo3PjoeXpn7uu/c=; b=BDWc/XgLBuxoO0
	tB6mMx5c5TaFUfPgTYv+yPp63wQBmhEbLPGwrc/EHYs76TnPQ/yTyzhNW0j9M+ACdZNy8xiMYkpE+
	yy2SoQcwT82TxsWEQ70NRN5jGAiJuFO7DiDUYTsp2sCgy8SprOuxZQkh2EW8BU1ljRnnmVZwh94WW
	u5xYDHNe7FEo7nxGt/AXM7Y+bDqGSsLaxPW/kyVHr5MVjU+3XUdB/5rJUzbXLk4BePsHnq7rzC+4d
	Amj2iQvnn57XiH5AnecjdbJSozeogMbIH/KJMuZ+GPdsFQRH0D0Ygf+23/V2mswG7rgOue3dFPd5f
	x28A8rYKO5gWf+cZKsxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnlg-0000000Gs1B-3Vdx;
	Thu, 10 Dec 2026 23:41:44 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnld-0000000GrzZ-48RH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:41:43 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-387486ad5abso561034eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946101; x=1797550901; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZPGiiN1rSN3SIbJ8aXkrkTp8iUSKMo3PjoeXpn7uu/c=;
        b=P5YWQkyotStNISwl64LdDejoR2IfBUP596vR9AJF6a3q4oKhXO8r0AZuEF7sI7QQsJ
         rUvPZ0IblzenSPgfmwqV76Chx/F2rAnraDgL0sY3aMqy0/KQMjS8ZU5qefg07UWvn8fg
         P6RDEWTLSc5SBhlVujoRQxJLFBOwXIwGO/OTUWrB84beKSyM1foqsA0X4oSJy7lXLvOa
         jUUkJVTssyDEEW4bccxiGuOjdyl1/2QFNndr2bYwJ57asV2JqXhd9K4dXygdiF/8fxuj
         6oc0N0UxHUhctHHTvipT7MEdizA9u2UeQpm+WCj9xIFnp/pSIDjllaJs/ewO6NialflZ
         pU3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946101; x=1797550901;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZPGiiN1rSN3SIbJ8aXkrkTp8iUSKMo3PjoeXpn7uu/c=;
        b=hxvzkGATOOmvVY6hELbIkpm9T7Csr4bOPCcivuIU5MH75EriNzLzg93iyj0UwXRWG9
         yGbIgzmwu2uSBtn5h+uGgK+9xbO+XmmXi6ilrO7D/XTHnSDd19FHrErZG/YwsT/trdho
         G/hBxYKZG2aP1L1WNfYea/j+nJhEab/A0nbOZejVrHuWzA8z9Ga5jkfrAZEm6lcDoi+O
         bBVOC+eIXCqnvA8SkY/81nX9XG1pzARMlJGR9xFBv21EnVVFkrzGyGBW1bE2npkO+arx
         vQq92kFGxLvWow4CcUtueV7GrngY+u8cwhhiRxp+WSFz8sc+WI/nIyn5q37IWU0iUAkH
         dn5Q==
X-Forwarded-Encrypted: i=1; AL+hErE2a+wqg3NP2KYEIpc6eTXLNosRYaIzFP0IbsPrcurDuowiSS9i2WsKQTkMeyg87ppP9IbFhR02i+WD063mkJLz@lists.infradead.org
X-Gm-Message-State: AB4q+uE9KLtxJKYAqWo25WUOfQVXRg7XETHAelUAekYmjP96mOUPLHFS
	CC/zHaol8g6jLkT0jmifoTbwxO1JL7z0Oqho2H3ivzY/EEJjkJlFr3Lx
X-Gm-Gg: AZFdTZdWWTpV07+4DWcydP/S5mpIfAFBkVC2vy08H56lt6xS5b8BrE+4Sy4NRrmhawB
	Bm8bFRq3oZ4pA3A8kVlSZSqGpHG7nMyZfQGj3KE4/QHo6qoWMwY/wVk+j+v2vAv0l3Y6wNwIhzC
	mvuyCrQtDkrYTT/UirAWAzb5S32LonRpqzScdNEpwwkHBUiWhTxMvulPhJ3MngnOflTHUGEsDxE
	vnI36UzlEZK9PYNMbYvt8yG3Ps2LL6eL17uQF5izREZd7y+nWERIt/ueEeANqVkrovJgc6eQsxv
	Rq5mE4eP+Nnd9e3KyGxtdIXok8NjfnFKkxZva26zXubkNYW+9Kr1xV/BgVneojWxB7YqTZB5Hkn
	1FZb12712mml8z/RudoV+MEfIjJzDlBmyz+wOCncjH4/OYzGLarNJ7cXtCB9bhDmZVbFazSR5g1
	shZRH2GYrSbfWLo1+VVYOIGJf4YWZreaJeEeswOv3Mh4KvgpTd9waLbudrCSlalO4GqhHOIjv1D
	KcLjUJxF62abyqw4IM5uD8t9otZ8TEHAZWh108a1oaGGWpE1uJEEXKGnMa1k16dskeT72R44sU/
	YnWA6m1uQ3iVddOhXKePSovt51tmOtj6HOkNkfKX0CfKOvLU7sr1xf2YmFViRDibAQJwls80Cmh
	NK8aOxFdPBDJkXP/iSLZFFnuO1zBCkgqHphsVlEdv1QRgK732tIfJOeNqk5n+7cEqhzJBNETSj3
	8WjquS2zYLYuWuBi0KgTarY0mUZJrbwlxiLhGMYw==
X-Received: by 2002:a05:7300:80ce:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-389e3623e07mr793804eec.13.1796946100820;
        Thu, 10 Dec 2026 15:41:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4ba6sm1014192eec.23.2026.12.10.15.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:40 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 3/3] PCI: mvebu: Reset Root Ports with PERST#
Date: Thu, 10 Dec 2026 15:41:22 -0800
Message-ID: <20261210234128.373447-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_154142_031194_87A1891C 
X-CRM114-Status: GOOD (  23.84  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A function reset of a device whose only reset method is "bus" ends up in
pcibios_reset_secondary_bus() on its Root Port. Without a
reset_root_port() callback, that triggers an in-band hot reset through
the emulated bridge (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't
reset fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips
only return to their boot ROM on PERST# or power-on, so once their
firmware has run, the driver can't be bound to them again until the
board is rebooted.

When the port has a reset GPIO, implement reset_root_port() by pulsing
PERST# instead: assert it for 1-2 ms (more than the 100 us Tperst
minimum), release it, wait the same time as at power-up (reset-delay-us,
by default PCI_PM_D3COLD_WAIT), and wait up to a second for the link to
come back. A link that stays down is not a failure (the slot may be
empty): pci_bridge_wait_for_secondary_bus() checks that the device came
back, and the Root Port's config space must be restored either way.
Ports without a reset GPIO keep the hot reset, through
pci_reset_secondary_bus().

With the callback registered, pcibios_reset_secondary_bus() also
restores the Root Port's config space after the reset, on every port.
It saves that state right before the reset, so this restores the
current PCI_COMMAND rather than the one saved at enumeration, which
has memory decoding and bus mastering off.

Factor the reset-delay-us lookup out of mvebu_pcie_powerup() so both
use the same delay.

Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
MPP46): unbinding and binding mwlwifi again, with mwlwifi calling
pci_reset_function_locked() when the boot ROM doesn't answer, now
reloads the firmware of either radio.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/controller/pci-mvebu.c | 59 +++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
index 4e9544d61622..6d33ff7247b1 100644
--- a/drivers/pci/controller/pci-mvebu.c
+++ b/drivers/pci/controller/pci-mvebu.c
@@ -14,6 +14,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/init.h>
 #include <linux/irqchip/chained_irq.h>
+#include <linux/iopoll.h>
 #include <linux/irqdomain.h>
 #include <linux/mbus.h>
 #include <linux/slab.h>
@@ -1358,6 +1359,16 @@ static int mvebu_pcie_parse_port(struct mvebu_pcie *pcie,
 	return ret;
 }
 
+/* Time to wait after releasing PERST# before the device is accessed. */
+static unsigned int mvebu_pcie_port_reset_delay_ms(struct mvebu_pcie_port *port)
+{
+	u32 reset_udelay = PCI_PM_D3COLD_WAIT * 1000;
+
+	of_property_read_u32(port->dn, "reset-delay-us", &reset_udelay);
+
+	return reset_udelay / 1000;
+}
+
 /*
  * Power up a PCIe port.  PCIe requires the refclk to be stable for 100µs
  * prior to releasing PERST.  See table 2-4 in section 2.6.2 AC Specifications
@@ -1372,15 +1383,10 @@ static int mvebu_pcie_powerup(struct mvebu_pcie_port *port)
 		return ret;
 
 	if (port->reset_gpio) {
-		u32 reset_udelay = PCI_PM_D3COLD_WAIT * 1000;
-
-		of_property_read_u32(port->dn, "reset-delay-us",
-				     &reset_udelay);
-
 		udelay(100);
 
 		gpiod_set_value_cansleep(port->reset_gpio, 0);
-		msleep(reset_udelay / 1000);
+		msleep(mvebu_pcie_port_reset_delay_ms(port));
 	}
 
 	return 0;
@@ -1397,6 +1403,46 @@ static void mvebu_pcie_powerdown(struct mvebu_pcie_port *port)
 	clk_disable_unprepare(port->clk);
 }
 
+/*
+ * Reset the device below a Root Port. The in-band hot reset that
+ * pci_reset_secondary_bus() triggers through the emulated bridge does not
+ * reset every device (some only return to their boot ROM on PERST#), so
+ * pulse PERST# when the port has a reset GPIO.
+ */
+static int mvebu_pcie_reset_root_port(struct pci_host_bridge *bridge,
+				      struct pci_dev *dev)
+{
+	struct mvebu_pcie *pcie = pci_host_bridge_priv(bridge);
+	struct mvebu_pcie_port *port;
+	bool up;
+
+	port = mvebu_pcie_find_port(pcie, dev->bus, dev->devfn);
+	if (!port)
+		return -ENODEV;
+
+	if (!port->reset_gpio) {
+		pci_reset_secondary_bus(dev);
+		return 0;
+	}
+
+	gpiod_set_value_cansleep(port->reset_gpio, 1);
+	/* PERST# must stay asserted for at least 100 us (Tperst) */
+	usleep_range(1000, 2000);
+	gpiod_set_value_cansleep(port->reset_gpio, 0);
+	msleep(mvebu_pcie_port_reset_delay_ms(port));
+
+	/*
+	 * An empty slot has no link either: leave checking that the device
+	 * came back to pci_bridge_wait_for_secondary_bus(), and report
+	 * success so that the port's config space is restored.
+	 */
+	if (read_poll_timeout(mvebu_pcie_link_up, up, up, 1000,
+			      USEC_PER_SEC, false, port))
+		dev_dbg(&dev->dev, "link down after PERST#\n");
+
+	return 0;
+}
+
 /*
  * devm_of_pci_get_host_bridge_resources() only sets up translatable resources,
  * so we need extra resource setup parsing our special DT properties encoding
@@ -1622,6 +1668,7 @@ static int mvebu_pcie_probe(struct platform_device *pdev)
 	bridge->child_ops = &mvebu_pcie_child_ops;
 	bridge->align_resource = mvebu_pcie_align_resource;
 	bridge->map_irq = mvebu_pcie_map_irq;
+	bridge->reset_root_port = mvebu_pcie_reset_root_port;
 
 	return pci_host_probe(bridge);
 }
-- 
2.56.1


