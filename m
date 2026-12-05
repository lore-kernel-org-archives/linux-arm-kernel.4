Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B4F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 09:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nPJ14PsN;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QnNK9PCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=; b=nPJ14PsNI2IBDiGmwivwHnke06
	zSKzzrB/2UIec51gih3kq26kwpGMZD/fY0dpmUSqihoe89adIqn5VC3wrc8JPJzyB8h0GrfBWkK4S
	KT2tTON9x3Cz4K8x1rZ6oLf/tmheFDswQV3Z+I3QF74e1yHdBYjhLfwYDW5sRU9bwQEk0h22E6mSe
	xi71fa+L/oe/3H2jh4S0BolzZIKQIkUQTY9rwa65OK97END4/bKdmhN0u5P2wqbuFz9hhbJrKZTzU
	QAObKcKIx9S/CfitSYmUew5wkTK5oc9HMiHVTs7N4LxBQ6wxPAshD9NTVYZhQqlHspsKBkxBFcNfa
	DVqcMwHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZmMo-00000002FZo-0Ei9;
	Sat, 05 Dec 2026 09:47:42 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZmMj-00000002FX4-2THh
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 09:47:40 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso10397345e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 01:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796464056; x=1797068856; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
        b=QnNK9PCRiPEmHZMM5WMhn/Ru9GfbSy/AvEuTW9sqojHRxFcjN5a4fkmlTx7x4evhwM
         LMj/Czg+AQ7eChyD2ftoxnWzcHGfiWxJjqg1PR0NW/uk8hqzQ29A81USH9xJyvtWMsjm
         yXAA091DOj75P4SEENtJYgckaP+Cqwccc/uhWx30TKe70tQ8bWhHzh1NdTw0wmrxjaH9
         RhBO+ZNlVWWRQyb+XQTKZGltOWR5Q51PlseTVhY5sSvok+Qr+dt3KRfglDsGPpfZ/8uJ
         yCcuGNXQ+9Ovt8t4NpiI7os8DX1vqFyGYmURVkKKhyNKpS6i1wiZ8hGT/UzDKgaRI0e6
         9Vlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464056; x=1797068856;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3iFNr9/gt8L88fZSCL6wBniiYy0/GAKI/h94oVW3fU=;
        b=0UZMA2Xwwe/M5vjLYrza9/NT/9NBTQdolE1vUhxUquXc0h/wYhrgSw0jeBh9qW5W8E
         IYEPIn/axXeFkvdDmqeBc4wUrB9V+RXh+fDrkHQulNUyKpBBdVOxM6bIOdWc+/D8MwYO
         EAR16dZElqUBQziSXxDQXu6lcvCw43P3a7Lzi+ki7p68cJ+h4TDeSe3ozluKnoIHwomb
         Lr8wQzJSuZDCKTo0kCd3sOsz1+qgLtKxJmOnYrVgWJCZPA+S+inis8UEuNxhxppVtXNO
         +b6uRMkMCSZLzEyeQwthp0b7iwPCsOlX2BCxDV49gGb2f0X4zo2VCUthl6Ghhf6M1UK2
         mBpA==
X-Forwarded-Encrypted: i=1; AL+hErECG20q+Y7LXUrPstASE1cjgeWsR++zXSAGzP0wGEEVAbcChk4u5QXjeWXSod4y3L4DhtvshpOnHM+PYkJEl+KI@lists.infradead.org
X-Gm-Message-State: APuU4Z9By3cfUIDA5TjelT4C05aV93ySDHMZrTJPMjvio2iyRQ8YRBR0
	LxmrkUE2hshn9iord3+GqjNaeQg8jcm9/0tiKIiL+/YwWZASrffSv87MRC6L1+61fxI=
X-Gm-Gg: AZFdTZcy5sArrsnRWCwcDe1uSJUl0hnZfKIWkx/8ABVHp35hZSICtPZX9UEY6F0Tgwl
	xa2zyFUuwEAwLWFVptsOve9zp/PkA39qLi+HOVzrqxcdMfBA0dvrxWUiI2IH0nN3y/zSftzNc0V
	SRdPXJoDHudqbhtcPJXW0m5dZ1Dix3xyiX6aL3698PB+HEJQxZDNW3j2oyvVGwtXszUwXxxR1hG
	yixGnB5cMdFp0eNOmQIlIm/Q+GNCtEDAXVpgVfzLtgDQgi/6WcJ4jZNNPlFHiUQm7ZsDHHnI6G+
	oS8BRk1f43Ro36t03lWoetuwxSgWe0rEzf3MzjtCWKQMlbH8SglYadarFcJTncQ90LuzE6Kwcvs
	yXzuRRC/5fXUfFsXfP1hwUUHmVefZkKg+cLdiNzvktTTuItBRMSa4J7MTf75MSCo2NXgV/v19kk
	dpslZ0hBGEDdxWgseJIHXrblF+6T1cUgudy//B6i3kHxEl5xIVEV03msNn8NGRM8FqiE5rHckaD
	Dzp99Aflk45b3PxUWSyizM5vpwcRR06C5BhSxqneUwiKesWEAvisC0P8ylRWfP2dYoB0G3tTxvz
	soyC13T49SjEZ5qm20YxfDMgHeFQ/vqCoQ==
