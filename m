Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E81606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cWRSo4F+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lc0DkkMJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p2Wv1glkBtSqhlSwLYJCP3szQmkJDoth5jMypPHHrmw=; b=cWRSo4F+UXXSfR/SoGUI32mKZ9
	LdnaiIBu030eTa03z/WUsxZHAgkO4r1A4SA19yF1Uk/M3Kveszd/xLS7fNgCuMJTrkNkZwRnE9X1n
	KRx39jLZDlzAVkihDmqEoazxh5cBePG3sSfVEuHn7AHtUC1MylACZKKJbl0iqiA6M5etOc8tHB43s
	yIgJzWveDxDX87zXSlRJer/SCed9hLV7JUuN2aYKekGtOf9VW8sJ/J9TVp0sCFrn4Ca8C0tbcW4zb
	chggtCvXjrHqJ0pzUk8jIto8kVxAkORPsNak7fxLPCWfDy9ZNRRlzq4jHyedDhqtxFHf7ax6dOOpc
	gtGFrs7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmQv-0000000DRYm-0Ydk;
	Wed, 16 Dec 2026 10:40:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmQb-0000000DRHA-2dSJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:40:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 019A4623B6;
	Wed, 16 Dec 2026 10:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29FCA1F0157F;
	Wed, 16 Dec 2026 10:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417608;
	bh=p2Wv1glkBtSqhlSwLYJCP3szQmkJDoth5jMypPHHrmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lc0DkkMJ7+a9hBptLQ/38V006/1CuI4D9K4v6wdEtABoD7yklyrws4cK/4b67L+Gf
	 1KvSX/tVS8j/LMj1DPfBJifTSJVtgb04HQG+iFCOizpwdvG9DHeJ3tY0ZrW/4kzoi0
	 V/7yUOfWTnCYUN2kEqVusDygK6zpNMvv9eEmX5aJLvKAJOGYUKIKB+i19syLbvW1TL
	 qgWOPYrXu19AWIPcP6uKsFBaKjfhcbnAOz4KyH70/PO3Uzat9GLBZzJ5Oh0Sd53n0I
	 DkrvgUckHmSxL4ECliOrM7i0sHvY2NL9wbIT0Jb4tMAOw5g0I6RIqJKEBHLurgHsgO
	 Us7vWUIi+1ROg==
Date: Wed, 16 Dec 2026 11:40:06 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Jingyi Sun <1045704958@qq.com>
Cc: Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, linux-pwm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] pwm: bcm-iproc: avoid 32-bit overflow when computing
 prescale factor
Message-ID: <ayJnL5jN0VIiFWaM@monoceros>
References: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="flrmm732x4lwqhjf"
Content-Disposition: inline
In-Reply-To: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--flrmm732x4lwqhjf
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: bcm-iproc: avoid 32-bit overflow when computing
 prescale factor
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 12:11:23PM +0800, Jingyi Sun wrote:
> In iproc_pwmc_get_state() and iproc_pwmc_apply(), prescale is an
> unsigned long bounded by IPROC_PWM_PRESCALE_MAX (0x3f =3D 63), and
> NSEC_PER_SEC is 1000000000L.  On 32-bit ARM SoCs, multiplying
> NSEC_PER_SEC by (prescale + 1) is evaluated in 32-bit arithmetic before
> being stored in the u64 variables multi and div.
>=20
> For any prescale >=3D 4 (60 out of 64 valid hardware prescaler settings),
> the product exceeds UINT_MAX and wraps modulo 2^32 (e.g. prescale =3D 5
> computes 1,705,032,704 instead of 6,000,000,000), producing wrong period
> and duty cycle values in both get_state() and apply().
>=20
> Cast NSEC_PER_SEC to u64 before multiplying by (prescale + 1).
>=20
> Fixes: daa5abc41c80 ("pwm: Add support for Broadcom iProc PWM controller")
> Cc: stable@vger.kernel.org
>=20
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Did you hit that issue on such a hardware in real life, or are you just
fixing an issue found by an static checker or an AI?

> ---
>  drivers/pwm/pwm-bcm-iproc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/pwm/pwm-bcm-iproc.c b/drivers/pwm/pwm-bcm-iproc.c
> index dc1e792b1e08..873e577afa84 100644
> --- a/drivers/pwm/pwm-bcm-iproc.c
> +++ b/drivers/pwm/pwm-bcm-iproc.c
> @@ -97,7 +97,7 @@ static int iproc_pwmc_get_state(struct pwm_chip *chip, =
struct pwm_device *pwm,
>  	prescale =3D value >> IPROC_PWM_PRESCALE_SHIFT(pwm->hwpwm);
>  	prescale &=3D IPROC_PWM_PRESCALE_MAX;
> =20
> -	multi =3D NSEC_PER_SEC * (prescale + 1);
> +	multi =3D (u64)NSEC_PER_SEC * (prescale + 1);
> =20
>  	value =3D readl(ip->base + IPROC_PWM_PERIOD_OFFSET(pwm->hwpwm));
>  	tmp =3D (value & IPROC_PWM_PERIOD_MAX) * multi;
> @@ -133,7 +133,7 @@ static int iproc_pwmc_apply(struct pwm_chip *chip, st=
ruct pwm_device *pwm,
>  	while (1) {
>  		u64 value, div;
> =20
> -		div =3D NSEC_PER_SEC * (prescale + 1);
> +		div =3D (u64)NSEC_PER_SEC * (prescale + 1);
>  		value =3D rate * state->period;
>  		period =3D div64_u64(value, div);
>  		value =3D rate * state->duty_cycle;

The patch looks good, however looking into iproc_pwmc_apply() there are
a few more overflow issues:

 - `value =3D rate * state->period` might overflow
 - `div64_u64(value, div);` might return a value bigger than U32_MAX
   that is then discarded when assigned to period (which has type u32).

The same two issues happen identical on the two following lines for the
duty cycle calculation.

Then orthogonal to the overflow issues there is more opportunity for
improvement:

 - calculate prescale without a loop
 - convert the driver to waveform

Not sure addressing those is sensible without the hardware to test.

If you want to address all overflow issues, I'd wait. Otherwise I apply
your patch and add fixing the remaining issues on my todo list.

Best regards
Uwe

--flrmm732x4lwqhjf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiaoMACgkQj4D7WH0S
/k7SyAf9GnJ1oN7ssUynLr5oMjPoWxj+PufrHWUIpnTnBCYI/kqqLx/QQr3HeYp0
4Gh3w5C7z9GC0Xrs6oo6CjLtfwlx33FwRbdPZNpMsnBpztcN/1KQi0yqcRbaRrwe
U2Wp41XTAWuT6W6tTG/HVdfZm2nEyGvBtblQc4AUV+u96BxmOAtz1lwP78akd05I
/Ly7PG/uUPZu5OQcdWncxdNbQVbehdizSvlAvi1rSoD5MjQ5/PNOgxCUmY6D3ZR3
+Caz6Dyj+LjPcV340lco/TUrf8lciWly/r4YvHtGbvg7+s3NsVs9Pb6b59lUKsem
3NPCizFOERN/vGqSWLGefQ8ft3aIrg==
=W8eD
-----END PGP SIGNATURE-----

--flrmm732x4lwqhjf--

