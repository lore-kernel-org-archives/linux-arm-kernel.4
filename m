Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75D7606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 22:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uUiZuIdK;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Tr5jqyHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R6Ecd5in8Uz17ODp8D8p4Zi5HNralHR0Gq3q5ays9IE=; b=uUiZuIdKJIrKlNff9Asehp7Mq4
	rERwn/SY3xoiykJVn6Ph5yfENaW8sNm8lP0prp63oGwo5iIlfj1Cc6yY9jLRaHMOFjNcaPpvOBtba
	y0EhgXWMiDQRN0WP5cAkbpEaaNrH8eItlrZmrzMDBK5fg4GKf8S0857WeTQQ8EOHvK/f3/M+LcoRQ
	+mEBnplWk9NBOwRmvpZxxp/AU1CoHeFLYrO8D4AXv2r14U+qy2U5lBw3RQoDjHYIk1WcEu5w/2peG
	oetS049KwA9OsTSzXjWZMZR+PLQzNlUpoAJ2FfaBgcGfc940e70viOOdQ6+pgF/AdjgvGCVVWkhJX
	MEtv3FtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPi3-0000000DMwf-40v4;
	Wed, 09 Dec 2026 22:00:23 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPi0-0000000DMvP-2gaC;
	Wed, 09 Dec 2026 22:00:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=R6Ecd5in8Uz17ODp8D8p4Zi5HNralHR0Gq3q5ays9IE=; b=Tr5jqyHD/b/AME4mefQg/IBd2Z
	n9JCzjT5kRm+WC1b8rPgIn9eVhVUHN+BxxnB14k2MVRIKVuDbgcz1VSUt/eO9ehj8bKoL4aBxDb5x
	fD6+yR9Qckw69yjT417Vj9Pq8Y7zxj+67QNX2iLdmMGYb5PoYH5/KAFsDxapVcAyKCqGqHjlNzVSd
	V9NNbBQ5JJ0AJ04z8fkj5hvIaKTqXJyQ+fL8paRv7Xd5/+g4qHV3usbR/OKPLcee85nrN1oBrbNwB
	VIBXJoom6f53J8dhBEirxEuXwzsuZSnHveqeI+4k54VGidJGCvGIRgbcpVXef1C7C95RTHglvcTgV
	7y9dGOwQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
Date: Wed, 09 Dec 2026 23:00:06 +0100
Message-ID: <STw72oZyRtis147ZnRKqKQ@sntech.de>
In-Reply-To: <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <pog4hyl6QQitKUftOCKfUw@sntech.de>
 <CAPSPb=uX8A0Q2WwXYSqxU=oEnBEDc04FWz5KzqdjnGJpO6bPqQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_140020_761635_2FA77ED5 
X-CRM114-Status: GOOD (  24.50  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mittwoch, 9. Dezember 2026, 18:16:57 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Joachim Eastwood:
> Hi Heiko,
>=20
> On Wed, 9 Dec 2026 at 15:36, Heiko St=C3=BCbner <heiko@sntech.de> wrote:
> >
> > Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Joachim Eastwood via B4 Relay:
> > > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> > >
> > > Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. W=
ith
> > > pull-ups enabled reading EDID works fine on two tested TVs. Exactly w=
hy
> > > this is necessary for this board is not known. But there must be some
> > > kinda design flaw.
> > >
> > > Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box ba=
sed on RK3588 SoC")
> > > Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> > > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > > ---
> > >  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
> > >  1 file changed, 8 insertions(+)
> > >
> > > diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/ar=
ch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > index e869f7ecf93ce..8833d04480da5 100644
> > > --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > @@ -348,6 +348,14 @@ hdmi {
> > >               hdmi0_tx_on_h: hdmi0-tx-on-h {
> > >                       rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_=
pull_none>;
> > >               };
> > > +
> > > +             hdmim0_tx0_scl: hdmim0-tx0-scl {
> > > +                     rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv=
_level_5>;
> > > +             };
> > > +
> > > +             hdmim0_tx0_sda: hdmim0-tx0-sda {
> > > +                     rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv=
_level_1>;
> > > +             };
> >
> > hmm, not sure if that won't cause problems down the road. With this cha=
nge,
> > the board has two definitions here and in rk3588-base-pinctrl.dtsi .
> >
> > And if for whatever reason the node-name in the pinctrl.dtsi changes, a=
ll
> > hell breaks looks ;-) .
> >
> > So I'd think the pinctrl override should do it via
> >
> > &hdmim0_tx0_scl {
> >         rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> > };
> >
> > &hdmim0_tx0_sda {
> >         rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> > };
> >
> > to prevent any such conflicts.
>=20
> I agree. Sashiko complained about this is well.
> Will change it as above and add a small comment on these overrides.
>=20
> Sashiko also complained about input-schmitt-enable being removed.
> Currently there is not "pcfg_pull_up_drv_level_x_smt" define, so I
> guess that needs to be added as well.

yep, I guess :-)


Heiko



