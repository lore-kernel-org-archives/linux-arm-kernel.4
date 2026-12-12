Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7933B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FufzeboF;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s7fJ2hHJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tKa6KLCRl5MUI8OoZe9bwL961yg7I8aLY/O/kmTWuVg=; b=FufzeboFD2mM1C
	deJIO5w1X2xgE9DnpurIYf790ZdkCr0VmfLHtzp4uRa9i7WCfNjTJyazZ97eQyw3B9m0pPl6PB+3T
	L8XhGauPyvyXPrCXlPeCYaMZmFnsKt88qiBArJ6TCOAqAPjelDEufrJ53FBxabBxr6XDO2A0s9KY3
	MpYIAS46Hl0eVPYD6X+AaLwyp4oWLBOgws0V3rPTlBv6hQoj7TbJjytFpeCl9iiupf7VPXHU43YTh
	kLxp9L/fHLJBU9bjYroll+B8n4ddduS65nDo1iQhL+KxQfeJt3q8i1p6WlML5cQIsf2dW5nkOAAFR
	p8dkEarUi4DFNEifL/YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcL0o-00000002vqA-3ltJ;
	Sat, 12 Dec 2026 11:11:34 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcL0k-00000002vpe-2fmD;
	Sat, 12 Dec 2026 11:11:33 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C6E544E4198A;
	Sat, 12 Dec 2026 11:11:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 77AED60439;
	Sat, 12 Dec 2026 11:11:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6483711ED1466;
	Sat, 12 Dec 2026 12:11:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797073884; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=tKa6KLCRl5MUI8OoZe9bwL961yg7I8aLY/O/kmTWuVg=;
	b=s7fJ2hHJBXD6fe7dEt3VT8HtAslmolz8LMkxq7LMr5pJGCHpSOho5mdy4SSc+HxAuW7PMz
	BKpsLqQoDu6gPbPZ4mY1TLP07UXS6wSNvecBOk2RP8DmF4U+/pelemk+Ymge2tQ32xIt7i
	2XH1Le2bUOzdI6ZsPPj8NsSRPM1nTqb1IULPxxGzetLAJsLjkANQnUSoOB6bx5QvF7QWr7
	It2CU5EAcJw0eyOhBFwN+X08LzmYCHM7GyRfl6DlrdrU6SOCZTF3uRmz7ysnh0QcwJ/KNl
	YaK8XoZizGIhTVIFQQJ6mjmejsFM849sqicmeHSY52h1tJJRB0wgSKh/r63nYw==
