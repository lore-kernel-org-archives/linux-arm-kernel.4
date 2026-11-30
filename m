Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243B0606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FNVZpF/7;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JevkI6Gq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=; b=FNVZpF/7l0gx54
	RHUGiwn+KRexxtb5dFw+hhhRx3rGO4Xy4SC/e6WpAFvy3x0mG0Iy1lXYieBUu5SbvtbM7Puwq//Gc
	F/RKrtD/ZhbrO5R9TwOkNRrLwfd1Qoe//jQqmGq0ITjlNGajUf/5TJ2VWJhcljGw+oAlcgVieK5kJ
	/9/+8gYtjR+zkFI1GjhCZv0vF4FikPfQfuXKcsrWcYrFJcCzJbi12guxJ8oezJFR0rXHdSOXxoIqa
	FAzOkwNc3CyEP/qmfFElR4nyETv8LvkayPQYqQmJgjc6G8ZMNudTCFlHhorYuJS5SYTAJ6wlrL9/p
	Q0CknMuEFqKSm7m/ltag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY84W-00000005o5M-2c19;
	Mon, 30 Nov 2026 20:34:00 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY84U-00000005o4M-1nVU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:33:59 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c4395d31228so1897268966b.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 12:33:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070835; cv=none;
        d=google.com; s=arc-20260327;
        b=VYdvOinhDReT+8/M6JI0iuAbtD/l9Esskt8JerfUuxAArewVJFJCnKWQUua1NXQiQT
         Klq6kUbY4jMhSZz2UIZFYMbbssGTzetq6J0fFQ4YAOHeesUb1cyNnKE0O+Qp0PdAHMtM
         ZcLuHyX7bBsZYuSppzYMiyZrjFVqHcBEk/DOtKTR2BWxm+ecruXMKeUmX8hRUZhx5IVL
         yz1MMsOZts/Zw1xgGspVHNhuLFbg/hOcEJd1njr0lTdgdm3mM413IV8dUntUv6orAOR9
         JKjuDpuDdQ104JmETKMS2IUK+NtBjfeYGFGL8qsZbgPTbn4YpD23ceyEI5ehIfJ7XQxP
         U9TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        fh=ZQKX5M70XQRA5AnZa16wwRFOOVxOFKrdxJBBA3dUoFA=;
        b=DPC4dZ7X0VnP+/91JR6fjofyIoKNF3GMkpkLMW3pQvYOg+7iZYOl/cBiSXH0pRyKcc
         9f8x8uDOKkZ/2dxVb+bgYlXmf3YRw1gMWMrvSCPwqG5pxs1V9T1uFH9KqBZuJQDqpvTi
         +80RuAvmoZchxUqhDnzSWgw7gYLU55dws15Zgnn5sC3XjaTTLQIXwGD0nAV3QdPJflJd
         Xz8XvO9IQh99qwjj505jSihYbT3cgFY56nt8JGj0djG9CWlP73OnIJY5rkQ/YgHxiNHP
         Phe4u2oHoqDngxrYPN8zj+F+HmJiJHBcEmrFTrZpZE6h45HxqTGkeCjdMz1S4VVpnIki
         NeYg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796070835; x=1796675635; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        b=JevkI6Gqotjtxcu72ozWwzz8MD3E6nIz3D5UqytarkvPkQicIISoythi5ZtJ7glIzT
         PV89yqXWHg63Ao9EGnyQI8im221uPs5jkXs+pDQnbYV4DsBHwqzjZBuJuyUOF+YVLgjO
         YSxZY0s36TtHfSL7kr8GiGLmRceWiSs2cE2QG8RGrt0Z8fmmW215s+ghjJ2WqaRvLdBB
         /0t1sawhpeDkYOeFfu2JmNNFG0hhQVdFqc6cRokA2S+OA6c6vT50cH5KI6JligckM8pJ
         UjjOdwJTyYOVYii8fWeoasX0Kab2utIEcsPPx1PPKGhu4fEM4+gVU2PPIlHf70HbPdCa
         tKVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070835; x=1796675635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsAva94wJvL3j5qqBJgzmiQ/qim48uVaDMO2a1USYmI=;
        b=KQuedVHpIkqmQy4aKiBxDgBFYMGpJ7ZFUttrvJu7svqvQ2RzPTG0n0A1kWrnjHpUxK
         UiHfAs4OTyLCR20udaUa5IC5WOf6wSboU28YDa/AaM5tge8UIojiqRVS/9GfgNYp0Kqb
         hVapYVucK97Uiac3MxRiEM5cCZmS7p37U2WJHRtrm9jJ2G/MSWj1tCczEdRL2oYWUe+u
         v2Fl1WGl2oOkNwA4yxv8+f2OnIpXnP52C+KzfOfnOIyifpeykXUvaY1CkEVEIITDtslV
         M5+yLAeGjiXTgUshwtIOue3Fbi8dRt5dWrYs0mwoqBqsPGCGbCW2RhZZiqVqdyZprgq6
         uI1A==
