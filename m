Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C23606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r5GU7Thb;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=smh582oe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WRMJ0hCoBJGmxDzwn7hr0iyla9eTlM8L3vQ09nnJTfU=; b=r5GU7ThbiX57CP6Fi/E5V2i9mJ
	ME6psdOjdONr2kEe1NVpF7DTFr0l+nfx0yQvhs/XRM31EbYwbwANJnqcHukEsJ89T/952w0t1rUnR
	/EVuYazDkjrgttnSXlhbCahYEN86pHtHAypQYp9A3hrp+BlEybpAez+eiRuYoFWuGSjRFTCrFxYZ8
	p2pjkjQvbIfEU/0+JgS7XqqP8DD3PkE/BnfgL0j7vQtTW0A5TplWDPwNtaBH0HIK7wNrgRbw5te7m
	xs2zy2RIQ8itdjz4pInyTw6m5XUTl9tV8xZxU+iiysGlGfRMy42G7mTKDlnHH4YEFsm0zIJvvXz9J
	YrhfKD0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9j5-00000005xvK-2QvM;
	Mon, 30 Nov 2026 22:19:59 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9j1-00000005xuv-3xTu;
	Mon, 30 Nov 2026 22:19:57 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id 55C49409F7;
	Tue,  1 Dec 2026 09:19:48 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796077188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=WRMJ0hCoBJGmxDzwn7hr0iyla9eTlM8L3vQ09nnJTfU=;
	b=smh582oeL6gy/SCUL+GumhtDmrmTcCVn9k+ciSmHsw0VlsyJ4FWfRHwequ508/X5BPAk2c
	KfBMIXXFKxbDHk2iGE5GwkMSMxOFm0Ay3ymCtJ5pxiO9XjF5HBshp6icbUD33DP56YNt23
	XS/gY/qVpK1tdOJcPbYwHtpPBt9dG41HPnYaiGFJXiQGRd/iBSqnb6H2UZV/2xSceMK5wq
	ODn4YgbcJGNHFkb2YNVV4820ZAsEYgloHW3iMNwA2yeC0LZM3iCWE2c6Ox5JVPfN9WFbCm
	cOmsOD91Twr1TepRlwDyFOZVLvIegGJMttLByZBFU15CDGJmetO7MY7AOuxAeA==
Message-ID: <8ce9de46ee10587971e73c285c0e90e95ce74e92.camel@d-silva.org>
Subject: Re: [PATCH v2 4/9] phy: allwinner: sun4i-usb: Add Allwinner A733
 support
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
Date: Tue, 01 Dec 2026 09:19:48 +1100
In-Reply-To: <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261130011623.3475209-1-alastair@d-silva.org>
	 <20261130011623.3475209-5-alastair@d-silva.org>
	 <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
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
X-CRM114-CacheID: sfid-20261130_141956_398464_6162023E 
X-CRM114-Status: GOOD (  14.31  )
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

On Mon, 2026-11-30 at 08:25 -0300, Vinicius Pedrosa wrote:
> Hi Alastair,
>=20
> On Mon, 30 Nov 2026 12:16:18 +1100, Alastair D'Silva <alastair@d-silva.or=
g> wrote:
> > Enable the PHY register bus clock (bus) during PHY init, and keep PHY0 =
out
> > of reset and SIDDQ while any PHY is active.
>=20
> This overlaps with my A733 USB PHY v2 [1], which adds the same
> compatible and of_match entry.
>=20
> My patch clears SIDDQ in HCI_PHY_CTL before deasserting the PHY reset.
> Your PHY0 reset and SIDDQ handling might be complementary, but 4/9
> doesn't include that early clear.
>=20
> On my Cubie A7Z, the current order had USB1 enumeration failures in 3/40
> warm boots with a separate local PHY tuning change, and 1/31 without
> it. The early clear had no failures in 60 warm and 10 cold boots.
> I haven't established why the order matters, and the comparison
> within the interleaved run wasn't conclusive.
>=20
> My driver patch has Manivannan's Reviewed-by, and the binding has
> Krzysztof's Acked-by.
>=20
> Would it make sense to base your changes on my v2 and keep both the
> early SIDDQ clear and your PHY0 handling? I can test the combined
> code on my A7Z.
>=20
> [1] https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pe=
drosa@gmail.com
>=20
> Thanks,
> Vinicius

Hi Vinicius,

I re-tested on the OrangePi 4 Pro and confirmed USB1 works with
`RST_USB_PHY0` asserted (`0x02003300 =3D 0x0`) and PHY0 `SIDDQ` set
(`0x04100410 =3D 0x00034818`). My earlier `needs_phy0_siddq` workaround is
not needed.

I will drop patch 4/9 and base v3 directly on your v2 series.

--=20
Alastair D'Silva

