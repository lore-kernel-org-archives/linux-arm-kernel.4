Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0FD606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 06:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T4EUXh94;
	dkim=pass (1024-bit key) header.d=nearthlab.com header.i=@nearthlab.com header.a=rsa-sha256 header.s=google header.b=C5oQQfxz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=91Cq6P9q1NTY0TzzE0VcuNVd5evVKyb3eWD2fac7Ywc=; b=T4EUXh94EDE672
	572g8K4DkjC1r76IVCV4TpaDuYOhErCNMFM5dWnNkq08iWJRl3TsuzJ7T8IyaQj9yuSQyg1buETaj
	D8T4NdlJyot4FYFzqqFimQ1oEK1eOYnLcCsC1yGt/4asLAEov7sxW6xzomI9nbYeR91JCEqVtoorf
	QC+QJh3uX3TW8fUrkQIzd5BMW9I1cpGIc9qjOcPjEIH2Ox49/9wgL7qL7fJSBq8YycT5z/fYR1Iah
	/ZtaPW0tsw+CXFaj/DivstDX7vowjwQOzz+O+pOOemGZ1HRtL5MJNKYGRBWzVoDobGWflE/fLqbrF
	p7HbrQ9GqkWMmR619xLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMY0-0000000Glau-0Ldx;
	Fri, 04 Dec 2026 06:13:33 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMXw-0000000GlaB-1RAP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 06:13:30 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ccca948203aso374355a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 22:13:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364807; cv=none;
        d=google.com; s=arc-20260327;
        b=gaDEeV9h2ozHmbP0f66fVMt1J1FHgqazZz9sAKs9K+65ci0Zals+EUgVwqy8BcZn46
         0PQkngf5rEhXWI/J2hrBkuHoBPvFK7u+wcgeh3cR6n3VP6mhLQWdJzmHxBovHXgre/np
         FqYUq7tCQ7ySPJuHZoGK3QCel+ODj55mUGyL6yTb9rJvU+L4PNQ0yykIbB/Lk6X47De4
         OGGTi+Te4Gc1e5UA7ogkzBHjQ1rhdUQys2Y9f0tl683ammVyifEMqeRFg1jh75Z6d/q5
         F4xVgmhbvtsef+UsV3gX3VvoQiiz0DFVeX7IajthNsT4pcXWlLvf4eo7BeM/tGM/MdZy
         NaGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=91Cq6P9q1NTY0TzzE0VcuNVd5evVKyb3eWD2fac7Ywc=;
        fh=btKLXZZ4ElhEfa4o1SdNRMrBUfoz3Qtp4+bfDoVZQ4g=;
        b=YFwgExzF/LUOSUp4EOin8TrbSn76I7FICbNpnRZhq9DPiTh4Hw24UY3oT+IkFosOX+
         p5Rn6+e0q34xD0ziWWehso8gxTOgslP52fReSoa58Xvl2uGIKD6SWHNUpSUWRGq1mpj5
         9deTKHeKjVW3O4GEOZphRbZH3ChM01RIgyAVlvguBZsE/qptTe+gsSjpnX3MjnF9PAFo
         Tidw55YU3rfMJYJUrbfNNapB6IJTwPq8jw2qWJHKSGZQZ+GPI54rWcNfrMLZ3eQEfO49
         gLs1rUH61t2Q/9N5oueooBz41nJ7ExTxAtIEj8kXDtuCcZadH0XJtPv3CRgNjZ1zQO4Q
         6ugg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nearthlab.com; s=google; t=1796364807; x=1796969607; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=91Cq6P9q1NTY0TzzE0VcuNVd5evVKyb3eWD2fac7Ywc=;
        b=C5oQQfxzW1HRFIGNfiBiGY+zM5V9lZ9PkMmeYcM2NWTOfBOl6fT7kA0EaEyLqPw7Rb
         FKSRNMjLb6JTCg4Hw3cPOg/SutIoThZt5Dns3IdGuo67P0Odbjmt5DFOeLnVMQXRln5G
         ILhRTJqksmc/j4/0vu/D0CG3OI4w9NDPyAFU8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364807; x=1796969607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=91Cq6P9q1NTY0TzzE0VcuNVd5evVKyb3eWD2fac7Ywc=;
        b=LaSCdRpSfY6hWqkLk+rurFt9zDfmRrd+hCJAOHXF82AvO2V277Er9vtB7ZSSyqxYlN
         VYJvA/R8V7YCcdCo1e7yjkdum78+oWfdWZkK/70Jjebe2BT9BgzeWbHhvDbDvFoLRoGC
         VMX2HXex1/O7bsyGQ374RZ/DL33Z9AunGUy4bvB1MtocpDPAdQwJpUG6uxXtgN9yCqh9
         wh6oTpfD1hzE1K19w6fBIPHfVm6/5s/dXXCmvm4BQcHGSg8l67b4spfWEd5zSK4NEfLH
         XoVTZeZEY5ipTUca3OG1AwDSzShaF0bm0PdwUrZSPVYjaNo7ngaCMO8J3ENurHgsaAmf
         QoIQ==
