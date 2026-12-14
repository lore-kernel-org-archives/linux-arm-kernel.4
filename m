Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0779D606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QK7SbTCf;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bYUb5s17
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=; b=QK7SbTCf23nl+APYEs6Dk5fkoh
	eDj/ZuHmM9RsxKueXqd+XI5Fn2agYgFBOag7Fm8VqOTW3XDMf5SWLLsC3lgqOMSW/eNFM1raCYzCg
	r+JO02HQ2wIteBk7uC7/EBiKpT25vJZu3B7eRsIdtngW9jFll+kVDlOsMEUbyKK4ZxFnlU+tNAYgq
	TqgsVjgM90VzW6HbXejakOmLKlNqileKvuYS+4XWXo22DEcTF7uMU5oud3NHADBb/NZYtKBdP6gUv
	0Qr4wnqONWKYe/LSp8SMU/XLf05rSCtxuzvN/fxKzfJaRS7ov2AWd357kBB2AwqkF5sORghUIBeNp
	vgndYLOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1LC-00000006f88-3twS;
	Mon, 14 Dec 2026 08:23:26 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1L9-00000006f7O-45CC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:23:25 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18255175e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236602; x=1797841402; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
        b=bYUb5s17BByAlzIJSyrIPVdTUi1qACZt2qr6u5glkd5X645Z4ImqhUMZF/HOzdfhjT
         yb6qexTaNZxw8T/w3t4re7Tr20wwVG1BnvRhd5QvvrQu4F1VcJy1cs+v3eY3Uv6dQU3U
         FmzDG3531Sfe4xlf29H3Em4yzxjQqzRMDG8QJqiG7nCOQORIkWmQlyB+xIvDu8MF3nSG
         /vHKdkQ9/2eJUuOQKLF6N5AnAob8ZXHjw6ftSFEITSq26JxChxEkmVaTnDYCgLwl3Z4S
         w+GCXGLeMhBg80hfnLFSEvt37jBijQJ10UOCnV0OUYWjQMGdAOxIy96TIL9WlH+ewXPl
         PGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236602; x=1797841402;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdKo8wdybWtEPHEX8dgx6FPj33la61e4GbwJgOl9Ob0=;
        b=tXp7lX72TefY3EyzqT3Z2iq3QUQiGJCffUv4k75+3n6PW4FRhdAXgcvaSom9IeFl7N
         eWivE5A7TZ72C0+fVHYHhugP9sVOHkC0UPu0+weo0epYY/6SJdlzaP1Cd3p3/X08SFOC
         VcnQTUfcdqyA1hzJT9Tpw9oHZAOSU/jG2eXT1RV2yoMOyNCDFPKfCBHtbUHXAcsHUfyk
         J4aODMQWC2Jc3XnUMtAfB5QeWdpkOqKLPk5ZNwP/IrwsyP2jN9wMvC3elK6ZSB8E99CW
         TK2XWt47rriC2pumUkaOppF3Vt/I6WPidl+Y757iJgoLtT9Yb0khWlsNPSbzPdwJV7Q8
         JXLw==
X-Forwarded-Encrypted: i=1; AL+hErFuTcVFN+ZUCWMJikytRdL9iwWZAPOsm0COOA4eGMVRGT4cgrjMx+lzuPq0RsSeBVoPhi8i+QxfxHTxLhs0CBEQ@lists.infradead.org
X-Gm-Message-State: APuU4Z9fz0JFED+q8lssv/SNkZOrLPXV8VbA/DSAUvyWrGpS+X3NwAVb
	SAAYlZuv8rp567kLlZHDRNAlwmYdKUOhYyn1Mkj9ot1vHWiEBmrvii66ztYRnecvju8=
X-Gm-Gg: AZFdTZc2RV7NmwIcnvGVBTADaVNsaBtpxlK35AsHMzPx3jZ6g3T01MMLwi/FnpTEwWA
	8X2JnZG8PZU3o3L2AGn18oeUYaRT5PIX6i9T+4TbZba1rSqmeugmynrsUXfkWy+Yw6D4aAwUtAp
	V9tfut1OzOxGtp98KhSu9tV/QpXSd/t5N+pJFS9d9GYiHZxW8jjF5cd/C4DVcaS8rGNE5M3qfF5
	DUJE1DvAgyswiPep0cGx0fWbXPEktM6UYUObhgXWAcplV78O6+7eBVPiuCaVrlFZt42fi5QIS8Q
	EAAsoyIBssWXnKY89OAY1BF40La9s9QCWP7ms0CKRowOZ4bt6nbyEnHl4MzoSTHWjhy3fZXBNqF
	KduJ0u5OBAlSlPcajemr40VANDB3jDfbnOfwyKWkUiYxJ8tqsXVSsjihYODaLxKTWqh0ANaWiyG
	P3qcYDoy5OlYxtsBdKg+NcbSPQQefT2virVkl7wTigDFkyaIK+dBAoV5YMfe5XMNRoFGZBx8Fkc
	yPTg4BSAOnKmeTzNyQ8zMKySG55X+L422ukihNdo2FFJjYGHfYNqw9DAp3nOf2fjvXjv8PmEjnE
	4vyO1xZkFMkCCPccDWwnF6RgHOSXmCaGl+85C7qp7ycRmxlzobC4WO5ivrDuAR7/7K3eTMWLvsq
	Cln4GtDB1zMjWQZ5mgQQ/r2cFEPodiz5rbDXAHAD/kDU9CX2VmTypo/by4ec=
X-Received: by 2002:a05:600d:8650:20b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc31c2569amr90567455e9.8.1797236601990;
        Mon, 14 Dec 2026 00:23:21 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83e8c221sm45050085e9.11.2026.12.14.00.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:23:21 -0800 (PST)
Date: Mon, 14 Dec 2026 09:23:19 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
Message-ID: <ax-nRwr9AtbbxmXT@monoceros>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
 <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="wd5dpfhk65r4ak5g"
Content-Disposition: inline
In-Reply-To: <20261211204902.2497797-3-angelo.compagnucci@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002324_028130_74082931 
X-CRM114-Status: GOOD (  10.75  )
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


--wd5dpfhk65r4ak5g
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] spi: Add MStar/SigmaStar SPI flash controller driver
MIME-Version: 1.0

Hello again,

On Fri, Dec 11, 2026 at 09:49:02PM +0100, Angelo Compagnucci wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. You shouldn't need it in the
presence of <linux/platform_device.h> (for a platform driver).

Best regards
Uwe

--wd5dpfhk65r4ak5g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfp3QACgkQj4D7WH0S
/k7fegf+Jmw349YATMkwJy+CSTjYO4wUmW+KSgb19XhL+ITxLb/roBzwCAcsvq4C
VaDgYFuUDwCllL/6so/gqTLLdVUU/b88WIZQJrMUQP24EWyCa+PJlVqXzpRVBFbe
bqFfTXQNC7Qiqj563n6FWmCUAnpM8PpZhFxv8W+f2W/xhhIqqaKeLWIzejDeemjc
/Ar8LhFutRloF+lyPfcNfVzvMM6RejHZq4ACMnnRpvR5jmICmJh432sTELjm35kf
nUb/9RKnlXqQv4vSSfKfIxCjqKiJ4joqkhAsnO0EDDBWR+Zl4wiUGW7mIPOrTs2s
ezwm4B0aW2IC5KqODK4X1hKgUrsm0A==
=svBL
-----END PGP SIGNATURE-----

--wd5dpfhk65r4ak5g--

