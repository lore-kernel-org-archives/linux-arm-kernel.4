Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C3C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DPPJ+Eyy;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=ZSsjh4rG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=; b=DPPJ+EyyvxCC6FWhLrEDrylG0K
	Ncef3bkiasunGg+M5PbKwvPt9blh9foZsPioB47Uc3wJynC2tkxwagDjoBJkKwvexNjIBm/Iz9s4+
	dVyYcQlDg0DjKOVfNuJEJ3K9JELITLQgPnA7Rp1iy0ExC6iHGcq1d6u5cz4WmTwoHMbZS7DT3Mp2u
	AnP1MFZ+GHJWv503csZzBkr0a8McZ4LOP8BHBzV8B+F5zRgs3pbEPTv4hF++AunwJ/Oq+1g5EkuBi
	NGT/suA+qxRwOpKlyRm4eENplr66JPBG3TcKvnDuFdA2Ebo6fgj/zYvMZCP9oJDDePanH3JAb6S54
	menIh/Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzmd-00000000h59-04IH;
	Fri, 11 Dec 2026 12:31:31 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzma-00000000h44-1JNz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:31:30 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a358881793so511271f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796992286; x=1797597086; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=;
        b=ZSsjh4rGU/N+D5MxYmgDsv8Auv50G9pmLYtdtinTB2wwT+q9HQmsEwRoHu5POErEKi
         g6rz3cXgmt89M4iXzfdnqueex7+YpYlDP4vAxW4xaxJYbHlLlSt87b4XE2KDyvOGJdl+
         V4bBBTtjdAlCs1mJ0fSohDqjbokI1goAGj1oY7ZqJVG5rUydIGbu7aFT11WvmskEHrfd
         yDNMLJCYpojzB3eMArhRGW+mcba04z0Ct9fQVAhBFrp9djC4vLJSZCWqGREhNSX85Ayb
         C/AX5XxozUTL/h4XCoXX+opFx3Uq6hGtiUvjmnkTRNyIU8QrxD5IS586tIC3Qv/Yoxzu
         xlbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992286; x=1797597086;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DoQXPbHpkD43yzsJNIkfPpHJVprj/ENzT0pGyirEdsI=;
        b=XFTlx69oNaEzNPxmHStjN0Rz36B301LfqBkRak7UOfmQt3nrqMamshvVb5vxwNgtyb
         kgwM/scfAJEX8rUvc6yggO1Nk6Ltjon45L63ClxvitdLCiqAteqBvuFjlAMnYti9dMkQ
         /7Yq9Wu9lpv6BT139JGFhWIBoqJkFoD2gHFccQaHZ/k63j3BR/Uvi2FRyCFv5WBq83IR
         pFsqG0r5psq0w/ZKhfijtomoVjSQ9PLkrFaxmkDcZ87udLRLUK8ukU3Exe0wkcNIFamN
         7YtFZ+vVEEGGZtWcWrk7YXiM3TpCisPPy2J4J2C/Ptk6/L1GSK2aqwr+w3U5kWvY/hfK
         qYzA==
X-Gm-Message-State: AB4q+uENcn0fheaP3yqDq67c3FKQxI9GmKb3oELyWaNSvIMCbJ4b4OkM
	cKMZLMwri+poB1x/fIANAkWkpwi/POp/8lUf9lLKRq5EvfnCB7TlKBFmcY9N9528W4k=
X-Gm-Gg: AZFdTZchujI7qo8z0Zg2iuD5KDZ524pSujFMzfa63caB2GK8fqePITZC1fdWhQPkBtY
	FoucB/FLkY5xWFMi+93D3tHK8zSnFuN06zBSnatF46BF11JEwMwKOUc4Z3PeI0OqMQ+g8wlxSaF
	Ii/ZdCPlo9IEP1/mLYSUQe9miRkYwte+zGxdJDEQW9PY3nYYBtkFH+ByDHT+V1F3E1nCaylJB8o
	ENE+cCtokB3tLOFooxxCFUPQRGBfmHVv3u28SmEaHvMKsKEngfsN0SAtiM0s/PmreJKI+8nW34t
	W919HCElqBId54mxXTxAEP4AjwjuqWebXvqQ6hK6RH4EKI9h8BXbiY2AqGYLfHe2ZxBJNa5UbKa
	+1EMsmCLSMEdGEIJuSAzQDnQfTgZ4PiHj3lnpAj+rDSLMUR7e47zYAVckUQie0hcbBMOZYKKLEx
	judzeLpI3lh1EG1MgD+yH4mvotArQefa8KiSMIxV5/xhN4ismqab8JBsymri3XVyyGZcLyGo3lv
	7wxGU6urIBnVHMEziFSngtZkzXW0HIiKW+Rcs3zNLxGyKFZRMypVxuQU6qra0m2tz9zwMrYisoC
	Fe8x8eVnZmuJoL6G5edzKB2X0H16K3dGOGrG2sR+W5HX9qtEeGUKsKKiXdHtwS4HwbFgEFQZ9V2
	+W23JYGSEVEIjCGbbTdw+mducj3rFxA==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e3409496e8mr4468173f8f.56.1796992286484;
        Fri, 11 Dec 2026 04:31:26 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm5099356f8f.59.2026.12.11.04.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:31:26 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 16:31:08 +0400
