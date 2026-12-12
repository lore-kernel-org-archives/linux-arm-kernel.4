Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E69606A688
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 00:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SfMVHTLO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aqRcn5Ez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=99qZqhbian81ZVaAXfpRvA7NpiYrE5O9EG9w8NA6Gck=; b=SfMVHTLOQJTcaL07d12PwEw+Dg
	MBGiPwzOg0mFCoM2Zuj+wY14vffd9/yILaK2R+bx1zJADnbNbk0Lencbfg0URfnoRq37KSMUeB3dy
	rPFGCUvRlzeM32RtVpBQeJ7PpHn73u6upBarxkb1ml+vZMJrs/yZNAYcnU4LLkYmbCQpwhRvxUNyu
	nKDjMp7f/nItSZR5knQpfOegQjCs3lxMsM4hnPhpC/4kueetGpsmGG3lrKfRHJyvaZKItSIJhzzu9
	Dgz/q0UVksep9m4OjiZellT4bI6WBwfiOlalt7xM4fFvXRr8Kqei/6yRq3oHM2SS6eA7zMuIL4O6b
	irmH3bGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXMU-00000003mgs-0mtY;
	Sun, 13 Dec 2026 00:22:46 +0000
Received: from sender5-op-o11.zoho.com ([165.173.182.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXMP-00000003mcz-0bs4;
	Sun, 13 Dec 2026 00:22:42 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797121311; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PDsiaA/fEI5NDMiPNUa+zvRi+aN0oOkOHtID2YO1QI7TdbCG2Xz4/pJvVUKCOEKmllI2dMDTI7yLrqe2Nq5srOwqVJIHfuHzmOeeijbUzdtyGRHlPqKWR+42jZQxg8ZsFMIIoTEU3Bj5z0cNJa8UUW3bhR33HUa6keckdNgwDPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797121311; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=99qZqhbian81ZVaAXfpRvA7NpiYrE5O9EG9w8NA6Gck=; 
	b=gBnD2TIqsT4f1aELKvpTPlPYwjA7oPTgwQlNa4r4+La8x3tg+4QfX++WEHMA/5FZFXeVH3Jlk6uyA0WdQOl9z0YoJf064otTiwaC7M2dy0ZOOZXryt4utHxYLXVhq/DT0zX81Cv4BMEmgLVXo3+mb12N0mkFgPQAnvovk5WvhKE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=aqRcn5EzQIZ/vKBXzU1mIBOTFCioPiyVgNACWq5HrmGhvEeWu6cm6OfPgW5Xu6HbLrkglJDRZP5eR7yhqYGP0nl1jJHM7+H/KEVhU+uIJ7m/heR5c5S9HRK1d9lWKENBwuRAOE0dSOC7Ic/Ih7J4Bn4V1hwxB85I9T6ZoX/LGZ0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=99qZqhbian81ZVaAXfpRvA7NpiYrE5O9EG9w8NA6Gck=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797121308742292.430739688116;
	Sat, 12 Dec 2026 16:21:48 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id D5AECDBA309; Sat, 12 Dec 2026 19:22:55 +0100 (CET)
Date: Sat, 12 Dec 2026 19:22:55 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sandy Huang <hjc@rock-chips.com>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Jonas Karlman <jonas@kwiboo.se>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	kernel@collabora.com, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v12 16/23] drm/rockchip: dw_dp: Add system PM support
Message-ID: <ax2P0PS8Jhbr-vey@saturn>
References: <20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com>
 <20261114-synopsys-dw-dp-improvements-v12-16-d42d3dc5bdd4@collabora.com>
 <20261122151518.GB2881876@killaraus.ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4e5nf6lxujkjyte6"
Content-Disposition: inline
In-Reply-To: <20261122151518.GB2881876@killaraus.ideasonboard.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.98.2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_162241_265261_6AB54254 
X-CRM114-Status: GOOD (  22.06  )
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--4e5nf6lxujkjyte6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v12 16/23] drm/rockchip: dw_dp: Add system PM support
MIME-Version: 1.0

