Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F363E606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yH5x6FZq;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=DJxpPsJl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UiBVAL4+0Oe3AgK2wnsRpd1y8XfSb4MCJXp0KBmby/k=; b=yH5x6FZqkEBOAsQmhU7dr+OvWC
	QmnKY7BaAX79VO5ZvrMSKlz7WmXgGiEIlZlTA2VeHzdPUkwuhofgJ7dklW+28nSPGWHgHsNHFOWcD
	HCKDwe1w7eIkqaqRxAqTZuFxy+O5GKhzJLEgj8hNq1EwicEKIrzYO12Qzz+ZEv/CaR2UsSNRQA+xX
	4YH9w0bysAW688XfBb/K+VM7xWPwYUWrGJxBOTw9kMT73lEVGUcyC/2DgpHvxEsT8qmsydqjG3Fsa
	fwWrEWpcFWB7goMUpuws3vhrI3Vo5/UsNOn56NeQ8vYz60PzwxoTLXFnmOe1s2/t0do7YRUgOY5p0
	0gsK7QGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdokX-0000000DoZE-0Hsm;
	Wed, 16 Dec 2026 13:08:53 +0000
Received: from inva129.nxp.com ([92.121.32.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdokT-0000000DoY6-3Qh2;
	Wed, 16 Dec 2026 13:08:52 +0000
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id A746E600008B;
	Wed, 16 Dec 2026 14:08:45 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BSTm5yXzRN4l; Wed, 16 Dec 2026 14:08:44 +0100 (CET)
Received: from inva024.eu-rdc02.nxp.com (inva024.eu-rdc02.nxp.com [134.27.226.22])
	by inva129.nxp.com (Postfix) with ESMTP id CACCB600008D;
	Wed, 16 Dec 2026 14:08:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com CACCB600008D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797426524;
	bh=UiBVAL4+0Oe3AgK2wnsRpd1y8XfSb4MCJXp0KBmby/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=DJxpPsJlOIAt8/Z/NYxBFqQQdjOivjxfoCgza/E7dVleDiBY6gBQduZ3wenjRzINk
	 jiZQyCMM+6XyB3NougziZT4hBssqm6JesdgP7LcHZZ4YWebWtxgAg1Yv4e83isANs+
	 RYGt9RKx6+VX2km8rHjRP5ZZhcQyIrKidBDeODeVXSSeG/mg68hfPLpXTpnxvv7PJo
	 YjNL1YDHlf1czqxMFlxeEKHfHxNLcLGrAmLTiFxckn7R/voAKM9qXlyGHg410or7dY
	 SLyK3SL/UavUDhw8ddlyb7JxjpqbepUJxNwnxvmYNmeCedJ5e+5Is6rIZMj5mFCg/d
	 6m6NaLXuxvbQQ==
Received: from lsv051416.swis.nl-cdc01.nxp.com (lsv051416.swis.nl-cdc01.nxp.com [10.168.48.122])
	by inva024.eu-rdc02.nxp.com (Postfix) with ESMTP id 772E220351;
	Wed, 16 Dec 2026 14:08:44 +0100 (CET)
Date: Wed, 16 Dec 2026 14:08:44 +0100
From: Jan Petrous <jan.petrous@oss.nxp.com>
To: Vladimir Oltean <olteanv@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>,
	NXP S32 Linux Team <s32@nxp.com>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bogdan Hamciuc <bogdan.hamciuc@nxp.com>,
	Ionut Vicovan <ionut.vicovan@nxp.com>, Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Chester Lin <chester62515@gmail.com>,
	Matthias Brugger <mbrugger@suse.com>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Cochran <richardcochran@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
	Alexandru-Catalin Ionita <alexandru-catalin.ionita@nxp.com>,
	Ghennadi Procopciuc <ghennadi.procopciuc@nxp.com>,
	Bogdan Roman <bogdan-gabriel.roman@nxp.com>
Subject: Re: [PATCH RFC v4 09/15] phy: freescale: s32g: Add SerDes subsystem
 PHY
Message-ID: <ayKNXOAkSYchGQdv@lsv051416.swis.nl-cdc01.nxp.com>
References: <20261125-s32g_serdes-v4-0-3bfe0589be8d@oss.nxp.com>
 <20261125-s32g_serdes-v4-9-3bfe0589be8d@oss.nxp.com>
 <awbmvSYZ9RJ6agIu@skbuf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awbmvSYZ9RJ6agIu@skbuf>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_050850_001152_583C22DE 
X-CRM114-Status: GOOD (  40.10  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

On Wed, Nov 25, 2026 at 04:44:28PM +0200, Vladimir Oltean wrote:
> Hi Jan,
> 
> On Wed, Nov 25, 2026 at 10:33:51AM +0100, Jan Petrous via B4 Relay wrote:
> > From: Vincent Guittot <vincent.guittot@linaro.org>
> > 
> > Each S32G SerDes subsystem is made of one PCIe controller, two XPCS and
> > a shared 2-lane combo PHY. The lanes carry PCIe and/or SGMII.
> > 
> > Add the SerDes subsystem driver: the PCIe PHY, the combo PHY bring-up
> > and the setup of the XPCS instances. A MAC gets its phylink PCS through
> > s32g_serdes_pcs_create(), which also creates a device link, so that the
> > MAC is unbound and suspended before the SerDes.
> > 
> > SS_RW_REG_0[SUBSYS_MODE] is derived at probe from the consumers' phys
> > references to the SerDes node, <lane type instance max-speed>: a PCIe
> > root port names its lanes, a MAC names its lane, the XPCS instance it
> > is wired to and the highest speed the lane is wired for, 1000 in this
> > series. The driver walks the tree for them, as the mux is programmed before
> > the reset is released, long before the consumers probe. Each supported
> > mode has a unique lane mux; a lane nobody references takes the function
> > it has in the first matching mode. The reference clock rate is
> > validated against the derived mode.
> > 
> > The SerDes provides one PHY for the PCIe link, whatever its width, and
> > one PHY per XPCS instance in use. The XPCS lane PHY has no operations:
> > the lane is brought up with the SerDes, and the MAC drives it through
> > the PCS, which it gets from s32g_serdes_pcs_create() with its own node.
> > 
> > After the subsystem reset is released, the PHY needs up to 5.2 ms to
> > become operational (MPLL_STATE). Poll it before any further PHY or XPCS
> > PMA access, in every mode.
> > 
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Co-developed-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
> > Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
> > Co-developed-by: Alexandru-Catalin Ionita <alexandru-catalin.ionita@nxp.com>
> > Signed-off-by: Alexandru-Catalin Ionita <alexandru-catalin.ionita@nxp.com>
> > Co-developed-by: Ghennadi Procopciuc <ghennadi.procopciuc@nxp.com>
> > Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@nxp.com>
> > Co-developed-by: Ionut Vicovan <Ionut.Vicovan@nxp.com>
> > Signed-off-by: Ionut Vicovan <Ionut.Vicovan@nxp.com>
> > Co-developed-by: Bogdan Roman <bogdan-gabriel.roman@nxp.com>
> > Signed-off-by: Bogdan Roman <bogdan-gabriel.roman@nxp.com>
> > Co-developed-by: Jan Petrous (OSS) <jan.petrous@oss.nxp.com>
> > Signed-off-by: Jan Petrous (OSS) <jan.petrous@oss.nxp.com>
> > ---
> 
> I am trying to spend some time to understand this design. I have a few
> basic questions:

Thanks for looking at it.
> 
> - Simply explained, what do you gain by integrating with the Generic PHY framework?
>   The XPCS has a dummy phy_ops. Clearly this means phy_init(), phy_power_on(),
>   phy_set_mode_ext() etc will do nothing for it. Who and why is better
>   off if it exists?

For PCIe, the root port is a real Generic PHY consumer: the controller
takes the PHY with devm_of_phy_get() and calls phy_init(),
phy_set_mode_ext() and phy_power_on() on it.

For the MAC side, the phys entry is what matters, not the PHY object.
The SerDes driver collects the phys references of all its consumers at
probe and derives SS_RW_REG_0[SUBSYS_MODE] from them, so the lane routing
is described by the consumers instead of by a mode number in the SerDes
node (the original v2 'nxp,sys-mode' vendor property). dwmac-s32 then
finds its XPCS through pcs-handle and takes the instance from the same
phys entry. No driver calls phy_get() on the XPCS lane PHY.

So you are right that the XPCS lane PHY object itself buys nothing; it
only exists so that the phys reference has something to resolve to.
What I want to keep is the routing description in the consumers' phys
entries, since that replaced 'nxp,sys-mode'. Would you rather see the
dummy PHY dropped and the SGMII phys entry kept as a pure routing
description, or do you have a different way in mind to describe which
lane and XPCS instance a MAC uses?

> 
> - If you have 2 physical lanes, why do you have 3 Generic PHY objects?
>   Why not a Generic PHY object per lane?

There are never more than two at a time. The driver creates one PHY for
the PCIe link and one per XPCS instance in use; 3 is the number of kinds
(PCIe, XPCS0, XPCS1). For SerDes_0 on S32G3:

  mode 0  PCIe x2                      1 PHY
  mode 1  PCIe x1 + XPCS0 (GMAC0)      2 PHYs
  mode 2  PCIe x1 + XPCS1 (PFE MAC2)   2 PHYs
  mode 3  XPCS0 + XPCS1                2 PHYs

The PCIe PHY is per link and not per lane because of the x2 case: both
lanes share the PLL and the reset, and the controller brings them up
together.

> 
> - Does the lane mux need to be programmed by the kernel driver? Does it
>   ever need to change at runtime? How do previous boot layers use the
>   SerDes? If you leave the lane mux set by a previous boot layer, and
>   make the device tree describe that configuration as read-only, what
>   doesn't work for your use cases?
> 
It does not change at runtime. It follows the board wiring (on the
reference boards, the switch setting).

Today the only boot layer that touches the SerDes is NXP's BSP U-Boot.
Mainline U-Boot has no S32G support yet, and TF-A never writes the
SerDes registers. The BSP U-Boot takes the mode from its own environment
(a "hwconfig" string such as "serdes1:mode=xpcs0&xpcs1,clock=ext,
fmhz=125"), programs the SerDes for its PCIe and network use, and then
rewrites the kernel DT to match: it adds 'nxp,sys-mode' and its own phys
and clock entries. That is the downstream model the DT reviewers turned
down on v2, with the mode living in a bootloader variable instead of the
DT. And what the bootloader picks is a configuration choice, not
something it can report about the board: on our RDB3 the stock BSP
U-Boot puts SerDes_1 in mode 4 (2.5G, 125 MHz), while our DT for the
same board and switch setting uses mode 3 (1G, 100 MHz). Both are valid
for that wiring.

The kernel still has to be able to program it in two cases where no
bootloader runs before it:

1) Resume from suspend to RAM. In S32G standby only a small always-on
   part of the chip keeps power, and the SerDes is not part of it. On
   wake-up the BootROM runs TF-A, and TF-A's BL2 jumps straight to the
   BL31 warm entry and back into the kernel, without loading U-Boot. So
   the SerDes comes back unconfigured, and the driver programs it again
   in its resume callback from the mode it derived at probe.

2) Booting Linux directly from TF-A. NXP's TF-A has a build option for
   that (S32_LINUX_KERNEL_AS_BL33), and then nothing before the kernel
   touches the SerDes.

The driver writes SUBSYS_MODE together with the reference clock select
while it holds the SerDes and PCIe resets, then releases them and waits
for MPLL_STATE; the BSP U-Boot uses the same sequence. Since the driver
owns those resets, it needs to know the mode it writes, and the DT is
where that comes from.

If it helps, the driver could also compare the derived mode with what a
previous boot layer left in SS_RW_REG_0 and warn on a mismatch.

Thanks,
Jan