X-Forwarded-Encrypted: i=1; AL+hErFjRVMgX2JlcT2JLhqCd2W9+4Utl+LLJoInZg9yN7EAKgVa6fcwPUN/WHHsPThuZWmUYs9o6GULM81KcTXjGyTd@lists.infradead.org
X-Gm-Message-State: APuU4Z8WGI5WgQ07oCs60c8EaIfNELJCOt8qTiI/PBhkwyJtHXOzE3EL
	V2SmkkEhfWbYRRkPDYF40xGxshTxjnXP2zpThedrNKp/BoVC2Mii9Nj8rfK3Oa1ymmOMIFkBZSV
	81xvbEMa7Is9r4VVcqBof6Lp1kQpWtvc/QLKmr2B4
X-Gm-Gg: AZFdTZcKeioMAK3TR91zYo+/G6+JkLxuwGFA4UErUZhdnJdIy9DCc6HYH+vZhJWsdGc
	ZaO7dSEgqlx7xl/YUs3gE9INIlrEPXD2NPnFCpp1xWsUH/n/M1djwDvwyqfL647vDnPljwYF3sf
	0DB0TZyjLAiAP6hA5qwHAgmUtOpxurfcBHQIfEtwzdkGBEYmfZ45irYpJO6h+KOrqe5KiDBHavA
	CIrpJaxMfUBxhTr0vMd5UkX/ItFzlIbiTBEPywz9oLTkjFmeoGy8jUbcBK5fobRlP1vdHNt+lNz
	GV2Dyooln2rjgi3E47L0gBVFDQ9cHkZmFR3q6Rq0UR5/ml/QNbyXnXE2HYl0pUHeX+32v9ZsDWs
	XXcs5LdTpRSZpvMRYixz7cdYczWPiZ+5Lnxd5sIipXW3T9nDNtBkBT5iRfnZFzDNbe7b6//MQdF
	2y9Lkq9iQD69A+6zzxxY7r9yfoDtWqHsLCY9Uw/EF+jpCcTaCRx0ebbwcRFogZwT4wYWJyvydUU
	KoiPb+7
X-Received: by 2002:a17:906:b091:b0:c51:24a7:deb7 with SMTP id
 a640c23a62f3a-c513a39f14bmr2128079566b.3.1796070834498; Mon, 30 Nov 2026
 12:33:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122184453.2668189-1-jthoughton@google.com>
 <20261122184453.2668189-9-jthoughton@google.com> <9487E341-5F59-4245-BE0E-EFDD413E45D2@linux.dev>
 <CADrL8HXPKfUhRaVhVyV6CPoQ2apZx1FCpyqyPMr=p=Q_kF3HBA@mail.gmail.com>
 <0EFB24F3-D3F2-4B28-9684-68CCCC1E80B8@linux.dev> <CADrL8HXM6Or4_7LM+D0XP9++4eENFt0J4ssShuXQxcmX8mAkoA@mail.gmail.com>
 <84A17A08-7A1B-4057-9BBB-BE9959A3B74D@linux.dev>
