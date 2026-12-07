Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD1E606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HFP2JMjY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA0VDZ8c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Cc:Subject:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jxvj/qYIIvXlWC2TlHjT5UC2Pi+YjYl76VVENNvQW64=; b=HFP2JMjYyrtkCw1+NXXELf35qM
	sq6+ehP/CBxFfe8GJggxKdd/rk9rk7OrQuP9p3hp9cmra71wROoQgvW3scTondK31pbeoBGETw1Zo
	3CgHaVbP6sMzhWzHUWYhV86FOGScIfAQlDFOeZRVuIRLcNZJy7R/Xy+n2iDtX5DgHaq2PSwPZocHk
	IGWfdU7RdK39TIfq79LWO2waWxDq+PCOZLm2I2Vhxlf6ODm2n1GJ8vcBoEPI1yGf6MQPx30Vm2Bts
	CxVnYIWX69WD2jHhDaHILon9RB6gsZtHqpEsdH9X4CkvB2QxdzM+TRKiGLS5xy1ayUkph7nw1a8AH
	gQUQWz/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV51-000000056UA-2ktk;
	Mon, 07 Dec 2026 09:32:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV4z-000000056Ts-0Us3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:32:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 8401741633;
	Mon,  7 Dec 2026 09:32:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DBBF61F00A07;
	Mon,  7 Dec 2026 09:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635936;
	bh=jxvj/qYIIvXlWC2TlHjT5UC2Pi+YjYl76VVENNvQW64=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=lA0VDZ8cbkPe1i705+hCZLAnOPLvNJsovJ2Nc3QRXe9J6JdZ/0HXDaxYcSVChV72C
	 YAhmFlCuxWSAaCrLfDh2q1Ad7Y/kwbQYH+8j0Mfed4HcKZjhbS5Vl6cQHnFDRxmNzG
	 sqAaFf7mTwvRUmqgSnPKuAW/7FawlRYMlVZ3LlEwak6LKu/J9oJDT3tPLTsgDvgrtk
	 2eHKoyfcvtQEIjvEcO64AimaPSe9rnINZR3jY01wUm7IRor+Hv5vEWVT78A1LywVIy
	 cUo5NmL5XSqwSnRUrz76MUZEkVR0XbkFLQwv4MqH+m46QSgCibJblGibk4VAl2wlnb
	 8QfG0o3nE+Ogg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=b40d06945f6f12da6f3a3d06869ec8e43f8b583d1624a9e8666687ceff90;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 10:32:12 +0100
Message-Id: <DNEEA921WU7N.317591BAHCRC7@kernel.org>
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
 <DN8GXX4639K9.32SWJ70NVKHVD@kernel.org>
 <axFAnZgZ7m7-Tke9@ashevche-desk.local>
In-Reply-To: <axFAnZgZ7m7-Tke9@ashevche-desk.local>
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

--b40d06945f6f12da6f3a3d06869ec8e43f8b583d1624a9e8666687ceff90
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 11:12 AM CET, Andy Shevchenko wrote:
> On Mon, Nov 30, 2026 at 11:21:09AM +0100, Michael Walle wrote:
>> On Fri Nov 27, 2026 at 6:19 PM CET, Andy Shevchenko wrote:
>
> ...
>
>> >>  	/* if not set, assume there is only one register */
>> >
>> > ^^^ Seems like the comment lacks of an adjustment.
>>=20
>> No sure what you mean. If ngpio_per_reg is not set, it's still
>> assumed there is only one register. Regardless what ngpio is now
>> initialized with. Or do I miss something?
>
> But can one register be longer say 32- or 64-bit?

It can only be "unsigned int" because we are bound to that by
regmap. Thus I still think the comment is correct.

>
>> >>  	gpio->ngpio_per_reg =3D config->ngpio_per_reg;
>> >>  	if (!gpio->ngpio_per_reg)
>> >> -		gpio->ngpio_per_reg =3D config->ngpio;
>> >> +		gpio->ngpio_per_reg =3D chip->ngpio;


--b40d06945f6f12da6f3a3d06869ec8e43f8b583d1624a9e8666687ceff90
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxZ9HBIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/h02wF8Drf61TXkID+42xf12CdfksUSoSaovCuF
+qmMrDI7eKv51GN6NtuSHFPxu5L9RCTRAYDFOBUr17W06HvAE5QFr5UplHYeSbd/
I8LlIl1joCVriwVImwjIFIhDbU8nPxyocu4=
=0fOj
-----END PGP SIGNATURE-----

--b40d06945f6f12da6f3a3d06869ec8e43f8b583d1624a9e8666687ceff90--