Subject: [PATCH net v3] net: stmmac: dwmac-rk: Stop the DMA on shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-rk-dwmac-shutdown-v3-1-0e4fe3cf0bbe@flipper.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33Nyw7CIBAF0F8xrMXwqDR15X8YFxQGiw/aAKWap
 v8urTHRxLi8kzvnjiiAtxDQbjUiD8kG27oc+HqFVCPdCbDVOSNGmKCMVNhfsB5uUuHQ9FG3g8O
 8VpIUhCizpSj/dR6MvS/mATmI6Pg6hr4+g4qzNtcaG2LrH8tyokv5z0iimGIgohacVkJzszdX2
 3XgN++FxD4MSn4ZLBslZQoMl1Upim9jmqYnKf4Y5g8BAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6689; i=alchark@flipper.net;
 h=from:subject:message-id; bh=dHGIwf+IlHnh5mzNUjUk+GKGcR7cbELlMobyxiC9qBs=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLvxWZdVSwojU79WPMP5U1C3k/ZvPMfPVrpcm3zr0tX
 zUN7rP/7ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqDYoZGSZv3fP4km+70EzuTL7/k/N4WbJy+iW8n0ReFu3rufDvYQMjw6rzybP
 3+cRFrfSdvNZOY6FNo0izpHhyZKxiWcD3xSxnWQE=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_043128_407141_A2D5048C 
X-CRM114-Status: GOOD (  25.24  )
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

Close a running interface on shutdown, so that the DMA stops before
kexec hands its memory to the next kernel. The Rockchip glue driver has
no .shutdown callback and nothing else on the platform bus stops the
controller: received frames otherwise keep landing in buffers the old
kernel had posted, until the next kernel probes the device and resets
it. Put the shutdown logic in a helper in the platform code, so that the
other platform glue drivers can adopt it as they get tested.

Don't rely on userspace taking the interface down first: "kexec -e" from
kexec-tools does, unless given --no-ifdown, but "systemctl kexec" issues
the reboot syscall itself since systemd v261, as do initramfs loaders.
On an RK3576 board with the link up and LAN traffic flowing, the next
kernel then fails to unpack its initramfs ("ZSTD-compressed data is
corrupt") or oopses later, with frames sent after the handover found in
its memory.

Leave an interface armed for Wake-on-LAN, by the MAC or by the PHY,
alone on power-off, as closing it detaches the PHY and asserts its
reset, while a running DMA is harmless once the power is cut. Check for
it under RTNL, as ethtool can still change it while devices shut down.

Drop a pending adapter reset, as its dev_open() would runtime-resume the
device after shutdown.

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
it, 3 of 3 kexecs booted with no such frames.

The Wake-on-LAN exception on power-off is there because dev_close()
ends in phy_detach(), which asserts the PHY reset: a board waking from
power-off through its PHY would lose that, while a running DMA does no
harm once the power is cut.

The other platform glue drivers will follow through net-next, once this
reaches it.
---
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
 .../net/ethernet/stmicro/stmmac/stmmac_platform.c  | 30 ++++++++++++++++++++++
 .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |  1 +
 3 files changed, 32 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 01fec12aa16a..1bb4833964b1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1813,6 +1813,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
 
 static struct platform_driver rk_gmac_dwmac_driver = {
 	.probe  = rk_gmac_probe,
+	.shutdown = stmmac_pltfr_shutdown,
 	.driver = {
 		.name           = "rk_gmac-dwmac",
 		.pm		= &stmmac_simple_pm_ops,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
index fc5c62b77588..8a997331898a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
@@ -17,6 +17,7 @@
 #include <linux/of_net.h>
 #include <linux/of_mdio.h>
 #include <linux/phy.h>
+#include <linux/rtnetlink.h>
 
 #include "stmmac.h"
 #include "stmmac_platform.h"
@@ -913,6 +914,35 @@ void stmmac_pltfr_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(stmmac_pltfr_remove);
 
+/**
+ * stmmac_pltfr_shutdown
+ * @pdev: pointer to the platform device
+ * Description: Closes a running interface, so that the DMA stops before
+ * kexec hands its buffers to the next kernel. Leaves an interface armed for
+ * Wake-on-LAN alone on power-off.
+ */
+void stmmac_pltfr_shutdown(struct platform_device *pdev)
+{
+	struct net_device *ndev = platform_get_drvdata(pdev);
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	rtnl_lock();
+	if (system_state == SYSTEM_POWER_OFF &&
+	    (ndev->ethtool->wol_enabled || device_may_wakeup(&pdev->dev))) {
+		rtnl_unlock();
+		return;
+	}
+
+	netif_device_detach(ndev);
+	if (netif_running(ndev))
+		dev_close(ndev);
+	clear_bit(STMMAC_RESET_REQUESTED, &priv->state);
+	rtnl_unlock();
+
+	cancel_work_sync(&priv->service_task);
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
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51

Best regards,
--  
Alexey Charkov <alchark@flipper.net>


