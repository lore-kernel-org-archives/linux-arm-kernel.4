Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664FE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 20:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ebTNEErD;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=irvv5K0n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=; b=ebTNEErDbQ8YVc
	hquh8wSvsnEzQlZlymjPYvyc4NKhjRB5fADnAq0qqOUrAF4NwJThD2+pxyDxfAZyzPKNJtjqhC8CC
	WE9t+aYvW4jUY3l9X5ZyyET7j+YAOilN4sz5CcovGPgO73XSFNaskBHLiY2ct2+lxEBKjHvltkrs0
	AJ9ZQ7KaeeQKLpMg2oistrDDmmvVXOVuMAWr51ZaLRdpdFFz7HsNXT1BW4HMP4ZwBuBjzWs4lQFtz
	zPTwGJQtOw92doZR02Xogq5btboaFHvkwJI6bte8fPw0zmR7JFyu48GpdVkpknyWhQ2DJXEca8DZy
	Ak3Y8RQH2El/TDDD4BZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkTB-00000009DNh-3mxg;
	Mon, 21 Dec 2026 20:58:57 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkT9-00000009DNM-1lXh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 20:58:56 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-86288992de5so109752a34.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 12:58:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797886733; cv=none;
        d=google.com; s=arc-20260327;
        b=drScNsXr36V0a0nUNYF8Z0OE0lmO7w/pThIv+g3hyt6CWFHA6UOTXoyA0umlo0sdzQ
         nLCQ3E6FgE8yXf6n9ED9ltSvQm67MNArCWA06mDsyB8qVz5Ks8haHiy+EV06wUpBgBu8
         XambEj31MIKAzMPHcYwzbrNe9FRz4XiZKTYLltpyPoM2v9tw2nbWMF4zqtgnlZ8CczE3
         pTxVzere9rE1SIlgCwKdMVH7Tnl1q4VwgbHONXrULQy94G+PQIPM8Xdd8qkKPcq1THT+
         A+RPiz2WXpxheFvfifX1sUgT/lwUXaQyEDWdh/7Ki+eOJhUw6go954IRvZ3zkASOlCsJ
         p2VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        fh=D4YJd0w2du+aYiavEIbXcWQHn/GWmyvzIPNcuLyVv2E=;
        b=ZJF6LbKS/UhvX9DY5N+2TGh+8mgMVWLRayUzO70l4CrQEpBu8+BNfHhJM5b33PsRzk
         m2MWHKLWdtYN/7Ss1M747yC3xF/9TEDsMmwWhyAycRm6b5mUVZQw0iMzNEcfClbf4OgO
         C3xk2OsFp/BTOVUFSVTCnFB5sPQn4SCE26l3cKD6gbGAq/pd7UFaKAMRWUzMT8/Dd0EJ
         FH2xMPLPwzQI+VsvkzgAYTOMobs/rGo+T5sd6SFUfkbOo8EVf07a6OuoifQVs8eiFVs/
         zqIhgus5fMOyfXAPSlc5yyr/ykWPSGqDTVSYsBZjQaxhXAVzPsl6ydHFtWgTDzj0aas0
         kRzQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797886733; x=1798491533; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        b=irvv5K0nSvv7lniHjrbZM5rz3PptDJIRk+Khq9nIwcMxvaO0p5Q/eMgq9QPf3o0cpd
         8R8lvZGcDaxy/SoetOnNl+cWxTO/FqFbwNFbyFHRf0wkYmTV25o60XIj1LVV536sEGss
         sCuahceXsooF/0ag2xGgTAJ5t6amILDdGno0w/u0Qh6Bbw6GEEt1MKemuqYTBCFzOBW8
         nukCZYr+EoPykUBDqoYK53rsNY7/eJX+etTnDuQp+n373ZSwBvpTfJ/Gb4JMgirKI7Lm
         egRGzJNylu2bfYsBmLIWa8Mr0kox+TowBWJo/bV4J0VzqHVG2BdYWAN9CMgOjNOtKIvC
         73tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886733; x=1798491533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        b=EsxYEmafZQiCp66gfNyIli+NKb4HyC3qq4lXineBqAPzJ6BDtSHB6QlLuqfSyE7NcH
         5tg1LsFCoOnCv7Q4Fadx2gAM4TRf5vV6MZcMZQOdJ2jPLHQeFUp6H6FA9ywhR5SjC35F
         WyeS3pj0+edCOPPBgOqZfXtp44fjdsHgoTn46/1h/33uj/IzxEF/scGp8CJVoxlIbSFG
         4HpDxIRfG+YaiILvawkZw4arpxhqtRE989lpp4BZ3SsrKX1vA7Z0CBVlpC2nxPdBOWTh
         UApX35rxFzLiIlAfJYoxUT0G7clS/aXdo6HUtkLYJ6Mr2EQeJ5EBPsN9vD5pFir2zkxZ
         fInQ==
X-Forwarded-Encrypted: i=1; AL+hErEyT5dLrQopCt4p2ZiNY9WvnqF9jPMGn1/95Qw1V4jr24c/Gv65xaZyUqvD7Qs7GBfFN0GBm2n/B9l5agjIFbk0@lists.infradead.org
X-Gm-Message-State: AB4q+uGJ2aUs0Y4ZVr2VTPp/2QaLSD+O4KWglsYNdnVPg+BGqnwRZJ9R
	VQM8whDBnwX/W+ulJUuF303Jq2rRYHs+24MmJSNfW6yXUH9E4ZyTbgfYSWWYyO6wrRdPgqlZhLd
	jnE3md1rwJhxtJ09aqcisVaVd9dp6bwBeDRSj4kE6
