Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFD7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hzOJJK90;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Ja3JL0dy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IsHHHYUIE0pBPCIAYNKOnk+9c7xuXE5N3cOGDjYxWVc=; b=hzOJJK90v1pcyueMT8xjLJIPFT
	BN5LRlD0zctjJaShfoy2ZK1uF0U3vJjbo/v1il3oO3HFlwHEPr6bragAFpZbS9KufSSLOjaBfch/j
	jaVCyk473pHv+PrQ/sO0TfUTmOwCndUHlNnByf0YMfZ75IT7gapksjhDgm6KHDrxVvr90ZiJ4Mpg/
	UPteAoTyOTkn0oUumNHWVktb5kCKyVajxZE+4RglWNyV7H7E3FurRlyJtK7Hqj+ViQBQLC9j8lB7J
	LeMthGFJcIQ9R/1pgrEDDHL8z+QZDYrdDl3NOtRdbmAhsP6SVQpMuAkbI8x0E3IYOyJeAFB7px0lx
	IHALwATQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRhw-0000000AUrH-1g3d;
	Tue, 15 Dec 2026 12:32:40 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRhs-0000000AUop-2jCq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:32:38 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso4444445e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797337954; x=1797942754; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IsHHHYUIE0pBPCIAYNKOnk+9c7xuXE5N3cOGDjYxWVc=;
        b=Ja3JL0dyowXS7HRh3tAA1dAyqTrY5+t5CWh+FQeO1iQbxaxp1CV5p0fkfXsNt2duK3
         rwqdQ1usCjOjgncDILfI1oK/1I0a+HmQu+Dw9yB2hdC5TMZMbSa9Pe6CM5Y4Vaf8Jtyt
         CDLV0Vjs/mKJTKGME9YvwfF4gcxDDWd1skCtmznKZu9lgq1crTp43632p5fjqSwJzYdl
         ETufx7+m0kXM4KAEK2sPE7XAanSKEGx06JFmDJ6EYOCYpfkNBxZdWxURoLHU4II7DK+d
         dNQ9kRdu8FfFKHs8YAmhtnURLIAEBxqILKb+t6bB/jQJC1w5FyXaAWgtNzALz5tUlkbW
         vwVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337954; x=1797942754;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IsHHHYUIE0pBPCIAYNKOnk+9c7xuXE5N3cOGDjYxWVc=;
        b=CtU7C8HriU6KUZMMdzn6yNCnbVpB7fZjnQMB6QsQiItYuzuL4r4e9bsKmEfJ/AJiCN
         M5TDOM2O+Pov55fdzBLSlH9wjQc2iKbQVXPC+WwxXoy5JTCB9IlbqmIhUTFVpNQbaObk
         jISeQZSG+efYMrZyT5fx8wjAHdAgVHCYrN+VQ7n2HbG4DiXBSpPKmaMyGDuh+EJHTHBw
         ZOyvfxbB+hsVHOW4VL4f/h/oEmaN0woPXHkTq57z3VV0eddxb1TsWP8Ew5+bSeuw2Z4N
         2pkbg+a2qg9Cx1/HXdemo5D0byhpItPSJKFvLo1vt6N7CHP7WzGr6GwcC7DyjXsei5j5
         F5Yg==
X-Gm-Message-State: AB4q+uHDO9UgFd746V2MN38CmVSfHdcB4oYbRNLrPTXY7J2vGCM0WzyW
	mzfHB3WDsLNoGk3u/5m/eZo+VFZ+jjf0Dy0R2hzp+6b5t53s4LIQA5enQorQ8uIgf2gIIXAZX3x
	j3eS2
X-Gm-Gg: AZFdTZdonftwdlM3RgNUQ2kepXlijEp0/wBCLPbUlUSNZ5mIuKvywAXxlIyK9ptKbL4
	v4GfiblC/v248JvA6NAmPAFljOFTh4gas90EV49Ns7xwXsAVyZhzytA+6LwROJErzUwN2lWjUKJ
	kcBRTuP+jEhi+mLWn8yJ2bhjaLnjgERccZL8FrlkHY9Ix7yUopVvJKY1bPzTTmkiMRErG8d2b8G
	GbdNlI8ZkjcssLT3gT/M4X/EmR+RQE05Xvh2zuCtB8DwCGl6E+Hm/J4kMUtBcU4mdAKABpy56GT
	E5YSpZXMZiCnDLIVUuSIcy/NFtOAQFPxXZJtbNjPoVLRtuPnifI9gSanH/YkrUllP3hXtKF4jf2
	yl9EqUSsUnFduC5ZHE3Kg+V/9XYQKQQ4UbZ9jKeyl/fs2OMc0akKI+rrP84h8r3aYb9PHF2gx+W
	hYt+QvZ6ndjBUUQqxJj1o+dnHOonBelc67nwN6qK2iuBbO95f+z8A7dNCgUDZgT7eMRnhYwevtH
	9AUMWBsdXf5+PBtAKzPQ30ip9j0cbZQp+UH/DPJs1U1gg9cpq+lGG2RGsJ6Il9bIZ8IeHeC5pbt
	dT/uvw40ClVfPEyADIjqkT1NHKXARk5DRuM+AmVJq8ZZnjOQ+L39FWyKRfK6z7oyGL5ZtVDQ0MY
	jWsfkQ/JJASpqk5d5i0dU7jdi3Po76ww=