Hi,

On Sun, Nov 22, 2026 at 05:15:18PM +0200, Laurent Pinchart wrote:
> On Sat, Nov 14, 2026 at 06:00:49AM +0100, Sebastian Reichel wrote:
> > Explicitly suspend the DP controller when the system goes to sleep and
> > more importantly resume it properly after system sleep exit to recover
> > USB-C HPD register state, which is lost when the system goes to sleep.
>=20
> When the system goes to sleep, the display controller should shut down
> the whole pipeline in an orderly manner, and restart it when the system
> wakes up. This should call dw_dp_link_disable() and
> dw_dp_bridge_atomic_enable() respectively, which should in turn (with
> patch 14/23 applied) runtime-suspend and resume the device. Why is there
> a need for this patch ?

dw_dp_link_disable() does not runtime PM disable. It does runtime PM
_autosuspend_. So if the system suspends within 500ms afterwards the
DP controller is still RPM resumed.

Greetings,

-- Sebastian

> > Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> > ---
> >  drivers/gpu/drm/rockchip/dw_dp-rockchip.c | 1 +
> >  1 file changed, 1 insertion(+)
> >=20
> > diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/dr=
m/rockchip/dw_dp-rockchip.c
> > index 99d948a7c51f..4cfb40494379 100644
> > --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> > +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> > @@ -269,6 +269,7 @@ static int dw_dp_rockchip_runtime_resume(struct dev=
ice *dev)
> > =20
> >  static const struct dev_pm_ops dw_dp_pm_ops =3D {
> >  	RUNTIME_PM_OPS(dw_dp_rockchip_runtime_suspend, dw_dp_rockchip_runtime=
_resume, NULL)
> > +	LATE_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_r=
esume)
> >  };
> > =20
> >  static const struct rockchip_dw_dp_plat_data rk3588_dp_plat_data =3D {
>=20
> --=20
> Regards,
>=20
> Laurent Pinchart

--4e5nf6lxujkjyte6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsdkP8ACgkQ2O7X88g7
+pqDmg/+KjAApjWjtxdQ/PlFG7RC8pspeWAQL2NqrA59pvfS/Ni4GGMI3N1llKwR
d7/dcHf4y7zshLPtwowbFxIEu2HYxrERdp2wSpFfMT5hT//b30keJZF2sl8OWD3Y
B/ntxEZuf3pjfO7nO0a+Tx2L7nPpoel9L8re5JPoUN6DWhsNEnnQgDC6xxC2OvNo
BF7L9HJpQSjeKIoitcF+3dGmhlVrl2BKoEVMoLUDu5A1/DxIHVG9aZXNo2A97qdL
0eCaaNoWJAxvkttyZHinlJWqv5CKFNhoapucBFvtXoZXHjccN1j0RGwYLfr1pNlu
/pYC13KdHH7QPQ3/nRKjSw/B5FCTwlCGCgp1cCfxsIpNoHmBsq93b/B2cD3IMTXc
uQ/hzAFwpQa86Mu8eiKOKrollF6HGR7TJTCXOtpkrxRxfTA2OPqUbfC4A1cNUYC2
Fvmag0oZ9tEaDZwOOAgbySZK34HaBzqXA+STToP67pOjFFSoyTfQ/MBDF0N3cBnA
M+DgGkfrOJw5py51FRn3MfhhkjD4gsW+GFxtMEwrcccwHeKoN4S/bzVpF7KySiqa
XguC5XTjRCQQtpCY5KuADwAi7T39K+fzCy4ts2W2UhaJOBYND6Dx/KFVVqnkgrPh
ZUrcvu+ts2m/Eot8ks2PzViqkso4u4Oc5PN/L2tWdeWbf3vUHXM=
=LQQx
-----END PGP SIGNATURE-----

--4e5nf6lxujkjyte6--

