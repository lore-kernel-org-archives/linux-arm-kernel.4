Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EE4606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 12:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1lDuJJ3X;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gN8aGvaV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=; b=1lDuJJ3X+q47Z/jvbXXDpefnk1
	5pTv6KG6X9/g9rm0+2o94ytrqV3q9YWF+KG48rkuCGMvkBYjGx0NdZkF/prvZEQyRf0dAWUvEsq7f
	W3ZEPKbDinhN/AnI2MJJQkIkw8Mu4mjrKq9ttHBEqke6ccuXSTMNOTTZEn6ZxlWEZpn7J42TM8Mqr
	1DaCUx+0KcAu4aj+fjQu5DqCrngsg23/2Exn830VweE8SCv5tvUZ/YJ55EdoQmsi/OrbDrLQd6nsV
	YYfpSTPq1NSI4C8t2wLdA43UGKN08UasZR9SBqtpsppYAc+ec/v5WROGKwKZx0dwvvPiZW/mfoJPB
	lfpiydJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcidy-00000004oD5-1v7u;
	Sun, 13 Dec 2026 12:25:34 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcidv-00000004oBx-0gGt
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 12:25:33 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-491971ac844so1876619f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 04:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797164729; x=1797769529; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
        b=gN8aGvaVo5xkXfc2HPXI/sO3bywtlvq4ipVuyh0eVClzyfodx3Vys0KkgZYs1KB9dK
         DnUxjofgbNEYQMCCwmjokJeBSeiQ+dTtDEfiomYcsWqxZ1Ql+61YneAZHuDBP/d/27lk
         +rYcQc97uaGZaUDYFwCF72cHhLKcC7ClMM5mN3qPLngoA1jqnWubddEs3vpY+kNlrd0R
         2rGEzX/jErek03ZmqX5jgjFeVWS94aYKGhTNpVk/9rRz5iT41NUM3VDR4wjwb/ix6Ucn
         7eZRow4jyJRb32oBuNNrxmH1aiCgtQYePzcgoevmiOixqzm2tXHRRoX9lnnS4V9UvcFX
         H9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164729; x=1797769529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
        b=CokZfryGIKiWfcA1U3hmzKPDGAU2jOfuOO6SROVWAb9jBqQO661XXXlQlGFcU091ea
         FqjKHiRP6LckG+4RvE6aKBahsrK0vmupzNDHXCKmF30JWV0M6NVWhZd/EfBfeSzVgFRo
         tZeZn8EHOb6UifBVCXM1ZAbL4Iy1qCJOj6Z0XV8NoDUjzBH4xOd5mjbco3eB5kUMoIIU
         M9hOMHQkZrAxysVrxuo21Yxmfm3A2wh29vcNMkBaVhSmpur2NF6hGBaDt4/hb+oMi0oJ
         gSNnlRGKgFRQxIQcryOjvMzQj8X9Jbr/4pul6KByz1p4SJ7MWcc54Snw3Sw5AGEe72Xk
         HZSA==
X-Forwarded-Encrypted: i=1; AL+hErG4kY8bjdDVx9nTdqsKb+Y2vkwjp/ycfzK9ZU0F5EzKpJPAyZ82oAywd0qbQ5VWkE/GYT036CWO6jPVT5Sj/Far@lists.infradead.org
X-Gm-Message-State: AB4q+uFo+5AtdBGpkprz6JEcsTeLX0nefjbN+Inw2snU1qgJoJR2KYzc
	yDkSH55QUKzu5Hgre8xV3YQUQtNVbGAHP2uWeFPJRg6pHjEPrszDYX5d75aFegyG/b4=
X-Gm-Gg: AZFdTZeekUufDqsf6c46C+H05N616i7MMDXhzOFW3EYWZ5g/cicbqLcO3gQV/RNLvLk
	AyFFGl6AHxAO2WkHrjeSfEKToWCDm8BH0pPC/kbXlULBTgdxnxec8I7zl8RUJaSbiRRSS6FN5Gp
	sw75teOjSxesXYGt87z4g5TybT6E2I85J7YeiRR6Fw8GCx4JV9fv4eXe6+2llKOy6TsrAAPR0DD
	jfu4ADV6cfZTmrVaUKjkemXHeP//FICxht64wUOLGKeMxFomeaTsB+36GPSxtG8YnX6CIi5XBsP
	iykYFc1Gwx2i/QDlP4YMz/zuePsT/ViFFEVYWrF0zUyOIIsPn0KmITHJOiyk9hP5Pz8I+LIW+ou
	Iq2wBpyERmnG3+VyVTR+xsqMRESmBLHJU4xPPn+mba+lOjZpafi5ABCCBCghgvz3nyQ7sZFLu2T
	xerU1x5mEgBoXjv978im6QEOdHooAfCPuOy41H+nrgyLY9RmPpO0/iiJGE77sA+/bpgXzeYGeR+
	EAk/5e34qgX8rwEPeeJP/C55Fc0qijRK0UfmXUQCGwxKCalhp4VJiFMzA+ZpO1XKr3/6db26NfG
	1intTWLqLG+ATwTHBn7EyIGnxcIHlkL/3d2xWhxc4mNt4gXCkSGMheMe