X-Forwarded-Encrypted: i=1; AL+hErEuO7He6pgGHfkTnIx7VlliXaJQ4kEtu7H6WVJoqQccRXCDRPFnf21brAyF37hTkga6RntiH7qWP0shS0Iat0nV@lists.infradead.org
X-Gm-Message-State: APuU4Z/+m9K+yPW4uXWlaxs8G8twxkVt0vckhltabV9bWhqyJlJnNZcI
	etghEn8g6U8aIynqYvdMdBhk5T4HKjcP/K/1GTftw0FscV3eov1KVXNukS0+s5iqy3WybDiwlXG
	hOVjJP0Sm8MK34X1uOwwtQZ5WF71dyNFtXmnD+4W5+g==
X-Gm-Gg: AZFdTZdmjew/z4DyKOEsgXlM16OnOA5r5yyLt8MQJAdS3iMHmaAeGj/fDK2y4M6YdXS
	FP74Rm1BkRI+5nwb1qSp7DdJ+GUy+Z99UPXP5WYRGF1QpVFXl+3vXtXH+AGt8fzJFazb88ItePc
	46wT4coMhX8ge7xHLPDD351SAcy8gJPN/hmbeRqpPr8hJNTJZ2sURlG8UTjjbBijF0DpCq4Zv6C
	9C5Vdvu10Ok4puhf0BjpzADgM2bIhYyMY2RurlRsD0iziRolhmOWHLmn+6w/KOK6Q2hFc1CrsUD
	HPR1W53+EFfi4nc1jdHRTFA4fEXClbCABZPzsu0NLvHHvhZN1KA+KUdz3lVtuf6MXMtRBxX0dGb
	GdGqzsCBBMKimz0f3RdpD434oVtOdG6RdteLOGQ==
X-Received: by 2002:a05:6a20:a11b:b0:3f9:a6b6:e184 with SMTP id
 adf61e73a8af0-41562c1be01mr1088320637.74.1796364806836; Thu, 03 Dec 2026
 22:13:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas> <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13> <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13> <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13>
In-Reply-To: <87jylrnu2x.ffs@fw13>
From: =?UTF-8?B?SGFuIC8g7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Date: Fri, 4 Dec 2026 15:13:15 +0900
X-Gm-Features: Aa3M54qzMZ6QC2zDFVR9Mnf4ZyiMX3sjVe8z00Y9KNj6Ke7hZYkLXnXnKjGmpto
Message-ID: <CAFg7d9bkJgnn5xZNmJqCaW-VRv1vRe8HHqEYoMW1UXOsV2zbiA@mail.gmail.com>
Subject: Re: [PATCH] PCI: brcmstb: Reserve only the MSI vectors that are
 handed out
To: Thomas Gleixner <tglx@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, florian.fainelli@broadcom.com, 
	lpieralisi@kernel.org, kwilczynski@kernel.org, mani@kernel.org, 
	bhelgaas@google.com, bcm-kernel-feedback-list@broadcom.com, robh@kernel.org, 
	linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Inochi Amaoto <inochiama@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_221328_469875_12E27442 
