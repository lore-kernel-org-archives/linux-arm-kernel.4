Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0B8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ktqb+rBR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7NrE5ut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wYtc3ICKldMVKTLORuuQCrgsN8SJDhdze7tCPbPdDgw=; b=Ktqb+rBRfPaTuGwzoP3/TyQl3S
	WSoRJbWx/eVLhR4yzruGLM2kLvMmkr368A2eWtqpfwtizxuemqHbhTsA5OyZNjj2kWcigDY+xNt0N
	6QqxbmwCR7HCJ1heen3SlGkE7ofNuuXAuhUWjxRupkDjLptQKcAwz/pkB3dhpwFrc1DlBpNRXHGCs
	SynZF/U0kwqdsIUNu/kwKbA/GjB867yNPhF1N+ii8U1s5Fe2mIjH6j9PHNbPmGmCXR1eCWcPChcPM
	soF3NE3B1tSWzHqGanBmNdyZwdPkuCyQ7sA41tAsn1j5asCzXOMaqwm1l72t55QUBfaX5DP4oyNZD
	A9ZLaFgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD69-0000000HAPT-2DO3;
	Thu, 17 Dec 2026 15:08:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD66-0000000HAPA-3bMW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:08:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4EF4E43956;
	Thu, 17 Dec 2026 15:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D437F1F01564;
	Thu, 17 Dec 2026 15:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520126;
	bh=wYtc3ICKldMVKTLORuuQCrgsN8SJDhdze7tCPbPdDgw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f7NrE5utl7bEftApz8+909/orX+ts2YuIsqGT7OQRymeitS9Yhdmx7CSzgr5bENl4
	 XIgHX/TFy2EAFTSI86y9b/NWyFtxaqiESmin3G1QwgKXBfq+dPkm/LnFSRG+JIDTup
	 Wu6lKPg1r88GhrnZGzuQbZD4iBjs2Q22CIYObeGXfOUT6I/Sr414dLx1umngJaaH8J
	 MjCdS+DQ2rvojfxxjH6YLqoazVmWGxzCSoYH2iQsQMkGvOM8bbmh6pQb4aCg1e+DNs
	 xuHo7qCvVx1d10uOegwpIgusI0Chtl1wExRaSlqrWN2mvZLgmbdMWQ4F7UcobevfYm
	 1taThS4Vxir2w==
Received: by pali.im (Postfix)
	id 713FE51B; Thu, 17 Dec 2026 16:08:42 +0100 (CET)
Date: Thu, 17 Dec 2026 16:08:42 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4] PCI: mvebu: Assert PERST# during Secondary Bus Reset
Message-ID: <20261217150842.ggevczlhp7jvzen4@pali>
References: <20261216234135.270591-1-rosenp@gmail.com>
 <20261217000035.fkonayjs2xwurggq@pali>
 <179751838585.62896.1416027327664143975.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179751838585.62896.1416027327664143975.b4-reply@b4>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday 17 December 2026 20:09:45 Manivannan Sadhasivam wrote:
> On 2026-12-17 01:00 +0100, Pali Rohár wrote:
> > On Wednesday 16 December 2026 15:41:35 Rosen Penev wrote:
> > > A Secondary Bus Reset of a Root Port makes the emulated bridge put the
> > > link in hot reset (PCIE_CTRL_MASTER_HOT_RESET). Some devices don't reset
> > > fully on a hot reset: the Marvell 88W8864 and 88W8964 Wi-Fi chips only
> > > return to their boot ROM on PERST# or power-on, so once their firmware
> > > has run, the driver can't be bound to them again until the board is
> > > rebooted. A "bus" reset is the only reset method these devices have.
> > > 
> > > When the port has a reset GPIO, also assert PERST# for as long as
> > > PCI_BRIDGE_CTL_BUS_RESET is set. pci_reset_secondary_bus() holds the
> > > bit for 2 ms, more than the 100 us PERST# minimum (Tperst), and
> > > pci_bridge_wait_for_secondary_bus() then waits for the device to come
> > > back, as after any bus reset.
> > > 
> > > Config writes run under pci_lock, a raw spinlock, so do this only when
> > > the reset GPIO can't sleep. Ports with a GPIO that can sleep, or with no
> > > reset GPIO at all, keep the hot reset alone.
> > > 
> > > Tested on a Linksys WRT3200ACM (two 88W8964 radios, PERST# on MPP45 and
> > > MPP46) by unbinding mwlwifi, resetting the device through sysfs (its only
> > > reset method is "bus") and binding mwlwifi again: without this patch the
> > > driver times out waiting for the boot ROM every time, with it the
> > > firmware loads again every time on either radio.
> > > 
> > > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > > ---
> > > Changes in v4:
> > > - Drop the core patches ("PCI: Save Root Port state before resetting it
> > >   with reset_root_port()" and "PCI: Export pci_reset_secondary_bus()"):
> > >   instead of implementing reset_root_port(), drive PERST# from the
> > >   emulated bridge's Secondary Bus Reset bit, since PERST# resets the
> > >   device below the port rather than the port itself (Bjorn).
> > > - Only use reset GPIOs that can't sleep, as config writes hold pci_lock.
> > > - v3: https://lore.kernel.org/linux-pci/20261210234128.373447-1-rosenp@gmail.com
> > > 
> > >  drivers/pci/controller/pci-mvebu.c | 13 ++++++++++++-
> > >  1 file changed, 12 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/drivers/pci/controller/pci-mvebu.c b/drivers/pci/controller/pci-mvebu.c
> > > index 4e9544d61622..b08c1aa42b12 100644
> > > --- a/drivers/pci/controller/pci-mvebu.c
> > > +++ b/drivers/pci/controller/pci-mvebu.c
> > > @@ -775,12 +775,23 @@ mvebu_pci_bridge_emul_base_conf_write(struct pci_bridge_emul *bridge,
> > >  
> > >  	case PCI_INTERRUPT_LINE:
> > >  		if (mask & (PCI_BRIDGE_CTL_BUS_RESET << 16)) {
> > > +			bool reset = new & (PCI_BRIDGE_CTL_BUS_RESET << 16);
> > >  			u32 ctrl = mvebu_readl(port, PCIE_CTRL_OFF);
> > > -			if (new & (PCI_BRIDGE_CTL_BUS_RESET << 16))
> > > +
> > > +			if (reset)
> > >  				ctrl |= PCIE_CTRL_MASTER_HOT_RESET;
> > >  			else
> > >  				ctrl &= ~PCIE_CTRL_MASTER_HOT_RESET;
> > >  			mvebu_writel(port, ctrl, PCIE_CTRL_OFF);
> > > +
> > > +			/*
> > > +			 * Some devices only fully reset on PERST#, so hold it
> > > +			 * for as long as the Secondary Bus Reset is set. Config
> > > +			 * writes run under pci_lock, so only a reset GPIO that
> > > +			 * can't sleep is usable here.
> > > +			 */
> > > +			if (port->reset_gpio && !gpiod_cansleep(port->reset_gpio))
> > > +				gpiod_set_value(port->reset_gpio, reset);
> > >  		}
> > >  		break;
> > >  
> > > -- 
> > > 2.56.1
> > > 
> > 
> > NAK.
> > 
> > This is mixing two completely different type resets.
> > 
> > PCI_BRIDGE_CTL_BUS_RESET is triggering the Hot Reset, which is Non-Fundamental Reset.
> > PERST# pin is triggering the Warm Reset, which is Fundamental Reset.
> > 
> > The emulated bridge is implementing the PCIe Root Port and so its config
> > space should conform to the PCI Bridge. It should not trigger the Warm reset.
> > 
> 
> This is not set in stone. Technically speaking, PERST# belongs to a Root Port
> though the base spec or CEM is not clear in defining it, but we do place the
> PERST# signal in the Root Port devicetree nodes.

That is correct. The endpoint device is connected to the Root Port and
for resetting the line from the root port (which triggers the reset of
the endpoint device) there are many options how to do it: cold reset,
warm reset, hot reset, function level reset, (maybe more? I do not
remember now).

Warm reset is out-of-band type of reset via PERST# pin and hence it
makes sense to define it as part of the Root port.

But it is not important how the Warm reset is done. Theoretically
CPU/SoC could have a special register for it (not via GPIO subsystem)
and it will do it via its own to pull the PERST# pin. This is for
example case when using PCIe switches. They have one upstream PCIe port
and N downstream PCIe ports. PERST# pin for each downstream port can be
connected to CPU via GPIOs, or they can be controlled via proprietary
protocol of the ports of PCIe switch. I saw already saw it that some
special/extension of PCIe config space of the PCIe switch ports were
used to control PERST# pin of those ports, no GPIO at all.

So how to trigger the Warm reset is the thing of the driver which
controls PCIe Root port (GPIO, special thing, proprietary protocol,
etc...), and if it is GPIO, it makes sense to be in device tree node.

> But I do agree with you that this is not the *best place* to handle PERST#.
> Unfortunately, we do not have hooks in the PCI core to handle PERST# so far.

Maybe it should make sense to define helper function which triggers the
Warm Reset on the bus from the specified root port?

Because putting things here and there, in endpoint driver and controller
drive, in quirk table and other places... all this makes just a mess
without any system.

Anyway, I suggested this about 6 years ago, but nobody supported my idea.
Somewhere on the list should be my email with all details.

And we are returning here again.

Lets start with defining a simple API "int pci_warm_reset(struct dev*...);"
which will take the root port device and if the PERST# pin is defined in
DT, then it will use it for triggering PCIe Warm reset.

And drivers can start using it if they figure out that PCIe wifi card is
in broken state (because of HW bugs) from which it cannot be fixed via
in-band resets (like hot reset or function level reset).

Any opinion?

> > If you have a problem with particular endpoint device, which requires
> > the PERST# reset, then it is either an issue with the endpoint device or
> > with endpoint driver. Afaik mwlwifi driver is not part of the linux
> > kernel and when I saw it in the past it was in bad shape, so I would not
> > be surprise if it does not work correctly with different types of
> > resets. If there is an (HW) issue with device and the Non-fundamental
> > reset is not enough, then the device driver should trigger the
> > fundamental reset. And not misusing the controller driver for triggering
> > the fundamental reset when non-fundamental was requested.
> > 
> 
> FYI: Most of the controller drivers handle PERST# on their own. There is a
> pwrctrl framework which is supposed to handle PERST# along with power to the
> downstream devices, but most of the controller drivers parse PERST# on their
> own. And since we do not have shared GPIO functionality, it becomes problematic
> to use PERST# in pwrctrl drivers.
> 
> - Mani
> 
> 

So this just proves that hacking the pci-mvebu PCI_BRIDGE_CTL_BUS_RESET
does not solve the reported problem at all. If the problematic endpoint
device is connected to any other system (e.g. to system which uses any
other controller) then the issue stay here. For example if you connect
that device on x86 system, the device would not work, because on x86,
triggering the PCI_BRIDGE_CTL_BUS_RESET (Hot reset) does not put the
endpoint device into fundamental warm reset (which the triggering PERST#
is doing).

This change here looks like an unsystematic hack for the out-of-tree
mwlwifi driver or hack for the broken PCIe wifi card itself (I saw many
of "not so good" wifi cards) which is not able to recover from some bad
state.

