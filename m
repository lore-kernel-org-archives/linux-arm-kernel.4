Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60854606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 23:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1BrAv7Pz;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=CGKMw/Ub
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MVvHd96zDIGPBll45puxntrsxHDWx6HaqCRYXxM4hV8=; b=1BrAv7Pz/7OZrQGnNE+mktY5y9
	MRJ+WhJLNysKxkfLK8fvNUNwqnBNQjK/X/BvP8Rfpi+hEvuM8iElu0lfOGtSmACXdaBkd4Hdxa05L
	+AKcVlcGVEyvMB0Y7Z8lP3vjXvoujCd0Fm6N5iCEEiUrp046UZ6vtqhnDaUZhaSDi50180Jk1X4kv
	c7+GHeYVuAsJu6nzBK3iXA57uPyyq8W4LeS90FfwSspw8MbGAmMLtEgFaVuvihHtUXjbt9mSg/6Rd
	G4/rrPRkDkK1bf72y1qMPmFETkeAyw0DtF/gwl3wj34kiGeZEPjtnt2X4htBI7slW9BWpGPXvdDLR
	kpyYzxwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAhb-000000062mM-2KKM;
	Mon, 30 Nov 2026 23:22:31 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAhY-000000062li-3NmY;
	Mon, 30 Nov 2026 23:22:30 +0000
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id B73244015C;
	Tue,  1 Dec 2026 10:22:23 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796080943;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=MVvHd96zDIGPBll45puxntrsxHDWx6HaqCRYXxM4hV8=;
	b=CGKMw/UbfTl/C4PH4mGZ9KpkSCtdH+nRxXjyTprnnRWyFhhG7pl8+c30aZY9ZvxyhBXdZD
	9gGMFfMbzLRk1szkH9U0RIHPeRhgaSO9BR2swpnu3jQR+4UptMeNFA/ZHyrfKDRsMYsvcX
	KGLS0upbmIkTzWzzt2J0ecCkKgDfoFoOqXRa/6ZS1HzBzCv+3eg6f5QBKRTfP7QElZAsnf
	Z1Vx9x8Sy/l7kAzaz+UmtwO80GnjioZ4G7ScTYvMxNI3z+YCdFf9f0JQMdapb2LC9Eloy8
	J3k/Vxdzy80Fwhv47fJLVeBIPnIK2X/1HXsMK8Whc4KSdb5j8NCrVo1BMq59Ew==
Message-ID: <be3b18bffdbeff56ea98da7927316b98f4dd2079.camel@d-silva.org>
Subject: Re: [PATCH v2 2/2] phy: sun4i-usb: clear SIDDQ before the PHY reset
 on A733
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Vinod Koul
	 <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam	
 <mani@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski	
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai	
 <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel
 Holland	 <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, Xu
 Rao	 <raoxu@uniontech.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 10:22:23 +1100