X-Received: by 2002:a05:600c:1d05:b0:4bb:6823:3d3c with SMTP id 5b1f17b1804b1-4bbeb8d2315mr92040435e9.20.1796464055648;
        Sat, 05 Dec 2026 01:47:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00daf7fsm234548425e9.13.2026.12.05.01.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:47:34 -0800 (PST)
Date: Sat, 5 Dec 2026 10:47:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sven Schnelle <svens@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Hendrik Brueckner <brueckner@linux.ibm.com>, 
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
Message-ID: <axPcb4_Z6UJIBf2d@monoceros>
References: <20261204144529.960326-1-svens@linux.ibm.com>
 <20261204144529.960326-4-svens@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rr645amwjien2dq5"
Content-Disposition: inline
In-Reply-To: <20261204144529.960326-4-svens@linux.ibm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_014739_016085_A2AAC6F5 
X-CRM114-Status: GOOD (  16.60  )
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--rr645amwjien2dq5
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
MIME-Version: 1.0

Hello,

On Fri, Dec 04, 2026 at 03:45:29PM +0100, Sven Schnelle wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides acpi_device_id and
of_device_id, so please don't include <linux/mod_devicetable.h>. I want
to remove the latter and so appreciate every driver that doesn't
introduce a use. (And for your motivation: <linux/mod_devicetable.h>
pulls in several definitions that your driver doesn't need and thus
introduces useless build dependencies.)

> [...]
> +static const struct of_device_id platform_accel_of_match[] = {
> +	{ .compatible = "ibm,platform-accel-v1.0-cpacf", .data = &platform_accel_dev_cpacf },
> +	{ .compatible = "ibm,platform-accel-v1.0-dfltcc", .data = &platform_accel_dev_dfltcc },
> +	{},
> +};
> +MODULE_DEVICE_TABLE(of, platform_accel_of_match);
> +
> +#if IS_ENABLED(CONFIG_ACPI)

Is this still how things are done? I thought these tables are supposed
to be used unconditionally nowadays.

> +static const struct acpi_device_id platform_accel_acpi_match[] = {
> +	{ "IBM077A", (kernel_ulong_t)&platform_accel_dev_cpacf },
> +	{ "IBM077B", (kernel_ulong_t)&platform_accel_dev_dfltcc },
> +	{},

Please use named initializers and drop the trailing comma after the list
terminator. Also note that { } is more common than {}. (Also applies to
the of_device_id array above.)

> +};
> +MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
> +#endif
> +
> +static struct platform_driver platform_accel_driver = {
> +	.probe = platform_accel_probe,
> +	.remove = platform_accel_remove,
> +	.driver = {
> +		.name = "platform-accel",
> +		.of_match_table = platform_accel_of_match,
> +#if IS_ENABLED(CONFIG_ACPI)
> +		.acpi_match_table = ACPI_PTR(platform_accel_acpi_match),
> +#endif
> +	},
> +};
> +

That empty line is unusual.

> +module_platform_driver(platform_accel_driver);
> +
> +MODULE_AUTHOR("IBM Corporation");
> +MODULE_DESCRIPTION("IBM s390 ARM acceleration platform driver");
> +MODULE_LICENSE("GPL");

Best regards
Uwe

--rr645amwjien2dq5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsT3bIACgkQj4D7WH0S
/k77DQgAidO6W9UkrESMHAXz9GEbm/3CciN+xIkmLzO7eMJE2Cwf2ORuJ5W/BDpe
v8gL+5kmIvoKovgZot4NPZr6kI7QKxjxKejo/bbvNuhkWgEsVccO1OCASqbODmTj
c+sEwRIwT0XV3wP83vB6OYqDqXRZjtPj1AlrLwpGXy/mbmbSQ5Fde6FT6D4gt0Ay
GK9p5AOxnTia4mcaNvJXS/lIp0blyAsTvh59DmzX6/vAlFLonsj5f14k1yIvatgL
cO9A4p2GNhGvQXhsqy3YiFB3hZOkJp0uXQh31z+EIiWLG+jfIbX2ub1V4/mvBtYI
Nxh+yoNAPjJ+S8y9rmaxt/Eg6fACGw==
=7z5B
-----END PGP SIGNATURE-----

--rr645amwjien2dq5--