X-CRM114-Status: GOOD (  50.57  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03 2026 at 00:25, Thomas Gleixner wrote:
> Updated patch with your fix for msi_alloc_desc() folded in is below.

Hi Thomas,

Tested on BCM2712 with rpi-6.12.y (6.12.93) and KASAN, each patch
backported. A test module requests 3 MSI vectors; 5 loads with
PCI_IRQ_AFFINITY and 5 without, on each MSI parent:

                                          KASAN     successful loads
  patch    MSI parent         report        with affinity   without affinit=
y
  Nov 8   brcmstb              yes             3 of 5             5 of 5
  Nov 8   BCM2712 MIP    yes            1 of 5             5 of 5
  Dec 3   brcmstb              no               5 of 5             5 of 5
  Dec 3   BCM2712 MIP    no              5 of 5             5 of 5

  KASAN report: slab-out-of-bounds in __irq_alloc_descs()
  Failed loads: pci_alloc_irq_vectors() returned -ENOSPC

Not tested: bulk free on the brcmstb path. brcmstb on this tree still
uses pci_msi_create_irq_domain(), so the new branch in
irq_domain_free_irqs_hierarchy() is not reached.

Tested-by: Sangwoo Han <sangwoo.han@nearthlab.com>

Thanks,
Sangwoo

2026=EB=85=84 12=EC=9B=94 3=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 8:25, T=
homas Gleixner <tglx@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Tue, Dec 01 2026 at 19:43, Han wrote:
> > On Mon, Nov 30 2026, Thomas Gleixner wrote:
> > The KASAN slab-out-of-bounds read still triggers with the Nov 8 patch.
> > The Nov 8 patch does not touch msi_alloc_desc(). That function still
> > copies only nvec entries into desc->affinity (mainline
> > kernel/irq/msi.c:87):
>
> Indeed.
>
> > With the Nov 8 patch applied, __msi_domain_alloc_irqs() computes
> > nvec_aligned and passes it to __irq_domain_alloc_irqs() together with
> > desc->affinity:
> >
> >   unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nvec_used);
> >   virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned,
> >
> > The affinity array built by irq_create_affinity_masks() now has
> > roundup_pow_of_two(nvec) entries, but desc->affinity holds only nvec
> > entries, and the allocation reads nvec_aligned entries from that copy.
>
> Bah. Missed that detail.
>
> > A fix against mainline msi_alloc_desc() (the Nov 8 patch does not touch
> > this function, so it applies on top):
> >
> > This makes desc->affinity hold roundup_pow_of_two(nvec) entries,
> > matching what irq_create_affinity_masks() allocates for PCI/MSI with
> > the Nov 8 patch. It reads roundup_pow_of_two(nvec) entries from the
> > caller's array, so it relies on the caller passing an array of that
> > size - which the Nov 8 patch does for PCI/MSI.
>
> That's correct.
>
> > With the Nov 8 patch, the MSI core asks the parent domain for the
> > rounded-up count rather than the requested count. GICv2m reserves
> > exactly the count it is asked for, so a Multi-MSI device whose vector
> > count is not a power of two occupies more SPIs than before - 8 instead
> > of 5 for a device that requests 5. I don't know whether this will turn
> > into a real issue.
>
> That's intentional because there have been issues with quite some
> controllers which require the allocation to be power of two and then
> fall over the free() path freeing them one by one. If the core code
> enforces power of two then all the related workarounds can go away and
> new drivers won't need them.
>
> I agree that this prevents the underlying interrupt chip driver to
> squeeze some other bits into the unused areas.
>
> Your example: GICv2m has 987 vectors available for MSI, so you need a
> boat load of devices to even get near the limit. I seriously doubt that
> any of these gicv2m equipped systems have a chance to hit that.
>
> On vector space constraint platforms like x86 that's a non-issue because
> native unremapped mode does not support multi-MSI and in remapped mode
> the non-requested interrupts are not using a vector because the
> allocation only affects the remap table for that device and that has to
> be sized to the maximum number of MSI vectors the device advertises,
> which is always power of two. The actual CPU vectors which are mapped
> into the redirection tables are only allocated for requested interrupts,
> non-requested interrupts use the catch all spurious vector.
>
> So yes, in theory this might cause a problem on some obscure platform,
> but I prefer that risk over the ever growing warts which are required in
> MSI domain implementations to work around that multi-MSI insanity.
>
> > The patch also runs the per-interrupt setup loop over the rounded-up
> > count, so the interrupts the rounding adds - the ones the driver did no=
t
> > request - are activated at allocation time alongside the requested ones=
.
> > For a device that requests 5 vectors, 8 interrupts are activated instea=
d
> > of 5. I don't know whether this can become an issue with any real
> > hardware combination.
>
> The interrupts are disabled and not requested. So unless the device
> raises one of them nothing happens. In fact it's better that way because
> the device MSI enablement is always power of two independed of the
> number of vectors in use.
>
> So if only 3 vectors are required and the device raises the 4th due to
> malfunction the vector will hit a completely unrelated interrupt. If it
> hits an unused vector above the requested MSI ones, then this has zero
> side effects.
>
> > Another way to pad the affinity array: instead of adding a totvecs
> > argument to irq_create_affinity_masks() and updating all its callers,
> > let msi_alloc_desc() handle the padding itself - allocate
> > roundup_pow_of_two(nvec) entries, copy the nvec entries from the
> > caller, and fill the remainder with the default affinity.
> > irq_create_affinity_masks() keeps its current signature, and
> > drivers/base/platform.c, drivers/pci/msi/api.c, drivers/pci/msi/msi.c,
> > include/linux/interrupt.h and kernel/irq/affinity.c stay as in
> > mainline.
>
> TBH, that's a hack.
>
> We don't care whether we have to update a few call sites. We do that
> every day.
>
> What we care about is the overall design and correctness. As I said
> above and what the brcmstb driver which started this whole conversation
> got wrong has been papered over in other places as well.
>
> Updated patch with your fix for msi_alloc_desc() folded in is below.
>
> Thanks,
>
>         tglx
> ---
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -421,7 +421,7 @@ int devm_platform_get_irqs_affinity(stru
>                 ptr->irq[i] =3D irq;
>         }
>
> -       desc =3D irq_create_affinity_masks(nvec, affd);
> +       desc =3D irq_create_affinity_masks(nvec, nvec, affd);
>         if (!desc) {
>                 ret =3D -ENOMEM;
>                 goto err_free_devres;
> --- a/drivers/pci/msi/api.c
> +++ b/drivers/pci/msi/api.c
> @@ -286,7 +286,7 @@ int pci_alloc_irq_vectors_affinity(struc
>                          * for the single interrupt case.
>                          */
>                         if (affd)
> -                               irq_create_affinity_masks(1, affd);
> +                               irq_create_affinity_masks(1, 1, affd);
>                         pci_intx(dev, 1);
>                         return 1;
>                 }
> --- a/drivers/pci/msi/msi.c
> +++ b/drivers/pci/msi/msi.c
> @@ -414,8 +414,14 @@ static int msi_capability_init(struct pc
>          */
>         pci_msi_set_enable(dev, 0);
>
> +       /*
> +        * Make sure a MULTI-MSI allocation is power of two even if the
> +        * requested number of vectors (@nvec) is not.
> +        */
> +       unsigned int nvec_aligned =3D roundup_pow_of_two(nvec);
> +
>         struct irq_affinity_desc *masks __free(kfree) =3D
> -               affd ? irq_create_affinity_masks(nvec, affd) : NULL;
> +               affd ? irq_create_affinity_masks(nvec, nvec_aligned, affd=
) : NULL;
>
>         guard(msi_descs_lock)(&dev->dev);
>         return __msi_capability_init(dev, nvec, masks);
> @@ -704,7 +710,7 @@ static int msix_setup_interrupts(struct
>                                  int nvec, struct irq_affinity *affd)
>  {
>         struct irq_affinity_desc *masks __free(kfree) =3D
> -               affd ? irq_create_affinity_masks(nvec, affd) : NULL;
> +               affd ? irq_create_affinity_masks(nvec, nvec, affd) : NULL=
;
>
>         guard(msi_descs_lock)(&dev->dev);
>         return __msix_setup_interrupts(dev, entries, nvec, masks);
> --- a/include/linux/interrupt.h
> +++ b/include/linux/interrupt.h
> @@ -370,7 +370,7 @@ extern int
>  irq_set_affinity_notifier(unsigned int irq, struct irq_affinity_notify *=
notify);
>
>  struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvec, struct irq_affinity *affd);
> +irq_create_affinity_masks(unsigned int nvec, unsigned int totvec, struct=
 irq_affinity *affd);
>
>  unsigned int irq_calc_affinity_vectors(unsigned int minvec, unsigned int=
 maxvec,
>                                        const struct irq_affinity *affd);
> @@ -425,7 +425,7 @@ irq_set_affinity_notifier(unsigned int i
>  }
>
>  static inline struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvec, struct irq_affinity *affd)
> +irq_create_affinity_masks(unsigned int nvec, unsigned int totvec, struct=
 irq_affinity *affd)
>  {
>         return NULL;
>  }
> --- a/kernel/irq/affinity.c
> +++ b/kernel/irq/affinity.c
> @@ -17,13 +17,17 @@ static void default_calc_sets(struct irq
>
>  /**
>   * irq_create_affinity_masks - Create affinity masks for multiqueue spre=
ading
> - * @nvecs:     The total number of vectors
> + * @nvecs:     The number of active vectors for which affinity spreading=
 is required
> + * @totvecs:   The total number of required descriptors to handle the ov=
er
> + *             allocation for PCI/MSI which requires power of two even i=
f @nvec is
> + *             not power of two. The extra descriptors are filled with d=
efault
> + *             affinity and not relevant for the spreading calcuations.
>   * @affd:      Description of the affinity requirements
>   *
>   * Returns the irq_affinity_desc pointer or NULL if allocation failed.
>   */
>  struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvecs, struct irq_affinity *affd)
> +irq_create_affinity_masks(unsigned int nvecs, unsigned int totvecs, stru=
ct irq_affinity *affd)
>  {
>         unsigned int affvecs, curvec, usedvecs, i;
>         struct irq_affinity_desc *masks =3D NULL;
> @@ -56,7 +60,7 @@ irq_create_affinity_masks(unsigned int n
>         if (!affvecs)
>                 return NULL;
>
> -       masks =3D kzalloc_objs(*masks, nvecs);
> +       masks =3D kzalloc_objs(*masks, totvecs);
>         if (!masks)
>                 return NULL;
>
> @@ -90,7 +94,7 @@ irq_create_affinity_masks(unsigned int n
>                 curvec =3D affd->pre_vectors + affvecs;
>         else
>                 curvec =3D affd->pre_vectors + usedvecs;
> -       for (; curvec < nvecs; curvec++)
> +       for (; curvec < totvecs; curvec++)
>                 cpumask_copy(&masks[curvec].mask, irq_default_affinity);
>
>         /* Mark the managed interrupts */
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -1611,6 +1611,13 @@ static void irq_domain_free_irqs_hierarc
>         if (!domain->ops->free)
>                 return;
>
> +       /* MSI domains are capable of bulk free. */
> +       if (domain->flags & (IRQ_DOMAIN_FLAG_MSI_DEVICE | IRQ_DOMAIN_FLAG=
_MSI_PARENT)) {
> +               if (irq_domain_get_irq_data(domain, irq_base))
> +                       domain->ops->free(domain, irq_base, nr_irqs);
> +               return;
> +       }
> +
>         for (i =3D 0; i < nr_irqs; i++) {
>                 if (irq_domain_get_irq_data(domain, irq_base + i))
>                         domain->ops->free(domain, irq_base + i, 1);
> --- a/kernel/irq/msi.c
> +++ b/kernel/irq/msi.c
> @@ -150,11 +150,13 @@ static int msi_insert_desc(struct device
>  int msi_domain_insert_msi_desc(struct device *dev, unsigned int domid,
>                                struct msi_desc *init_desc)
>  {
> -       struct msi_desc *desc;
> -
>         lockdep_assert_held(&dev->msi.data->mutex);
>
> -       desc =3D msi_alloc_desc(dev, init_desc->nvec_used, init_desc->aff=
inity);
> +       /* Make sure a MULTI-MSI allocation is power of two */
> +       unsigned int nvec_aligned =3D roundup_pow_of_two(init_desc->nvec_=
used);
> +
> +       struct msi_desc *desc =3D msi_alloc_desc(dev, nvec_aligned, init_=
desc->affinity);
> +
>         if (!desc)
>                 return -ENOMEM;
>
> @@ -1333,20 +1335,28 @@ static int __msi_domain_alloc_irqs(struc
>
>                 ops->set_desc(&arg, desc);
>
> -               virq =3D __irq_domain_alloc_irqs(domain, -1, desc->nvec_u=
sed,
> +               /* Make sure a MULTI-MSI allocation is power of two */
> +               unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nv=
ec_used);
> +
> +               virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned=
,
>                                                dev_to_node(dev), &arg, fa=
lse,
>                                                desc->affinity);
>                 if (virq < 0)
>                         return msi_handle_pci_fail(domain, desc, allocate=
d);
>
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               for (i =3D 0; i < nvec_aligned; i++) {
>                         irq_set_msi_desc_off(virq, i, desc);
>                         irq_debugfs_copy_devname(virq + i, dev);
>                         ret =3D msi_init_virq(domain, virq + i, vflags);
>                         if (ret)
>                                 return ret;
>                 }
> +
>                 if (info->flags & MSI_FLAG_DEV_SYSFS) {
> +                       /*
> +                        * This only exposes desc->nvec_used and ignores =
the
> +                        * overallocated MULTI-MSI ones.
> +                        */
>                         ret =3D msi_sysfs_populate_desc(dev, desc);
>                         if (ret)
>                                 return ret;
> @@ -1610,13 +1620,15 @@ static void __msi_domain_free_irqs(struc
>                         continue;
>
>                 /* Make sure all interrupts are deactivated */
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nv=
ec_used);
> +
> +               for (i =3D 0; i < nvec_aligned; i++) {
>                         irqd =3D irq_domain_get_irq_data(domain, desc->ir=
q + i);
>                         if (irqd && irqd_is_activated(irqd))
>                                 irq_domain_deactivate_irq(irqd);
>                 }
>
> -               irq_domain_free_irqs(desc->irq, desc->nvec_used);
> +               irq_domain_free_irqs(desc->irq, nvec_aligned);
>                 if (info->flags & MSI_FLAG_DEV_SYSFS)
>                         msi_sysfs_remove_desc(dev, desc);
>                 desc->irq =3D 0;

2026=EB=85=84 12=EC=9B=94 3=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 8:25, T=
homas Gleixner <tglx@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Tue, Dec 01 2026 at 19:43, Han wrote:
> > On Mon, Nov 30 2026, Thomas Gleixner wrote:
> > The KASAN slab-out-of-bounds read still triggers with the Nov 8 patch.
> > The Nov 8 patch does not touch msi_alloc_desc(). That function still
> > copies only nvec entries into desc->affinity (mainline
> > kernel/irq/msi.c:87):
>
> Indeed.
>
> > With the Nov 8 patch applied, __msi_domain_alloc_irqs() computes
> > nvec_aligned and passes it to __irq_domain_alloc_irqs() together with
> > desc->affinity:
> >
> >   unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nvec_used);
> >   virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned,
> >
> > The affinity array built by irq_create_affinity_masks() now has
> > roundup_pow_of_two(nvec) entries, but desc->affinity holds only nvec
> > entries, and the allocation reads nvec_aligned entries from that copy.
>
> Bah. Missed that detail.
>
> > A fix against mainline msi_alloc_desc() (the Nov 8 patch does not touch
> > this function, so it applies on top):
> >
> > This makes desc->affinity hold roundup_pow_of_two(nvec) entries,
> > matching what irq_create_affinity_masks() allocates for PCI/MSI with
> > the Nov 8 patch. It reads roundup_pow_of_two(nvec) entries from the
> > caller's array, so it relies on the caller passing an array of that
> > size - which the Nov 8 patch does for PCI/MSI.
>
> That's correct.
>
> > With the Nov 8 patch, the MSI core asks the parent domain for the
> > rounded-up count rather than the requested count. GICv2m reserves
> > exactly the count it is asked for, so a Multi-MSI device whose vector
> > count is not a power of two occupies more SPIs than before - 8 instead
> > of 5 for a device that requests 5. I don't know whether this will turn
> > into a real issue.
>
> That's intentional because there have been issues with quite some
> controllers which require the allocation to be power of two and then
> fall over the free() path freeing them one by one. If the core code
> enforces power of two then all the related workarounds can go away and
> new drivers won't need them.
>
> I agree that this prevents the underlying interrupt chip driver to
> squeeze some other bits into the unused areas.
>
> Your example: GICv2m has 987 vectors available for MSI, so you need a
> boat load of devices to even get near the limit. I seriously doubt that
> any of these gicv2m equipped systems have a chance to hit that.
>
> On vector space constraint platforms like x86 that's a non-issue because
> native unremapped mode does not support multi-MSI and in remapped mode
> the non-requested interrupts are not using a vector because the
> allocation only affects the remap table for that device and that has to
> be sized to the maximum number of MSI vectors the device advertises,
> which is always power of two. The actual CPU vectors which are mapped
> into the redirection tables are only allocated for requested interrupts,
> non-requested interrupts use the catch all spurious vector.
>
> So yes, in theory this might cause a problem on some obscure platform,
> but I prefer that risk over the ever growing warts which are required in
> MSI domain implementations to work around that multi-MSI insanity.
>
> > The patch also runs the per-interrupt setup loop over the rounded-up
> > count, so the interrupts the rounding adds - the ones the driver did no=
t
> > request - are activated at allocation time alongside the requested ones=
.
> > For a device that requests 5 vectors, 8 interrupts are activated instea=
d
> > of 5. I don't know whether this can become an issue with any real
> > hardware combination.
>
> The interrupts are disabled and not requested. So unless the device
> raises one of them nothing happens. In fact it's better that way because
> the device MSI enablement is always power of two independed of the
> number of vectors in use.
>
> So if only 3 vectors are required and the device raises the 4th due to
> malfunction the vector will hit a completely unrelated interrupt. If it
> hits an unused vector above the requested MSI ones, then this has zero
> side effects.
>
> > Another way to pad the affinity array: instead of adding a totvecs
> > argument to irq_create_affinity_masks() and updating all its callers,
> > let msi_alloc_desc() handle the padding itself - allocate
> > roundup_pow_of_two(nvec) entries, copy the nvec entries from the
> > caller, and fill the remainder with the default affinity.
> > irq_create_affinity_masks() keeps its current signature, and
> > drivers/base/platform.c, drivers/pci/msi/api.c, drivers/pci/msi/msi.c,
> > include/linux/interrupt.h and kernel/irq/affinity.c stay as in
> > mainline.
>
> TBH, that's a hack.
>
> We don't care whether we have to update a few call sites. We do that
> every day.
>
> What we care about is the overall design and correctness. As I said
> above and what the brcmstb driver which started this whole conversation
> got wrong has been papered over in other places as well.
>
> Updated patch with your fix for msi_alloc_desc() folded in is below.
>
> Thanks,
>
>         tglx
> ---
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -421,7 +421,7 @@ int devm_platform_get_irqs_affinity(stru
>                 ptr->irq[i] =3D irq;
>         }
>
> -       desc =3D irq_create_affinity_masks(nvec, affd);
> +       desc =3D irq_create_affinity_masks(nvec, nvec, affd);
>         if (!desc) {
>                 ret =3D -ENOMEM;
>                 goto err_free_devres;
> --- a/drivers/pci/msi/api.c
> +++ b/drivers/pci/msi/api.c
> @@ -286,7 +286,7 @@ int pci_alloc_irq_vectors_affinity(struc
>                          * for the single interrupt case.
>                          */
>                         if (affd)
> -                               irq_create_affinity_masks(1, affd);
> +                               irq_create_affinity_masks(1, 1, affd);
>                         pci_intx(dev, 1);
>                         return 1;
>                 }
> --- a/drivers/pci/msi/msi.c
> +++ b/drivers/pci/msi/msi.c
> @@ -414,8 +414,14 @@ static int msi_capability_init(struct pc
>          */
>         pci_msi_set_enable(dev, 0);
>
> +       /*
> +        * Make sure a MULTI-MSI allocation is power of two even if the
> +        * requested number of vectors (@nvec) is not.
> +        */
> +       unsigned int nvec_aligned =3D roundup_pow_of_two(nvec);
> +
>         struct irq_affinity_desc *masks __free(kfree) =3D
> -               affd ? irq_create_affinity_masks(nvec, affd) : NULL;
> +               affd ? irq_create_affinity_masks(nvec, nvec_aligned, affd=
) : NULL;
>
>         guard(msi_descs_lock)(&dev->dev);
>         return __msi_capability_init(dev, nvec, masks);
> @@ -704,7 +710,7 @@ static int msix_setup_interrupts(struct
>                                  int nvec, struct irq_affinity *affd)
>  {
>         struct irq_affinity_desc *masks __free(kfree) =3D
> -               affd ? irq_create_affinity_masks(nvec, affd) : NULL;
> +               affd ? irq_create_affinity_masks(nvec, nvec, affd) : NULL=
;
>
>         guard(msi_descs_lock)(&dev->dev);
>         return __msix_setup_interrupts(dev, entries, nvec, masks);
> --- a/include/linux/interrupt.h
> +++ b/include/linux/interrupt.h
> @@ -370,7 +370,7 @@ extern int
>  irq_set_affinity_notifier(unsigned int irq, struct irq_affinity_notify *=
notify);
>
>  struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvec, struct irq_affinity *affd);
> +irq_create_affinity_masks(unsigned int nvec, unsigned int totvec, struct=
 irq_affinity *affd);
>
>  unsigned int irq_calc_affinity_vectors(unsigned int minvec, unsigned int=
 maxvec,
>                                        const struct irq_affinity *affd);
> @@ -425,7 +425,7 @@ irq_set_affinity_notifier(unsigned int i
>  }
>
>  static inline struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvec, struct irq_affinity *affd)
> +irq_create_affinity_masks(unsigned int nvec, unsigned int totvec, struct=
 irq_affinity *affd)
>  {
>         return NULL;
>  }
> --- a/kernel/irq/affinity.c
> +++ b/kernel/irq/affinity.c
> @@ -17,13 +17,17 @@ static void default_calc_sets(struct irq
>
>  /**
>   * irq_create_affinity_masks - Create affinity masks for multiqueue spre=
ading
> - * @nvecs:     The total number of vectors
> + * @nvecs:     The number of active vectors for which affinity spreading=
 is required
> + * @totvecs:   The total number of required descriptors to handle the ov=
er
> + *             allocation for PCI/MSI which requires power of two even i=
f @nvec is
> + *             not power of two. The extra descriptors are filled with d=
efault
> + *             affinity and not relevant for the spreading calcuations.
>   * @affd:      Description of the affinity requirements
>   *
>   * Returns the irq_affinity_desc pointer or NULL if allocation failed.
>   */
>  struct irq_affinity_desc *
> -irq_create_affinity_masks(unsigned int nvecs, struct irq_affinity *affd)
> +irq_create_affinity_masks(unsigned int nvecs, unsigned int totvecs, stru=
ct irq_affinity *affd)
>  {
>         unsigned int affvecs, curvec, usedvecs, i;
>         struct irq_affinity_desc *masks =3D NULL;
> @@ -56,7 +60,7 @@ irq_create_affinity_masks(unsigned int n
>         if (!affvecs)
>                 return NULL;
>
> -       masks =3D kzalloc_objs(*masks, nvecs);
> +       masks =3D kzalloc_objs(*masks, totvecs);
>         if (!masks)
>                 return NULL;
>
> @@ -90,7 +94,7 @@ irq_create_affinity_masks(unsigned int n
>                 curvec =3D affd->pre_vectors + affvecs;
>         else
>                 curvec =3D affd->pre_vectors + usedvecs;
> -       for (; curvec < nvecs; curvec++)
> +       for (; curvec < totvecs; curvec++)
>                 cpumask_copy(&masks[curvec].mask, irq_default_affinity);
>
>         /* Mark the managed interrupts */
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -1611,6 +1611,13 @@ static void irq_domain_free_irqs_hierarc
>         if (!domain->ops->free)
>                 return;
>
> +       /* MSI domains are capable of bulk free. */
> +       if (domain->flags & (IRQ_DOMAIN_FLAG_MSI_DEVICE | IRQ_DOMAIN_FLAG=
_MSI_PARENT)) {
> +               if (irq_domain_get_irq_data(domain, irq_base))
> +                       domain->ops->free(domain, irq_base, nr_irqs);
> +               return;
> +       }
> +
>         for (i =3D 0; i < nr_irqs; i++) {
>                 if (irq_domain_get_irq_data(domain, irq_base + i))
>                         domain->ops->free(domain, irq_base + i, 1);
> --- a/kernel/irq/msi.c
> +++ b/kernel/irq/msi.c
> @@ -150,11 +150,13 @@ static int msi_insert_desc(struct device
>  int msi_domain_insert_msi_desc(struct device *dev, unsigned int domid,
>                                struct msi_desc *init_desc)
>  {
> -       struct msi_desc *desc;
> -
>         lockdep_assert_held(&dev->msi.data->mutex);
>
> -       desc =3D msi_alloc_desc(dev, init_desc->nvec_used, init_desc->aff=
inity);
> +       /* Make sure a MULTI-MSI allocation is power of two */
> +       unsigned int nvec_aligned =3D roundup_pow_of_two(init_desc->nvec_=
used);
> +
> +       struct msi_desc *desc =3D msi_alloc_desc(dev, nvec_aligned, init_=
desc->affinity);
> +
>         if (!desc)
>                 return -ENOMEM;
>
> @@ -1333,20 +1335,28 @@ static int __msi_domain_alloc_irqs(struc
>
>                 ops->set_desc(&arg, desc);
>
> -               virq =3D __irq_domain_alloc_irqs(domain, -1, desc->nvec_u=
sed,
> +               /* Make sure a MULTI-MSI allocation is power of two */
> +               unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nv=
ec_used);
> +
> +               virq =3D __irq_domain_alloc_irqs(domain, -1, nvec_aligned=
,
>                                                dev_to_node(dev), &arg, fa=
lse,
>                                                desc->affinity);
>                 if (virq < 0)
>                         return msi_handle_pci_fail(domain, desc, allocate=
d);
>
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               for (i =3D 0; i < nvec_aligned; i++) {
>                         irq_set_msi_desc_off(virq, i, desc);
>                         irq_debugfs_copy_devname(virq + i, dev);
>                         ret =3D msi_init_virq(domain, virq + i, vflags);
>                         if (ret)
>                                 return ret;
>                 }
> +
>                 if (info->flags & MSI_FLAG_DEV_SYSFS) {
> +                       /*
> +                        * This only exposes desc->nvec_used and ignores =
the
> +                        * overallocated MULTI-MSI ones.
> +                        */
>                         ret =3D msi_sysfs_populate_desc(dev, desc);
>                         if (ret)
>                                 return ret;
> @@ -1610,13 +1620,15 @@ static void __msi_domain_free_irqs(struc
>                         continue;
>
>                 /* Make sure all interrupts are deactivated */
> -               for (i =3D 0; i < desc->nvec_used; i++) {
> +               unsigned int nvec_aligned =3D roundup_pow_of_two(desc->nv=
ec_used);
> +
> +               for (i =3D 0; i < nvec_aligned; i++) {
>                         irqd =3D irq_domain_get_irq_data(domain, desc->ir=
q + i);
>                         if (irqd && irqd_is_activated(irqd))
>                                 irq_domain_deactivate_irq(irqd);
>                 }
>
> -               irq_domain_free_irqs(desc->irq, desc->nvec_used);
> +               irq_domain_free_irqs(desc->irq, nvec_aligned);
>                 if (info->flags & MSI_FLAG_DEV_SYSFS)
>                         msi_sysfs_remove_desc(dev, desc);
>                 desc->irq =3D 0;

