Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D89606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iq31L9gt;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gl8Pct9X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=; b=iq31L9gtOqV2J08qOC0kpCKkeL
	MexY5EY5kDaSQPWw4b+6dj8g1g8MJ0RqWRS98uZDKmSwUsPZ6tI5M4aJ4gLn+RVhACNxs4eZ79a2Z
	L7s1vvNnzmB+kveYfEB3DtfDVEs+V6rYJ50+Y4Xdl0Yu+jbzfv7VSts6TWViimJXzKyRYJ65HfrvU
	9ZWiYBmnCs1XwMdkqeZdpvcivjPviay/V64vvv/5XXpjhTnHCAuoMGnE7aHg1nADMsos5rgq+KSdr
	xW/C7a7a0Nd15dfKErsFvR/W/dqbrA43se0R/wvl1jJVDu7kq+xA57w8MLE+rIMHXYBs+zTGtIKC6
	eiuuWIAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd11I-00000006baa-2Q3a;
	Mon, 14 Dec 2026 08:02:52 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd11F-00000006bYz-1i2u
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:02:51 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1746330f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797235367; x=1797840167; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=;
        b=gl8Pct9XLd1pOnbptBAxNaFJwO8csGoJKWTj8XKmENuNFeTElbj+muUDuftHvv4n90
         AryS7/BgSY9FAv+EsMyTk2SZ4iewdCVTmwQ+55VF3H7lq2U+WKifwRIf1g/jApaZxgVB
         YkSdMBXhG5zB3OV8qu8VO5IaMI+MNZ4kMZQrGHdoizX3LPYRr9VFuNc1T93IgcS8UHh8
         nXyQ53TduAtXFsRobr9YQ1mE3jrP/qoxypLoJWwIgbfZmt8Qbrarn6p596vvzfEdiUPq
         i5rMlrtM+wSWMwUEcV5yf9o3Nac5E34wVAwLyqvs6ZVlV7/6ESmzal/y57mhzfxQh5NO
         xwTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235367; x=1797840167;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2XhQwBvS3YZklNT/WUJZ093UVcnR1DATcP0m/lwAl0=;
        b=DhzP9cGsisbMXWv4U40b0hPqy9u4eDYXDZesDcJQA3jizjbNY/EGC50Cm1PWDNYTSY
         omHtyVCg371LNk706GizBmYR1Ou47+IxIvoLGaYaAZQMNNE+wwgBLOKfFqL1uCckNmAG
         2s7B+ydtpcCP6/PtzsAZnbXKNYCAszx1XQbW7VL2NJ5SNpQwqJyVsH7acDHkO4Er016j
         d8ArM86iv1Ml06wFmYyrnZrMlpuu1shbQMGBDK84kgmlkhPwjSfU49V4Xkn2m6E2ION1
         aflKcrfrwcoY/9oWLXuYfPzKPiIQQrqUll/s6M+uJf8dN2rhtV455BeGgRLaGmf1xU7S
         5V9A==
X-Forwarded-Encrypted: i=1; AL+hErHbqeQMBLMgOHc/zT8XKiCXO0mmpLx8IZCmULvXqtxodq+57/oFNY8MEC55oSBll2hGXmGCy2jpdwI5C1lBWszh@lists.infradead.org
X-Gm-Message-State: APuU4Z9H2n6lGAOb990IShsjL2UqUB188ipi88Khivj0L56hQU5n438n
	dh1fzt7cl5hub6e6Q2+qpp/A560uas5JphBV8YDd4t8bviCXjBw8OciZSPZvzs6niwY=
X-Gm-Gg: AZFdTZcHof+fiL/oi9TgcvPD+cJDXonGWgJDSqx/9yzMBHvc1K7WqaFtV4rMFE4DpBU
	lNBMTZWDrkTe08jKuxyuwtFgx2BID5VBV0e3cMNzXvthAUC9IwKitvGttMJdbBueL/OMgTRWJvg
	xQbI/+fG7NUE2MmXFUr3EKkA1xFc43TmUlQdhTyliEnK34dZEP+zxnjaCsdPT2iYgNhdRGtHTal
	4GUrowIG2NvY0u+LV7+sIXpHElXmNpmzGzDdDTmVwWSInZ4qmEUXwRo/v1i93z3KDEzOBlsCIaB
	CDWTf1RmeP9fnWjNeUBbmCtyRUxggrHxgCGo/B6DxZttjcg5izQRWFfwvyQEWlYNC0yFxV5xp5Y
	4WvKcNoeEMxbwrQdJCYe5zV95KTFp47C5WFZKXJMQtqw7eqXFarwS0V8v/C2CdPjAoa7p+cmIRd
	7d68sOoA5+YifqJE2z5hHVxzxhGccvULhYpXGK2+39+ffzNEV+zEo4yEwH5v9XMX4vzG3BQcI3v
	7meO9lGiJO5dV8FFhpFB3WgK1UGiW86HoszGMc1oUo4Tnwv4k7pyHiuK97JYm/uXwPg/HnFIhl6
	zk0hLkWuQgsECPhhRWgoELMLcCdB9E2CGxiG2f3QvAVqsJpLSLApIOm0IgizzThNsFGMcV+7vOW
	U4Ro0MIfCucHXU8D1c3ntVlF8r9i7VrGYJP6qEIGLv/EozwJQHhnuUZQmi9iN
X-Received: by 2002:a05:600c:3e1b:b0:4bd:46dd:e65a with SMTP id 5b1f17b1804b1-4bd46dde71fmr57152335e9.26.1797235367230;
        Mon, 14 Dec 2026 00:02:47 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm224379535e9.7.2026.12.14.00.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:02:46 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
Message-ID: <ax-gSPRxs7ciTZ1M@monoceros>
References: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
 <20261211153336.1657776-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cc6cfdivsyxy7bhp"
