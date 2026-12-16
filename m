Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB97A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xo72MIB7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WEU+vDEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=; b=xo72MIB7vRgtBm0lUm49ZI03sG
	7ABmveKxmTtbCZMnuPY6Sq5gP3Qsr5cTzujOT284VEyoWFZf0CeLVyxvnLh7e38aS5qcjZ54gTjq6
	w/KcNPcOkT8S+M5rRCosqe7AJz7iPLI+ig2fh526SVchMoiROB1xcY6uNoFtlGQJnAJbUU66FVIY2
	LodcExlCWU5iv/biAwYs77bVmoZcUJdA98woNvFkGxmvp7YTxM4nzJdDb6g6t97YuTcu3SEeX9p39
	J4ROWZQGPw42AUlzgjyblgVL7hPi+acOBu3dptz1zTqLNpbKsaH2yj6avLshjuoHIxLIP15op+b3H
	29z1XY3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlNS-0000000D9mS-3Pxd;
	Wed, 16 Dec 2026 09:32:50 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlNK-0000000D9iT-1vee
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:32:44 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so15436715e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797413560; x=1798018360; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=WEU+vDEappcVcesU7KJrRNjP8NLwg/SiRLiDxFscSbQCKnjjDAhXQzH9G0S0G16KVL
         Gt1CF7b9vOuncPZ7Rn0ewT6ibtzel/L/8QTwBUncKr27llzlhfsrsoEwelv+LR0lNHeW
         wtZTLyH4yVmq62l2DFh4IRQ/ZI3LkAH7xOTW+ONBgy6evf753dwxBOPlsPJwDoSUiuoR
         Ey5qbZkT3Gycx+44Mg/dQl4VhEFbBJnmrV00XCFQek6guAyvYjormYFHCzVNUafH1KOv
         DoB3Knc3mmHvI24gGGcbdVs12+G6pS+wJtGoovDFDOFDwLGax8FCIci1RGBewc1FHoR8
         tBuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413560; x=1798018360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=mJDmo7zxJGzQpjZ/DaFcThB0VhCZEBnRiSTFCeeePkmUVf4Kj6S3n576Y1VeXk8vaY
         JXxyaeezUiRbdQl8Yg9RNKXlSf0cFZycNsItE7SozRilOjrDoTfLHFBm+c7jiKzPFruu
         R6cSigFez+P8nEOfO1DSyTcnK2eXqn90KBaf4DOY/J2Jwcp6mtn5BNDB8CQpJTz32HHg
         Yom99WbRFQ6SR5xrn5IRSN7gvcEzj/ytvqziyGH+1/m+j1JRjWSzk4FvTNP2+Sc9erBA
         9mK88s/Dy4+oBEJEOMniNIhdUPR3QAAPm95tMtfdvrggmSU9SEODmF3GmRJpjPkRqJPb
         5dfA==
X-Forwarded-Encrypted: i=1; AL+hErG/rEOqtCc25UuHpNL9pLrW0i4OnRORUvEwDbZL8uNmEFR+jOnp482SxZNrVvqGLtBBaz9g09NtOfIq0MIVm65X@lists.infradead.org
X-Gm-Message-State: AB4q+uGSX5TZrCR9Eq1IrrLV7P/fLIChfUdGOGDNhYqAwgrxWKxH01x4
	4kbV5Nt+ngje2IV2hdVdaJKXuPDZutwxxI8rU7Efw9LsOY3GArzV+Q++Iep4o9BTqXY=
X-Gm-Gg: AZFdTZdukj9vv23DJAxEBXSi1FYa2iCggrsQbb2wqOYOkcVitIV8IR8SROlZ0h7+hXR
	T+hO02r1KrmXmws6QOMQFcmAT7l+cN1Xgm9jGU4lHXrmhOr+3Z4ORE+fQps8FHPG4q141O0jnlj
	e6Ll5nrcMZ2hkryt3x7T8Vs+SQIAhbDHaUzCnfImCUfaxr9yQmlnj7WZBB1073LGFrM6jb697a5
	5sXG1KKtMxu3TWL3zCAgMKPjegBRuV+k1q4CuFKAHEPuwn0acC/aNcwqUG/aLTYzR/oQLLq44F8
	QTcymIClzVRESNVLqIU5UQZgfIc7jvwCe/Kjpr0fgbnLtDCn2UWEmKHxS0XKB5y++bHwvVWcoOy
	gQ6vEFyPiXg7OoJNbt5oOJcEwnbma1Jzx5ouOhcZJiqOfA/fgJXAR5fxatNXtCgsWUuZYEuGVIh
	abPij03LKHP2P1IbsEVOL0oub7C6hVnPcMZX4lzm5O5PM8wjKvotae7Txgg3pJPtDsUiafQu5d/
	HLr3/1/3CMQwFwlALypudSHQPlTuwArwlVnieGSwFoHmKovUTNX/W0bntjb5VWAWJ2vN7Is52Fi
	J67p+icqHQQGqNE73c2kUk3t+QLlC5KiLUN9yUbAdHutA1+zGvTboFLprZSNPPkVd32C25t25/w
	0HJlIoKH7zok3vgaKeQdN8Z5Jc3nmrDirXj3Cww==
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr33149805e9.1.1797413560359;
        Wed, 16 Dec 2026 01:32:40 -0800 (PST)
Received: from localhost (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm146525035e9.8.2026.12.16.01.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:32:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-iio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <ayJaAeK_1vtuB2y3@monoceros>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="knwwmgmpq4vu4lgs"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013242_521892_5D2B2768 
X-CRM114-Status: GOOD (  11.69  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--knwwmgmpq4vu4lgs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 06:38:07PM +0100, Olivier Moysan wrote:
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. That file is about to go
away and <linux/platform_device.h> already gives you of_device_id with
less dependencies added.

If you really want to do full IWYU (I'd say: In this case don't, just
rely on <linux/platform_device.h> for of_device_id), use
<linux/device-id/of.h> instead.

Best regards
Uwe

--knwwmgmpq4vu4lgs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiWq8ACgkQj4D7WH0S
/k5DFwf/X8eV1qVojShL1m7ZzrJfQ6cch9NIzYN1CjnIAKt33g5v24PG9AuLHd07
aRPVIAlEYKFP0xIT5cTlLQoXlqm9/rrYe9MAohyi2VKqeUTuutvkyqY6hl+C/yIQ
b128Le8789EV4uJjXnd4T66ww1kf4IQDu7mWHlfxANogTSx2R1DEoTWt20whqARe
PuHJGpOPB0O9s8m6KURYdakX1aU2IeGhlCpEiyWL+rxcHMBEU+rVHlxjvCL4/m6K
F4tTNDZ44aEYXPWuEm8JRfFOg3q0+hSxtHAp+5Q8L6oLc2dXZa84h33SUx/NOAgR
3zeY7h4phE9/CA0D6JpXKYFW1POpbA==
=bc/u
-----END PGP SIGNATURE-----

--knwwmgmpq4vu4lgs--

