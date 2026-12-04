Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D803606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ro8K65Dp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hUXyE8F0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMlvw1na
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GGUuAtCj63fkQKT3eSdH8qEmwNRy8o9aMzG+3sFJhCA=; b=ro8K65DpwK5+4c
	Shq2q2TAyLEmQVqrCQody5oKL0Rr2qEeFcRiSw0ObbhKD+3pr+pHoGWwqZP6vB0MxDbLbfTOoBTmb
	OteaxZCi1mJU/9u9ZCEySeEw2oMCXhvpQZLjW8qKCtRCUFfAAPACiRMY9k8OYg96iXNv9r+OPoxff
	EGxd7707xVDf8/gWgSe+z80C27JycZ7ffnAJasUrFz/YZ2mwO4hVas7Hax0MaPq/fT0Q4vnyMt6Xk
	l3tsh6fNjJAnHxQzxDqpwj5Se0lnr1uR6YemSsMJ5ZFbjZ1B9q/7tCcAd9W9EO99vduCMZdPIpGX7
	4lPjgytggOiSRfCip55g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZY1C-00000001AJ0-3tkX;
	Fri, 04 Dec 2026 18:29:53 +0000
Received: from desiato.infradead.org ([90.155.92.199])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXxa-00000001A3b-0hef
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 18:24:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=GGUuAtCj63fkQKT3eSdH8qEmwNRy8o9aMzG+3sFJhCA=; b=hUXyE8F0Uh1Fhl+mAW4CeEH3ff
	dF7/kctd58dG9XL6kULteSty3isgaQL70o11mhJ/TcQeMIyuQfNPOBIxZn3mHu3YxKMu5ojrKvCUU
	WKm3xjtyfFafZi86chu44t6larlAxflGHxWydKyxG/DdZhGWC90O7vGu98pF8/G4EWQnEtBYSRy4L
	y/8dh4z4WfybzOGGVPThqr6ymhta9iEhSymvQyFt046eYmCmLiD9ddg2JN6ie1DZUf12tO+rF0xkY
	OPhr1BdH+DICrBd+jCtCBDktMPy74hBls4+mXHHS+5yUyPzd/ivtD0ln4FFC1Fpsvkfddxa147wL6
	fY2esQLw==;
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXxS-0000000EgYM-1IJm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:24:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC16144537
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 18:21:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2481F00A06
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 18:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408481;
	bh=GGUuAtCj63fkQKT3eSdH8qEmwNRy8o9aMzG+3sFJhCA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CMlvw1na171Gfo22tjhvEQnfp807YeRxkSprOmTE4GHHV0IgDDUpTm8a9SS81jSgK
	 bdAd36mnd1t5rSJgF0c2wR0yLlOQcqp5DNqSAiyckeBuyHfAhUtZtTrdxisa42Yvmo
	 UML6zvWhcfX+XX4kwrEGRDBGmp07xSwdp+aXWV5b7X+UcUnZIphJH0zE6gN9gqQnPh
	 ovAA5lOkeMwculm3+DFFCBBZya3aoKD58MLlthlW2IwkZVv2CMct/JMKBJkO2mnbb8
	 avPrkFa8f8szSDGEbKPN/ZGAf7lL5HbOZN05TdLZIdtVYWng+Gyz+6ivpwiaJ4s9mQ
	 il8V7FQvpIvLw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3acef9307c7so10338601fa.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 10:21:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH7AIk+w6ZWF8XSM6aXjRPmbKqtq8cm//FPNdKsmYTDnc8SEqEslD2pHfx+FuWcLmS4cnJXYI9zG37kI/epslL5@lists.infradead.org
X-Gm-Message-State: APuU4Z9aYh+iuvyIBliUp1ipG64oZoJP/a+kSoDmbcFpVCxw5CJ3Ba3K
	5COBmXgVBPUAv3N0E6pvYy+2PH8d/Hn3U/ZleWz4qo/qnvUikzbmAljARo0mYlejuSiJUg4H//t
	oUX4OM+QTU56+BwayH7s2wRr+Ek5hOyo=
X-Received: by 2002:a05:6512:2381:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c38616c10emr769918e87.12.1796408480077; Fri, 04 Dec 2026
 10:21:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org> <axMB-AftnQYL0-e6@ashevche-desk.local>
In-Reply-To: <axMB-AftnQYL0-e6@ashevche-desk.local>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:21:05 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
X-Gm-Features: Aa3M54p_CcAnzU_8Gsh-Qp8uGnP-FiOO83MSom43VUdz8t-kBxlRPUWN4r-9oX8
Message-ID: <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Danilo Krummrich <dakr@kernel.org>, 
	Hanjun Guo <guohanjun@huawei.com>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Fri, Dec 4, 2026 at 7:10=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Nov 30, 2026 at 09:54:34AM +0100, Lorenzo Pieralisi wrote:
> > To describe and map GSIs for firmware nodes created out of ACPI static
> > table entries in a uniform way later than at static tables parsing time=
,
> > it is required to store GSI data (number, trigger/polarity and name) in
> > the ACPI static fwnode for late retrieval.
> >
> > Define an ACPI static fwnode structure and add to it data that can stor=
e
> > GSI number/flag/names to describe GSIs and their trigger mode/polarity,
> > and implement irq_get()/property_read_string_array() callbacks for stat=
ic
> > fwnodes so that core code can retrieve and map IRQs for ACPI static fwn=
odes
> > in standard manner.
>
> ...
>
> > +static int acpi_static_fwnode_read_string_array(const struct fwnode_ha=
ndle *fwnode,
> > +                                             const char *propname,
> > +                                             const char **val, size_t =
nval)
> > +{
> > +     const struct acpi_static_fwnode *node =3D container_of(fwnode,
> > +                                             struct acpi_static_fwnode=
, fwnode);
>
> I find the following style slightly better to follow
>
>         const struct acpi_static_fwnode *node =3D
>                 container_of(fwnode, struct acpi_static_fwnode, fwnode);
>
> > +     unsigned int i;
>
> > +     if (strcmp(propname, "interrupt-names") || !node->irq_count || !n=
ode->irqs[0].name)
> > +             return -EINVAL;
>
> Okay, so it's stricly limited to IRQs for now.
>
> > +     if (!val)
> > +             return node->irq_count;
> > +
> > +     nval =3D min_t(size_t, nval, node->irq_count);
>
> Can we avoid _t variant of min() please?
>
> > +     for (i =3D 0; i < nval; i++)
>
>         for (size_t i =3D 0; i < nval; i++)
>
> > +             val[i] =3D node->irqs[i].name;
> > +
> > +     return nval;
> > +}
>
> ...
>
> > +struct acpi_static_irq {
> > +     u32 gsi;
> > +     u8 trigger;
> > +     u8 polarity;
> > +     const char *name;
> > +};
>
> I see a big potential of reusing this data type elsewhere in the kernel. =
Can we
> have it somewhere in acpi.h or close enough and name like struct acpi_gsi=
?

It is defined in acpi.h AFAICS.

I like your suggestion for the name change though.

