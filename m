Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46D4606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zU+UT75k;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZrQQXgbR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Tv0oV5C9m/n9QRfc7H0C1aJjG28CMx86L4citRYnis=; b=zU+UT75khJvF9OuVOZdfrDpOME
	OBkkVeOAXAQRs24dTOrDUQJIBh8nlnPAzwXk8ne+7KjPz2h3f+IxAv+CePjOvBqRCKJkajI/A4mLR
	9SOvut3KZxYKfCL3zk94/Dc3pZTeTMmUH+Rvxs6ZdClr/Q0642YDFFuhb5j8OibRq/7kXmUbc67s0
	8i9acNaqS9QtXAQwpJ8vD00C02CZQh8hCmCoxy42cnShhYUijp2GzYG8i7XMFqyJ3HnWnMpi5pGvM
	1Y5i2l9KielmaNGHARTrTP6XplwI62VefsPZ8uOdk9zoMJnkoLoLte7t4qfeaBPuk1I5X7/QzCO1b
	RJnYrn1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLRV-00000007SRb-2J1M;
	Tue, 01 Dec 2026 10:50:37 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLRR-00000007SRD-1BNS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:50:36 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BE841C2B9CB;
	Tue,  1 Dec 2026 10:50:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 422B6603CB;
	Tue,  1 Dec 2026 10:50:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C5AAA11EA12F0;
	Tue, 01 Dec 2026 11:50:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796122226; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4Tv0oV5C9m/n9QRfc7H0C1aJjG28CMx86L4citRYnis=;
	b=ZrQQXgbRRoh21M+rubPn68thw/FxDXHiT4ttEVKmsc0/2AF0DIU6wgL5w70/pTWDA/Dci1
	p47d51DRRcA3pM/gxXpQDdEFxifqhdohcA/k5bkhKEHtZ8pFnnklunOC5OYNoXa9bbYJW1
	MS0ycPp1igXwWFvRaHiELKf4k1h/e62aeQ2shs0x+oFsisq3poP3W7JsRTlN6gGN5PSLi4
	T0bREe/VGXq2dR721DjdJKBcLF6bQqp/HmtEbytTIr/jr4A9LOwnMo/UaXSvPtuPdfG1hb
	UX0fevV8t5j7hw24moWFOyZB8lev0ZXltReSO8CdtXviJYAi2D2dxOI2q3fs4A==
Message-ID: <4c2839a6fb889d0b66d6b6da03a74bce85849ab6.camel@bootlin.com>
Subject: Re: [PATCH RFC v2] PCI: pciehp: Fix AB-BA deadlocks between
 reset_lock, pci_rescan_remove_lock and pci_slot_mutex
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Qiang Yu <qiang.yu@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof Wilczy??ski
 <kwilczynski@kernel.org>, Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Bjorn Helgaas	 <bhelgaas@google.com>, Nirmal
 Patel <nirmal.patel@linux.intel.com>, Jonathan Derrick
 <jonathan.derrick@linux.dev>, Frank Li <Frank.Li@nxp.com>, Manivannan
 Sadhasivam	 <manivannan.sadhasivam@oss.qualcomm.com>,
 linux-pci@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Date: Tue, 01 Dec 2026 11:50:15 +0100
In-Reply-To: <aw6clF7BdEESiMHc@wunner.de>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
	 <awyT2eWWL12bLxcH@wunner.de>
	 <237a9b5170ecbda43074cfb07b3eb04458dc1b9d.camel@bootlin.com>
	 <aw6clF7BdEESiMHc@wunner.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_025034_937816_687D8BFB 
X-CRM114-Status: GOOD (  24.63  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le mardi 01 d=C3=A9cembre 2026 =C3=A0 11:08 +0100, Lukas Wunner a =C3=A9cri=
t=C2=A0:
> On Tue, Dec 01, 2026 at 10:08:18AM +0100, Paul Cercueil wrote:
> > Le dimanche 29 novembre 2026 =C3=A0 22:06 +0100, Lukas Wunner a =C3=A9c=
rit :
> > > Why is it necessary to lock rescan/remove for a reset?
> > > This looks wrong.=C2=A0 I suggest removing pci_lock_rescan_remove()
> > > from pci_host_reset_root_port().
> >=20
> > Manivannan said in the v7's cover letter:
> > https://lore.kernel.org/linux-pci/20260310-pci-port-reset-v7-0-9dd00ccc=
25ab@oss.qualcomm.com/
> >=20
> > "Added pci_{lock/unlock}_rescan_remove() to guard pci_bus_error_reset()=
 as
> > the
> > device could be removed in-between due to Native hotplug interrupt."
> >=20
> > On the pciehp side,
> >=20
> > pciehp_unconfigure_device()
> > =C2=A0 pci_lock_rescan_remove()
> > =C2=A0 pci_stop_and_remove_bus_device()
> > =C2=A0=C2=A0=C2=A0 pci_remove_bus_device()
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 pci_destroy_dev()
> >=20
> > So if you don't get the unscan lock in the reset path, which can happen=
 in
> > parallel, you risk a use-after-free.
>=20
> The proper approach to avoid a use after free is to acquire a reference
> on the pci_dev which is at risk of being removed in parallel.
>=20
> E.g. in drivers/pci/pcie/aer.c, add_error_device() acquires a reference
> on the error-reporting device and that reference is released in
> aer_process_err_devices().
>=20
> It's unclear to me which device you expect to be removed in parallel:
> The Root Port?=C2=A0 That can't happen via pciehp.=C2=A0 The Root Port si=
ts at
> the top of the hierarchy, there's no hotplug-capable port above it
> which pciehp could bind to.
>=20
> I guess the Root Port could be removed if the user exercises the "remove"
> attribute in sysfs.=C2=A0 But again, the right way to protect against tha=
t is
> to acquire a reference on the Root Port.

Yes, I agree. I was just trying to show why the pci_lock_rescan_remove() wa=
s
used there, I am not arguing that it was the best solution.

> But maybe I'm missing something and you want to protect a different devic=
e
> than the Root Port against removal?
>=20
> I've gone through the review feedback to v6 of Mani's series and I don't
> see anyone reporting a use-after-free, so it's unclear to me why the
> pci_lock_rescan_remove() was added in v7.

I'll send a patch to change it to a reference grab.

Cheers,
-Paul

