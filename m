Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164E2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h9a5ys/v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oRsRlrGNG6U1FyVsRr4x0VQiq8tab1pKHRtluzKpjhg=; b=h9a5ys/vcoYl1d
	r1E43ZhvSENX33yl6Ft8ctAOpjPzoO0mO2HTaCED8kXiUWl537QAtucz2mt3giLx7Tgl6mU9RFcTJ
	VeGzrCBzCx6kSgKLod+IXQwaN9QP9vhOyFj50u4oxVjP+rsdB5DfrfzFzpOTDFlD9qsSD3FTd3f9K
	KS7k3YRsc+jX5P4A65eUbsT7CyoXX8BP1CeUyyIa6yPyOgG1Ju31hWlsVk7roaugCBP0LLYj6w1yk
	p0ISzBJklOfPauHJC5e0f/b+Zs7f5OiJ1aIR0Imeb6A0TRWZ3yoUiKODa40GtiZOuDKyxx00Cxudy
	DTz6On74bvswj9TtcurA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcmz-0000000AI15-3w51;
	Wed, 02 Dec 2026 05:21:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcmy-0000000AI0y-2CJO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:21:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7E648618EC;
	Wed,  2 Dec 2026 05:21:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858A41F00893;
	Wed,  2 Dec 2026 05:21:40 +0000 (UTC)
Message-ID: <877f7259-6065-42ef-9d25-2788c126ab11@linux-m68k.org>
Date: Wed, 2 Dec 2026 15:21:37 +1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/17] PCI: Add pci_bus_size_and_assign_resources()
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
 Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, Rob Herring
 <robh@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kw@linux.com>,
 David Matlack <dmatlack@google.com>, "Rafael J . Wysocki"
 <rafael@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Len Brown <lenb@kernel.org>,
 Dominik Brodowski <linux@dominikbrodowski.net>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org, linux-parisc@vger.kernel.org,
 linux-acpi@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261125230925.2441-1-ilpo.jarvinen@linux.intel.com>
 <20261125230925.2441-2-ilpo.jarvinen@linux.intel.com>
Content-Language: en-US
From: Greg Ungerer <gerg@linux-m68k.org>
In-Reply-To: <20261125230925.2441-2-ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 26/11/26 09:09, Ilpo Järvinen wrote:
> Bridge window sizing and resource assignment must not run concurrently
> with another sizing and assignment pass or with device removal.
> Preventing that requires holding locks across both phases. Many callers
> outside of PCI core call pci_bus_size_bridges() immediately followed by
> pci_bus_assign_resources() and cannot hold the PCI core internal locks
> across the two calls.
> 
> Add pci_bus_size_and_assign_resources() into PCI core which combines
> these two operations and convert the callers that call them back to
> back.
> 
> Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
> Cc: stable@vger.kernel.org

For the coldfire changes:

Acked-by: Greg Ungerer <gerg@linux-m68k.org>

Regards
Greg



