Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA65606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p2tKs5Iu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEcMy9SL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Cc:Subject:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xqtLDuZhFPWFQJP4Bj+AQs9nw+Rfs3Xh37NbvvAxi9I=; b=p2tKs5IuxOsFUUeMbPcPpSZ9+z
	F2emzxGiEuuLigOBmu3WtYsYOU3wMYL65D+k4Nc2h13jRtag8cmyYB45nVaAdbtWt9o0+sEqEVBx6
	0AGjc7Z+SlMZI3WcA7i5TnTvhhoyk/ygTaurfMFKzh0KmCaeYAIKhCRssm7yo2W27YU91L8dsj6eM
	JMFwMoY5HX4dl2t+KQNO+q6o9f1fD9/f4YmwHd8hRw5hdwLlDPrX5iJZvYrNyazRFaY6nMl1nTqOH
	9YTlI6cxa2G5yrEpkaNVa+toTyDvuZocl44TBuzc4Y7XWe5myRUrhpVTpj5nNtiUlNkFs4G7I82vw
	2rUM9eYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyVX-000000047Wx-0zaF;
	Mon, 30 Nov 2026 10:21:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyVV-000000047Wo-3Nvo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:21:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 90AEE43634;
	Mon, 30 Nov 2026 10:21:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E8B191F00897;
	Mon, 30 Nov 2026 10:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034073;
	bh=xqtLDuZhFPWFQJP4Bj+AQs9nw+Rfs3Xh37NbvvAxi9I=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=MEcMy9SLJ7fhLUfO2nGcmypwUriD45rYmUjOLfUO6yCNBMMJ0/dP/REf3JRXpx3EF
	 H6b/PclHmbwxvGfEg/W6VB+KLZPVvxC3HirN0pMLVXYTNZmRW0/JJKWxcwrEgEZ1ta
	 bjSViNkbgicCgIEo8abSNLH4ZRLLNSf0r6pSQmFlT3zkpc65TfJxXGruPYmz4PO9fQ
	 X93HhugLKW8N/B7JOKENcIE46A9LVGWUpAR+MjD7+/KJPsFgVIqqqkjuBNsW5UrIiU
	 iUMJhDDtiv07Pwys3zPw9LH1RfwRz5kcxoljudF19HLMbJhDZXf+ZNZZyQLeo49fG5
	 bq7hHRbCTtrvw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=ee4a0e5c8a2e96c13312493688a27390ce81b2c28009464c4b5069f8f0a4;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 11:21:09 +0100
Message-Id: <DN8GXX4639K9.32SWJ70NVKHVD@kernel.org>
Subject: Re: [RFT PATCH v2 01/14] gpio: regmap: use the correct number for
 .ngpio_per_reg
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Petar
 Stepanovic" <pstepanovic@axiado.com>, "SriNavmani A"
 <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak"
 <joseph@telaak.dev>, <linux-gpio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, "Sashiko" <sashiko-bot@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-2-mwalle@kernel.org>
 <awm7qL5J02ivp_XC@ashevche-desk.local>
In-Reply-To: <awm7qL5J02ivp_XC@ashevche-desk.local>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ee4a0e5c8a2e96c13312493688a27390ce81b2c28009464c4b5069f8f0a4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi,

On Fri Nov 27, 2026 at 6:19 PM CET, Andy Shevchenko wrote:
>>  	/* if not set, assume there is only one register */
>
> ^^^ Seems like the comment lacks of an adjustment.

No sure what you mean. If ngpio_per_reg is not set, it's still
assumed there is only one register. Regardless what ngpio is now
initialized with. Or do I miss something?

-michael

>>  	gpio->ngpio_per_reg =3D config->ngpio_per_reg;
>>  	if (!gpio->ngpio_per_reg)
>> -		gpio->ngpio_per_reg =3D config->ngpio;
>> +		gpio->ngpio_per_reg =3D chip->ngpio;


--ee4a0e5c8a2e96c13312493688a27390ce81b2c28009464c4b5069f8f0a4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaw1OFRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iWAgF8CfrLQv5rco7Mujh2cCDkLtyc2PFmkLdT
9BePmGv3ujJgYSsuSl5C55oLpzHaDFUxAX9Bt/y7ncBY8cS2Ftrtee3GKas3eNy0
lljzCythrYsAKUchYuAayUWU5t3fcapfS00=
=sD0L
-----END PGP SIGNATURE-----

--ee4a0e5c8a2e96c13312493688a27390ce81b2c28009464c4b5069f8f0a4--

