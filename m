Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D968D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jCYIFnhS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGSdAG9j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:
	Subject:To:From:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oQRClMatjU/pDzKnljoCtOy74rtIWWoL3eYdFAXuiaM=; b=jCYIFnhSKN+o7LGxWaCAT+H1Tt
	v015awLfgByojRx0npLbtuPJaVABG7LDleR+5R5IsgHUNcPhiKlJMATs725CnOPlXw6cfWW+yJFLU
	isw+k86Rp74uEpe1yt3cAsTeLjgewkrvbpUdl0poRltFhoF5aT2yQknnfYaJiJVdLFvsp1/z2oBzP
	mvuQF+EagTdqDXNi25NZ87rAllHOO6O7qdjk316mzFI3ID+sBnbqhA6mxktJJsz0d0tCtAGA0Pi/c
	bdd1uAxWHZ3JU5PeGh1pVYBsTJbh+Av0DErPAFVF/+3ERFBanS5+B8BUKw9UBxV1V0JoduJdYiHH5
	TDTRGvjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd12m-00000006c3a-407F;
	Mon, 14 Dec 2026 08:04:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd12k-00000006c2t-3eUJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:04:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 3E4A242B35;
	Mon, 14 Dec 2026 08:04:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 811A31F00936;
	Mon, 14 Dec 2026 08:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235462;
	bh=oQRClMatjU/pDzKnljoCtOy74rtIWWoL3eYdFAXuiaM=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=TGSdAG9j0Fvvg9P7MC9zmyiHHojsZcR3OSOMm53x+AP5qnobnWyZ92NaiDsEUHtDM
	 Vz2Ml1UFNNEwCoOZvhnAZ1xYl4ZLQ092SLuZm9M/WhyEnZdMqmS/spOafy3GmSBebZ
	 UVB9Y4X9i996Mr5Y0jcl+g33Q26DPXXYZewXmel8DOE6LPWl+i/p/7aL2lHhIirQd1
	 8re/axWh1GOuJxyrLhtuvWGnxAxFAv536D5vAmiMiP0o6Cmu1P7a+6XStQXqNQVcAD
	 wMCV4yhFX/QuNZjgH81ga8EYInyg+nFAyIgRiySB0pyseDnVILIPCBwuSgM8a2/Gir
	 m95Asp3Qm9h1w==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=00c4b0ad10b4a677a05a14fcaca31280d40be21b72918b2c39cc4b09ac2e;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 14 Dec 2026 09:04:18 +0100
Message-Id: <DNKASRC6Z54Y.MPBXYMCMCK68@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Linus Walleij" <linusw@kernel.org>
Subject: Re: [PATCH v3 03/14] gpio: regmap: add callbacks to handle IRQ
 domains
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Petar Stepanovic" <pstepanovic@axiado.com>, "SriNavmani
 A" <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
 "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>,
 <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, "Long
 Zhao" <zl020895@163.com>
X-Mailer: aerc 0.20.0
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-4-mwalle@kernel.org>
 <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com>
In-Reply-To: <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00c4b0ad10b4a677a05a14fcaca31280d40be21b72918b2c39cc4b09ac2e
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Linus,

On Thu Dec 10, 2026 at 11:36 PM CET, Linus Walleij wrote:
> thanks for your patch!
>
> On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> =
wrote:
>
>> @@ -545,6 +556,16 @@ struct gpio_regmap *gpio_regmap_register(const stru=
ct gpio_regmap_config *config
>>         if (ret < 0)
>>                 goto err_free_bitmap_output;
>>
>
> Maybe insert a check here like this:
>
> if (config->irq_domain && config->create_irq_domain) {
>      pr_err("passed a domain and also asked to create one?\n");
>      return -EINVAL;
> }

The check is added few hunks above - except for the error message.
I'm a bit reluctant to add the error message because it would be the
only check that yells ;)

-michael

>
>
>> +       irq_domain =3D config->irq_domain;
>> +
>> +       if (config->create_irq_domain) {
>> +               irq_domain =3D config->create_irq_domain(gpio);
>> +               ret =3D PTR_ERR_OR_ZERO(irq_domain);
>> +               if (ret)
>> +                       goto err_remove_gpiochip;
>> +               gpio->remove_irq_domain =3D config->remove_irq_domain;
>> +       }
>
>
> Yours,
> Linus Walleij


--00c4b0ad10b4a677a05a14fcaca31280d40be21b72918b2c39cc4b09ac2e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCax+jAhIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/jrMAGAr6PA/YFYst1QbfYN+WDYvx8ykVe0GK5U
/tM5tLs/rcV5c66qUSKTxSVO7p7iYqxRAYDb0VaszUdfA8YgM++RA8j6+rT50cxg
tMlcVuzLmptmDwTbNeFKMj/WU+KPUziY4o4=
=AiG6
-----END PGP SIGNATURE-----

--00c4b0ad10b4a677a05a14fcaca31280d40be21b72918b2c39cc4b09ac2e--