In-Reply-To: <84A17A08-7A1B-4057-9BBB-BE9959A3B74D@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Mon, 30 Nov 2026 15:33:16 -0500
X-Gm-Features: Aa3M54pvzFkesr-mSb6hdakn3nFoQs7ZyVylBHfiBsnBu8EfDe930WhKIHBkXCY
Message-ID: <CADrL8HUuZ_nGmpSQtyLCUr-=b6cfez_SQhXmeqfo3Q82-fwsmA@mail.gmail.com>
Subject: Re: [PATCH v3 08/19] hugetlb_vmemmap: Expose whether HVO is enabled
 to architecture code
To: Muchun Song <muchun.song@linux.dev>
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_123358_513617_B9248FD2 
X-CRM114-Status: GOOD (  38.86  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 8:24=E2=80=AFPM Muchun Song <muchun.song@linux.dev>=
 wrote:
>
>
>
> > On Nov 26, 2026, at 00:26, James Houghton <jthoughton@google.com> wrote=
:
> >
> > On Wed, Nov 25, 2026 at 6:24=E2=80=AFAM Muchun Song <muchun.song@linux.=
dev> wrote:
> >>
> >> I checked the command-line parsing paths, and having more than one
> >> handler observe the same command-line option is supported. In
> >> particular, it is not restricted to handlers of different types.
> >>
> >> do_early_param() walks the entire .init.setup table and invokes every
> >> matching early_param() entry; it does not stop after the first match.
> >> There are several existing examples:
> >>
> >> - "kfence.sample_interval=3D" is parsed early by the arm64 and powerpc
> >>  MM code and is parsed again by the generic KFENCE module_param_cb().
> >>
> >> - "pci=3D" is registered with early_param() in both
> >>  arch/x86/kernel/acpi/boot.c and drivers/pci/pci.c.
> >>
> >> - "console=3D" is handled by an early_param() in
> >>  drivers/tty/serial/earlycon.c and by __setup() in
> >>  kernel/printk/printk.c.
> >>
> >> I agree that duplicate parsing should be used carefully, but these
> >> handlers would not be competing to own the same state. The generic HVO
> >> code does not need to expose its internal policy state solely for arm6=
4
> >> capability detection. Arm64 only needs a local snapshot of whether HVO
> >> was requested at boot in order to decide whether the BBM-through-AF CP=
U
> >> capability is needed.
> >
> > How HVO is requested could change in the future, right? Like if a new
> > command line option is added, for example. I (strongly) feel like it's
>
> I don't think so. The command line is part of the user interface, and it
> doesn't change over time. Ever since HVO was introduced five years ago,
> it has remained unchanged.
>
> > better to provide arm64 a way to properly determine if HVO has been
> > requested, rather than parsing the "hugetlb_free_vmemmap" option
> > itself and trying to keep mm and arm64's parsing logic in sync. Even
>
> Sync? They don't need to sync with each other. For ARM64, it only needs
> to know one thing: whether HVO was enabled by the user at system startup.
> And the only way for the user to enable it is via the command line, which
> cannot change along with the code. Command line is the only source of tru=
th.
>
> > today, although the parsing logic is simple, duplicating is really not
> > ideal.
> >
> > I feel like Will and Catalin will be opposed to having
> > `early_param(hugetlb_free_vmemmap)` in arm64 code, too.
>
> If that's really the case, how do they view "kfence.sample_interval"?

I'm not sure. :/

>
> >
> > Also, doing it this way, if an invalid value is set, we would see
> > "Malformed early option" twice instead of just once.
>
> Yeah, but it is not a common situation, nor is it a major issue.
>
> >
> > So let's just add that helper to expose whether or not HVO was
> > requested; I don't see anything wrong with that. Do you agree with
> > that?
>
> I'm not convinced we need a separate helper for this. A helper typically
> reflects runtime state, whereas arm64 only cares about the initial
> boot-time configuration. That is literally what the command line is for=
=E2=80=94it
> already acts as that source of truth, just requiring a simple parse.

Okay, I'll post v4 (tomorrow?) with the duplicate command line parsing
unless someone tells me otherwise. Again, I suspect Catalin's and
Will's preference will be the approach I have now in this v3.

