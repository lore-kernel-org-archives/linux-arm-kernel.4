Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEA4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F6ACWu/Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckyr0iHF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7nuB+PSvRyWfQjWWmEKaKj8RUcx072Tnp4PeTsMookM=; b=F6ACWu/QPeZJa7J3r3ceOYb437
	VsUKegodvB4cRLQI0Fox5oiQGUuQ+CZ0XoC6b8IPo7yPEj+gFVrp/MKBJ4DbgW85Lft5p3lv3icMu
	sE9CqAKbdr8jdS1bKNDNgQrXXMagveeEOOHSaviDvsYeeF6zdfPqHSCFrm4WbGRvyr5ISKAzX3bAl
	V6nQUcvDyevTrTH7ZjQF0GpSQb6iz3Zg+awe2qKlixaAq04U8xbuSBTgufgJb4TtAf5Idb9Y+jZty
	NhFLcDM1abcHIINdV7v4WkdLW3doZmu5F2+VZWTtv9q/LqgVbiEmhfdVDX/G6SdRTnBoyXp1iEDRM
	gcKCFVCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagxi-00000007cBI-1Ke2;
	Mon, 07 Dec 2026 22:13:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagxh-00000007cAe-0KaX;
	Mon, 07 Dec 2026 22:13:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5421861518;
	Mon,  7 Dec 2026 22:13:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D305B1F00A06;
	Mon,  7 Dec 2026 22:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681612;
	bh=7nuB+PSvRyWfQjWWmEKaKj8RUcx072Tnp4PeTsMookM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=ckyr0iHFPQKfKSo8rlqDeay1tqrzyqXTMv6SctVWIUNCswEWM3CbQEE78RCV5wQ7z
	 0DT30Pp+LrZp14SPuM8NXTTgPQrwTjURAO0HkLXNJIiyspbnROrOTLrhqnqjFW0OCt
	 bU/Qo8WtVgrp+QjPVmszaxH4lM/knTDmoteRF1/XweTpnNyc0DGmlmZpwIbaVGH9f1
	 BITbQQViYZq3U8o+IhATkIly64P+9WAQMe8x6i3nhqIby/xFc6VQbxHbD2h2EHoUez
	 GSEDew2ifL1ru3wQPg2Uozbx7OWlBjLwiBjDBo7uSIngZomUIONxl+I7f43VQzclEl
	 t6HvCO+f961tw==
Date: Mon, 7 Dec 2026 16:13:30 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/9] dt-bindings: PCI: allwinner,sun60i-a733-pcie: Add
 binding
Message-ID: <20261207221330.GA1461221@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207212820.GA3369152-robh@kernel.org>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 03:28:20PM -0600, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 02:18:16PM -0600, Bjorn Helgaas wrote:
> > On Mon, Nov 30, 2026 at 04:24:44PM +1100, Alastair D'Silva wrote:
> > > Add Devicetree binding for the Allwinner A733 (sun60i) DesignWare PCIe
> > > Root Complex controller.
> > 
> > Please structure in a way that allows multiple Root Ports per
> > controller.  Even if no current devices will have multiple RPs, future
> > ones might, and it's helpful to use a similar structure across
> > drivers.  See
> > https://lore.kernel.org/linux-pci/20250625221653.GA1590146@bhelgaas/
> > for examples.
> 
> I agree, but the only thing I see in this that should be moved is 
> 'vpcie3v3-supply' being a somewhat standard PCI slot signal. 'phys' 
> might be, but really we don't know for controller specific things 
> what could be per RP until we have more than one RP. If there is more 
> than 1 in the future, then that's going to be a new compatible and 
> binding anyways.

Thanks Rob, I'm not DT-literate enough to really opine here so I meant
more of a heads-up than anything.  I do see things like
max-link-speed and num-lanes that seem RP-specific.  A new compatible
solves the issue, but doesn't it still lead to have two separate paths
in the driver, i.e., one that looks in the RC stanza and another
that looks in the RP stanza?

Bjorn

