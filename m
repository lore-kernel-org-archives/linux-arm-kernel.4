Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4561D606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kb4VpYYs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHs18Mij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QqmmeS/sUHMNycYTrJjTZoUwjHODzK3XQoX+kP9ix9w=; b=kb4VpYYs9S5QfE+cXfbj+xoZCN
	UFnfV9sJraQ4zTk1K8T/jbj77j7g7aIM/NATUInUBvdwYYxu/aQYKgt1lmT5d5juocm50mpJ96KuI
	RcMVHQrpf5ghgKavaA/J6HLZqZHF3U37Th1bOB5qOEZQ1ug42idrYAuFM683eVG/8kQ2TmpRLoY1U
	yLp2dF/b+stkOKGz4R9fpydFOkUPB8HsjtApqgLbUhlCQ8za0GmSl8n47htTsgxDZMZXfAs1hFRSH
	XKBgWEkLuBtJyJaztcPWpzwmQe0vvvLS46HICONcxsW1JZjYeWn8Petng4uGC7DCR1Dvy7qnqkX5c
	c1Lmg1TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabHt-00000006LxV-1U6y;
	Mon, 07 Dec 2026 16:10:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabHs-00000006Lwc-12qD;
	Mon, 07 Dec 2026 16:10:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 9F82544667;
	Mon,  7 Dec 2026 16:09:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E10111F00A1A;
	Mon,  7 Dec 2026 16:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659799;
	bh=QqmmeS/sUHMNycYTrJjTZoUwjHODzK3XQoX+kP9ix9w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LHs18MijDXfuAqCRmqWfziUPHm3QWAfvx3nmnYcoJPwYom/mp+VgozKqomNBTbhuN
	 I9rHZYuk/HuVAlAK16IG0c56M1UMzzTLTXDyFnVMf1AeO/T69hvTxxbDuWRZppT/x7
	 L6Eser3x6LP5wgcJdT5z036aOhI7yFcPHYYFrJr1qtBZJ5HxM9w7FEWFQ689xb6uEN
	 YYNIHwps0zzlhaFV/poVWl38qMul2UO9W+Ac77M8NIJf0JBUST+FD6zf+5o2YrdW7R
	 u2uPrXfO66Q8AN8VyzpzbybJFzUpi60IJDoI4eMxwA6Y7P/9o7QVCd/0MnU60jEi9+
	 2b1DLWCQzIMgw==
Date: Mon, 7 Dec 2026 17:09:56 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>, 
	Amin Gattout <amin.gattout@gmail.com>, Sebastian Reichel <sebastian.reichel@collabora.com>, 
	Michael Riesch <michael.riesch@collabora.com>, Alexey Charkov <alchark@flipper.net>, 
	Detlev Casanova <detlev.casanova@collabora.com>, Shawn Lin <shawn.lin@rock-chips.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
	linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
Message-ID: <axbZ5LkpUfREBjRu@monoceros>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-5-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j5wifuzko277it5i"
Content-Disposition: inline
In-Reply-To: <20261207123026.2491912-5-damon.ding@rock-chips.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--j5wifuzko277it5i
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
MIME-Version: 1.0

Hello,

On Mon, Dec 07, 2026 at 08:30:25PM +0800, Damon Ding wrote:
> +#include <linux/clk.h>
> +#include <linux/counter.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/rockchip-pwm-v4.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id, so
please don't include <linux/mod_devicetable.h>.=20

> +#include <linux/regmap.h>
> [...]
> +
> +static const struct of_device_id rockchip_pwm_capture_of_match[] =3D {
> +	{ .compatible =3D "rockchip,rk3576-pwm-capture" },
> +	{ /* sentinel */ },

Please drop the trailing , after the list terminator

> +};
> +MODULE_DEVICE_TABLE(of, rockchip_pwm_capture_of_match);

--j5wifuzko277it5i
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsW2lEACgkQj4D7WH0S
/k7uZQf/RxMhFrZrC0f8WIcGL26b/BMLethrhW0OzI07l/R/7tfQre+nV8N+y4it
/xMcE5TAdjVDSDamGR94E1TsASPAksl3KmbzRHG8XysWjb6YHdmjPeXnRNnwPaWB
q7xK9wVu/swa4U9SaFAEFgkYXayoHa5IjqiSHf9weYJDm2qlFQq9DN6ANVcFXI3X
/RUwmNTBe0Y8CQtFgfDtCllxE9MLJF/kJUEvDRzXSSdshHJA6jp1C6P0/v+1XDov
UZVsAyPso2t1r/orOANrEUmBPI9wIMDAsf5+3tRrdJdr25rEuuDRiFyaxYiPuUaR
q7i5gBLzbWwrRK4m8JLPzmDiiRvHsQ==
=FRJL
-----END PGP SIGNATURE-----

--j5wifuzko277it5i--

