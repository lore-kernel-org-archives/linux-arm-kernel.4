Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE49606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e/PTgpbT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMUnKwzT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=joNlf8ObQvYdg8krs2LWExtp/grR7XUuIqRL/MlPB5c=; b=e/PTgpbTVQejk12fMZvMIj4IBU
	E/giVlxa8sASoZk8Gbm73Gv7pr8hojbzYATGa4iHkWJepMs3AfFTUJPYg8qy2eZaID6Ul8s5vi7sL
	s7LsV1+QSFmVUbact86fxQYlgVmya0glj4mnVLcl8VdMnW5ebkEIpm9h6+7wSV++S7a199hANn+jd
	ZRI/MUjAWpYkWxelIbSwi+uNIVRWHPTLoOkVsH+3W/UplDGFUx9o3oe4CKc+iSVkG0KKpMztpBj7L
	W9P7XFY0Djl/TAohj/JB/lm/EeEjSPGHjptFY+u9Phed9KDuZpJyxFDG20wZQO7Qrlfa6VYr/2WLi
	C/fu8p7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdyvI-0000000FLvw-2Gwm;
	Thu, 17 Dec 2026 00:00:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdyvH-0000000FLvq-2ld1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:00:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C112160CA2;
	Thu, 17 Dec 2026 00:00:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3DC1F01564;
	Thu, 17 Dec 2026 00:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465638;
	bh=joNlf8ObQvYdg8krs2LWExtp/grR7XUuIqRL/MlPB5c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZMUnKwzTybbmVi5EOtcGCkxh8jtCOUI+stFhGtV/gdZCGATCgb57oRJE+EMOHiEaw
	 VIlfunL7nDzAgSU5UYXtsPc9EuMblsvj8ztQtdgssL/rLG7Qh9j8paWPWgT9Qd9ItA
	 9+8GqTR2ch1tiS4liBkXT9yymwo+gYATRFyQiKM3rCrulgNhCxokw+qX097dLgdKiU
	 W/1OV+ly3k7ABcko9HQwuiYRsYvL+xo60OYVgzQ3GbF8a8PKPU5APJ+8SMRTXPW/cL
	 6vwkcBc8ak9ffn0dvaKjXXB8h9xk3hXv7bwZIKQxm9jWESb8xntxqiDRoornB13j88
	 F5Ut7hE26O6FA==
Received: by pali.im (Postfix)
	id 19C9B82F; Thu, 17 Dec 2026 01:00:35 +0100 (CET)
Date: Thu, 17 Dec 2026 01:00:35 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4] PCI: mvebu: Assert PERST# during Secondary Bus Reset
Message-ID: <20261217000035.fkonayjs2xwurggq@pali>
References: <20261216234135.270591-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216234135.270591-1-rosenp@gmail.com>
User-Agent: NeoMutt/20180716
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday 16 December 2026 15:41:35 Rosen Penev wrote:
> A Secondary Bus Reset of a Root Port makes the emulated bridge put the
> link in hot reset (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't reset
> fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips only
> return to their boot ROM on PERST# or power-on, so once their firmware
> has run, the driver can't be bound to them again until the board is
> rebooted. A "bus" reset is the only reset method these devices have.
> 
> When the port has a reset GPIO, also assert PERST# for as long as
> PCI_BRIDGE_CTL_BUS_RESET is set. pci_reset_secondary_bus() holds the
> bit for 2 ms, more than the 100 us PERST# minimum (Tperst), and
> pci_bridge_wait_for_secondary_bus() then waits for the device to come
> back, as after any bus reset.
> 
> Config writes run under pci_lock, a raw spinlock, so do this only when
> the reset GPIO can't sleep. Ports with a GPIO that can sleep, or with no
> reset GPIO at all, keep the hot reset alone.
> 
> Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
> MPP46) by unbinding mwlwifi, resetting the device through sysfs (its only
> reset method is "bus") and binding mwlwifi again: without this patch the
> driver times out waiting for the boot ROM every time, with it the
> firmware loads again every time on either radio.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
> Changes in v4:
> - Drop the core patches ("PCI: Save Root Port state before resetting it
>   with reset_root_port()" and "PCI: Export pci_reset_secondary_bus()"):
>   instead of implementing reset_root_port(), drive PERST# from the
>   emulated bridge's Secondary Bus Reset bit, since PERST# resets the
>   device below the port rather than the port itself (Bjorn).
> - Only use reset GPIOs that can't sleep, as config writes hold pci_lock.
> - v3: https://lore.kernel.org/linux-pci/20261210234128.373447-1-rosenp@gmail.com
> 
>  drivers/pci/controller/pci-mvebu.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
> index 4e9544d61622..b08c1aa42b12 100644
> --- a/drivers/pci/controller/pci-mvebu.c
> +++ b/drivers/pci/controller/pci-mvebu.c
> @@ -775,12 +775,23 @@ mvebu_pci_bridge_emul_base_conf_write(struct pci_bridge_emul *bridge,
>  
>  	case PCI_INTERRUPT_LINE:
>  		if (mask & (PCI_BRIDGE_CTL_BUS_RESET << 16)) {
> +			bool reset = new & (PCI_BRIDGE_CTL_BUS_RESET << 16);
>  			u32 ctrl = mvebu_readl(port, PCIE_CTRL_OFF);
> -			if (new & (PCI_BRIDGE_CTL_BUS_RESET << 16))
> +
> +			if (reset)
>  				ctrl |= PCIE_CTRL_MASTER_HOT_RESET;
>  			else
>  				ctrl &= ~PCIE_CTRL_MASTER_HOT_RESET;
>  			mvebu_writel(port, ctrl, PCIE_CTRL_OFF);
> +
> +			/*
> +			 * Some devices only fully reset on PERST#, so hold it
> +			 * for as long as the Secondary Bus Reset is set. Config
> +			 * writes run under pci_lock, so only a reset GPIO that
> +			 * can't sleep is usable here.
> +			 */
> +			if (port->reset_gpio && !gpiod_cansleep(port->reset_gpio))
> +				gpiod_set_value(port->reset_gpio, reset);
>  		}
>  		break;
>  
> -- 
> 2.56.1
> 

NAK.

This is mixing two completely different type resets.

PCI_BRIDGE_CTL_BUS_RESET is triggering the Hot Reset, which is Non-Fundamental Reset.
PERST# pin is triggering the Warm Reset, which is Fundamental Reset.

The emulated bridge is implementing the PCIe Root Port and so its config
space should conform to the PCI Bridge. It should not trigger the Warm reset.

If you have a problem with particular endpoint device, which requires
the PERST# reset, then it is either an issue with the endpoint device or
with endpoint driver. Afaik mwlwifi driver is not part of the linux
kernel and when I saw it in the past it was in bad shape, so I would not
be surprise if it does not work correctly with different types of
resets. If there is an (HW) issue with device and the Non-fundamental
reset is not enough, then the device driver should trigger the
fundamental reset. And not misusing the controller driver for triggering
the fundamental reset when non-fundamental was requested.

When only only controller driver changes what the non-fundamental reset
will do, then it means that this issue would be present with also all
other controller drivers.

This emulated bridge should do the same thing as any other real HW
bridge which conforms to the PCIe Root spec.

