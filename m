Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD19606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BYWVzRC+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nW4n+YIK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=; b=BYWVzRC+6QReZfalLufxJ6QMO8
	3Jjm86/N7bX2M+qrEfyQjivRXUo5yA/mr/U0IG9qxy9wvtUMB4HUV0mL9zOp+eu9DIeh8Jhnl9VLe
	R4u5m9r/qg91DelZEHIKPObLRGJO/9fO2SDAIedJW+U7jpElYqJG7i2n6uLT1byP6PuKmA71SSS6i
	HBUgeWBsDnZL1uRnNBNtBpw2t863D5px3tPUDP9O9tqL51MjOPKzJMsUKhmPQouL5iGBcDIFLWVvr
	56/u87KjvCric3BuUtto7BurAhV6GQJRjv0CpUrYn4yjkgCMeXYce+p1c/7+89ia+y5+C7N8oYpqR
	0wQYNP1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0pB-00000006ZKG-09WL;
	Mon, 14 Dec 2026 07:50:21 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0p7-00000006ZIB-02Nr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:50:19 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so4594795e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234615; x=1797839415; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=nW4n+YIKkVRXIT8f6ATbp0BhMhK5K0/xL0mdRRFJmxt78qs2XNn/qpd2B/f1Gw8tH7
         TA8xRPnbqaV5ljKQKDbSWX1o9KOHvFWfXz1D2DjfePf29n9Xs31Tr4Lb5FKJGJ/CUJnv
         ngbnw+JdPvAJpeQLVlf+sbCr3JZI8kCw9i8GUiAOZS0c4mKl8MGL3ZImZN4NysCPTABE
         e6NpNKJxWZw/7GdGoYb6QhQ89XBCwwY5qcMNvBoQz+6dCZQXKz2SVoGHSfbzespkdgoG
         EkiXx93Teju3M5YE+wHlnyooDXzKt+SFxjFpK/Pwi4Kis6bG8ksRXPRRsy69JteVQ1ny
         tyKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234615; x=1797839415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=lJBJgLz0TVP7Aee65FhKr6RrlpC8/h/7b8SLsoMK3tVJXMR+kL+mXZ0R2D09m+bfU4
         ERtnbKpiduFv4Z4ZjAcxPOMSHgk9mBKy6lVZ719J0MVtATz98/ml9Lr1omc1FyQlBW+t
         3Rt0cgHp+dW1nM2eAS6LJoTQzNxS3VwkGX5WuRVQl73LNIldnyMpvlyEOeCLbvNGyg/7
         jcF62xZH0tXv842JCTNzvPS1Llm96+S3kb4lx/gYNRqSd2Ytf5KTL93N0WSaeem2Oopd
         yjpIhmNP5mvQWOouiY8nksWeBkkCLBn1LpXRWa7FxXgzqr+YpGszKx/Qjfj3iJwKxGiA
         aMKw==
X-Forwarded-Encrypted: i=1; AL+hErG2w+v8L4okVhQsUVeMFjICwUIdHoqKRc3Wae3a70LF8sm9LbwqW0A3PnyLDI1Vk1Y1QGy/WuzxH62szxQDSllt@lists.infradead.org
X-Gm-Message-State: APuU4Z/mTM6x9AmpADzRCb87pIZnWfYLgmuPQgWQp+f7I1Khsl1TV02B
	nrutaVV9/iKjkxyD2IHZFVj2yDhoPW3Knfx28fzlBYzwQgwF2xMWEOWNSWPIU811pcs=
X-Gm-Gg: AZFdTZci/C3a11Q7cn/H2niWf99u7dSfeFhZK8rfyswDDOGucmY9N8Iv0QqXrSSDgrA
	2bcP2ibbBY6MW3/q2Y2Nm9AB3LGhz2vnXYegBqlMR2AwiZzGl9eDRQSQG1R9xA8fIax/cxsvVPo
	gwxLbuTLU+yIWvMA0ejO+tGkKz1WZ3faC+sRRp+B7lCIPR9A86PAw00GYdbmbLCXFmtNPUtmbup
	uU0V9gqICcWimgNkheNZ1LCu22joQGwAkR13Ato3BuceVgOiNvjWhjYqzhtTGo1+kNk8rZVdunu
	lwKsEB6KUGgGRowM5AzC6oMpV2GN0XZXuQ66IAq+ixG3Suu+XUHROYYsB/ki7HjzwM1PwIEDLBt
	Tk3gPTZyVLAJm9T1tDwHAZrDiW2MJpmAAC94J9zPp+fj937aTgKojKxKDkNFVVwL9Eg9AaeVOAo
	z6ATUx6sVsB8BIpVT4jhBMNBA59vC0TawVRdg1yDr2s4g91IHEfgLw5oHtQNU0WquFL/0fuI+K3
	VXiIQNEq5xcScPdRupbxzcXo0ONULgTHOzY1AJoR/KHOTaYIihC7plGBjZj5cNA6mz3g16aRBq4
	jggDjeawNvHPRzFA8Cbfgb2vsof/nD42opMplkOqGUEQMsF7o1T85i2vjEGOP5er+dRJEhm17A5
	7u2d0kE+RuTp/5+EiTxws8it1XUeXxWgLjkNjHA==
X-Received: by 2002:a05:600c:e548:20b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bc39f8ebdbmr44643465e9.30.1797234614863;
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm247573985e9.14.2026.12.13.23.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Date: Mon, 14 Dec 2026 08:50:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jjian Zhou <Jjian.Zhou@mediatek.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
Message-ID: <ax-feuhKmIGi6P5O@monoceros>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xfzwolfmk46w6trt"
Content-Disposition: inline
In-Reply-To: <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_235017_281681_0465AB47 
X-CRM114-Status: UNSURE (   9.49  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--xfzwolfmk46w6trt
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:04:57PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

Same as for your clk series here: Please don't include
<linux/mod_devicetable.h>, <linux/platform_device.h> already gives you
of_device_id.

Best regards
Uwe

--xfzwolfmk46w6trt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn7EACgkQj4D7WH0S
/k6HjQf/QK/RWKTqwSeuEaHulwR1NwhY2yIydR03UjPQ5oUN2+/67KISvMGCCtzt
wBQwjUzzOZ0gJ59zcNwop9nGNiUM2ck5HWcQlpdmoZMf2LFrX22Wf7dYEWhmjbeq
QB8hs2j+rqyfB71YFokQ3TvY1wYs0BzevpBM3LF7kuiY8qEMRUaGZn4dly606nGv
5p/rK9cnjk92Xmu1FpMoIJg+MDXfFS/I8z6wmzwws12QTv46XTrmz5aM5uAwtR2G
PnBtIpQ52B1ri02YnTAzFMci1mdO3G7tJdkYgSYQWb21stvQTWSghGvC3FQ7W63A
lxY1MPSJizcQj2GudrLXqhmmwRVaxw==
=bvda
-----END PGP SIGNATURE-----

--xfzwolfmk46w6trt--

