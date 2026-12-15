Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134EA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H1UdUtUf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxtlU34Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iXbZsPq/vZJ16B6eRFPr5BCs9YQIarDbX1a6pmpF2Pw=; b=H1UdUtUf0wILF37wr5gYuMufaE
	27sg3/k68OPxqJzxPThakvD8Mx/XcO5CO/kPkLH8GWefWdZYN8F3WHhOJPpN+fIYHiEqc/bVRkl/s
	BlNUkpInr0OACrh5POt3EZ+nYQMVXoRyKnVcmbm/rAohCK86MNgqV8AkhvMPg7AHzRzs7Wo5QhCA0
	jpkOYFmtYnbissY9Znncod2f7x8IyCd4SLygOvsjtsGN+ugLAarHBh24JabT+orLBJ8Coi+7YNzaD
	W7moJPJcFu5M5eDKSXfkdZiqKRGmtUcLa9tkx0KV+IcHr4h91tVcVfWIYDnvH9aOoMSyuX5aVSIJl
	W7+HN+ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRDW-0000000AP6T-3kXm;
	Tue, 15 Dec 2026 12:01:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRDU-0000000AP5G-2p9j;
	Tue, 15 Dec 2026 12:01:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CEA17623C9;
	Tue, 15 Dec 2026 12:01:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EE21F01564;
	Tue, 15 Dec 2026 12:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336071;
	bh=iXbZsPq/vZJ16B6eRFPr5BCs9YQIarDbX1a6pmpF2Pw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lxtlU34ZyLOhTKrrz7xxCtTb5L7CaFRileAoKURweweu82+ZzQNc1ORI7lkij6LoB
	 i3SceB6Tlo84yqklNdQgee9Og6MPjOw5MB3orCgAxV21K4mUs8q+XPZxFngMard2hQ
	 /6K0O5ws/ErDMLdBTGFehe+dFqlD3gKdshlaOs4japd9UttF+PLSfMIJibUjpMoRU+
	 ZkhQ4p62Fg6e35UxqLHwCjI1Gh9KUD4PkROeD9lutPZHfbp6bELcg8IOw4U+KjxFMm
	 YAxxX6PVvYooo5DqauiL/6qf/tw+cbadA5nBcnPvWIPklHeCO+ngua3pThnOmfZApB
	 xn22gy65WAyqA==
Date: Tue, 15 Dec 2026 13:01:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: iav@iav.lv
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <ayEqawwE_zKpjMEK@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="3cdojnhm5xyi6mxu"
Content-Disposition: inline
In-Reply-To: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--3cdojnhm5xyi6mxu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 05:47:56AM +0200, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>=20
> When a hibernation image is restored after the system was powered off,
> the PWM registers are reset. The channel clocks (mux, divider and gate)
> are fields of REG_MISC_AB, and the clock framework still counts the gate
> as enabled and the rate as set, so none of these fields is written
> again. pwm-fan reconfigures its channel on resume, but that rewrites
> only the counters and the enable bits, not the clock fields, and the
> PWM core skips an unchanged state altogether. On ODROID-HC4 the fan
> stays stopped after the restore.
>=20
> Save REG_PWM_A, REG_PWM_B and REG_MISC_AB on suspend and write them back
> on resume. pwm_AO_cd, which drives the VDDCPU regulator on this board,
> is restored the same way.
>=20
> Tested on ODROID-HC4: after two restores following a power cut, the fan
> follows both manual pwm1 settings and the thermal control.
>=20
> Signed-off-by: Igor Velkov <iav@iav.lv>

Hmm, I'm not sure that your expectation (i.e. the PWM is restored to its
operating configuration after suspend + resume) is what should happen.

My expectation is that the consumer disables the PWM on suspend and
reconfigures it at resume. And maybe even that a running PWM should
prevent the system from going to suspend (unless the PWM continues to
run even in suspend which I think is the exception however).

Another thing that annoys me is that the suspend/resume handling is to
be implemented in each driver. I wonder if the pwm core can/should be
made aware of suspend/resume and simplify (and unify) the behaviour
here.

To come back to your issue: What is the pwm consumer in your case?

Best regards
Uwe

--3cdojnhm5xyi6mxu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshLAIACgkQj4D7WH0S
/k7RGwf8ClL8tlPzW1ZJUlUOaUKn+6eq4lONZHbzl5H6RmCPPGQqG2Fb33xVEr1l
/jU9tS79g8JG4hyA/aCeDbGTKbjQeNmJNQRyGFxMt7h8erBRlR0NoyYb4hWzGgz3
sew3B9Em2t/bbbOhowxyw/3hoKuLm6SSystlLJ/+3wzNF7xVbqDUinhNPhHDtpFz
/ZhBCqL1bjQXESTd8zonuzGTwPs9Cp4UWhmlVFERFzSSwFDExhJAGzncNOs2lUsm
Z+MhUphSrX0Bmv2hSyHCAELQHQNQODY1B7r8SltGIeT/myVuJ8i/Zkxkxqc5I/Z8
ytS+mBaLvzSdbuJqFNR5UA6un+Vq6A==
=OGds
-----END PGP SIGNATURE-----

--3cdojnhm5xyi6mxu--

