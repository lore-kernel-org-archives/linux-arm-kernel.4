Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64513606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+jxNWT0;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ou6aqqbL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5vfJpt+f5ERfYY/tDe0S68g/QjnydA6gKkhoa0AzHx0=; b=j+jxNWT0ZDy/jnoxftIQ7TdNS/
	ZVFRE/S+guK2Ezv+MBXnf/czT/gr5/egfvWnTMI8FKCjWDpmrk2SSF+AzZwfw8WfHp4Or1vHX0N9s
	Q4aaTYrUl3pOVn4StQAs/tQO6oDQqaR1st63xcnBNJl6EngYjZCLfohD8PsuxTfwh1lz1djSHmrH9
	3PAp0fyVHy/ZRe7m4sLVTwYU618JJj7vnBp3VdyRMr9OBlQAVMh/OjetZg4u/hFiEqBrnBFGqgyBz
	Douzs8vgGi0KtpLY6qBZBeN7Vcgu5AmONxH9APp+QlPQwHzSrePDA8Vr1GrRGJRur8r/SIINxIGvo
	wTo30QOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSim-00000001VAI-0miC;
	Fri, 18 Dec 2026 07:49:48 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSiO-00000001V7c-1x83
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 07:49:28 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 99864401AA;
	Fri, 18 Dec 2026 18:49:05 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797580145;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=5vfJpt+f5ERfYY/tDe0S68g/QjnydA6gKkhoa0AzHx0=;
	b=ou6aqqbLo9HrWoFCeZTJ4U+Fq0ZkEWcVyflOfCMF6KMxj4l2cMOeR94s64q0WyFiVB3RRv
	4DzhjBVAxVhFRgZX5oqTAC3gnrqBvlAC5ewsoylDfQ/499ixD6Eg5gjq5kcWpodiWqZBou
	xChHCWcw3cDygI2up7c+JsYhczRWeVJenls5KELIepG08DcNU0+tBjRlT7vJJ1pNP29i+Z
	qt0EzuXBnjckz5Ct8goEbV7vy1YuKP8CNUK0XeaGN/uwY+xMH9kRHof5nI1J/BsvVeiM9B
	3y9Oafj35NWxNlBAxLX5ZdrMz4R4yFWRs7kuuFb9oC7xb33+jy/rc1ED//UBTg==
Message-ID: <b9c4d3136f9e2d5e426f997c6987ec84d89ce222.camel@d-silva.org>
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and
 OHCI
From: Alastair D'Silva <alastair@d-silva.org>
To: wens@kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, Andre Przywara	
 <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	linux-sunxi@lists.linux.dev, Rob Herring <robh@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Alan Stern <stern@rowland.harvard.edu>, Samuel Holland
 <samuel@sholland.org>, Maxime Ripard	 <mripard@kernel.org>,
 linux-arm-kernel@lists.infradead.org, 	devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vinicius Pedrosa	
 <vinicius.eduardo.pedrosa@gmail.com>, Daniel Golle <daniel@makrotopia.org>,
  Jernej Skrabec <jernej.skrabec@gmail.com>, linux-usb@vger.kernel.org
Date: Fri, 18 Dec 2026 18:49:05 +1100
In-Reply-To: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
References: <20261213013127.3204917-1-alastair@d-silva.org>
	 <20261213013127.3204917-2-alastair@d-silva.org>
	 <20261218-thundering-automatic-sheep-e2ae79@quoll>
	 <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261217_234920_984973_35CBE054 
X-CRM114-Status: GOOD (  15.63  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-18 at 14:52 +0800, Chen-Yu Tsai wrote:
> On Fri, Dec 18, 2026 at 2:22=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.=
org> wrote:
> >=20
> >=20
> > On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> > > Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI ho=
st
> > > controllers.
> > >=20
> > > The A733 EHCI controller requires five clocks (USB subsystem AHB,
> > > companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MB=
US
> > > DMA) and two resets. The OHCI controller requires four clocks and one
> > > reset.
> > >=20
> > > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > > ---
> > > =C2=A0.../usb/allwinner,sun60i-a733-ehci.yaml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 77 +++++++++++++++++++
> > > =C2=A0.../usb/allwinner,sun60i-a733-ohci.yaml=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 | 72 +++++++++++++++++
> > > =C2=A02 files changed, 149 insertions(+)
> > > =C2=A0create mode 100644 Documentation/devicetree/bindings/usb/allwin=
ner,sun60i-a733-ehci.yaml
> > > =C2=A0create mode 100644 Documentation/devicetree/bindings/usb/allwin=
ner,sun60i-a733-ohci.yaml
> > >=20
> >=20
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>=20
> Rob was saying that the MSI-lite clock probably should be an interconnect
> or power domain provider. I would agree. The clock does not feed this
> peripheral directly.
>=20
>=20
> ChenYu

Agreed, this will affect a number of peripherals.

I asked Rob on the GMAC thread [1] how best to model the shared MSI-Lite
blocks (affecting A733 GMAC0, USB 2.0, and USB 3.0), but have not had a
reply yet. I also saw your note on the CCU thread [2].

Which DT representation vould you recommend for MSI-Lite0 and
MSI-Lite2?

1. A "simple-pm-bus" node wrapping the masters behind each MSI-Lite
   block and holding its MBUS/AHB clocks.

2. A power-domain provider node per MSI-Lite block (managing the MBUS
   clock via pm_clk / genpd), referenced via "power-domains" from each
   master (ehci0/1, ohci0/1, dwc3, gmac0).

3. An interconnect provider for MSI-Lite (and NSI), referenced via
   "interconnects".

Also, following your comment on the CCU thread about AHB bus gates:
should bus-ehci0/1, bus-ohci0/1, and bus-otg be reparented under
ahb-usb-sys in ccu-sun60i-a733.c instead of listing ahb-usb-sys in the
EHCI/OHCI nodes?

Once we agree on the structure, I will align the USB 2.0, USB 3.0, and
GMAC series to match.
[1] https://lore.kernel.org/r/20261211221313.1154022-1-alastair@d-silva.org
[2] https://lore.kernel.org/r/CAGb2v64W76T0EiHYe8Gr1geJUF7qVb--f2c+66pukPLo=
WHeiWg@mail.gmail.com

Cheers,

--=20
Alastair D'Silva

