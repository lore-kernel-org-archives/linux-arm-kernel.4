Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCC4606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AkGUNXke;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJ716upG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=91iJ2HyBpu1ss4Tiie+F+y9LccmigqVtK9qgq0cWZ/g=; b=AkGUNXkeRCjQTu4FrHpuR/O6h4
	VZ4ZVFeGIYb5FgSb9g6+bjORAGsj33daDNkl7cgRtZ2+wdiXw52qltaNrd3M2UUDeRAyEWOUp/uN+
	qzN6Nj2zSOOfkjXgH1R9svx84HCbMYF9V+gfB5iPwY0x8T2N4Fe4POH/HPU4OEPHYxwdbyYTYNOo1
	MCU/646X9AyH2eD/cOVCGCfft0XnzQhpwbpA9YePmBJBFhhTZ6Zl8XYnGKJvqhxZf9J4jsGNleG0Q
	mj/9t5vTbfDPmQwS+mprBxdlcp2/88v+O1X6qvjWRMG/B9sk3UNLaceF6FMUXyZBo7+rU5RYRnqDw
	Q4E7qSjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf578-00000005UYt-37Gq;
	Sun, 20 Dec 2026 00:49:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf574-00000005UX6-25C6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:49:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 836856132F;
	Sun, 20 Dec 2026 00:49:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C066B1F000DA;
	Sun, 20 Dec 2026 00:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727761;
	bh=91iJ2HyBpu1ss4Tiie+F+y9LccmigqVtK9qgq0cWZ/g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CJ716upGo6Siu8OTC7ZlXY4MH0qWndYQijblZKon55Av4rxN8y/756q3YsuuAq79N
	 +o19NCk86Q/FF6BssfCoYk0cCHLtCTOJ6jWm6Tmg35+TvkDfm8Ntx2QZT1Y7G5ohPb
	 Lw/vHwsWuQb2WutultcF5RjJPk109y/DcWRAOHDHMGm21rBqiCKqFlZrvwXTZJ4MmC
	 hXK79fT8akFzerwUq4zNGiACD1E8ivtTLHcy52GVZmx7KNNYu6em4G2ofOH0qmhVzB
	 /f+8zm7TYSCBWE7rz2RAdt8rTNeqzV+vrI3SCijM2vVZRvxuHYcclzScK132vxNz9U
	 kqhedMrKy/H7A==
Subject: Re: [PATCH net-next v10 4/4] net: stmmac: Add BCM8958x driver to build system
From: netdev-bot+sashiko@kernel.org
To: jitendra.vegiraju@broadcom.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, richardcochran@gmail.com, linux@armlinux.org.uk,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-kernel@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, bcm-kernel-feedback-list@broadcom.com,
 bpf@vger.kernel.org, horms@kernel.org, florian.fainelli@broadcom.com,
 quic_abchauha@quicinc.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com
Date: Sun, 20 Dec 2026 00:49:19 +0000
Message-ID: <179772775932.3147.7426570943164310572@kernel.org>
In-Reply-To: <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] `config DWMAC_BRCM` declares `depends on COMMON_CLK` (Kconfig
  line 427), but the driver it builds never uses the clock framework.
- [Low] `config DWMAC_BRCM` depends only on PCI (and COMMON_CLK), but the
  driver cannot work without MSI or MSI-X.

--

net: stmmac: Add BCM8958x driver to build system

This adds a DWMAC_BRCM Kconfig entry and a Makefile rule so the BCM8958x
PCI glue driver (dwmac-brcm.c) gets built. It also adds a MAINTAINERS
entry for the new driver files.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> index c3346b686999e..6f482ba87ead4 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> @@ -421,6 +421,17 @@ config DWMAC_LOONGSON
>  	  This selects the LOONGSON PCI bus support for the stmmac driver,
>  	  Support for ethernet controller on Loongson-2K1000 SoC and LS7A1000 bridge.
>  
> +config DWMAC_BRCM
> +	tristate "Broadcom XGMAC support"
> +	depends on PCI

[Severity: Low]
Should this also depend on PCI_MSI?

brcm_config_multi_msi() in dwmac-brcm.c asks for exactly BRCM_VECTOR_MAX
vectors and has no INTx fallback:

	ret = pci_alloc_irq_vectors(pdev, BRCM_VECTOR_MAX, BRCM_VECTOR_MAX,
				    PCI_IRQ_MSI | PCI_IRQ_MSIX);

With CONFIG_PCI_MSI=n, the pci_alloc_irq_vectors_affinity() stub in
include/linux/pci.h does this:

	if ((flags & PCI_IRQ_INTX) && min_vecs == 1 && dev->irq)
		return 1;
	return -ENOSPC;

PCI_IRQ_INTX is not set and min_vecs is 9, so this always returns
-ENOSPC. dwxgmac_brcm_pci_probe() then fails with "failed to configure
IRQ".

In that configuration the module builds, loads and binds to the device,
but probe can never succeed. Would adding depends on PCI_MSI, or an INTx
fallback, be the better choice here?

> +	depends on COMMON_CLK

[Severity: Low]
Is the COMMON_CLK dependency needed?

dwmac-brcm.c includes <linux/clk-provider.h>, but it never calls a clk
consumer or clk-provider API. Its only clock-related code is two fixed
rates in brcm_plat_data_setup():

	plat->clk_ptp_rate = 125000000;
	plat->clk_ref_rate = 250000000;

stmmac_libpci.c has no clk usage either, and STMMAC_ETH does not depend
on COMMON_CLK. DWMAC_MOTORCOMM is a similar PCI glue driver. It also
sets plat->clk_ref_rate and uses only depends on PCI and select
STMMAC_LIBPCI.

As written, this hides the driver on PCI kernels built with
COMMON_CLK=n. Could the dependency and the unused clk-provider.h
include be dropped?

> +	select STMMAC_LIBPCI
> +	help
> +	  Support for ethernet controllers on Broadcom BCM8958x SoCs.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218015600.162555-1-jitendra.vegiraju%40broadcom.com