X-Received: by 2002:a05:6000:1a8b:b0:48e:3697:708d with SMTP id ffacd0b85a97d-4e559c4f540mr5341044f8f.12.1797164728230;
        Sun, 13 Dec 2026 04:25:28 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm3679425f8f.8.2026.12.13.04.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:25:27 -0800 (PST)
Date: Sun, 13 Dec 2026 13:25:25 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Lucas Tanure <tanure@linux.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
	Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Message-ID: <ax6ONbmI5eRNSnGH@monoceros>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-7-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lbg3m7lby6zrtovo"
Content-Disposition: inline
In-Reply-To: <20261213100421.907799-7-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_042531_515661_D02C4220 
X-CRM114-Status: GOOD (  25.76  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--lbg3m7lby6zrtovo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 10:04:05AM +0000, Lucas Tanure wrote:
> The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
> data, and there is no driver for it. The PHY registers sit in the
> analog control block, next to the HDMI PLL registers.
>=20
> Add a PHY driver that switches the transmitter on and off. The register
> values are the ones the Amlogic vendor U-Boot uses for TMDS output up
> to 165 MHz.
>=20
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/phy/amlogic/Kconfig                |  14 +++
>  drivers/phy/amlogic/Makefile               |   1 +
>  drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
>  3 files changed, 147 insertions(+)
>  create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
>=20
> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e..a5bb4485d69c 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
>  	  Meson8b and Meson8m2 SoCs.
>  	  If unsure, say N.
> =20
> +config PHY_MESON_T7_HDMI_TX
> +	tristate "Amlogic T7 HDMI TX PHY driver"
> +	depends on ARCH_MESON || COMPILE_TEST
> +	depends on OF
> +	select GENERIC_PHY
> +	select REGMAP_MMIO
> +	help
> +	  Enable this to support the HDMI TX PHY found in the Amlogic T7
> +	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
> +	  T7 display driver needs it to send a picture.
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called phy-meson-t7-hdmi-tx.
> +	  If unsure, say N.
> +
>  config PHY_MESON8B_USB2
>  	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
>  	default ARCH_MESON
> diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
> index 91e3b9790c03..cade5cb44005 100644
> --- a/drivers/phy/amlogic/Makefile
> +++ b/drivers/phy/amlogic/Makefile
> @@ -1,5 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+=3D phy-meson8-hdmi-tx.o
> +obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+=3D phy-meson-t7-hdmi-tx.o
>  obj-$(CONFIG_PHY_MESON8B_USB2)			+=3D phy-meson8b-usb2.o
>  obj-$(CONFIG_PHY_MESON_GXL_USB2)		+=3D phy-meson-gxl-usb2.o
>  obj-$(CONFIG_PHY_MESON_G12A_USB2)		+=3D phy-meson-g12a-usb2.o
> diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/aml=
ogic/phy-meson-t7-hdmi-tx.c
> new file mode 100644
> index 000000000000..687823adb97e
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
> @@ -0,0 +1,132 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +
> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. I'm working on removing
it and <linux/platform_device.h> already gives you of_device_id without
introducing the unneeded build dependencies that
<linux/mod_devicetable.h> gives you.

Best regards
Uwe

--lbg3m7lby6zrtovo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsejrEACgkQj4D7WH0S
/k7RGwf9HBM8jPCMEFpsgdejkdCEcaXMk/oo42rcKWg8XFLK/QYUen/QR5Zz8LYe
ha74Cu7d2ThLR2ttN36ZCnUHjE3DfIXK3aIOcWNKA3rtkIAvGdvMkhUwTGg5ugv3
tV8+CWEOZawELoKP3cZqN/AkeRXs4L3ESs19IpwqcFiMwfxaGwK+a5VaW99bMbDO
WA2uG03VoQhPWVXhHWUr35APretZA/fMkriTkjxUpzjxhzR0WSCYwzcIAmAzrBOD
eE4z3F8k49KkGbj3J5ilBRDP+LYNfCrz9J/CbRSDEwB4Z+8opaHmUhbcmLyLkQTn
WRMqzGpdst0rWd5R9zyp16Dp1JT85w==
=NW6g
-----END PGP SIGNATURE-----

--lbg3m7lby6zrtovo--