X-Received: by 2002:a05:600c:4f49:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd8c0fd1a6mr35762045e9.2.1797337954213;
        Tue, 15 Dec 2026 04:32:34 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm3363615f8f.44.2026.12.15.04.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:33 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 15 Dec 2026 16:32:26 +0400
Subject: [PATCH net v4] net: stmmac: dwmac-rk: Stop the DMA on shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NywrCMBAF0F8pWRuZSWqkrvwPcdGkExsfbUn6U
 KT/bqwIisXlHe6ce2eBvKPANsmdeepdcHUVQ7pImCnz6kDcFTEzAUKhgIz7Ey+GS254KLu2qIe
 KS21ySAGMXSGLf40n666TuWMVtWz/OoZOH8m0T+1ZK11oa3+blnucyn9GeuTICZRWEjNVSLu1Z
 9c05JfvhV58GAhzhojGGoUhK/NsrdJfQ34aOGfIaACllqSxoDV9G+M4PgDZkXhLUwEAAA==
X-Change-ID: 20261209-rk-dwmac-shutdown-3bca0400cf51
To: Heiko Stuebner <heiko@sntech.de>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8121; i=alchark@flipper.net;
 h=from:subject:message-id; bh=01XVIHPVCEDTCaXww0Dxp/5mG9vMvQ4CGpH7dw8CEbM=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrGsdL6p+VsJl+7OSiz90VtpFsmyblFaSv3W2j/jbI4
 3XXUtdJHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEw1gzzD/2De5GydSpEHxk8e/Tc88Wkvr+iG9s+KOv+141tu89cFRDMyrHDuEMi
 qiZSI8MvyuF5ZluSRIyHVV7lTQOv7vAhuh7XcAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043236_755587_E5D258F8 
