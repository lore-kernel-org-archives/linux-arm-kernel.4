Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FC5606B465
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ul/LIiRW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQ6kwNVf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8NfpfnbSsShntaSbFzm7PWH8xl5959NFYK5U7nzqRC8=; b=Ul/LIiRWhK095q5LF8ygksx3F2
	PNnpPYeFZidE0bP4N0A2SJC6FGGTsMz7RL9tJYGpzoPrrKWoMn9sNtIdIZwspHXNMw1EIpVmi/7wM
	SL0SiB7+5oiPkY+TLNWi/08DvDlzv8Po1dnypt+bjtpZ7Q4OcOfJe8HDugvzk6PJERrBJOLkhHBun
	+2Y/aGNxXqX3QZ3gZ71vtVS+ilhKko9d3AhNFdn3YE5tX8Lkgbk9FQZd9/fasc9W1AXkoe+PRAlVJ
	PBGljeB04l2NGApQqJDdZbHtVr6ZD9Fa5B/A2SBsBbOJ9KqNmqUOiwW3OU1vEFY1It4orekHuvpFC
	NEIk34Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm1A-0000000DL1E-2gIu;
	Wed, 16 Dec 2026 10:13:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm19-0000000DL0u-2LqN;
	Wed, 16 Dec 2026 10:13:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EABD2446ED;
	Wed, 16 Dec 2026 10:13:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41B321F00936;
	Wed, 16 Dec 2026 10:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416030;
	bh=8NfpfnbSsShntaSbFzm7PWH8xl5959NFYK5U7nzqRC8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HQ6kwNVfIpCiWtfYeXftiaLt/WGE/gTcALAKyPd2ufdbyf3z/mdG+EqbQW57jfUCi
	 VplG6E4bv3NacqEDANq1Zgg56iCT/S3OjanqWgihv/bP9OUWG59YuNrTsmmE//28/Y
	 s/D/cP0EiG2goVIbHUFIk8Ckb0ix2JACylC9hWE0WJxQIqvoy1VLH03OnBskfbWLdP
	 J/RELmwuv03hONY6xukY0hcOqtounRwbtIgP9zJhayvgBjzYT7BS2csk5I/SRxBQWZ
	 U8a+J+4CGOZJ1hfn59Jabwr7W5QEXm8m4ZrZBE3y1MuSEpS5va0SLIUeSreB7PcxeQ
	 w9iflmvwv3Gnw==
Date: Wed, 16 Dec 2026 11:13:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Igor Velkov <iav@iav.lv>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <ayJj0bqIUUdLMPA7@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv>
 <ayEqawwE_zKpjMEK@monoceros>
 <20261215-192809-re-730f2d8b@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ldxjs343chp2mlkf"
Content-Disposition: inline
In-Reply-To: <20261215-192809-re-730f2d8b@iav.lv>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ldxjs343chp2mlkf
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 07:31:57PM +0200, Igor Velkov wrote:
> On Tue, Dec 15, 2026 at 13:01 +0100, Uwe Kleine-K=F6nig wrote:
> > My expectation is that the consumer disables the PWM on suspend and
> > reconfigures it at resume.
>=20
> pwm-fan does that: pwm_fan_suspend() applies enabled =3D false,
> pwm_fan_resume() calls set_pwm() with the saved value.
>=20
> > To come back to your issue: What is the pwm consumer in your case?
>=20
> pwm-fan on pwm_cd channel B. The fan still stays stopped after the
> restore, because the lost bits are the channel clock: gate (bit 23) and
> mux (bits 7:6) of REG_MISC_AB. meson_pwm_request() enables that clock
> once, and only .free() disables it, so the gate is never enabled again;
> .write_waveform() skips clk_set_rate() because the cached rate is
> unchanged, so the mux is not written either. After the restore REG_MISC_A=
B reads 0x00000002
> (PWM_B_EN only); writing 0x008000c2 back starts the fan.

So the minimal fix would be to just restore REG_MISC_AB and rely on the
consumer to reapply the desired configuration on resume, right?

> The other consumer on this board is pwm-regulator for VDDCPU on
> pwm_AO_cd; it has no suspend/resume callbacks.

And is pwm_AO_cd disabled on suspend (because the consumer of the
regulator does that in its suspend callback)?

Best regards
Uwe

--ldxjs343chp2mlkf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiZFgACgkQj4D7WH0S
/k7RuwgAmZXjZPR+eIowJY49QyYu7BhpJPC9g8YjoV8NZet4AqPPNwxCGXWEI6sZ
TIij6jhCiB70thufOKGf3UUI7Ylba11Q0gaaj3iI5HtNW/BNhcbzncgiF9iLVNOi
Rml0ACOxpGM+nyxrW9zzmCbQayWhm+d5uKNxpE3MC15cW88ZGWGnmhVBKC0MOdCW
tXJiIxR2WTLveoGIOgTWfw69z6VKEynHH9hRUiDRU8EYImPumjakBhgiDLncisDd
wcWIhc2pkSeSZLtU+28DmCwjT2CZgYV93eCvh5B+gN+Ww4kMfeVwl7HZWO/RyfqL
Gkze4F7cN2PoqhhYTg4UJsoYI5FX8A==
=9XSe
-----END PGP SIGNATURE-----

--ldxjs343chp2mlkf--

