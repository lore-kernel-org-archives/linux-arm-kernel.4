Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7552C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lyfcrqwG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goOUiMHl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dDKKJGQUXCRPcv5+5NX+1CN+VSBliNekM/4FXnl29tM=; b=lyfcrqwGpqvFRXiBBdpI7pyqI/
	saHMKsA2zgdO2uQrfCNyCny9nRWPC4HtxlhFy3R/O+mUluaWFAGDRNrjYQVXXrl3BzZSy7U0sKf7t
	TmA4rozAE2FcuE6+EKhQ671DlTdcFovYSqUiN/+cXFUA6vK/j/egQYWMVGxQIguVk3nD4uC2V/pA1
	DmQCTfG/z22dXQfidHJQtvpKDPKvnT28HNH9wNBNdlNePcx6atg3B09igxm9/kgPKFb0iQ1obcTv2
	KhqIZjAqvKVhljAsUsPUS36xiVt8nGYuxWEasN2DOacfjozWlcScP2HyWEpY9BCwGYGdWldBqwZN1
	40zzQv9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFYd-0000000Bjjz-0gxr;
	Wed, 09 Dec 2026 11:09:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFYb-0000000Bjjp-11dN;
	Wed, 09 Dec 2026 11:09:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 7603E60F73;
	Wed,  9 Dec 2026 11:09:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9EC441F0092B;
	Wed,  9 Dec 2026 11:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814596;
	bh=dDKKJGQUXCRPcv5+5NX+1CN+VSBliNekM/4FXnl29tM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=goOUiMHlvbtRhSDBxnKA3j4s4E3jaj3sHWwt0xFRwDMgUgJtTH5DFrJ2/FkHxXLm3
	 1d4L0GO08TkgIq5GaoJFHj3Lz2llz/VYxY/N0eKsaA9kZxuYcdsJRAexTwpRI22tPN
	 IIt+sg0dXTCVFLfNGTtj9Lca7yFtpcSSUOsB1UswO92rlnpiw8fW/gcQ5pN+/lHAwk
	 5jDO8+jAcYe0s3vAF5b0CDOE0eb53HnLSAqs2sPeQY1tlRLB+/Xbm1ESpKO+ygz1rB
	 eOIldzGdJcoaHyCLbWFyDd/NS/nsFtrAx8CQgFX+a3BRRWoy450yzH4JxL512neR/z
	 EUYdgiKLNT5nw==
Date: Wed, 9 Dec 2026 12:09:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: linux-pwm@vger.kernel.org, laurent.pinchart@ideasonboard.com, 
	heiko@sntech.de, ben.dooks@codethink.co.uk, benjamin.larsson@genexis.eu, 
	nuno.sa@analog.com, xiaoning.wang@nxp.com, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH 1/5] pwm: dwc: Fix 32 bit overflow when computing
 duty/period in get_state
Message-ID: <axkv2KNlonRYKMKc@monoceros>
References: <20261107000724697MsR-XmE4V-ADPPMr3wGom@zte.com.cn>
 <20261107000730284ca-NSVCXNk7DyJtBYi6sH@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="eyjmo7ido2dkyk24"
Content-Disposition: inline
In-Reply-To: <20261107000730284ca-NSVCXNk7DyJtBYi6sH@zte.com.cn>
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--eyjmo7ido2dkyk24
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/5] pwm: dwc: Fix 32 bit overflow when computing
 duty/period in get_state
MIME-Version: 1.0

Hello,

On Sat, Nov 07, 2026 at 12:07:30AM +0800, shao.mingyin@zte.com.cn wrote:
> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>=20
> dwc_pwm_get_state() computes duty and period with
> "duty =3D (ld + 1) * dwc->clk_ns".  ld and ld2 are u32 and dwc->clk_ns is
> an unsigned int, so the multiplication is carried out in 32 bit and wraps
> modulo 2^32 before the (already truncated) result is assigned to the u64
> duty/period variables.  For load counts above ~2^32 / clk_ns the reported
> duty cycle and period are wrong.
>=20
> Cast the load counts to u64 before multiplying.
>=20
> Fixes: 4aff152d14c14 ("pwm: dwc: add PWM bit unset in get_state call")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
>=20
> diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
> index 6dabec93a3c6..104393c499f0 100644
> --- a/drivers/pwm/pwm-dwc-core.c
> +++ b/drivers/pwm/pwm-dwc-core.c
> @@ -137,11 +137,11 @@ static int dwc_pwm_get_state(struct pwm_chip *chip,=
 struct pwm_device *pwm,
>  	 * based on the timer load-count only.
>  	 */
>  	if (ctrl & DWC_TIM_CTRL_PWM) {
> -		duty =3D (ld + 1) * dwc->clk_ns;
> -		period =3D (ld2 + 1)  * dwc->clk_ns;
> +		duty =3D ((u64)ld + 1) * dwc->clk_ns;
> +		period =3D ((u64)ld2 + 1)  * dwc->clk_ns;

I dropped the double space here and applied it to

https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-=
next

Thanks
Uwe

--eyjmo7ido2dkyk24
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZNv8ACgkQj4D7WH0S
/k574AgAnrpNZ0szjBu0h8FG/m3u+i21kb8cDJkMwow7jVBTjLj2YU1qxV5C0RCy
CsAju1QjpO1yVFA7Ic0SrppOVcm6leIZIw1ea6CzADz381oSZPKSgAiVhgvc5/kj
l7b7gFmpCLp0MgWWYR/AlTaSAISEyQ7oHPrSwvA3ZC9UZHu5SN8YHxVCTV1Ln5P5
7u5WBMRHm59/g76X/mJdD6/IVU21V2eEdI0wCj4R7T3KMq/UzwKTXcHORwScaS1b
2fxzO7Ik8nyrveYA+BPgfXtaAAcFm5SjUIjGirUpE6LIygfdehQ6g2zyPZuGUiqx
vZjELjy8DKPzvhOtMlO7+e77SQkwnA==
=hQ2N
-----END PGP SIGNATURE-----

--eyjmo7ido2dkyk24--

