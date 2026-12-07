Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C33606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pvoAyPVM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqXsJn5h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Cc:Subject:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Chuuo9N8DkAThqSoTtbEPBLuXwpyjDdQkALGIzW+smI=; b=pvoAyPVMbrG1B18eiogLtU4ndS
	LvJjP5Mtb4Azxba5bTYLnpLF7vcBxIDNreJNOUImwJ5uRzjUhStFOzpRHrkBvQ8cVJDehkGAJ8lPo
	Imr1X6jjTWh5fZc8iZX+Mqijiifnwfwslc5Z4ItZTKi5yG0uQ5ZdrXNEWPU0C5lkNJZAc7Y5j9YV1
	fjljyXtb2YpINhg113BE2xW12eQgHdMYWuWq6y+srGzUYD3PkW6y8BRo0U0bFX/uHuZU8EeRUCMEc
	JnS6kfvPF5hJCRgfldcI1swDqv5QkQpHtiKlUqmqUjK2PYHaOFi35UERmtLw4uxX8ou7UPx5J0S3D
	5OlqcQyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWBo-00000005Gy7-39R4;
	Mon, 07 Dec 2026 10:43:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWBn-00000005Gxu-0SoY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:43:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 5B0FD61356;
	Mon,  7 Dec 2026 10:43:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 810061F0093B;
	Mon,  7 Dec 2026 10:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640202;
	bh=Chuuo9N8DkAThqSoTtbEPBLuXwpyjDdQkALGIzW+smI=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=LqXsJn5hEi/C+UrDrklweRofNCScVCzo6RDeMW9V0VJmgnJ2RYyUGr+fU8l8k009b
	 2WoOQOeSO4tezuRgIjhC+t+NNqDmVrz8H5gJOCW1ctmrp+AuLHWQCk1hxq5HpP11qx
	 XzCYmM0DAS4VhHoUGw0ycHaYJdAvCBX+zGvDmCasBMkHgPodrM9tECGVRRVIyv+ZUP
	 gpyjJHyzJMUoL6CMMAdV6gVFh/FswRrINhKRnQlot8JmEEpCaiX8VGQiN4OPU7K1Q3
	 zrLBy3NeGcbJhWlYtLdfz0ipiYcGWPhDgNUjBMKHDGrrv0pCp97nCB8uR0aM3tD7z7
	 cy7cOV2sk4XLA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=916461891ee4466e348a2ff2fe682257da3f40f8f49965656b543794e8d0;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 11:43:17 +0100
Message-Id: <DNEFSOKH63QT.2VS9DJXMR210X@kernel.org>
Subject: Re: [RFT PATCH v2 04/14] gpio: rtd1625: create the IRQ domain from
 the gpio-regmap callback
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Petar
 Stepanovic" <pstepanovic@axiado.com>, "SriNavmani A"
 <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak"
 <joseph@telaak.dev>, <linux-gpio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-5-mwalle@kernel.org>
 <awnMYpXTtH7scMet@ashevche-desk.local>
 <DN8ME0YWUW7K.OMN0VMKO6B8M@kernel.org>
 <axFCcOIS02In2zCR@ashevche-desk.local>
In-Reply-To: <axFCcOIS02In2zCR@ashevche-desk.local>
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

--916461891ee4466e348a2ff2fe682257da3f40f8f49965656b543794e8d0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 11:20 AM CET, Andy Shevchenko wrote:
> On Mon, Nov 30, 2026 at 03:37:17PM +0100, Michael Walle wrote:
>
> ...
>
>> >> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gpio_=
reg)
>> >> +{
>> >> +	struct rtd1625_gpio *data =3D gpio_regmap_get_drvdata(gpio_reg);
>> >> +
>> >> +	for (unsigned int i =3D 0; i < RTD1625_MAX_IRQS; i++) {
>> >
>> >> +		if (data->irqs[i])
>> >
>> > Do you need this? It seems to me that irq_to_desc() returns NULL
>> > and scoped_irqdesc_get_and_buslock() does nothing. Yes, I know
>> > it's a tricky code.
>>=20
>> Maybe, but I couldn't find any code already relying on that. So do
>> we really want to do that here?
>
> Because nobody before really went via the macro jungle to understand
> the behaviour? It took me half an hour to hour to get it, actually.
>
>> Alternatively, we could add num_irqs to struct rtd1625_gpio and just
>> end the for loop at that boundary. But I'm not sure that's worth it.
>>=20
>> I don't care too much. I'm fine either way, but I haven't looked too
>> closely if passing 0 as irq is fine.
>
> This depends on the IRQ =3D=3D 0 valid or invalid. In Linux we consider I=
RQ =3D=3D 0
> as NOIRQ.  Do we have some specific code that break this?

It boils down to can irq_to_desc(0) return a non-NULL value, correct?
I think on arm32 with SPARSE_IRQ enabled, there is an irq #0, see
[1].

We are using irq=3D=3D0 as an indicator to say "this slot is unused" if
num_irqs < RTD1625_MAX_IRQS. So if the above is true, we'd actually
call the disconnect with a valid irq_desc.

This being an arm64 driver, it's not affected, but it might be a bad
precedent example.

If you say drop it, I'll drop in v3 :)

-michael

[1] https://elixir.bootlin.com/linux/v7.3.4/source/kernel/irq/irqdesc.c#L55=
2

>
>> >> +			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
>> >> +	}
>> >> +
>> >> +	for (irq_hw_number_t hwirq =3D 0; hwirq < data->info->num_gpios; hw=
irq++)
>> >> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
>> >> +
>> >> +	irq_domain_remove(data->domain);
>> >> +}


--916461891ee4466e348a2ff2fe682257da3f40f8f49965656b543794e8d0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxaNxhIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/j+pgF/Vhyufj5/PAu/MgBug8o/xTAhFTdEiuZF
mZzBtyYOprIEkVEOU1hgkgFKRysXr0tBAYDZU/WY/jdo+wrnr/cfOLPeeVLFprFp
Kk1m1YqyYZZ/RMpewYAvelE0sUF+3SXOnSU=
=wYmm
-----END PGP SIGNATURE-----

--916461891ee4466e348a2ff2fe682257da3f40f8f49965656b543794e8d0--

