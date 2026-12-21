Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC04606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yj1nNo5j;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G9C9FYle
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=enHlP2cNvufkQk+xInwwIW5EZPJilGTHLqVUA8Y3eqo=; b=Yj1nNo5jDWbiZ3
	MBcYGULASOLbvHHqIkIGr8hIhCO/KsAYobJDuWTD/StPoNN3Oz5lkqDPJhlnSsMxNTJnF8wgQCRuQ
	bdnzrF7M6AETIJCUDHNYjXGE1nLRPkqDh4nOOEx1AJzyPx22mQjK01JHTnKUYvQTuWsTXYWVLTLqF
	klUFJ//AsiyUpiyq0MNYeWwdhJNpDqVFB7lZiuJDzYtAPAqMVEnLPE+kr4uwdlD8pUx98VWqo+xc1
	nbSEKMEJ6dSWkH595d7+Drf38V6CsKHqbkcfU8nDH76C5+NffL7nplvdkBwJLLMKps29XPc8o02Ww
	/+ZDMnYhspHeRo/TzBOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZak-00000007axM-0TVa;
	Mon, 21 Dec 2026 09:22:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZah-00000007awp-14dY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:22:01 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0006E1576;
	Mon, 21 Dec 2026 01:21:54 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6CF153F85F;
	Mon, 21 Dec 2026 01:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797844917; bh=enHlP2cNvufkQk+xInwwIW5EZPJilGTHLqVUA8Y3eqo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=G9C9FYlek/uGFkpyys/VTvM5O1nvXQ6UwXog+Ywthyn0n7eADTuhLnQ8s4zbiKcq3
	 8qNRjRDoA/lKDHX6DepnFWZ5ogux+cJ0EAB1bzDidDx4dYUGOTdEOEpzTuNWT167gR
	 VHMCC2whxL2USgzmcs00reQuZk3lw27Pz7Zc1BL0=
Date: Mon, 21 Dec 2026 10:21:22 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern	
 <stern@rowland.harvard.edu>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Paulo
 =?UTF-8?B?Sm9zw6k=?= Rolim Braga Filho	 <paulojjj@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>, linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and
 OHCI
Message-ID: <20261221102122.64f4fbe8@ryzen.lan>
In-Reply-To: <86bc7221653b19ef4d6e9050cc0ba6b07ea81302.camel@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
	<20261220223254.3478569-2-alastair@d-silva.org>
	<20261221012958.49b9dcef@ryzen.lan>
	<86bc7221653b19ef4d6e9050cc0ba6b07ea81302.camel@d-silva.org>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_012159_426157_E675BF88 
X-CRM114-Status: GOOD (  27.09  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 11:41:15 +1100
Alastair D'Silva <alastair@d-silva.org> wrote:

Hi,

> On Mon, 2026-12-21 at 01:29 +0100, Andre Przywara wrote:
> > On Mon, 21 Dec 2026 09:32:47 +1100
> > Alastair D'Silva <alastair@d-silva.org> wrote:
> >=20
> > Hi,
> >=20
> > > Add schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> > > controllers.
> > >=20
> > > Each controller uses its peripheral clocks, resets, PHY, and the
> > > MSI-Lite2 power domain for MBUS DMA access.
> > >=20
> > > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > > ---
> > > =C2=A0.../usb/allwinner,sun60i-a733-ehci.yaml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 78 +++++++++++++++++++
> > > =C2=A0.../usb/allwinner,sun60i-a733-ohci.yaml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 73 +++++++++++++++++
> > > =C2=A02 files changed, 151 insertions(+)
> > > =C2=A0create mode 100644 Documentation/devicetree/bindings/usb/allwin=
ner,sun60i-a733-ehci.yaml
> > > =C2=A0create mode 100644 Documentation/devicetree/bindings/usb/allwin=
ner,sun60i-a733-ohci.yaml
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a=
733-ehci.yaml
> > > b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.ya=
ml
> > > new file mode 100644
> > > index 000000000000..51d46b576b2c
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehc=
i.yaml
> > > @@ -0,0 +1,78 @@
> > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ehci.ya=
ml#
> > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > +
> > > +title: Allwinner A733 USB EHCI Controller
> > > +
> > > +maintainers:
> > > +=C2=A0 - Alastair D'Silva <alastair@d-silva.org>
> > > +=C2=A0 - Chen-Yu Tsai <wens@kernel.org>
> > > +=C2=A0 - Jernej Skrabec <jernej.skrabec@gmail.com>
> > > +=C2=A0 - Samuel Holland <samuel@sholland.org>
> > > +
> > > +allOf:
> > > +=C2=A0 - $ref: usb-hcd.yaml#
> > > +
> > > +properties:
> > > +=C2=A0 compatible:
> > > +=C2=A0=C2=A0=C2=A0 const: allwinner,sun60i-a733-ehci
> > > +
> > > +=C2=A0 reg:
> > > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > > +
> > > +=C2=A0 clocks:
> > > +=C2=A0=C2=A0=C2=A0 items:
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Companion OHCI AHB bus=
 clock
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: EHCI AHB bus clock
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Companion OHCI 12 MHz =
module clock
> >=20
> > But having just three clocks would be supported by the existing generic
> > binding? So in this case Rob's comment on v2 to use a separate binding
> > wouldn't apply, since he was apparently aiming at not wanting to
> > support more than 4 clocks?
> >=20
> > The fact that patches 2 and 3 do not add anything to the driver code
> > except the compatible seems to support that.
> >=20
> > So can't we use the existing generic binding, add the platform
> > specific compatible, but keep the generic fallback? This would also
> > mean no driver changes at all - as we always did in the past with new
> > Allwinner SoCs, at least for the host controller part.
> >=20
> > Cheers,
> > Andre
> >=20
>=20
> Yup, your right.
>=20
> I will wait for any other review comments on v4, then switch back to the
> generic bindings with the generic-ehci/generic-ohci fallbacks and drop the
> driver patches in v5.

Thanks, but maybe wait for a few days to see if Rob has something to
say.
And anyway, we have just entered the merge window, so hold back with
sending new revisions until after -rc1 is out. That gives you a more
solid base to rebase on, and avoids the flaky linux-next base and list
of prerequisites.

Cheers,
Andre

