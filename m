Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DEC606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X1DZu/8z;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZY5dSr85
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=; b=X1DZu/8zw0z8N55gswoGl6+ydP
	pC92PowGlOVIJF0RbsqHtxvNgWBohQOGOJqh62VyUmx+e/qiOJmWrRcj5hueYCDtZgoSIHUNmcxSx
	2S75r1BQCNeifVTQitQ40B4mgl0WhDt/CRfGHAo9Jnf2JqkNYxvoOjCnFsNIsQ6ronhaHDDv8Fs4B
	e6ndQBBjBB8axRHQCnRx1xTcp9+V5hsONdMjP5bKslZi30bcD0QXUUbobYL+NX2nTPKBeUO50kxv9
	Ch9mdakJeCzJRPdZAfLAMCue3w9pAWAQnDSi5SQzcPQZ82vy0mBMkEA9QXRGnB3i/Kg2wQZM5427N
	ra1gvtiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCgg-00000008qj8-00Xt;
	Mon, 14 Dec 2026 20:30:22 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCgd-00000008qiL-1iJw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:30:20 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so262435e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280217; x=1797885017; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=;
        b=ZY5dSr85q9uaFZBtV6AECSJ3LyKdTT6oVcpsdjnfXXROtCm/3kcxoDdaYusfZMwuuq
         2d/3J0V25hGkcXQ1pqFXOjpXtVUMH3ODij/cgsfi1P7hO8VOQd98f0zUrfN3lofxl2E6
         FUzuEk5JLCX6gT3WmNGKnXB8dyg1CVsrowFja6TBj6aILHP+4ZVRcgiEQ3RKlTSVz8Be
         bnrWDK8hQxNPpZ7fYX/bYZGA3cJKhpCH7QQB+0qGIHM684CRq7dkzs9VwNCVR69L8q9s
         lyRXf68kch6dbdR11rEA8GlUoIAFyriXq/YhPkVfgiT/RMjkQsichEoLmjTXoxsP059M
         uYJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280217; x=1797885017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=;
        b=RnK6JDlkVDx0M0MEQ4Itx2yL01zIppC452kY6TigGM+SRbErcRUlvDUfDCOJoFXsxC
         VoPwon2Zsxns7A4pAOCoV48ha5E8bxyfNk46sCqWp2J81neWTimd+kBANOBwSkSRSVZA
         I+kx9Taj+eStMMjwCPXiddrlyNzKk1B8cVox0dEkbRht7z9EFydmGEBiy29z2JtO6ccS
         fvcGf4V7WDWjZLJ3yNUyTQdRr+WALtTQg+PuEjiQq+hkFyJiSLjrhH4d+pFvl39MsVfB
         ETcB9Awn1HTr+/kGeVc5nFxzsQ4lYf3h7y7+yYYJ6Zp7gJ2gpPyOtnYCWoB4ARFvR5ob
         AfzA==
X-Forwarded-Encrypted: i=1; AL+hErE+kJognm4eNkZvCDZF6CGpvPAzc3lCWz6kQ21FKUw6uL2K2BKIilc84N8GhInqfXfn6eXvqb2hO0SKzrFajNaA@lists.infradead.org
X-Gm-Message-State: APuU4Z8610mrpiVp6xWBaELDqrfSIrSk64udkH58xQGgivk8ahxHUQTD
	0TiLTNQUMU2DQIh6zSMzxbInAuc9TRJ5LWqu8/xoDQmlNS14yJBCgHDlyT0Ey0KO2RM=
X-Gm-Gg: AZFdTZc6RwYcLm25W3toIPMclhvbEdwK4xP55fw57f4RVePwYfrEz/D7UZq/dZ/YD3m
	7VXKU+qu73MrBXtIP6jmOYzh+/2rTV6miNzoBlWkyWfetiqxmNEUCJpIho36cfqZGE/dzUhQI2c
	1Svt+7oQl000cTyUiyY8J82/9sceQ/X2PTxErxuQ/0vuADleD2vRXSKHmh4FIGdDkdl8ZI8B5tJ
	2dftESvXXpY6xBHiLm1Ow5sccIXDU+2xwSXOfznHtEO3pGMG7qZDNRQOULb80QJaA++zFzeC49h
	guobxJGtrgmLE8EPmih1rdrhHpXa5iBoLXDPA8vqxaRVLQP8vqscWVQM37yz1jGJoNJEomVjiov
	qBZE+XVqp5H0bDUtUqwdGjnGOUn1scGVwkT+Mu3taYxxz/6UM1GTSysEODk/e3TUjoMHTKdh1k1
	b/UAcHZmBzP5NieqP8/clWO3+j1A6X27bKoT586MWpDJIQKXpi1NKJx1mX9dKCX2gYKwqLlSqyC
	CP8Oo3seOum5xrCn4XvlMdK7C18dsV/QOabmLxDjbzjQA2syFtnTRY5erFHjCzRnVPeL/o6Zp2S
	RiCeNpj5X3dV/JfT7aISTbwCjOPzyuhNslX0/Ze0Gmm7ouJihF3ZsRSyBg==
X-Received: by 2002:a05:600c:3542:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc34d4c004mr170811615e9.19.1797280217185;
        Mon, 14 Dec 2026 12:30:17 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89716e35sm30557015e9.4.2026.12.14.12.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:30:16 -0800 (PST)
Date: Mon, 14 Dec 2026 21:30:14 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <ayBRnESegbOh8bm8@monoceros>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-3-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="3xpt272gm57lsfcp"
Content-Disposition: inline
In-Reply-To: <20261214165301.24998-3-cheng-yang.chou@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_123019_465011_5EDE67C3 
X-CRM114-Status: UNSURE (   9.50  )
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


--3xpt272gm57lsfcp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 12:52:53AM +0800, Cheng-Yang Chou wrote:
> +#include <linux/mod_devicetable.h>

Please drop <linux/mod_devicetable.h>. of_device_id is already provided
by <linux/platform_device.h> without pulling in all the *_device_id that
create unneeded build dependencies.

> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Best regards
Uwe

--3xpt272gm57lsfcp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUdMACgkQj4D7WH0S
/k4FMgf+MHxGM2soKwhGLT+CP6ca8vNb/stmbN2xFK96raYgwLQaKMSj5Qu1rY0X
ZW3BlncYXiTwNB9rAKhNVUYp4e+cQoxAzzT6opCl6B9GJ4w0i3MeD8WRyzIYi/eR
eYsvVPSJICBrlR63ia9mqoyCafgHGz21IjL+UwFxpaMKcUpOhYLkbCceZALMI6Hy
b423LiqCI3tTsZnP1fCpdAg25BDAABL/GBlxUXO63Sd+ibZQCWspFgxf+UKakNYe
GrC8qh8qpBQgzIAZtzy4YanwlYoWpan6QjTy91jFsgGddjfMt8wJiCiaVThd1N5T
MFC2DFDVrFR9tkAaTZyrVBoFgTQHBA==
=Q4MH
-----END PGP SIGNATURE-----

--3xpt272gm57lsfcp--

