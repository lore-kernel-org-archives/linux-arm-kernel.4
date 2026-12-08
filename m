Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A0E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q+M5lbNy;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=OS0ek5Jd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bh27L4EE43ohx9MDqWvrmN4yCR6MWyOzU+MFVR/Q1pk=; b=q+M5lbNyTk11q+C4+qVH0eo9jS
	MMiuz63NDdpZoUkmF66AgiFNYX6C3o9oSWofHrJop0zuZXJLAoZWEO7W93x6jGeC+GdP1DUQ1amDs
	HBHybcvhTC1UFQm8w0vZ3cOqsyzgtsZiuguDj7RgskUhIEPm9xcmYpCuP9K7ANs8HzfK8uqQfCd9m
	pcLGzEnOgpiyT7de/7QZa/zdKo+y+2EZwdIOpuSPJLTlxMlkvrf5heycKtSRpradt+tteBq0XVJGk
	ClIO92Tp1O3sNy6yuIKiKTj7JDtW41TrtneLEk4q9ey2hsoXGd9rVICjv7Rp5Yr5Mdmx3bOp/b7Qy
	WHThF1ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Zc-0000000ANnk-1AJp;
	Tue, 08 Dec 2026 21:18:09 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2ZY-0000000ANm3-22mr;
	Tue, 08 Dec 2026 21:18:06 +0000
Received: from turing.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id C00B740175;
	Wed,  9 Dec 2026 08:17:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796764675;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bh27L4EE43ohx9MDqWvrmN4yCR6MWyOzU+MFVR/Q1pk=;
	b=OS0ek5JdRvjqqXQeWVZNlZZdLkZQZdqg78gZQJu5nhvZ8hcUFEkmRreSf65opi1s8VdPN/
	4cqfK/VWIMaHVAGeO3kt4VmMhRyBaWm6A75Ir8bm4Pbnw0GyLac5zT9acZimKUmboB6/em
	LZXW5R6BJEfdgf446AZTulbWdz4yPNOOpHrj/JF3gLiZajalKiNEHBR2RM2IA2/YkQA/wk
	WL3iMgcxLQfNxIELFwNyyf42xF50mpJjx8lLMkGwmLCj5CEnLbkgOjYv5PVcJ7aHeMp0ru
	ifx1bLAW7Jqlx9QBRLH+YkU+q5r2xq5+w5lYCgUZEfXsLp73jHrZjI/GkrdleQ==
Message-ID: <632bd6e9e0945284abf2868c14853baf6c6928c5.camel@d-silva.org>
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0
 host nodes
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,  Manivannan Sadhasivam	 <mani@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman	
 <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland	 <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara	 <andre.przywara@arm.com>, Daniel Golle
 <daniel@makrotopia.org>, Enzo Adriano	 <enzo.adriano.code@gmail.com>,
 linux-phy@lists.infradead.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-sunxi@lists.linux.dev,
 linux-usb@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 08:17:54 +1100
In-Reply-To: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-6-alastair@d-silva.org>
	 <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_131804_970843_03E5A703 
X-CRM114-Status: GOOD (  14.82  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-08 at 07:42 -0300, Vinicius Pedrosa wrote:
> Hi Alastair,
>=20
> On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> > + usbphy: phy@4100400 {
> > + compatible =3D "allwinner,sun60i-a733-usb-phy";
>=20
> Following Rob's comment on 1/9, I've prepared a revised binding
> (not posted yet) that requires CLK_BUS_OTG for A733 and keeps the D1
> fallback.
>=20
> Your DTSI already provides the bus clock. You mentioned in your reply
> to 1/9 that you would keep the D1 fallback. The compatible in 5/9
> doesn't have it yet, so could you add it in your next revision?
>=20
> =C2=A0=C2=A0=C2=A0 compatible =3D "allwinner,sun60i-a733-usb-phy",
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 "allwinner,sun20i-d1-usb-phy";
>=20
> I checked the A7Z and A7S DTBs against the revised binding on top of
> Enzo's A733 tree and your 5/9. Both pass dtbs_check with the fallback
> added, and both fail without it. This was a host check only.
>=20
> The bus clock part of the revised binding follows your 1/9. Would you
> be happy to be credited with Co-developed-by for it? If so, could you
> also confirm your Signed-off-by?
>=20
> Thanks,
> Vinicius

Hi Vinicius,

Yes, I will include both the `allwinner,sun20i-d1-usb-phy` fallback and
the `bus` (`CLK_BUS_OTG`) clock in v3 of the DTSI patch.

I am happy with `Co-developed-by:` for the bus clock binding change:

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Once you post v3, I can test it on the OrangePi 4 Pro and send a
Tested-by.

Cheers,

--=C2=A0
Alastair D'Silva


