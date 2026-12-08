Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB43B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HNgRNjoj;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qvKW26Vd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NSGq3O1mbD7/UXuD0AS/yMYcPOqe4l8ul9QTppGEbA4=; b=HNgRNjojreMAX1
	8R9ugP35m+VnQXgsWPJ+5nhEBkTsSZKhPhiGFqVa/k631Vx9HoIhAgtDFF6dGbkZbOByQeDiYpQpI
	ZZDN4C4Cq8r9ijzI3s9i67xgqe17pMSbz3LYjCOyPQxX4TRpdalBsL/d3/FmwDU5gkn76SJDTx+Af
	8TZVrLgotF4m+fmsvqzT9STutv0CfEWXWzPM/3hiNlQnB5VLcPNPAIJvlo/T5QXVMXwdTKQ0OqATI
	HH9knVDsRqDIOXn2fOLF9ALf9zJFL8hIIllRyu+GrNl14La3oK7GvJr5fGtXskzp8tpwVMOcSev5P
	9gZSidAZeOYB0Ip214rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawcj-00000009J8U-45Dc;
	Tue, 08 Dec 2026 14:57:09 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawcS-00000009J30-0VwA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:56:55 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id ECF144E41866;
	Tue,  8 Dec 2026 14:56:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BFEC460259;
	Tue,  8 Dec 2026 14:56:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B1E2311EA0861;
	Tue, 08 Dec 2026 15:56:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796741783; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NSGq3O1mbD7/UXuD0AS/yMYcPOqe4l8ul9QTppGEbA4=;
	b=qvKW26VdkLqY4bnDkmy9hGjapF0piwjICuiUiE98QZ3tcwPSOH9x04wRapw6aJN0G47VvE
	zx7f9Pfoqd/IN+C/R7TKtzuwnrgFdct+7dU7axZXTCZTFtEuAM89ybqZQhAxGOYpbOr+lw
	mm3IeYJ0f1aEgIjsnCSBn3cMVthvgR9gFGei1f/rNaL2BgYoXeil4Z3S6Izet2/REqtf2y
	BporGfPfHzjxyZwPeifWqRo5Yh5WPbzI7AjnZZvFZZJ5Lw66mLFH2Skq60jKMUMeYd81zs
	RJBEYO00NGO37gisgxUxd+Wfw3jXMQeJvqBtRYz45dN4wE7LIj81jvcbSR/nsQ==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, Kees Cook
 <kees+treewide@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@axis.com,
 linux-omap@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>, Andrew Lunn
 <andrew@lunn.ch>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Jesper Nilsson
 <jesper.nilsson@axis.com>, Lars Persson <lars.persson@axis.com>, Vladimir
 Zapolskiy <vz@mleia.com>, Tony Lindgren <tony@atomide.com>, Haojian Zhuang
 <haojian.zhuang@linaro.org>
Subject: Re: [PATCH] pinctrl: replace remaining GPLv2 license headers with
 SPDX-License-Identifier
In-Reply-To: <20261206214944.225180-1-enelsonmoore@gmail.com>
References: <20261206214944.225180-1-enelsonmoore@gmail.com>
Date: Tue, 08 Dec 2026 15:56:17 +0100
Message-ID: <87tskn3jou.fsf@BLaptop.bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_065640_315307_43B24610 
X-CRM114-Status: GOOD (  14.65  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ethan Nelson-Moore <enelsonmoore@gmail.com> writes:

> A few remaining pinctrl drivers contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
>
> These changes were largely scripted.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  drivers/pinctrl/mvebu/pinctrl-armada-37xx.c | 5 +----

For this driver:
Acked-by: Gregory CLEMENT <gregory.clement@bootlin.com>

Thanks,

Gregory



>  drivers/pinctrl/pinctrl-artpec6.c           | 5 +----
>  drivers/pinctrl/pinctrl-lpc18xx.c           | 5 +----
>  drivers/pinctrl/pinctrl-single.c            | 5 +----
>  drivers/pinctrl/ti/pinctrl-ti-iodelay.c     | 5 +----
>  5 files changed, 5 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c b/drivers/pinctr=
l/mvebu/pinctrl-armada-37xx.c
> index 074b2c626f6f..95550361cfe8 100644
> --- a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
> +++ b/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
> @@ -1,13 +1,10 @@
> +// SPDX-License-Identifier: GPL-2.0+
>  /*
>   * Marvell 37xx SoC pinctrl driver
>   *
>   * Copyright (C) 2017 Marvell
>   *
>   * Gregory CLEMENT <gregory.clement@free-electrons.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2 or later. This program is licensed "as is"
> - * without any warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/gpio/driver.h>
> diff --git a/drivers/pinctrl/pinctrl-artpec6.c b/drivers/pinctrl/pinctrl-=
artpec6.c
> index 8c06dc73bd4f..10533340f136 100644
> --- a/drivers/pinctrl/pinctrl-artpec6.c
> +++ b/drivers/pinctrl/pinctrl-artpec6.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * Driver for the Axis ARTPEC-6 pin controller
>   *
>   * Author: Chris Paterson <chris.paterson@linux.pieboy.co.uk>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/device.h>
> diff --git a/drivers/pinctrl/pinctrl-lpc18xx.c b/drivers/pinctrl/pinctrl-=
lpc18xx.c
> index b154cd22aaef..cc5a031eeaac 100644
> --- a/drivers/pinctrl/pinctrl-lpc18xx.c
> +++ b/drivers/pinctrl/pinctrl-lpc18xx.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * Pinctrl driver for NXP LPC18xx/LPC43xx System Control Unit (SCU)
>   *
>   * Copyright (C) 2015 Joachim Eastwood <manabian@gmail.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/bitops.h>
> diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-s=
ingle.c
> index 10f52a7a52c1..338e33da88ce 100644
> --- a/drivers/pinctrl/pinctrl-single.c
> +++ b/drivers/pinctrl/pinctrl-single.c
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * Generic device tree based pinctrl driver for one register per pin
>   * type pinmux controllers
>   *
>   * Copyright (C) 2012 Texas Instruments, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/init.h>
> diff --git a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c b/drivers/pinctrl/ti=
/pinctrl-ti-iodelay.c
> index 28c893bcad2b..40991a946be6 100644
> --- a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
> +++ b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * Support for configuration of IO Delay module found on Texas Instrumen=
ts SoCs
>   * such as DRA7
>   *
>   * Copyright (C) 2015-2017 Texas Instruments Incorporated - https://www.=
ti.com/
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/err.h>
> --=20
> 2.43.0
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

