Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1E5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 09:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i8gkls/+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AMysO5xN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=; b=i8gkls/+cgVCnXF4bdIu3gW8dK
	+2V9dEoGbD2kXkGw3u3IGhLH1nlV+pnd+kblr+Lkix0MVrMalNhb6GY/HeBMw7kaqx15o06E2V0B2
	MaTb/bPFw8lmUjeoY3BO4fxsrk4Ms1wr3w68NyfnMbJ0HLoUsRt7s8ZDKAgPFL5DpBVqXJKTg/ELV
	E20m+o7bJJT6H0HboZGgjw9+jbe2LjOEwjNut9fYZIPoj5vcJL8nMv1gFMgRQ9UtMsfeMI3bPD5MI
	kZqj4osj55OwMmYITzhMg/q71mkxWNVXikz+inE1UI9CDiVdRCZ9+ZfgphnsWOOtqX94Vdl9Vy1rj
	OqMYc2ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7M5-00000001s9O-3Fhb;
	Mon, 28 Dec 2026 09:49:25 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7M3-00000001s93-0k4L
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 09:49:24 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3022499f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798451361; x=1799056161; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=;
        b=AMysO5xNMQKHYvUlG5GwLvvmtbe518lybKwCwL5HanjUl4hX2tQzZFqZmRQ3tmH8H4
         eM/65sGpgHMbHAMTfVzufwgYpYKz+R5+cTefHOaiSZsZYTv2wFJDpQ38JDcfW/6Ue0YN
         LBTkBIS0vOjSO33nLhkDoCNEIWCO9eGQxoyq7xS6pJiFmrfDeRkHGH1LIW+uDdZvuev7
         LT09bil5Uv2kj5VVio/yAovBfn/qA65UKCv9X+kRxwjS54RAzkNAEM4lzL8DF4h/jAgS
         7DbsdW0nusnV0OazjSdkKEDA0DQv1KzUEzYqedsg9+uU0uUFn0qfHEV9ClOJWhgThTU5
         qzCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451361; x=1799056161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mBvtMhQqSsM7jPInjvjtlWY25hGArLwu9UBYG2J3Hk=;
        b=rQhf+v7zVY9oseJMxvLOrgI8LKHsoJp0YPOufI42oeO8NjfHj3jAVpVEt6FOlatZoN
         We9RpacOcTtyGC6GY953vHGBXcUPtiHbF70wcEKcfeyDFkyleX54o25NOWDnoSDAUfy3
         DlLwPvwVD/fHT044mBcdO3iw5PYS4Vmgo/htFbDawwV5CdEWcJu2TgOltO71ByNdZyHL
         AgeeX0Wh0sMniMvv0CZEEZ7BmaUAMpgwRRXof6klJ8A4XFf4Iv4qxzmb4BJLCoEsd+uT
         Ftq1gSIkBAZzg6PfxuNDeFDSjozsBxHA8Yekmy9lb3PKglV30opDGj21y2aTgcwjsyHC
         okTg==
X-Forwarded-Encrypted: i=1; AL+hErF4nD9/qGBHTt/bLnk5pxmbLv+j/SLAo6tKg+pK9vZ8X7GJuAsqSGK0nUWARBmkhvKwyntrkOXwetj7jqpZ+Zf3@lists.infradead.org
X-Gm-Message-State: AB4q+uF39BfX+ivYRbc1Yc7w88UNddy+10+lDmzh1uNsBNvNBR+SID66
	U1EFyLNSrqs86Uswmpxvtt/AwEhRvNz4Mm9Qp/rC3UOCcguTP/wWpfk/HeNbqJ4jLD0=