X-Gm-Gg: AZFdTZdKUL2O4JgLF8NDrySs2D9pKGf188cRou44W6z+8x9PyM0y4IxuHSB/migra4a
	twU+CG2zVVj/Srr9OFpGZAX6MPAZI5bLfRhl6S72nV09Swc6vUbbrS4tW/Oi6xRLjnhZNk095O8
	cTxObhVv/Gog8g5V/RPWO7+eInSBzBjk4WH/aOKY5gHDQ1wyg6JwghCjrFmIjeaFSLZ9kIazBJz
	C7XTur6sZyJ4BsIDCLNPjJJKzAQMl3HiR8ThIVw2+asx4YnZGDkHOinaZ0j09idAKhy9keUsYL2
	jvsUk5I/gRgPd6DKq8vbmOcV2KVtBSmO+8wxowRO04/9DwCmLr/rrVHTfS9gw6elM1E0vGvfh8N
	qw81J2ENypHiKuhUeErURcBNWH47yYvfjn7DatYXPZjiW20OvSQSRxmFJvbSjWKFb33ANGkiUh2
	lC/MlICJyY+Z6/o2v+snTXPegkXIZgSM/xJ19u
X-Received: by 2002:a05:6830:84a2:b0:864:4cf7:f4f2 with SMTP id
 46e09a7af769-8667b50c24cmr886014a34.25.1797886732873; Mon, 21 Dec 2026
 12:58:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com> <20261216182337.2106581-2-mrungta@google.com>
 <86zeu4tfge.wl-maz@kernel.org>
In-Reply-To: <86zeu4tfge.wl-maz@kernel.org>
From: Mayank Rungta <mrungta@google.com>
Date: Mon, 21 Dec 2026 12:58:40 -0800
X-Gm-Features: Aa3M54q7tikr8BFNok73_uBYuRYjMXHcb09w59Vw64FuFltGcvSqtscFMUyoROw
Message-ID: <CABz7rdDUE1GXB3BhH44VuZwSC_RGBPOC=-u75hjJYj_yMyYN2g@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] irqchip/gic-v3: Make NMI EOI safe against
 concurrent affinity updates
To: Marc Zyngier <maz@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_125855_474342_56F447D2 
X-CRM114-Status: GOOD (  23.18  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 1:38=E2=80=AFAM Marc Zyngier <maz@kernel.org> wrote=
:
> [...]
> > @@ -660,13 +660,17 @@ static bool gic_arm64_erratum_2941627_needed(stru=
ct irq_data *d)
> >       range =3D get_intid_range(d);
> >
> >       /*
> > -      * The workaround is needed if the IRQ is an SPI and
> > -      * the target cpu is different from the one we are
> > -      * executing on.
> > +      * The workaround is needed if the IRQ is an SPI and the target C=
PU is
> > +      * different from the one we are executing on. Because handle_fas=
teoi_nmi()
> > +      * invokes EOI without desc->lock, a migratable (non-per-CPU) SPI=
 NMI can
> > +      * race with gic_set_affinity(); always apply the workaround in t=
hat case
> > +      * to avoid reading effective_affinity locklessly (IRQD_PER_CPU i=
s
> > +      * immutable while active).
> >        */
> >       return (range =3D=3D SPI_RANGE || range =3D=3D ESPI_RANGE) &&
> > -             !cpumask_test_cpu(raw_smp_processor_id(),
> > -                               irq_data_get_effective_affinity_mask(d)=
);
> > +             ((in_nmi() && !data_race(irqd_is_per_cpu(d))) ||
> > +              !cpumask_test_cpu(raw_smp_processor_id(),
> > +                                irq_data_get_effective_affinity_mask(d=
)));
>
> I don't really see what the irqd_is_per_cpu() check buys us. NMIs are
> rare and few, SPI NMIs are almost non-existent, and those that would
> eventually be global are a count of exactly *one*.
>
> Please keep things simple.
>

Makes sense. I will drop the irqd_is_per_cpu() check and simplify this
to just in_nmi() in v6.

> >  }
> >
> >  static void gic_eoi_irq(struct irq_data *d)
> > @@ -688,10 +692,12 @@ static void gic_eoi_irq(struct irq_data *d)
> >  static void gic_eoimode1_eoi_irq(struct irq_data *d)
> >  {
> >       /*
> > -      * No need to deactivate an LPI, or an interrupt that
> > -      * is getting forwarded to a vcpu.
> > +      * No need to deactivate an LPI, or an interrupt that is getting
> > +      * forwarded to a vcpu. Use data_race() because handle_fasteoi_nm=
i()
> > +      * runs EOI without desc->lock while sibling state bits may updat=
e
> > +      * concurrently (e.g. during affinity migration).
> >        */
> > -     if (irqd_to_hwirq(d) >=3D 8192 || irqd_is_forwarded_to_vcpu(d))
> > +     if (irqd_to_hwirq(d) >=3D 8192 || data_race(irqd_is_forwarded_to_=
vcpu(d)))
> >               return;
>
> As I said above, I don't think this belongs here. Either the helpers
> are always safe and the annotation belongs to the helper, or this
> isn't safe at all.
>

Understood. I will drop the data_race() annotations from irq-gic-v3.c
and leave gic_eoimode1_eoi_irq() untouched. I'll defer to Thomas on
whether the helper in include/linux/irq.h should be annotated.

Thanks,
Mayank