> ---
>  arch/arm/kernel/bios32.c           | 5 ++---
>  arch/m68k/coldfire/pci.c           | 3 +--
>  arch/mips/pci/pci-legacy.c         | 5 ++---
>  arch/sh/drivers/pci/pci.c          | 3 +--
>  drivers/parisc/lba_pci.c           | 7 ++-----
>  drivers/pci/hotplug/acpiphp_glue.c | 3 +--
>  drivers/pci/setup-bus.c            | 7 +++++++
>  drivers/pcmcia/cardbus.c           | 3 +--
>  include/linux/pci.h                | 1 +
>  9 files changed, 18 insertions(+), 19 deletions(-)
> 
> diff --git a/arch/arm/kernel/bios32.c b/arch/arm/kernel/bios32.c
> index ac0e890510da..555bfb091d30 100644
> --- a/arch/arm/kernel/bios32.c
> +++ b/arch/arm/kernel/bios32.c
> @@ -510,15 +510,14 @@ void pci_common_init_dev(struct device *parent, struct hw_pci *hw)
>  		/*
>  		 * We insert PCI resources into the iomem_resource and
>  		 * ioport_resource trees in either pci_bus_claim_resources()
> -		 * or pci_bus_assign_resources().
> +		 * or pci_bus_size_and_assign_resources().
>  		 */
>  		if (pci_has_flag(PCI_PROBE_ONLY)) {
>  			pci_bus_claim_resources(bus);
>  		} else {
>  			struct pci_bus *child;
>  
> -			pci_bus_size_bridges(bus);
> -			pci_bus_assign_resources(bus);
> +			pci_bus_size_and_assign_resources(bus);
>  
>  			list_for_each_entry(child, &bus->children, node)
>  				pcie_bus_configure_settings(child);
> diff --git a/arch/m68k/coldfire/pci.c b/arch/m68k/coldfire/pci.c
> index 5afb207ccc51..dd21c77c43a6 100644
> --- a/arch/m68k/coldfire/pci.c
> +++ b/arch/m68k/coldfire/pci.c
> @@ -250,8 +250,7 @@ static int __init mcf_pci_init(void)
>  	rootbus->resource[0] = &mcf_pci_io;
>  	rootbus->resource[1] = &mcf_pci_mem;
>  
> -	pci_bus_size_bridges(rootbus);
> -	pci_bus_assign_resources(rootbus);
> +	pci_bus_size_and_assign_resources(rootbus);
>  	pci_bus_add_devices(rootbus);
>  	return 0;
>  }
> diff --git a/arch/mips/pci/pci-legacy.c b/arch/mips/pci/pci-legacy.c
> index dae6dafdd6e0..ec0e42d9a895 100644
> --- a/arch/mips/pci/pci-legacy.c
> +++ b/arch/mips/pci/pci-legacy.c
> @@ -129,15 +129,14 @@ static void pcibios_scanbus(struct pci_controller *hose)
>  	/*
>  	 * We insert PCI resources into the iomem_resource and
>  	 * ioport_resource trees in either pci_bus_claim_resources()
> -	 * or pci_bus_assign_resources().
> +	 * or pci_bus_size_and_assign_resources().
>  	 */
>  	if (pci_has_flag(PCI_PROBE_ONLY)) {
>  		pci_bus_claim_resources(bus);
>  	} else {
>  		struct pci_bus *child;
>  
> -		pci_bus_size_bridges(bus);
> -		pci_bus_assign_resources(bus);
> +		pci_bus_size_and_assign_resources(bus);
>  		list_for_each_entry(child, &bus->children, node)
>  			pcie_bus_configure_settings(child);
>  	}
> diff --git a/arch/sh/drivers/pci/pci.c b/arch/sh/drivers/pci/pci.c
> index 878a27a1acfb..c91ca8f4cb1c 100644
> --- a/arch/sh/drivers/pci/pci.c
> +++ b/arch/sh/drivers/pci/pci.c
> @@ -81,8 +81,7 @@ static void pcibios_scanbus(struct pci_channel *hose)
>  		need_domain_info = 1;
>  	}
>  
> -	pci_bus_size_bridges(hose->bus);
> -	pci_bus_assign_resources(hose->bus);
> +	pci_bus_size_and_assign_resources(hose->bus);
>  	pci_bus_add_devices(hose->bus);
>  }
>  
> diff --git a/drivers/parisc/lba_pci.c b/drivers/parisc/lba_pci.c
> index 5197a3c93c70..39ab93ba458b 100644
> --- a/drivers/parisc/lba_pci.c
> +++ b/drivers/parisc/lba_pci.c
> @@ -1639,11 +1639,8 @@ lba_driver_probe(struct parisc_device *dev)
>  	if (is_pdc_pat()) {
>  		/* assign resources to un-initialized devices */
>  
> -		DBG_PAT("LBA pci_bus_size_bridges()\n");
> -		pci_bus_size_bridges(lba_bus);
> -
> -		DBG_PAT("LBA pci_bus_assign_resources()\n");
> -		pci_bus_assign_resources(lba_bus);
> +		DBG_PAT("LBA pci_bus_size_and_assign_resources()\n");
> +		pci_bus_size_and_assign_resources(lba_bus);
>  
>  #ifdef DEBUG_LBA_PAT
>  		DBG_PAT("\nLBA PIOP resource tree\n");
> diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
> index 78e3effbb32d..632344f34cae 100644
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -465,8 +465,7 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
>  		max = pci_scan_bridge(bus, dev, max, 1);
>  		if (dev->subordinate) {
>  			pcibios_resource_survey_bus(dev->subordinate);
> -			pci_bus_size_bridges(dev->subordinate);
> -			pci_bus_assign_resources(dev->subordinate);
> +			pci_bus_size_and_assign_resources(dev->subordinate);
>  		}
>  	}
>  }
> diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
> index ed16ef7c26fa..29ec9ba59d92 100644
> --- a/drivers/pci/setup-bus.c
> +++ b/drivers/pci/setup-bus.c
> @@ -2492,3 +2492,10 @@ void pci_assign_unassigned_bus_resources(struct pci_bus *bus)
>  	__pci_bus_assign_resources(bus, &add_list, NULL);
>  }
>  EXPORT_SYMBOL_GPL(pci_assign_unassigned_bus_resources);
> +
> +void pci_bus_size_and_assign_resources(struct pci_bus *bus)
> +{
> +	pci_bus_size_bridges(bus);
> +	__pci_bus_assign_resources(bus, NULL, NULL);
> +}
> +EXPORT_SYMBOL_GPL(pci_bus_size_and_assign_resources);
> diff --git a/drivers/pcmcia/cardbus.c b/drivers/pcmcia/cardbus.c
> index 5e5cf2c3e2c8..19df3f9228a7 100644
> --- a/drivers/pcmcia/cardbus.c
> +++ b/drivers/pcmcia/cardbus.c
> @@ -81,8 +81,7 @@ int __ref cb_alloc(struct pcmcia_socket *s)
>  	/*
>  	 * Size all resources below the CardBus controller.
>  	 */
> -	pci_bus_size_bridges(bus);
> -	pci_bus_assign_resources(bus);
> +	pci_bus_size_and_assign_resources(bus);
>  	cardbus_config_irq_and_cls(bus, s->pci_irq);
>  
>  	/* socket specific tune function */
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index aa3765a20a96..d89aeb7c9ff7 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -1569,6 +1569,7 @@ resource_size_t pcibios_retrieve_fw_addr(struct pci_dev *dev, int idx);
>  void pci_bus_assign_resources(const struct pci_bus *bus);
>  void pci_bus_claim_resources(struct pci_bus *bus);
>  void pci_bus_size_bridges(struct pci_bus *bus);
> +void pci_bus_size_and_assign_resources(struct pci_bus *bus);
>  int pci_claim_resource(struct pci_dev *, int);
>  int pci_claim_bridge_resource(struct pci_dev *bridge, int i);
>  void pci_assign_unassigned_resources(void);


