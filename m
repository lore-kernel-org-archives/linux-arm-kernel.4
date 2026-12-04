Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE55606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mm0AXV/H;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Vt9xg6l8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=; b=mm0AXV/HTuElZM6m8gMFAWnkeO
	qo5vFJqTbbMGA44zpF3H8/9azWp4UffwqIV5YTO6nlz4qHtlsZ1S+NYTgV6JqdbX3JwgrbpI00VNe
	U99+Dh19cg4t5pifWku4NSRDSRCJ5jpYeEYvW9MB/MZp2kMDf+Z9cPGaVJzfcMezZJ9/I/d/+kUG3
	vrs7PJwNjONAqnYE0cLDp2twlOmSEgfQL/y4Uj4LdxsA4zlwdO5OVdLIo0l6StmuNV0i/3DIxHmKx
	qG0Jrvu2SP7Yql4rtBAMzP4SfilvqpwisrGjcpNU7APIxx4Cjsfe43xtrqSv/itufW5G7QGPUzIlj
	o/IB/Ceg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOar-0000000H6yS-2tvf;
	Fri, 04 Dec 2026 08:24:40 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOam-0000000H6wQ-0w6k
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:24:36 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a42b34e930so541048f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372670; x=1796977470; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=Vt9xg6l8kA47Cdm2eVX6G6F1ZvCtwuHlM2c6WBfSSFroDTHyZjprSsx2s+5iw9VPIs
         6+X9wb+pgaSjBAdzw5EVqLH1lC5RdQb9W5tTM16wG8EYyNOHqoT28A7DqUI2B+ZGl8Y+
         h/YVwiphwTaPT7ZXcPwx8TMQQL78w8YPoOK3SGndUj/M3ss0gserTeXQb6MqYlt3QO55
         ack1hF3AQcKH8x4Q3Ku9TW0iJ03OB3vuRGrVdRkkxBc4rGXCxJ1RtkSPgKHqPrp0cIXH
         P68I5M1CDFaIw1B2Cgp5947UVHV0I2bbtO6CHJbmJfqFK3LaMtUbzr273r9sxWQWH7Qy
         Awzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372670; x=1796977470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=peBkTpVjK6JJENLLI0WLcrVBLZ6j65E4UYI0MyYKwa2GCfYMYRSjaXLslj6M9uDsSd
         514U4X1YjfbKaLLbYHGY6WhATT9bKRm/21NYhzZAK4hRyV2Q0zDsT5lqSbfTvS0u5gJx
         kEeI2miBJspX/UC3Ex4UbHjwmY7LzQSslh8zQ5GljF94/uG7ZN6rGETMiOg7j4CgtkZ1
         HdiPbaOlUFp7grrOjR1C68E7dpFSp2H1sc+J45TJa7wZWkJJ0BHoaZcKCRVjc4kqgee1
         Oodccld3ALjhwj6R8d7WyO5R5f8Rku6YwbOA6mgw6fmLoK6JjMz/kEGoi5pbJdM4/glu
         EWIA==
X-Forwarded-Encrypted: i=1; AL+hErFGMsNikC0rQL4sPDb2RWJeYHSWeByjQFkDRpftFsH/FyAnZFdk+DVEOY1KIQaOXnxnToNB8Js40h8jLmOmjSvM@lists.infradead.org
X-Gm-Message-State: APuU4Z8GG5U9PVeHgMhxn4tXfaLKKeBwYvODQKzLQg6dVjB1EGmMiIah
	yUnGRAbMG66UhelVMbqoo+2HOVY5WXlXGq2MJIaoGxeram7aVDu/5SNPinWMlzetNWQ=
X-Gm-Gg: AZFdTZdPzY4RwGKxVrf73p+SzeZHMUXhQmpMO2C8wCHNUy73YUOoRxmj11rHTW8krsv
	wGxAT9ts8MroqY58yBBgrqwVKEOfyQq0eTMzNFNksOW1igBp5KsgZJFyxOyVKY1EKaTCPH6B8sL
	UyJJOmVMPIXllmECUS5SXmOv1MOzhik4fsjn6RysJahvKwCt1rsXlCpDJs5KsRt1TVjUSPOi0an
	OCHHQ9zkqIFDnaj2iWRaNfu2o4qJj5qL69MLuPXd1sKxvoqvptq55CeEEVOaiHfms4ffZs+jEEx
	VohBqeo1JKI4/9iR7wk3g4Z4SogzOfAStol9wonGT58h03/zoQxJ7UKANllni+6NR569I1oMeB6
	/Th+qGUSUOJjfdIsYoPxvNYb5EOjws240qYZISUvFaTiEdrrtWaZVXY9TC7rcFB1P2KS/Nx76Wg
	v2MOH43WWAyhIe5L235UB0tiJbm1zQm9Ge/obKe1pVGosmcVHwPpUWYSacmfi75wR5cY9C6Co+s
	BlycV85xXCT0DIAQbnla5wC0b6u1KaFDyMR2GZ4H1sGRYD9M1f6rn9XAbVnom/iWpFXQsT17liD
	I/kMAH4k27e+bFLmDJ0kJsbHi7yNBDiAlFyEAs5P1xQOG6bvto0AiSbBIV+Raa1DBmQBa5koGrD
	7rAcTf5Q0Ae1h5MZ3
X-Received: by 2002:a05:6000:2085:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4d1e89e596amr2367381f8f.10.1796372670309;
        Fri, 04 Dec 2026 00:24:30 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d174c08b17sm3774617f8f.54.2026.12.04.00.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:24:29 -0800 (PST)
Date: Fri, 4 Dec 2026 09:24:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ0k6zQhVmXox2r@monoceros>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
 <20261203155600.3911447-3-jeroen.trappers@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xyg5tsfxxgccy5le"
Content-Disposition: inline
In-Reply-To: <20261203155600.3911447-3-jeroen.trappers@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_002435_641515_E6A0B1B2 
X-CRM114-Status: UNSURE (   9.91  )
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--xyg5tsfxxgccy5le
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 04:55:59PM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. That pulls in many
definitions your driver doesn't need and thus introduces many unneeded
dependencies.

Please drop <linux/mod_devicetable.h>, <linux/platform_device.h> already
gives you of_device_id, so there is no need for a replacement.

Best regards
Uwe

--xyg5tsfxxgccy5le
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSeLgACgkQj4D7WH0S
/k5hUQgAqA5lHv9o26mLcA1lUsH5u30KQmIox7Nj+/j6Nt+0XkI+WkoqyOGU8AUa
eI/VeUIh0mOkxu63YOn18mFK7bFNVur99CZIVSlxRtEIMkK2JOU6ZdTnhdNmOPJi
xu+G1ApPs8swAKfQiaewl1B/ESlpv4DNnkQoe5R4WimZbVTvEAVng5/c3peifNIG
pcfu24C6Nkozo2rKNyhjHwXv5xhrJYZIYt+b18jWjoItGgKUVSUx4QsskmUeU73x
A/TdjN+GmrOdY25++tERVf0ccVaMu9J+ar2TJTTuLPt26FQTFktW0uMANUDTrkWp
1dfeURSISTP3Lc0Wnw3c3LvnErAR5w==
=JyQh
-----END PGP SIGNATURE-----

--xyg5tsfxxgccy5le--