X-Gm-Gg: AZFdTZeTmB/gWYUQL9/D5FwaSeXIGduauUJRGeqabtvdBXwH9VGPv21TX7EdI2E8GYy
	Y6HA45G801ui/S/lL8qpB44g/rbF4LQ2kRIdTwHZmHVYmnGvnXTh78M2aXlMCett1mAOBoiVey+
	BMt2pUrVGDl0pvdjm6vnMiFlfhbHIeA3PQXam1N8Ohd/egzpz5qESo8cdkZ3bltGb9EKbAgygW+
	IL2ZaJBZRf+GnsaaAGV5BjRdHlJArz8Xwb9dInFrj/r9bsvmPsiIh9BkSZMKnARYe303iu4AATP
	jbEuFeBGBGyfJiGuksCXMDxRhLNUTkdMNCJsFmbWOl3Gu0d3DKnqeFEL03+bqHa7Qsu6R0WpIry
	art9L7Do7BmbZ7IHFqC5wnqP42fbHvmHONj3ZesuwzD9YlftQXqK9vdK9PYijh1dYvZRSDO4Z2j
	KxDz1Igc/QKV+0SeQoiTBLlOqpK1f9xIx/uUnPTKIzfQTSVz6cZcU6R0u3cYXseJDvZKtXMXZPG
	2lMld3R0NKw1+0FCmtBNt8n7544KpOzCqJiezAX00BH18Kikc3Ps3Jj0CWyMHS6xaEB2mUWdxDZ
	xrC8bNKwOzdIvHJEE7Gotdtd92hzaz2tGdLa71CmR9mjFNalHYFskNUk
X-Received: by 2002:a05:6000:26cb:b0:4f1:57c9:5b5d with SMTP id ffacd0b85a97d-4f157c95ea8mr17112040f8f.17.1798451361101;
        Mon, 28 Dec 2026 01:49:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm51318398f8f.6.2026.12.28.01.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:49:20 -0800 (PST)
Date: Mon, 28 Dec 2026 10:49:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Xingjian Du <xingjian.du97@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] regulator: isl6271a: add DT support, mask readback,
 keep slew rate
Message-ID: <azIvzIXPh10geTJc@monoceros>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
 <20261227-b4-series-2-isl6271a-v1-2-5854436b4ab5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ah2sgiaifftcg7pa"
Content-Disposition: inline
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-2-5854436b4ab5@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_014923_258055_94FAE271 
X-CRM114-Status: GOOD (  13.27  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ah2sgiaifftcg7pa
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] regulator: isl6271a: add DT support, mask readback,
 keep slew rate
MIME-Version: 1.0

Hello,

On Sun, Dec 27, 2026 at 11:38:53PM -0500, Xingjian Du wrote:
> diff --git a/drivers/regulator/isl6271a-regulator.c b/drivers/regulator/i=
sl6271a-regulator.c
> index 819324033..efcf82e3e 100644
> --- a/drivers/regulator/isl6271a-regulator.c
> +++ b/drivers/regulator/isl6271a-regulator.c
> @@ -8,6 +8,7 @@
>   */
> =20
>  #include <linux/kernel.h>
> +#include <linux/mod_devicetable.h>

Please don't add this header. The subsystem header (here linux/i2c.h)
already gives you of_device_id with less build dependencies.

Best regards
Uwe

--ah2sgiaifftcg7pa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyMJoACgkQj4D7WH0S
/k5zxAf/bK/TpKLkTDU2OPx9ulzkBWMbJqm7zM/Vuv8l+rQ3HGz4OjgCqfpVVI6S
Gvbh2XNyqWdQJy0GtDj4HkiPiRU/dir9VBQqOKHmpR8a8YjmaSC1K9FKiJWxEk9B
L+mdM1gMyNI4wwQA33vbVnyjY4PLl4k99SNRIVoeCvN33t15ZtTl3zXoIPx4upca
RDdFegXkCY6mdfMfWIcbq7+Fst2J7/44O4uB8AQlIzUdy00MdVHGz8HWlJ54glCc
YjiY4MV2VCD5Ee4EoeNLrYRLo7w2NW26bxcEDiYWNVYG+s5HIwL1ZXG4sAQD9tbr
bJB8rTRi016ebzYi+oZBwaQ4CqxCjg==
=BeQr
-----END PGP SIGNATURE-----

--ah2sgiaifftcg7pa--

