Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E26F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xuWgCuYk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rLoG3OG891b9OxdHFAAzovAI41IVvGFkg8XUk9Sqn+Q=; b=xuWgCuYkSQzCf2
	S+hhC8VY38dkKfsfjIICdNJ3fM83fzbL5e/wtLDpmMYd70tBlOTPZ80os1fAALqwugJtMgPGCJl7y
	6GGGXLjzrUvMlo5ujNt+EwdQnAsyNS2tyel2t1Sy66iSn0hRuJOjLdobbXfWibtPo1DDK8vnGpP0/
	ranMG43u9FdzjDCoikkAgL6HT/gvfJ/9LUciNIqd8zm7UuZL2gkPzjU2OqbOlK1c1rEfv2oWXFFSN
	gPWRoxEwsSNcF5ZSg320g0sJUar5I8yw93rAjueCKslO9SA2+rpjYxxpND7+5llWzCTgenV19E1rU
	PX5vhHvxUQ7vKZIz68rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBXm-0000000GsbL-2IsS;
	Thu, 17 Dec 2026 13:29:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBXl-0000000Gsao-1zJy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:29:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39DC645235;
	Thu, 17 Dec 2026 13:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7E31F0156E;
	Thu, 17 Dec 2026 13:29:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] PCI: Save Root Port state before resetting it
 with reset_root_port()
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Lukas Wunner <lukas@wunner.de>, Rosen Penev <rosenp@gmail.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Niklas Cassel <cassel@kernel.org>, Alex Williamson <alex@shazbot.org>, 
 linux-pci@vger.kernel.org, Paul Cercueil <paul.cercueil@bootlin.com>, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261216204305.GA2702812@bhelgaas>
References: <20261216204305.GA2702812@bhelgaas>
Date: Thu, 17 Dec 2026 18:59:04 +0530
Message-Id: <179751414415.62896.7327595130903129577.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4835;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Aowp0DeNvue7QrFnZhF2mLeHZP/16n0Bn6/yi2XO0Ys=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI+OjJDJklaZqfGoLGPw7MjZgFRP67oeNazxBi
 t7iEeLUtlCJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayPjowAKCRBVnxHm/pHO
 9XBJB/sFG/5GoJdX4cTlRDe55fljd/M9yKztnelhHO4R+6q3Qywvy6rjjdQOimTVTFJgjkw8ZGW
 fB2jRo7OoX14TDM05BFqKRjyK2dZpQfgTgq1vlsem8QvJPq9V7e3z1QWOsuJPFPjI1voP1mFscb
 Zvqzv2/E9PX0lE8haCtqyvPHtHe5TynjqwuVDR93MP8+mooeckmVMPfDRahfDatQvcberDUQ3y4
 ReqS2dJ1HNnZmcxHaokX24jM9wVt4Qj3FH11p4g0jjUIQ/p+Hz+wq3wmPKRSICmx+a/x08jlAV2
 sMcuW+VRtbiA2U+vadZftK0Qyb6mYNxtrYD4wDLboJ3XLc5v
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 14:43 -0600, Bjorn Helgaas wrote:
> On Wed, Dec 16, 2026 at 09:00:28PM +0100, Lukas Wunner wrote:
> > On Wed, Dec 16, 2026 at 01:27:52PM -0600, Bjorn Helgaas wrote:
> > > On Thu, Dec 10, 2026 at 03:41:20PM -0800, Rosen Penev wrote:
> > > > pcibios_reset_secondary_bus() restores the Root Port's config space after
> > > > host->reset_root_port(),
> > > 
> > > This was added by 3fc686d550f6 ("PCI/ERR: Add support for resetting
> > > the Root Ports in a platform-specific way"), but looking at that
> > > commit again, I don't quite understand it.
> > > 
> > > pcibios_reset_secondary_bus() takes a PCI bridge device "dev" and
> > > resets all the devices *below* "dev", not "dev" itself.
> > > 
> > > But if we pass a Root Port to pcibios_reset_secondary_bus() we instead
> > > reset the Root Port *itself*, not the devices below it, which doesn't
> > > seem right.
> > 
> > My understanding of the commit message of 3fc686d550f6 is that
> > without the platform-specific reset, the Root Port is not in a
> > usable, pristine state and that a Secondary Bus Reset is therefore
> > not sufficient.
> > 

reset_root_port() is in this function for two reasons:

1. When the link is down (LDn), then both the Root Port and Host Bridge (and
PHY) goes to a dormant state and needs to be reset to become operational again.

2. When the link is intact and a driver/user triggers SBR, then we've seen
issues in some platforms in getting the link back to operational state. The
link sometimes goes to LDn state and never recovers back without a reset of the
Root Port/Host Bridge. So to be on the conservative side, we are resettting the
whole Root Port/Host Bridge in the case of SBR.

> > Resetting the Root Port results in a Hot Reset being propagated
> > down the hierarchy, so it implies a Secondary Bus Reset.
> 
> Yes.
> 
> > The AER driver performs an FLR if a Root Port itself reports an
> > Uncorrectable Error.  That would probably be the equivalent of
> > performing a platform-specific reset.  I'm not familiar enough
> > with PCIe host controllers on arm platforms (which are the
> > target audience of 3fc686d550f6) to say more about this.
> 
> I don't think either FLR or SBR works on Root Ports, so we need some
> platform-specific method.

True.

>  I just think pcibios_reset_secondary_bus()
> is the wrong place for it.  Using host->reset_root_port() there makes
> the "bus" method unnecessarily platform-specific: most platforms only
> reset the target via SBR; others reset both the RP and the target.
> 

I have a different opinion. The 'pcibios' prefix indicates that this function
should invoke platform specific methods to trigger SBR. Since Qcom (maybe other
vendor SoCs defining 'reset_root_port()' callback) doesn't realiably support
triggering SBR through Bridge Control Register, this callback resets the whole
hierarchy through platform specific means.

Only gap here is that, this reset mechanism wouldn't propagate Hot Reset down
the hierarchy, but it does assert PERST# during the flow. So effectively both
results in Conventional Reset getting triggered.

> > > I'm not convinced we should be using .reset_root_port() here, but if
> > > we do, this feels like whack-a-mole where we might have to do this in
> > > many places.  What if we updated the save state at the point where we
> > > change the RP configuration, as 581cf67cb6f6 ("PCI: Update saved Max
> > > Payload Size in pcie_set_mps()") does?
> > 
> > Long term I would like to update the saved state whenever config space
> > is written.  For PCIe Extended Capabilities, that can't be done
> > efficiently because we'd have to traverse the list of saved capabilities,
> > check whether the written register needs to be saved and update it if so.
> > 
> > But David Matlack has a series pending which promises to solve the
> > efficiency problem:
> > 
> > https://lore.kernel.org/r/20261215215406.985352-1-dmatlack@google.com/
> > 
> > I've reviewed v2 of that series and I'll also review v3 in the hope of
> > expediting its acceptance.  David's motivation is to address issues in
> > liveupdate, but the series is useful beyond that:  It changes the way
> > Extended Capabilities are saved.  With that series accepted, determining
> > whether a register write requires an update to the saved state becomes
> > a cheap hweight operation.  Many arches have special, high-performance
> > instructions for that.
> > 
> > So I envision that we get rid of all the manual updating of the saved
> > state and we drop almost all pci_save_state() calls.  Instead, we update
> > the saved state when a register is written, so we always have an exact
> > copy of register state that is never stale.
> 
> That sounds great.
> 

Indeed.

- Mani



