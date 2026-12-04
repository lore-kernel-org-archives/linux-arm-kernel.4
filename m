Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26923606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M6EJ2L36;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV0blv88
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dmUbjx2WdB3HCXSVGscXG93h7JNhwxBX2VCgQ1kC5KY=; b=M6EJ2L36YMywYy
	3ogmsHK9pfBxglh6q4CUm0XIuxHVBLbbfU1hVurQjknNeu7BjWcoAzbmoO2LMygrsMj5wEd9PxD7r
	IoLL7ZLRAaS0pL+7wemtT0O9hmJKZsMmwTHT/OCHzs870hSCw5+tMaAnuQGFB0vpYoD9y82+sDDlJ
	aXCWDExTg06oprUWHKNaRjUjBkXKwR8HpTUvjLHzLZHhoVfuppEk/T6Cfp5KIkKQ1MUN8zSMkhxOG
	dbfaUtsRPWZC/VbdLbL4VwI8buRlv0e9T5DS7qVjcxatuqSLqN83ohH/LLXo6ZBkzoUBEj0qSIzyR
	xdg19qawxBtbGmikvacQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZY7Q-00000001B4h-3Ub1;
	Fri, 04 Dec 2026 18:34:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZY6i-00000001AeJ-2w6S
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:34:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C165460F18
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 18:34:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7716D1F00A2B
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 18:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409247;
	bh=dmUbjx2WdB3HCXSVGscXG93h7JNhwxBX2VCgQ1kC5KY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YV0blv884SXA8EFoR5oVs3xBgqGRq+2xwmXfhDcog5kMNJ7m+y5HTlx5LMkZ5AFnx
	 o/CBTaPoHIi8ij/JoLNRfxtevesd3iJ3MW14vSlyGCCVyabv4M6jnfIhEYfWgEJb/M
	 AIKX1NOV7A4g5IVWOl/zY0k/0DxlRlwWU9un1qSgPk6mLVP8QHI5Diy9m0CafZc7Vf
	 JD8lgEA0TUgmayKszo/Rye4P6VeW/9PkJeajDvx+7rPeUq7f0mxtF6ilMsyAL4d7Kf
	 MDz4eqdSieAjJogTZ5J41qOWISCEHr/Ih3Et20BVsUAMvWn9BBstSa5rU1ARtZGicQ
	 X6YZsODFYi2lA==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso984621e87.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 10:34:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0jNhZN9mraBILjCWVRLPzmP6r6g6l1sp3HEUeT8JG1OinV9gHFadN2+hQFvG6D0h7aj3N6QGbl0uXhlenJ000@lists.infradead.org
X-Gm-Message-State: APuU4Z9JpXS1U2qssLj6cXtMyvEYm89UdX/JKg0JCedJaYmWDgjBTZPg
	RuPuRUst7aIRhZfG2VU8NvwhIAFgennNwUt07TQKta69AAK0t51zb+ZnW8Kz0Iod7dB3d7Qs0CV
	B5S2GZtpypJNn091LRqX8Z3VN7yi/VeU=
X-Received: by 2002:a05:6512:669c:20b0:5c1:4cce:b97a with SMTP id
 2adb3069b0e04-5c38887a3d5mr351785e87.64.1796409245890; Fri, 04 Dec 2026
 10:34:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <axMETGgCJy3ivXda@ashevche-desk.local>
In-Reply-To: <axMETGgCJy3ivXda@ashevche-desk.local>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:33:52 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ich6wdKr1+JjSLCXO9a5=tofSMbJwDyut+j4BiKBsosg@mail.gmail.com>
X-Gm-Features: Aa3M54rNq8NVvBvQ8xU1P6YKBV_StlnVsBtmM5LRKRp2UHYVFVQCfsz6qAGTZbg
Message-ID: <CAJZ5v0ich6wdKr1+JjSLCXO9a5=tofSMbJwDyut+j4BiKBsosg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 0/9] ACPI: ARM64: Implement IRQ mapping probe
 deferral for static table devices
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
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

