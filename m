Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14902606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WtYVAFJI;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=v+BqeMNV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WdnNsMNjVoWgKka5tbW5CT/EhSxXHbj8KakPUEBSZhc=; b=WtYVAFJIav+QdGk3CLeF95XjdB
	64OKls7QHjnwp5zsAPW3U752gNFq5wcS5cwT/4f7POtJP0pr9VkO6mwhVMU15ooX3suAWEdUuUBOI
	QKW3yGMi/HJO0s4YI9DhyljvZY1PjdHDEw8TGhtUYIqwusLpSNhBJMc+C3i/YxDPRyFpAww/Kf6DZ
	FxKKHsmaGTyznKsSm2+DX7WVN860KVRV7t6ymKhcCp66jVs9vPiUyq1yYvXl5T6xB9jFAD2AS6nR0
	cdJGH0/iRKQ1tChjPtXlSDMBYsKNUdIi0vqOwnZH/Mwpar8t/WzGHXTOCZSqxmAjffZtQBgyzBesZ
	ZfSk9aAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYxX-00000007Vlv-0f7j;
	Mon, 21 Dec 2026 08:41:31 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYxU-00000007Vku-1FpU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:41:29 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id D9AFB40105;
	Mon, 21 Dec 2026 19:41:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797842479;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=WdnNsMNjVoWgKka5tbW5CT/EhSxXHbj8KakPUEBSZhc=;
	b=v+BqeMNVMK+LUtjK9xXBNujRIOvk6m3+xJlS3VYoh7alxIXWRnJua/y+W4oM9Ro1bm45pn
	111Kq8nbQhXky+wh6yhhSgo/cuIbybJVTmlxveWKyCpG9lEbNTCl1ViuUvgNG43se/gTJQ
	Y9gO+gnrJHymlhOi1aqL91GkYimRpnxlhonDDlCh7VFM36xge1uvA0WhdGpDIXwSCJb2GU
	ML1hvDf4gsLMjNteAcDQLSiOTWeFLjZ3MhXY5N5aKPyiKPn7F5heYGCFPD/1o2l25cME/0
	idufp01IORqPewBpX4kwBr7z2wOb2ceVNRO8yx9D6mTBdQSiMX1K4yNWflxskA==
Message-ID: <696682043d47d68373c6590c46ccc4804d2493b6.camel@d-silva.org>
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
From: Alastair D'Silva <alastair@d-silva.org>
To: Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>,  Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Junhui
 Liu	 <junhui.liu@pigmoral.tech>, Andre Przywara <andre.przywara@arm.com>, 
	linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 19:41:19 +1100
In-Reply-To: <ayjgGTXc-0aznhDa@monoceros>
References: <20261220222937.3460442-1-alastair@d-silva.org>
	 <20261220222937.3460442-4-alastair@d-silva.org>
	 <ayjgGTXc-0aznhDa@monoceros>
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
X-CRM114-CacheID: sfid-20261221_004128_491945_8EAFCEE1 
X-CRM114-Status: GOOD (  14.99  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 2026-12-21 at 09:20 +0100, Uwe Kleine-K=C3=B6nig wrote:
> Hello,
>=20
> On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> > +#include <linux/mod_devicetable.h>
> > +[...]
> > +#include <linux/platform_device.h>
>=20
> Please don't include <linux/mod_devicetable.h> as that introduces many
> definitions (and thus build dependencies) that you don't need in this
> driver. <linux/platform_device.h> already provides of_device_id, so you
> can just drop <linux/mod_devicetable.h>.
>=20
> > [...]
> > +static const struct of_device_id sun60i_msi_lite_of_match[] =3D {
> > + { .compatible =3D "allwinner,sun60i-a733-msi-lite" },
> > + {}
>=20
> Most of these structs use { } instead of {}.
>=20
> > +};
> > +
> > +static struct platform_driver sun60i_msi_lite_driver =3D {
> > + .probe =3D sun60i_msi_lite_probe,
> > + .driver =3D {
> > + .name =3D "sun60i-msi-lite",
> > + .of_match_table =3D sun60i_msi_lite_of_match,
> > + /* Power domains cannot be removed if in use. */
>=20
> Is that something that the subsystem should enforce without every driver
> having to set this flag? Is this a good enough excuse not to have a
> .remove() callback?
>=20
> > + .suppress_bind_attrs =3D true,
> > + },
> > +};
> > +builtin_platform_driver(sun60i_msi_lite_driver);

Thanks! I'll address these in the next revision, once I receive additional =
feedback.

--=20
Alastair D'Silva