In-Reply-To: <20261116105544.669029-3-vinicius.eduardo.pedrosa@gmail.com>
References: <20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com>
	 <20261116105544.669029-3-vinicius.eduardo.pedrosa@gmail.com>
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
X-CRM114-CacheID: sfid-20261130_152229_002310_306C9347 
X-CRM114-Status: GOOD (  23.17  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-16 at 07:55 -0300, Vinicius Pedrosa wrote:
> sun4i_usb_phy_init() deasserts the PHY reset first and clears SIDDQ in
> the PMU HCI_PHY_CTL register afterwards. The order comes from the H3
> support and the reason for it isn't documented.
>=20
> On a Cubie A7Z (A733), the Wi-Fi module on USB1 sometimes came up
> at full speed on the OHCI companion and failed enumeration with -62.
> This happened in 3 of 40 warm boots with a separate local PHY tuning
> change applied.
>=20
> With that tuning disabled, the current order failed once in 31 warm
> boots. Clearing SIDDQ before releasing reset had no failures in 60
> warm boots in the same interleaved run, or in 10 cold boots.
> Why the order matters is not understood.
>=20
> The vendor BSP clears SIDDQ while the PHY is still in reset, in its
> common host path.
>=20
> Add a config flag for the early clear and set it only for the A733,
> whose config is otherwise the D1 one. The other SoCs keep the current
> order: the manuals don't specify one and they weren't tested.
>=20
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> ---
> =C2=A0drivers/phy/allwinner/phy-sun4i-usb.c | 35 +++++++++++++++++++++++-=
---
> =C2=A01 file changed, 30 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinne=
r/phy-sun4i-usb.c
> index e2fbf8ccf99e..c918085a9281 100644
> --- a/drivers/phy/allwinner/phy-sun4i-usb.c
> +++ b/drivers/phy/allwinner/phy-sun4i-usb.c
> @@ -105,6 +105,7 @@ struct sun4i_usb_phy_cfg {
> =C2=A0 bool phy0_dual_route;
> =C2=A0 bool needs_phy2_siddq;
> =C2=A0 bool siddq_in_base;
> + bool siddq_before_reset;
> =C2=A0 bool poll_vbusen;
> =C2=A0 int missing_phys;
> =C2=A0};
> @@ -253,6 +254,19 @@ static void sun4i_usb_phy_passby(struct sun4i_usb_ph=
y *phy, int enable)
> =C2=A0 writel(reg_value, phy->pmu);
> =C2=A0}
> =C2=A0
> +static void sun4i_usb_phy_clear_hci_phy_ctl(struct sun4i_usb_phy *phy)
> +{
> + struct sun4i_usb_phy_data *data =3D to_sun4i_usb_phy_data(phy);
> + u32 val;
> +
> + if (!phy->pmu || !data->cfg->hci_phy_ctl_clear)
> + return;
> +
> + val =3D readl(phy->pmu + REG_HCI_PHY_CTL);
> + val &=3D ~data->cfg->hci_phy_ctl_clear;
> + writel(val, phy->pmu + REG_HCI_PHY_CTL);
> +}
> +
> =C2=A0static int sun4i_usb_phy_init(struct phy *_phy)
> =C2=A0{
> =C2=A0 struct sun4i_usb_phy *phy =3D phy_get_drvdata(_phy);
> @@ -270,6 +284,10 @@ static int sun4i_usb_phy_init(struct phy *_phy)
> =C2=A0 return ret;
> =C2=A0 }
> =C2=A0
> + /* Some SoCs want SIDDQ cleared while the PHY is still in reset. */
> + if (data->cfg->siddq_before_reset)
> + sun4i_usb_phy_clear_hci_phy_ctl(phy);
> +
> =C2=A0 ret =3D reset_control_deassert(phy->reset);
> =C2=A0 if (ret) {
> =C2=A0 clk_disable_unprepare(phy->clk2);
> @@ -321,11 +339,8 @@ static int sun4i_usb_phy_init(struct phy *_phy)
> =C2=A0 clk_disable_unprepare(phy->clk2);
> =C2=A0 }
> =C2=A0
> - if (phy->pmu && data->cfg->hci_phy_ctl_clear) {
> - val =3D readl(phy->pmu + REG_HCI_PHY_CTL);
> - val &=3D ~data->cfg->hci_phy_ctl_clear;
> - writel(val, phy->pmu + REG_HCI_PHY_CTL);
> - }
> + if (!data->cfg->siddq_before_reset)
> + sun4i_usb_phy_clear_hci_phy_ctl(phy);
> =C2=A0
> =C2=A0 if (data->cfg->siddq_in_base) {
> =C2=A0 if (phy->index =3D=3D 0) {
> @@ -1013,6 +1028,15 @@ static const struct sun4i_usb_phy_cfg sun50i_h616_=
cfg =3D {
> =C2=A0 .siddq_in_base =3D true,
> =C2=A0};
> =C2=A0
> +static const struct sun4i_usb_phy_cfg sun60i_a733_cfg =3D {
> + .phyctl_offset =3D REG_PHYCTL_A33,
> + .dedicated_clocks =3D true,
> + .hci_phy_ctl_clear =3D PHY_CTL_SIDDQ,
> + .phy0_dual_route =3D true,
> + .siddq_in_base =3D true,
> + .siddq_before_reset =3D true,
> +};
> +
> =C2=A0static const struct of_device_id sun4i_usb_phy_of_match[] =3D {
> =C2=A0 { .compatible =3D "allwinner,sun4i-a10-usb-phy", .data =3D &sun4i_=
a10_cfg },
> =C2=A0 { .compatible =3D "allwinner,sun5i-a13-usb-phy", .data =3D &sun5i_=
a13_cfg },
> @@ -1029,6 +1053,7 @@ static const struct of_device_id sun4i_usb_phy_of_m=
atch[] =3D {
> =C2=A0 =C2=A0 .data =3D &sun50i_a64_cfg},
> =C2=A0 { .compatible =3D "allwinner,sun50i-h6-usb-phy", .data =3D &sun50i=
_h6_cfg },
> =C2=A0 { .compatible =3D "allwinner,sun50i-h616-usb-phy", .data =3D &sun5=
0i_h616_cfg },
> + { .compatible =3D "allwinner,sun60i-a733-usb-phy", .data =3D &sun60i_a7=
33_cfg },
> =C2=A0 { .compatible =3D "allwinner,suniv-f1c100s-usb-phy",
> =C2=A0 =C2=A0 .data =3D &suniv_f1c100s_cfg },
> =C2=A0 { },

Tested on an Orange Pi 4 Pro enumerating the onboard USB 2.0 hub, a USB dri=
ve chained
off one of the ports, and confirmed the partition table was read by the ker=
nel.

Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org>

--=20
Alastair D'Silva