Content-Disposition: inline
In-Reply-To: <20261211153336.1657776-2-angelo.compagnucci@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_000249_473795_9D95CC75 
X-CRM114-Status: GOOD (  32.91  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--cc6cfdivsyxy7bhp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
MIME-Version: 1.0

Hello,

On Fri, Dec 11, 2026 at 04:33:36PM +0100, Angelo Compagnucci wrote:
> Add a driver for the clock generator (CLKGEN) of the SigmaStar SSD201
> and SSD202D. The register layout comes from the SigmaStar vendor kernel.
>=20
> - Each clock is a gate and a mux in a 16-bit register. Register it as a
>   composite of the generic mux and gate.
> - The gate bit is set to stop the clock.
> - Some mux inputs are MPLL outputs divided by a fixed factor inside the
>   block. Register them as fixed factor clocks.
> - Two or three clocks share each register, so one lock covers all of
>   them.
>=20
> The CPU, bus and memory clocks of the block are not registered. The
> boot loader sets them up, and gating them would hang the SoC.
>=20
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  drivers/clk/mstar/Kconfig              |   8 ++
>  drivers/clk/mstar/Makefile             |   1 +
>  drivers/clk/mstar/clk-ssd20xd-clkgen.c | 192 +++++++++++++++++++++++++
>  3 files changed, 201 insertions(+)
>  create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c
>=20
> diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
> index b9bcb5e028141..b9e9194263559 100644
> --- a/drivers/clk/mstar/Kconfig
> +++ b/drivers/clk/mstar/Kconfig
> @@ -14,3 +14,11 @@ config MSTAR_MSC313_MPLL
>  	help
>  	  Support for the MPLL PLL and dividers block present on
>  	  MStar/Sigmastar SoCs.
> +
> +config SSTAR_SSD20XD_CLKGEN
> +	bool "SigmaStar SSD20xD CLKGEN driver"

This cannot be tristate?

> +	depends on ARCH_MSTARV7 || COMPILE_TEST
> +	default ARCH_MSTARV7
> +	help
> +	  Support for the clock generator of the SigmaStar SSD201 and
> +	  SSD202D. It makes the clocks of most peripherals.

s/makes/provides/ ?

> [...]
> diff --git a/drivers/clk/mstar/clk-ssd20xd-clkgen.c b/drivers/clk/mstar/c=
lk-ssd20xd-clkgen.c
> new file mode 100644
> index 0000000000000..d857861601c40
> --- /dev/null
> +++ b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
> @@ -0,0 +1,192 @@
> [...]
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/clk-provider.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/io.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/overflow.h>
> +#include <linux/platform_device.h>
> +#include <linux/spinlock.h>

Please don't include <linux/mod_devicetable.h>,
<linux/platform_device.h> already gives you of_device_id with less
unused build dependencies.

> +#include <dt-bindings/clock/sstar,ssd20xd-clkgen.h>
> +
> +/* Input clocks, in the order of the binding */
> +enum {
> +	IN_XTAL,
> +	IN_MPLL_432,
> +	IN_MPLL_288,
> +	IN_MPLL_216,
> +	IN_MPLL_172,
> +	IN_MPLL_144,
> +	IN_MPLL_123,
> +	IN_MPLL_86,
> +};
> +
> +/* Fixed dividers of the block */
> +enum {
> +	DIV_MPLL_288_2,
> +	DIV_MPLL_288_4,
> +	DIV_MPLL_216_2,
> +	DIV_MPLL_216_4,
> +	DIV_NUM
> +};

For my gusto these names are too generic.
drivers/spi/spi-amlogic-spisg.c also has a DIV_NUM, so looking at a line

	struct clk_hw *div_hws[DIV_NUM];

makes me wonder if DIV_NUM is a global constant and jumping to its
definition might also confuse your (or my) editor and pick up the spi
one. If you ask me, add a driver specific prefix to all these names.
Also applies to P_IN, UART_PARENTS et al below.

> +struct ssd20xd_div {
> +	const char *name;
> +	u8 parent;
> +	u8 div;
> +};
> [...]
> +static struct platform_driver ssd20xd_clkgen_driver =3D {
> +	.driver =3D {
> +		.name =3D "ssd20xd-clkgen",
> +		.of_match_table =3D ssd20xd_clkgen_of_match,
> +		.suppress_bind_attrs =3D true,

IMHO setting .suppress_bind_attrs =3D true should always have a comment
about why this is set. None of the few reasons I'm aware applies here.

> +	},
> +	.probe =3D ssd20xd_clkgen_probe,
> +};
> +builtin_platform_driver(ssd20xd_clkgen_driver);

Best regards
Uwe

--cc6cfdivsyxy7bhp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfoqEACgkQj4D7WH0S
/k6ypgf/b5ZmKxDkI6WuH7z1+pmXS728JFp5BL8plVf0EA1nHohYp/5c+TIi0uZU
GsQEUmGg3Q+9Pm/sxcDIWXZmNNM9evd3Ze/d1sTMvthHe8ATrI1AihHMN/Dd/62f
PDpkvAVRDfZL7mdsloNGwi8Z5H+uy6YFM+g3q1tH8oTID8ysr9dl0FigIcp5eSk1
Frn5I0J6thOiRvZh4mK6uKj8xYDpq2IE0lYPz2MekaxkBBIjJ89ILBwXUqxmPsv7
BEBwpjNIuVGQd2IH8gICqnspEXxaeHCHSpWCWliJ0AUdLax93SNhLc1yn2bMyJC1
ak0Eu1x67py6NtjXeiDQSaPJArymxA==
=khLs
-----END PGP SIGNATURE-----

--cc6cfdivsyxy7bhp--

