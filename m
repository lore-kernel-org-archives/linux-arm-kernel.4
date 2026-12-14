Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E41606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d+M6zRIt;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CdcE/YuD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=; b=d+M6zRItgLz3Q8QFGuh5e+Z4ED
	mf6wWIhVfQ/rG1hIv6WliR9PB1mBT/sSpEjAG5O+au6WcHBru+qmla75NhkVmHgtbrKqLp7dxYtdI
	Cw1jy4fP8cbxX4aIZi8C+blXesLYBGX25mu8snOamEN7BsZFnWJM8RAHYcAmDGy9H4gLzn+DOEWFc
	dszGUhNMuZRKGMPgi8YXJJIJlVre5BETlVtijWYH8oIm+WiPnwLonUsSRJuQqAaEWjBlnRUyGXAFx
	w/kBdBaO1hVEOnwJq9qb8jIQAkx1gtSUonzqkEN/+fLCu8FWzgFo7pF3bhYnuxAtmYqORezXHjZN0
	jMaMS/Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCji-00000008qyR-299Q;
	Mon, 14 Dec 2026 20:33:30 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCjf-00000008qxd-3wfG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:33:29 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4883f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=CdcE/YuDuA9obG6Or2RqXv8CnErw2dgQFG3hDRnuh+3equ65aPR6W4ig6ZzxpLyOsH
         CWpO6BoZfxcKtquKwmq9kWvw7RVBowuNb3OqLRrYJjycCyftsn3laxZYXvlVyuszcj5p
         fqbNKUvj5Pd18OFzqKfIr6RGz5N1mIg8MdWjGIYQiOaHyNGU8RPsBWCbEnOhmrV/oIo7
         j3yw6ZXzU8OPN3fa5+xn+m69VJfMwBqU9WRjAbyXamG2tLF7bQpDjR5T40naJITBb5nf
         iOvQPk3E/zdyV1Hv3Y7D3r++jSN7kHoVVR0Klb40GL9wUd4iyt2cZCDRXuoQR4IAs2gA
         mNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=bo7yuVj/RFM9gQQlwdiWKRuAQhSepsRlbKJmcw/RB1SEB17iyab7n1c9h8H4dfjld6
         0d8aK2X4fi1Yjirlx+MK0QecZJ4T2KpV4UfDNDJqgP71luG0Fw4bo9JB745d/rgOS+ro
         EENizz+sVVkOS/ohlt1HCtH1/srh7+Dr9cuA+VPNhZG503dxZWhpdRJkVtC3MF3Pn6XO
         GnmMHTP+Tt1uXGbmRcv5jO3lGGqGvp9fF4j8ggdFjQfgL3L5yzS0/nm65AXEG8ycI45A
         o2abKxKn8Ig7rBKnFgdH27iVdrJKtlwEQ89jKKOwJosUivYV/5wJ6yHEg/G5RI5XnKaz
         sEpQ==
X-Forwarded-Encrypted: i=1; AL+hErEZOlVtedCF7rre4CoQfUYTqtsz+d2vA/FVVpdjuyOLvDoDgGxaD4j0B9p/WhbhgMvXAnW8Oo+rjfu9UZv0Rv0b@lists.infradead.org
X-Gm-Message-State: AB4q+uG5/R7qrAZdf1JwrZpVwg4/zrNsl9JY7oGvpU9UOxAkgW46asBH
	63B3LNbAvLQsJudFAO6SaBaUDVwbJ3k71C4xIO3mI9Zji8+3TZVU4VBlfDPOKwlLmeE=
X-Gm-Gg: AZFdTZe3DkG2trQhDddL/nCvF6z5fiMZpxxZzZekp7gDXzLFphSWHo7nrzCBYrnEUz2
	YZY9S/PjjGLcVZ5nqsYVD6EJUTJS641Nwv2Ae6T8BqlrlzFmhdSvEGdTOqaA4X8MKNNgv73oAoG
	Qgt7xxH+7nW9OFIrKO3+N+WYoUW14+ktt4rvUBR1lLHAakA8aXpR8nDbZkLIo29UWYf4Y3s+pV7
	TeqgJh6kCszOx9doNoS3Xc0jZsA8+UCRM07fJaRey+C4WsTwBWY8OxfcLKjusBvj1jwobdpd9kZ
	p+I7w6SR1warnDTbIFct8UUcOFmT0LbHd2frjF7PhVMXzEJCuR6/r0b5vzFDPu4z/HjOMG3HvJ5
	+Z5W4UeX7lJuCOZQQrXqNYjAM4nBizAF5G32NpeERwxhNxaiI+n1e2ZdJS46gfBL7t41Tis0HbP
	Xbvg7oAu9DY0KpmDW+tP+iFRpNT61Efb89fYao9qGYjTQ5UWPBYk6COrPvCccQP1w1Vi3BJiMdD
	cj59UydvpvEUy0RbQkjjTfOJQfXgT+mwxbyJZXr2bOClBLN2/rzX/Yvv8rv5yMUjIyd9yFibf5x
	tR+cf8eznZp8o9sDvoGhnRUe5b2AOyl07+bg4spgXr1pdPBPk652W/E=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_123327_997698_B78AB519 
X-CRM114-Status: GOOD (  11.01  )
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


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--

