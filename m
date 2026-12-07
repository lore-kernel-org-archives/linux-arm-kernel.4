Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540FC606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IxPj6ZuM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fvqp3I6e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:
	Subject:To:From:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nWNNXnW5W256uj280nQeqvhFQVj0tAAMvygWeQWUBeM=; b=IxPj6ZuMp3kss0UU264y4Lj9/E
	HnNCsSuxkyXeSGuFKaQw51TjNlNqjh3JTEi45mWGpvK9zXyvHo4H2uWN0qSvDrwrcIjScNsRb7o9h
	kq+x1n8p37F4LFOHq8iSn8qTo0mIuPlZvDXrZsYRx/BeMqXlIjzt+mDdrqnFmwZTOAZ2IKjwVysAc
	nC/ls8PUamrORhMdURXBmjw1uDxs7BhrpgFRZKs8I7q4zq05ScwZF5XVQrqNBBVcmm4fE7HJc1UPg
	oxRSZcJaTbYbTOB57gQltbdEgpakxtphR+Zsi1uwwJCvcUeG9P7Ku7i9Xd/0QO5DG5zqk7ImnsLTS
	oaQ8nWiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYeu-00000005moT-18cp;
	Mon, 07 Dec 2026 13:21:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYes-00000005mnl-0m8A
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:21:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id AD19540B01;
	Mon,  7 Dec 2026 13:21:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 11A341F00936;
	Mon,  7 Dec 2026 13:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649693;
	bh=nWNNXnW5W256uj280nQeqvhFQVj0tAAMvygWeQWUBeM=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=Fvqp3I6e/9/4/8Ue2hQ4RPh9MMgiebkGvb/nEj8HcCrRWRUZk88O6MhjjCBCeaO5x
	 4X5zhBWEmpqum0/fOl+HGjBsjkiqJ+aNI2ZIO1gCdpBPUo8gAPLd8OPrW5MqRpndLL
	 Q70qA5pdtkXzgK2bvIaZ2P6KGzEDnareVjvZ2J1X0ZqI00pn1XObdFTgaVH9caMQ0r
	 IuBVp0Diqc3rz4691YmSuJlrYUtlqLWMjInMgzrH6q+WvsuXYeOVayaeCq1yhpiD7M
	 wSQ1IBKoUv5AksbnffaaYPh0Nfrnk1iG4tdjhvMSxoF3m052rJ0EQZEEnlCyDc438l
	 SCl4byLAll0lA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=4c2c6f81493c6e3a65b098ca5dd5ff045cde810a58163eb66333e22aa150;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 14:21:29 +0100
Message-Id: <DNEJ5T1O7ZQM.2VXSH46YQ8YCQ@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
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
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261127145232.814492-5-mwalle@kernel.org>
 <awnMYpXTtH7scMet@ashevche-desk.local>
 <DN8ME0YWUW7K.OMN0VMKO6B8M@kernel.org>
 <axFCcOIS02In2zCR@ashevche-desk.local>
 <DNEFSOKH63QT.2VS9DJXMR210X@kernel.org>
 <axaZhpxuiXzOyaOj@ashevche-desk.local>
In-Reply-To: <axaZhpxuiXzOyaOj@ashevche-desk.local>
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

--4c2c6f81493c6e3a65b098ca5dd5ff045cde810a58163eb66333e22aa150
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 12:33 PM CET, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 11:43:17AM +0100, Michael Walle wrote:
>> On Thu Dec 3, 2026 at 11:20 AM CET, Andy Shevchenko wrote:
>> > On Mon, Nov 30, 2026 at 03:37:17PM +0100, Michael Walle wrote:
>
> ...
>
>> >> >> +static void rtd1625_gpio_remove_irq_domain(struct gpio_regmap *gp=
io_reg)
>> >> >> +{
>> >> >> +	struct rtd1625_gpio *data =3D gpio_regmap_get_drvdata(gpio_reg);
>> >> >> +
>> >> >> +	for (unsigned int i =3D 0; i < RTD1625_MAX_IRQS; i++) {
>> >> >
>> >> >> +		if (data->irqs[i])
>> >> >
>> >> > Do you need this? It seems to me that irq_to_desc() returns NULL
>> >> > and scoped_irqdesc_get_and_buslock() does nothing. Yes, I know
>> >> > it's a tricky code.
>> >>=20
>> >> Maybe, but I couldn't find any code already relying on that. So do
>> >> we really want to do that here?
>> >
>> > Because nobody before really went via the macro jungle to understand
>> > the behaviour? It took me half an hour to hour to get it, actually.
>> >
>> >> Alternatively, we could add num_irqs to struct rtd1625_gpio and just
>> >> end the for loop at that boundary. But I'm not sure that's worth it.
>> >>=20
>> >> I don't care too much. I'm fine either way, but I haven't looked too
>> >> closely if passing 0 as irq is fine.
>> >
>> > This depends on the IRQ =3D=3D 0 valid or invalid. In Linux we conside=
r IRQ =3D=3D 0
>> > as NOIRQ.  Do we have some specific code that break this?
>>=20
>> It boils down to can irq_to_desc(0) return a non-NULL value, correct?
>
> Yes. And only weird cases might lead to that.
>
>> I think on arm32 with SPARSE_IRQ enabled, there is an irq #0, see
>> [1].
>>=20
>> We are using irq=3D=3D0 as an indicator to say "this slot is unused" if
>> num_irqs < RTD1625_MAX_IRQS. So if the above is true, we'd actually
>> call the disconnect with a valid irq_desc.
>>=20
>> This being an arm64 driver, it's not affected, but it might be a bad
>> precedent example.
>>=20
>> If you say drop it, I'll drop in v3 :)
>
> data->irqs[X] either *all* 0 or all non-zero as far as I can read in
> the code.  So the check, if you still wish to have it can be done only on=
ce
> (data->irqs[0] =3D=3D 0, or memchr_inv() against entire array to be sure)=
 and
> guarantee that this is the case for the optional IRQs.

rtd1625_gpio_get_irqs() either set num_irqs to 2 or 3. So only the
last slot might be 0, too.

-michael

> But maybe we can leave with this mostly redundant check in a loop, it's n=
ot
> a hot-path after all.
>
>> [1] https://elixir.bootlin.com/linux/v7.3.4/source/kernel/irq/irqdesc.c#=
L552
>>=20
>> >> >> +			irq_set_chained_handler_and_data(data->irqs[i], NULL, NULL);
>> >> >> +	}
>> >> >> +
>> >> >> +	for (irq_hw_number_t hwirq =3D 0; hwirq < data->info->num_gpios;=
 hwirq++)
>> >> >> +		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
>> >> >> +
>> >> >> +	irq_domain_remove(data->domain);
>> >> >> +}


--4c2c6f81493c6e3a65b098ca5dd5ff045cde810a58163eb66333e22aa150
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxay2RIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/hD/AGAnQc2rHzTZpS5G2MD0L6mWzH+gOpkvVYk
+xybpGhRHMQxgNhpWnWzz1ErIDr9hFx1AX9vUCF25WR1V0iO4slWX+Mk/p5q5w+M
OjTKCrCCg6Nz2LL7q3hvItH1WzSai+0B1Ks=
=urvl
-----END PGP SIGNATURE-----

--4c2c6f81493c6e3a65b098ca5dd5ff045cde810a58163eb66333e22aa150--