X-CRM114-Status: GOOD (  25.87  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stop the DMA on shutdown, so that it no longer writes to memory once
kexec hands that memory to the next kernel. The Rockchip glue driver has
no .shutdown callback and nothing else on the platform bus stops the
controller: received frames otherwise keep landing in buffers the old
kernel had posted, until the next kernel probes the device and resets
it. Put the shutdown logic in the stmmac core, behind a platform
wrapper, so that the other glue drivers can adopt it as they get tested.

Don't rely on userspace taking the interface down first: "kexec -e" from
kexec-tools does, unless given --no-ifdown, but "systemctl kexec" issues
the reboot syscall itself since systemd v261, as do initramfs loaders.
On an RK3576 board with the link up and LAN traffic flowing, the next
kernel then fails to unpack its initramfs ("ZSTD-compressed data is
corrupt") or oopses later, with frames sent after the handover found in
its memory.

Stop only the queues, the DMA and the MAC, as suspend does, and leave
the PHY alone: closing the interface would detach the PHY and assert its
reset, cutting off Wake-on-LAN through the PHY on power-off.

Cc: stable@vger.kernel.org
Fixes: 7ad269ea1a2b ("GMAC: add driver for Rockchip RK3288 SoCs integrated GMAC")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Testing: on an RK3576 board. To make the problem visible, kexec with
--no-ifdown while another host sends frames to an unused unicast address
and the old kernel's interface is in promiscuous mode, then scan the new
kernel's RAM through /proc/kcore for frames sent after the old kernel
printed "Bye!". Without the fix, the next kernel failed to unpack its
initramfs, hung before mounting the root filesystem or oopsed, and the
scan found such frames in pages the old receive ring had posted. With
it, 5 of 5 kexecs booted with no such frames.

As after stmmac_suspend(), the interface stays up with NAPI disabled, so
a dev_close() after shutdown would disable NAPI a second time and never
return. Nothing in the shutdown path closes it at that point.

The other platform glue drivers will follow through net-next, once this
reaches it.
---
Changes in v4:
- Stop only the queues, the DMA and the MAC in a new stmmac_shutdown(),
  leaving the PHY alone instead of closing the interface, which drops
  the Wake-on-LAN and adapter reset handling (Maxime)
- Link to v3: https://patch.msgid.link/20261211-rk-dwmac-shutdown-v3-1-0e4fe3cf0bbe@flipper.net

Changes in v3:
- Use the helper in dwmac-rk only, leaving the other glue drivers to a
  follow-up through net-next (Maxime)
- Point Fixes: back at the dwmac-rk driver
- Leave an interface alone on power-off when its PHY handles
  Wake-on-LAN too, and check for that under RTNL (Sashiko)
- Drop a pending adapter reset on shutdown (Sashiko)
- Mention "systemctl kexec" in the commit message, as systemd issues the
  reboot syscall itself since v261
- Link to v2: https://patch.msgid.link/20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net

Changes in v2:
- Move the shutdown hook into a stmmac_pltfr_shutdown() helper and use
  it in every platform glue driver, calling it from the dwmac-sun8i
  shutdown callback too (Maxime)
- Leave an interface armed for Wake-on-LAN alone on power-off
- Point Fixes: at the original driver, which every platform glue
  inherits the problem from
- Link to v1: https://patch.msgid.link/20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c     |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  1 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 26 ++++++++++++++++++++++
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  | 12 ++++++++++
 .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |  1 +
 5 files changed, 41 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 051f338bb71f..dfe87c2461bc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1810,6 +1810,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
 
 static struct platform_driver rk_gmac_dwmac_driver = {
 	.probe  = rk_gmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "rk_gmac-dwmac",
 		.pm		= &stmmac_simple_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index db5d144adbc9..740aedf29fe2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -424,6 +424,7 @@ void stmmac_xdp_release(struct net_device *dev);
 int stmmac_get_phy_intf_sel(phy_interface_t interface);
 int stmmac_resume(struct device *dev);
 int stmmac_suspend(struct device *dev);
+void stmmac_shutdown(struct device *dev);
 void stmmac_dvr_remove(struct device *dev);
 int stmmac_dvr_probe(struct device *device,
 		     struct plat_stmmacenet_data *plat_dat,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 033e1a1bd3b6..f02f1c400306 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -8533,6 +8533,32 @@ int stmmac_suspend(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(stmmac_suspend);
 
+/**
+ * stmmac_shutdown - stop the DMA on shutdown
+ * @dev: device pointer
+ * Description: Stops the DMA, so that it no longer writes to memory once
+ * kexec hands it to the next kernel. Leaves the PHY alone.
+ */
+void stmmac_shutdown(struct device *dev)
+{
+	struct net_device *ndev = dev_get_drvdata(dev);
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	rtnl_lock();
+	netif_device_detach(ndev);
+
+	if (netif_running(ndev)) {
+		mutex_lock(&priv->lock);
+		stmmac_disable_all_queues(priv);
+		stmmac_stop_all_dma(priv);
+		stmmac_mac_set(priv, priv->ioaddr, false);
+		mutex_unlock(&priv->lock);
+	}
+
+	rtnl_unlock();
+}
+EXPORT_SYMBOL_GPL(stmmac_shutdown);
+
 static void stmmac_reset_rx_queue(struct stmmac_priv *priv, u32 queue)
 {
 	struct stmmac_rx_queue *rx_q = &priv->dma_conf.rx_queue[queue];
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
index fc5c62b77588..b5cc3121de0c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
@@ -913,6 +913,18 @@ void stmmac_pltfr_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(stmmac_pltfr_remove);
 
+/**
+ * stmmac_pltfr_shutdown - stop the DMA on shutdown
+ * @pdev: pointer to the platform device
+ * Description: Stops the DMA, so that it no longer writes to memory once
+ * kexec hands it to the next kernel.
+ */
+void stmmac_pltfr_shutdown(struct platform_device *pdev)
+{
+	stmmac_shutdown(&pdev->dev);
+}
+EXPORT_SYMBOL_GPL(stmmac_pltfr_shutdown);
+
 static int stmmac_bus_clks_config(struct stmmac_priv *priv, bool enabled)
 {
 	struct plat_stmmacenet_data *plat_dat = priv->plat;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
index 6e6561e29d6e..6da0f0d403d8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
@@ -27,6 +27,7 @@ int devm_stmmac_pltfr_probe(struct platform_device *pdev,
 			    struct plat_stmmacenet_data *plat,
 			    struct stmmac_resources *res);
 void stmmac_pltfr_remove(struct platform_device *pdev);
+void stmmac_pltfr_shutdown(struct platform_device *pdev);
 extern const struct dev_pm_ops stmmac_pltfr_pm_ops;
 
 static inline void *get_stmmac_bsp_priv(struct device *dev)

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51

Best regards,
--  
Alexey Charkov <alchark@flipper.net>


