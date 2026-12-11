Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F84606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uRRqlIiq;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ndiGsieR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=APSi5G7ZXjrleO3Q5Sjb4lKLyPPmuj1RI3LMdwJTplM=; b=uRRqlIiqyfSiCBZ6bxhuM6NaJe
	m83GmqJIWxp4Gv1yRmC76mnOyhtTWbDOlZUy9PSbeNAvJuo7q9cvwjiYvGncWAm5Jayhw56/p/cqL
	Cf5qjakWro41J/g6BOKQ4Xv9FNiNQ8boMmFYW9zlscAuC0v0Bp0aS4vakakK9MQVXT6Umszv5eFoY
	xNDSkFiqy/PYMl718DzNU//37Jgf3WaYKNIVjnKJmMQQjUaXh/8LNuBtuRbDR2KlPrj0TrudJYXAS
	f7oWh1egxnybZ3Dp0NW+G3l1mnduJEPHp/ikcaPRS5yo3YEYG5SUaXnYBP1rLBpyKkasOC0CGdBh3
	Wu0ggMXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxhD-00000000OhZ-1ZaK;
	Fri, 11 Dec 2026 10:17:47 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxh9-00000000OgY-3hFU;
	Fri, 11 Dec 2026 10:17:45 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 50B064015B;
	Fri, 11 Dec 2026 21:17:38 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796984258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=APSi5G7ZXjrleO3Q5Sjb4lKLyPPmuj1RI3LMdwJTplM=;
	b=ndiGsieRlLiQP0edi/6kLDcRCo8mGmxUXm2f7PU/xkhkMHnS3keWsgGu+mAlP+T9G80azK
	EE1wyjVjYeGqzT84UU+v6jQGyo3Q5+zt7ZL0XorcjSjknk5sXzINWko7CkyZAlX+SzbFji
	iMLanbIukQ/Tx3wH43a/TQhKOjKyvxF2pRf1Uvpe1HkXNUKa7Q0aqRWhDmK/ty53ZEL8Ex
	g1xtrwBY0d2+Dbpa90psnSkriWe2ea972fpLSZw25VA65lgLRfZpixYj/xkI/Z0+DASUTa
	lytaH82aw3tpbGbxxtAZBiz0fzT7Z648iUpuls41x93b3/xu09fOetlqulDRUw==
Message-ID: <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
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
Date: Fri, 11 Dec 2026 21:17:38 +1100
In-Reply-To: <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-6-alastair@d-silva.org>
	 <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_021744_069406_B83946D7 
X-CRM114-Status: GOOD (  14.98  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-10 at 08:15 -0300, Vinicius Pedrosa wrote:
> Hi Alastair,
>=20
> On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> > + usbphy: phy@4100400 {
> > + compatible =3D "allwinner,sun60i-a733-usb-phy";
>=20
> As I said in my reply to Krzysztof, I've prepared a v4 of the
> binding without the D1 fallback. This compatible is already what it
> needs, so please don't add the fallback I asked for earlier. The
> three clocks are fine as they are.
>=20
> I checked the A7Z and A7S DTBs against the revised USB PHY binding,
> on top of Enzo's A733 tree and your 5/9, and both pass dtbs_check.
> This was a host check only.
>=20
> The bus clock part of the binding follows your 1/9 and is
> unchanged, so I've kept your Co-developed-by and Signed-off-by.
>=20
> Separately, dtc warns about the four EHCI/OHCI nodes when building
> the DTBs:
>=20
> > + interrupts =3D <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;
>=20
> =C2=A0=C2=A0=C2=A0 Warning (interrupts_property): size is (16), expected =
multiple of 12
>=20
> They have four interrupt cells, while the GIC has
> #interrupt-cells =3D <3>. Could you check them?
>=20
> Thanks,
> Vinicius

Hi Vinicius,

Thanks, I have rebased v3 onto your v4 PHY series and kept the
standalone "allwinner,sun60i-a733-usb-phy" compatible with the three
clocks.

On the interrupt cells warning: Enzo's v7 A733 dtsi [1] sets
#interrupt-cells =3D <4> on the GICv3 node and uses four cells
(<GIC_SPI ... IRQ_TYPE_LEVEL_HIGH 0>) for all peripherals. You may have
tested against an earlier revision of Enzo's tree that used three cells.
Building all four A733 DTBs against Enzo's v7 with CHECK_DTBS=3Dy passes
with no warnings.

[1] https://lore.kernel.org/r/20261203-a733-cubie-a7s-dt-v7-2@gmail.com


Cheers,

--=20
Alastair D'Silva