On Fri, Dec 4, 2026 at 7:20=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Nov 30, 2026 at 09:54:32AM +0100, Lorenzo Pieralisi wrote:
> > On ACPI ARM64 some platform devices (ie SMMUs, MPAM, MMIO MEM timer) ar=
e
> > created when the respective static ACPI table (GTDT, IORT, MPAM) entrie=
s
> > are parsed and the platform device resources, inclusive of their
> > IRQ number are stashed in the platform device resources to be used by
> > device drivers at probe time to retrieve the resource values.
> >
> > For IRQs, this works well as long as interrupt controller drivers
> > managing IRQs for those devices are probed before the code creating
> > the  IRQ mapping out of static table GSI numbers is run, in that the
> > interrupt controller drivers create the IRQ domain that allow the actua=
l
> > IRQ mappings.
> >
> > So far, that's always been the case on ACPI ARM64 systems given that
> > IRQs were routed to the GICv<5 interrupt controllers (wired and MSI)
> > and those controllers drivers probe earlier than any code creating
> > GSI mappings out of static ACPI table entries.
> >
> > With the advent of GICv5 - wired IRQs (former GICv3 SPIs) can be routed
> > to a GICv5 IWB; the IWB is modelled as a device and its IRQ domain
> > is created when the IWB driver probes - that might be later than
> > the device drivers for platform devices created out of static ACPI tabl=
es
> > probe, resulting in failures to map the IRQs because the IRQ domain is =
not
> > registered yet so the IRQ mapping cannot be resolved.
> >
> > This RFC series aims at solving this issue and should be used as
> > a starting point to build a solution and hopefully get some feedback.
> >
> > PATCH 4 is a fixlet, I included with the series since I noticed
> > while updating the arch MEM MMIO timer driver.
> >
> > Herein below, some technical details behind the patchset decisions
> > and questions to be addressed.
> >
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > Misc design info
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > The main idea behind the patchset relies in augmenting the ACPI
> > static fwnode with a structure backing to stash GSI number,
> > trigger and polarity (and possibly its "name") so that the device drive=
rs
> > can retrieve their values in a uniform manner when the device drivers
> > probe, the same way it is done on OF.
> >
> > I converted IORT table platform devices to provide an example of
> > what it looks like and check whether that's the right direction of trav=
el.
> >
> > A question I have about this approach is that resources for a given
> > device are stored in separate data, struct resource for MMIO address
> > space and ACPI static fwnode for GSI data.
> >
> > I decided to handle the arch MMIO timer conversion differently as
> > a point solution. Converting the arch MMIO timer to ACPI static fwnodes
> > would require creating an ACPI static fwnode per-frame and would
> > complicate things for not much. Instead, I just stash the GSI
> > number and properties in static data per frame (that exists already,
> > struct arch_timer_mem_frame) at GTDT parse time that can be
> > used by the driver later to map the GSI when the MMIO timer driver
> > probes.
> >
> > acpi_register_gsi() was augmented to return -EPROBE_DEFER to handle
> > a missing IRQ domain and therefore enabling probe deferral.
> >
> > The fwnode API was augmented as well so that device drivers can actuall=
y
> > retrieve IRQ numbers using standard platform device APIs:
> >
> > platform_get_irq*()
> >
> > when the fwnode itself is an ACPI static fwnode value.
> >
> > I tested this on a GICv5 FVP model by re-routing MMIO timer and SMMUv3
> > IRQs to an IWB and checking that IRQ mappings and probe deferral work.
> >
> > Feedback more than welcome.
>
> It doesn't look awful in my opinion. But claiming them ACPI static nodes =
seems
> too premature. These are for IRQ so far, perhaps name them accordingly?

I agree.

Making it clear that this is IRQ-specific would help and there are
some details to iron out, but overall it doesn't look horrible to me.

