Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541AD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NKAAozUt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=223/qSh8qGYxA3EeZKimMJz6EUHRD0vxRLdJ57ybm5w=; b=NKAAozUtwtDQw8N6+E1zrxmP5M
	Gco1hckyDdR5ACLXUZmQyZU6Cj/0Xn4Levl8QvBl9VsfdoUXxP1eh6GJt8x/j9yZd7mLKSGnKAKmo
	L13i5wryM939tLBvQE770Z2eTSHNCPpRY1RP8LRETXHfylDq2lsGFUvpd0KwcO9sh1h62pUJXQUod
	fZu+A161/AApiP9lYXwToquIpnvdS/mBB/sqQ0VQGmT3+bu7YV9fFOvvFStwepBYyr7aMpQXCpOUq
	iOGnMqsltwzikqRpiwpfW5lOa5xDVEqeBCv1eZEMBK6G13oqcEM1bLP5gz77ALlOTJDDXGuSZYaaG
	d/ofzD9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvB2-0000000F0SC-3FVg;
	Wed, 16 Dec 2026 20:00:40 +0000
Received: from mailout2.hostsharing.net ([2a01:37:3000::53df:4ee9:0])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvAy-0000000F0QO-0wSm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:00:39 +0000
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 7FE5B10F72;
	Wed, 16 Dec 2026 21:00:28 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 679BB603E03F; Wed, 16 Dec 2026 21:00:28 +0100 (CET)
Date: Wed, 16 Dec 2026 21:00:28 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Rosen Penev <rosenp@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Niklas Cassel <cassel@kernel.org>,
	Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 1/3] PCI: Save Root Port state before resetting it
 with reset_root_port()
Message-ID: <ayLt3G3jYPnIUBsp@wunner.de>
References: <20261210234128.373447-2-rosenp@gmail.com>
 <20261216192752.GA2696141@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216192752.GA2696141@bhelgaas>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_120036_405685_7B76A1A1 
X-CRM114-Status: GOOD (  26.13  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:27:52PM -0600, Bjorn Helgaas wrote:
> On Thu, Dec 10, 2026 at 03:41:20PM -0800, Rosen Penev wrote:
> > pcibios_reset_secondary_bus() restores the Root Port's config space after
> > host->reset_root_port(),
> 
> This was added by 3fc686d550f6 ("PCI/ERR: Add support for resetting
> the Root Ports in a platform-specific way"), but looking at that
> commit again, I don't quite understand it.
> 
> pcibios_reset_secondary_bus() takes a PCI bridge device "dev" and
> resets all the devices *below* "dev", not "dev" itself.
> 
> But if we pass a Root Port to pcibios_reset_secondary_bus() we instead
> reset the Root Port *itself*, not the devices below it, which doesn't
> seem right.

My understanding of the commit message of 3fc686d550f6 is that
without the platform-specific reset, the Root Port is not in a
usable, pristine state and that a Secondary Bus Reset is therefore
not sufficient.

Resetting the Root Port results in a Hot Reset being propagated
down the hierarchy, so it implies a Secondary Bus Reset.

The AER driver performs an FLR if a Root Port itself reports an
Uncorrectable Error.  That would probably be the equivalent of
performing a platform-specific reset.  I'm not familiar enough
with PCIe host controllers on arm platforms (which are the
target audience of 3fc686d550f6) to say more about this.

> I'm not convinced we should be using .reset_root_port() here, but if
> we do, this feels like whack-a-mole where we might have to do this in
> many places.  What if we updated the save state at the point where we
> change the RP configuration, as 581cf67cb6f6 ("PCI: Update saved Max
> Payload Size in pcie_set_mps()") does?

Long term I would like to update the saved state whenever config space
is written.  For PCIe Extended Capabilities, that can't be done
efficiently because we'd have to traverse the list of saved capabilities,
check whether the written register needs to be saved and update it if so.

But David Matlack has a series pending which promises to solve the
efficiency problem:

https://lore.kernel.org/r/20261215215406.985352-1-dmatlack@google.com/

I've reviewed v2 of that series and I'll also review v3 in the hope of
expediting its acceptance.  David's motivation is to address issues in
liveupdate, but the series is useful beyond that:  It changes the way
Extended Capabilities are saved.  With that series accepted, determining
whether a register write requires an update to the saved state becomes
a cheap hweight operation.  Many arches have special, high-performance
instructions for that.

So I envision that we get rid of all the manual updating of the saved
state and we drop almost all pci_save_state() calls.  Instead, we update
the saved state when a register is written, so we always have an exact
copy of register state that is never stale.

Thanks,

Lukas

