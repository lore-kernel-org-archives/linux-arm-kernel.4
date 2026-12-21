Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218BE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NhIaTZ3G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRg9pETA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jP/6stOF75+E7+TnikLjMLctgyPGsZ37OpQA27QjcJM=; b=NhIaTZ3GzYzxiK+RXeyB0rp+1J
	5ZFzak4Bw1GbmQoE8KGLjOOZVgN/i5HPeMSnp3R2sjRrdLcJU1T6uh8uKyRRGNgEd9ZgiqUAsRmtf
	pn0qg3c/ZiwKY6kS4oQpyaT99TFTK1X8Spk95UWiVbQbzLg1eGB+xIcEIV+uIXE34J0+eAwF7nCzC
	jEzYFWzt/oZclyB7utSo0iqZxbOp8B+HEQbFWw2dp1JYrqREz5w3BX+OvywWrc5GE6sn8cQqrd+Kz
	wRkpylDFlvG4vh+dyIgfJR590nKCbeKAy0iSvxBMD6vDRs6fawLF5Mr+xsIiv+t8qAyZn+JvoLZCx
	DQlrbq3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYBW-00000007O6D-0dEA;
	Mon, 21 Dec 2026 07:51:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYBU-00000007O5e-3vaZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:51:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E96B842EF4;
	Mon, 21 Dec 2026 07:51:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3ED1F000D9;
	Mon, 21 Dec 2026 07:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839511;
	bh=jP/6stOF75+E7+TnikLjMLctgyPGsZ37OpQA27QjcJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GRg9pETAyFj9q786X+fDLMlUwlkB3F3zq2iyL/HcFRYghlGX5hQBIXe7xOcfcgl6i
	 uxhhGFAdiei1K8oRzTRtclfZhSTk/ZFy9gilw5Ki5NJHO8ReysW4cqYygThs5KqB2H
	 GYSDUDm6Jj4gtcqdEnynLe2rXz+wUZJMmOJI2p7hdaUKTiP6PAnv7WSvSb51C6Va+/
	 Q0O8bpE+7ykaKcxTctT2vfmD1/zm7/XHApDnHjTNAGdq8Keu0lKSJwol+8I3+6DIOX
	 WjI4N+ShUPLs4MRQdWUuth73g4Lvm/szwYAYBreVRUFZNmjowGaEr8DPHJBKLMMS2W
	 d1em8UI4RYP6A==
Date: Mon, 21 Dec 2026 08:51:49 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Mateusz =?utf-8?Q?Trzesi=C5=84ski?= <matjss3346@gmail.com>
Cc: krzk@kernel.org, alim.akhtar@samsung.com, peter.griffin@linaro.org, 
	linux-pwm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
Message-ID: <ayjZcIqAa4DD2QzZ@monoceros>
References: <20261220221714.982616-1-matjss3346@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="njylpwnd5nvoqnbr"
Content-Disposition: inline
In-Reply-To: <20261220221714.982616-1-matjss3346@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--njylpwnd5nvoqnbr
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 11:17:14PM +0100, Mateusz Trzesi=C5=84ski wrote:
> pwm_samsung_apply() stops a running channel before it changes the
> polarity, but then decides whether to start it again by the old state,
> pwm->state.enabled, which still says that it runs. So the counter stays
> stopped while the PWM core reports the PWM as enabled, and the output
> holds a constant level until the PWM is disabled and enabled again.
>=20
> Start the channel when it was stopped for the polarity change.
>=20
> $An AI assistant (Claude) helped to find the bug, write the patch and
> test it.

Did it help hitting the bug, or only fixing it?

> Fixes: daa986d5f8d8 ("pwm: samsung: Implement .apply() callback")
> Signed-off-by: Mateusz Trzesi=C5=84ski <matjss3346@gmail.com>
> ---
> Tested on a Siflower SF21H8898 (Banana Pi BPI-RV2), whose PWM timers are
> of this kind; OpenWrt carries the support for them. With the output
> running, writing "inversed" or "normal" to polarity in sysfs left the
> auto-reload bit in TCON clear and the counter (TCNTO) standing still,
> while sysfs still reported the PWM as enabled. With this patch the
> counter keeps running after each change of polarity. I have no Exynos
> board to test it on.
>=20
>  drivers/pwm/pwm-samsung.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/pwm/pwm-samsung.c b/drivers/pwm/pwm-samsung.c
> index a30bd7c305ee..da76774ffa6d 100644
> --- a/drivers/pwm/pwm-samsung.c
> +++ b/drivers/pwm/pwm-samsung.c
> @@ -455,7 +455,7 @@ static int pwm_samsung_apply(struct pwm_chip *chip, s=
truct pwm_device *pwm,
>  	if (err)
>  		return err;
> =20
> -	if (!pwm->state.enabled)
> +	if (!enabled)
>  		err =3D pwm_samsung_enable(chip, pwm);
> =20
>  	return err;

I'm not yet decided if I want to send a fixes PR. Given the issue is old
and nobody reported that issue since 2022 (5.19), I think it's ok to
delay it till the next merge window. But if I send a fixes PR, I'll
probably send it along given it's simple and obviously (to me) correct.

Best regards
Uwe

--njylpwnd5nvoqnbr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso2pIACgkQj4D7WH0S
/k7IPgf/QZvDQil7+AfOdKr56S22w8dh6ORIDY6v4Wh0GA2m7729Fmxhm0e6cwO5
FGj3uc+LGVCADjpuo547zGWgtuZn4lh79QHNY4tMnMs5z+LWA8k5W+2+BDl8hQgq
0W/JO4/WprvWykWf5oAZ8cm1APeoY6oCoc67IN6rWMXYFpl6c7nlkHhyB2c4Vo8T
NYSnEJA2Mff0ZgnKcm3iP9lk2bE7q/OlEBF+5iN309q3xHXCicQI3JckUU9HB9ah
3q9oF4KfBe4jH7Vu+OCVZTTadXkHudkrhsbwN4aSW/q/wqh10ULbXAagxAtrWqOf
+UdnyRLoDyDIX6VXKPNA4nQJ99kBkA==
=OnPJ
-----END PGP SIGNATURE-----

--njylpwnd5nvoqnbr--