Message-ID: <c82dcc13-2501-45af-906e-054deb39bc92@bootlin.com>
Date: Sat, 12 Dec 2026 12:11:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Alexey Charkov <alchark@flipper.net>, Heiko Stuebner <heiko@sntech.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 stable@vger.kernel.org
References: <20261211-rk-dwmac-shutdown-v3-1-0e4fe3cf0bbe@flipper.net>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261211-rk-dwmac-shutdown-v3-1-0e4fe3cf0bbe@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_031130_986744_7DBB28B7 
X-CRM114-Status: GOOD (  39.71  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 13:31, Alexey Charkov wrote:
> Close a running interface on shutdown, so that the DMA stops before
> kexec hands its memory to the next kernel. The Rockchip glue driver has
> no .shutdown callback and nothing else on the platform bus stops the
> controller: received frames otherwise keep landing in buffers the old
> kernel had posted, until the next kernel probes the device and resets
> it. Put the shutdown logic in a helper in the platform code, so that the
> other platform glue drivers can adopt it as they get tested.
> 
> Don't rely on userspace taking the interface down first: "kexec -e" from
> kexec-tools does, unless given --no-ifdown, but "systemctl kexec" issues
> the reboot syscall itself since systemd v261, as do initramfs loaders.
> On an RK3576 board with the link up and LAN traffic flowing, the next
> kernel then fails to unpack its initramfs ("ZSTD-compressed data is
> corrupt") or oopses later, with frames sent after the handover found in
> its memory.
> 
> Leave an interface armed for Wake-on-LAN, by the MAC or by the PHY,
> alone on power-off, as closing it detaches the PHY and asserts its
> reset, while a running DMA is harmless once the power is cut. Check for
> it under RTNL, as ethtool can still change it while devices shut down.
> 
> Drop a pending adapter reset, as its dev_open() would runtime-resume the
> device after shutdown.
> 
> Cc: stable@vger.kernel.org
> Fixes: 7ad269ea1a2b ("GMAC: add driver for Rockchip RK3288 SoCs integrated GMAC")
> Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
> Testing: on an RK3576 board. To make the problem visible, kexec with
> --no-ifdown while another host sends frames to an unused unicast address
> and the old kernel's interface is in promiscuous mode, then scan the new
> kernel's RAM through /proc/kcore for frames sent after the old kernel
> printed "Bye!". Without the fix, the next kernel failed to unpack its
> initramfs, hung before mounting the root filesystem or oopsed, and the
> scan found such frames in pages the old receive ring had posted. With
> it, 3 of 3 kexecs booted with no such frames.
> 
> The Wake-on-LAN exception on power-off is there because dev_close()
> ends in phy_detach(), which asserts the PHY reset: a board waking from
> power-off through its PHY would lose that, while a running DMA does no
> harm once the power is cut.
> 
> The other platform glue drivers will follow through net-next, once this
> reaches it.
> ---
> Changes in v3:
> - Use the helper in dwmac-rk only, leaving the other glue drivers to a
>   follow-up through net-next (Maxime)
> - Point Fixes: back at the dwmac-rk driver
> - Leave an interface alone on power-off when its PHY handles
>   Wake-on-LAN too, and check for that under RTNL (Sashiko)
> - Drop a pending adapter reset on shutdown (Sashiko)
> - Mention "systemctl kexec" in the commit message, as systemd issues the
>   reboot syscall itself since v261
> - Link to v2: https://patch.msgid.link/20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net
> 
> Changes in v2:
> - Move the shutdown hook into a stmmac_pltfr_shutdown() helper and use
>   it in every platform glue driver, calling it from the dwmac-sun8i
>   shutdown callback too (Maxime)

Thanks :)

> - Leave an interface armed for Wake-on-LAN alone on power-off
> - Point Fixes: at the original driver, which every platform glue
>   inherits the problem from
> - Link to v1: https://patch.msgid.link/20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c     |  1 +
>  .../net/ethernet/stmicro/stmmac/stmmac_platform.c  | 30 ++++++++++++++++++++++
>  .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |  1 +
>  3 files changed, 32 insertions(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> index 01fec12aa16a..1bb4833964b1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> @@ -1813,6 +1813,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
>  
>  static struct platform_driver rk_gmac_dwmac_driver = {
>  	.probe  = rk_gmac_probe,
> +	.shutdown = stmmac_pltfr_shutdown,
>  	.driver = {
>  		.name           = "rk_gmac-dwmac",
>  		.pm		= &stmmac_simple_pm_ops,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
> index fc5c62b77588..8a997331898a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
> @@ -17,6 +17,7 @@
>  #include <linux/of_net.h>
>  #include <linux/of_mdio.h>
>  #include <linux/phy.h>
> +#include <linux/rtnetlink.h>
>  
>  #include "stmmac.h"
>  #include "stmmac_platform.h"
> @@ -913,6 +914,35 @@ void stmmac_pltfr_remove(struct platform_device *pdev)
>  }
>  EXPORT_SYMBOL_GPL(stmmac_pltfr_remove);
>  
> +/**
> + * stmmac_pltfr_shutdown
> + * @pdev: pointer to the platform device
> + * Description: Closes a running interface, so that the DMA stops before
> + * kexec hands its buffers to the next kernel. Leaves an interface armed for
> + * Wake-on-LAN alone on power-off.
> + */
> +void stmmac_pltfr_shutdown(struct platform_device *pdev)
> +{
> +	struct net_device *ndev = platform_get_drvdata(pdev);
> +	struct stmmac_priv *priv = netdev_priv(ndev);
> +
> +	rtnl_lock();
> +	if (system_state == SYSTEM_POWER_OFF &&
> +	    (ndev->ethtool->wol_enabled || device_may_wakeup(&pdev->dev))) {

I don't see other drivers looking at ndev->ethtool->wol_enabled for this.


> +		rtnl_unlock();
> +		return;
> +	}
> +
> +	netif_device_detach(ndev);
> +	if (netif_running(ndev))
> +		dev_close(ndev);
> +	clear_bit(STMMAC_RESET_REQUESTED, &priv->state);
> +	rtnl_unlock();
> +
> +	cancel_work_sync(&priv->service_task);
> +}
> +EXPORT_SYMBOL_GPL(stmmac_pltfr_shutdown);

I'm sorry if this is frustrating, sashiko saying things on one side, and me on the
other, but the LLM bots have a tendency of raising so many points that the original
intent is lost.

I think we need to go simpler, your issue is that you have corruptions as DMA is kept
runnig during shutdown->kexec.

Maybe something like this would work, and wouldn't have the nasty effects of dealing
with the WoL and PHY handling aspects ?

+void stmmac_shutdown(struct device *dev)
+{
+       struct net_device *ndev = dev_get_drvdata(dev);
+       struct stmmac_priv *priv = netdev_priv(ndev);
+
+       rtnl_lock();
+       netif_device_detach(ndev);
+
+       if (netif_running(ndev)) {
+               mutex_lock(&priv->lock);
+               stmmac_disable_all_queues(priv);
+               stmmac_stop_all_dma(priv);
+               stmmac_mac_set(priv, priv->ioaddr, false);
+               mutex_unlock(&priv->lock);
+       }
+
+       rtnl_unlock();
+}
+EXPORT_SYMBOL_GPL(stmmac_shutdown);

I haven't tested though :( Can you give this a try ?

Maxime


