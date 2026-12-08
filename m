Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24522606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sRzqcvSu;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C5fZ6j95
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=; b=sRzqcvSuhVrhW9
	vI1sVvU2rarDDiAyDJOApw1Q3JCYLC4OOZKozOOyMdUctrZoKXeiEfvjkhz8IBuLWirEBvqeB1aBf
	Ti5a2qr2wjj7Yr70E40n56xj5GcwSXu3wIVGN0jNvm86tKcG22ECAS4ze6DDeMaaN5RHdE2sfWhY1
	ys7EHJ9UNrL38U/DSdKNLBVt7L6Rd95Ds/Ef9FhQAi5qUm/KB+cjfLjp9+1MQoi6Ffw7I5Kh6bpI4
	kRgrRufvaXqP00kfDfEZpfnPfwUcXp7OTLhqTH7ZpTLJsmiI4tam49JbbxC15be+y76QS7zz+XioK
	a3VARDsaQbU9ZwZMeS2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Uj-0000000AE34-2vv1;
	Tue, 08 Dec 2026 20:09:01 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Ug-0000000AE2B-3BWY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:09:00 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so218720a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 12:08:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760535; cv=none;
        d=google.com; s=arc-20260327;
        b=fLlCfT8rm6LuxUWU54xAnoBhfuqFdgKhMmKAjENK/nuO4qhiAEqK5m6vaROaWlvwN0
         QOVPFFHKjdcmHWrmYJjgQAJoLxCDBWqht/C7ys81OgcNLlFGO8NdpgJnguRPO3synwv3
         EzQrXxZz1GeU+FFXPrHh0cU5FW+cPGUkp0H7mRZnXBjYW7e9bE29YKdLZygNlTYL2bSd
         pF6vmS96NCm5H/E3CHySQ5JCQaeH9xTK8mJ1+dFw4AkPCcKvlnhd4hQ05PziufbJydRI
         qAI8eN9vBGc8bT0i1j4HVJTT80U2v/xwQKjtCAuIUoR6JBT4FDOsvurYHmhDXsF59TCE
         1AaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        fh=CpsSCwEMU1Nu6cKPljrnAy5hz9UeB39tIoZQwZWxG1U=;
        b=oT3wE6jI4qHfoGrRfeE44jz64nll5rB51CLdIXJPd035RCw5hqbXBixa3Mne0gx3MU
         weAJcYtDrnyTIb7o5okzjFh5w2xfB8z0UhnHIAgVXmzhpEW2oIkAZQNFL1Eak1laJZ4C
         BCgBqkHOoqWH7N65NjjxznISa0lkEMnSmnMegDxpWuRmCpSKJR97NNKJNyAF2MbR4rVO
         qGBzXaOMOT9lytAtjsndnwJvURs19k3lcF6uayaQF/YtoQ67iT9X4XXHue77+/W/fyg6
         ZQa51hHsPbBFBYeQjYHiOfsJ/NqxDRrGZplUlD4XH2NVTWF+XhqsBAw9dzDbD6o4SYi5
         hEgw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760535; x=1797365335; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        b=C5fZ6j95ElnbdrKdGpiGc/hxhnM2F/CxkBqhlthRm1FFpyo+hqqnAJ3USgPZeuatA+
         qa4UZ5N0prl0gNEIbHqhhKnFGxBVlhNrP2xMU8q01PGoobRoIcsNV+QxRghkyxAw/LUc
         TaXscGUZkFRQTJyjK1WIaS07Ex3wkcabpnU50sjUHGJOeNTxpnyKz0zqrPk0H1KcRDVK
         FpBk6uTEM8UP7tLTeyyS+DUU18BLZ1hxW2rVvZ49ixo6te3bBSfcf8X859llXXBpS8XY
         G6RTaO3rzfcJXMJE9rR52cykc7+a9Bu6vBvYNNV+mM7y9gSJezl3cxzU2xLgD4aemHgg
         S6KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760535; x=1797365335;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        b=Kahj/InGqXuD8tN6lWitRymBJd7q1mhnQBnBV3c663wr+hka0i1o5TsGuhNQ8/Nxqo
         9EWOhTkAR8aep9qujKvOcqBDz7dyfbHtg5BwqC9nbvWld1zFl8EX7D+barypGSz1BUEN
         EpBQ4HFZmReg1OaAYzvyaPE5PAF4EUZn+fdCud4sN5FXHAg9zmwyiTLO+KzUFmAO5qgx
         vZMM8dcdkszqbDkUC9BERRzfU2zRG4hfkzNxvRFkagwnzlNzcgrZ+s8zs0Rr8uutGtxW
         prTnSbFWErrEjen2D/16CpSRO7JfwYzDxQsnWFJTYfC2mdVNjyQqBbmlsPQua+1PvVxL
         zTnw==
X-Forwarded-Encrypted: i=1; AL+hErEh5tUW47kCgIcnHhWwecaBiDnr01Ue/1d4fOMzsbLsNq0mPmX5B3h5uY/ThJvvRYSZlHoVHZzg50U4Utg/h+oh@lists.infradead.org
X-Gm-Message-State: AB4q+uHWoJqVHj6/7W/S6QnXKcCsUCTluE6+xeMyMG5LkWAV9iDoJccO
	3v70nOeODYn282wBP7iORTLmHutgEOQCIglR/tNN7XW54ECamP+n+Q+lSKa0QSiSWQcEUOaE+BA
	1MPGCnLgbP+FbS/0B3ElbeBX43j7ZYpwkGW4jfffy
X-Gm-Gg: AZFdTZepRYxuHMrZ3RdkYekxJwgPUuWKD+Wt4H1JTaNEUQM6jhqbulEqcCGjDERrTwV
	AbGWtYopGwRmd3wrh1bre9nzOXjWaXhVP6peCvxXyVKgnX6mPeR+CWDutHAoTKJFvKJjtXKbe7V
	eL6ekh9409IxnjHUrKTi055/ld7NJrEBuVc9fWoMHuYXNbBbAIvJ9trovvAd38nzgNykwa2C8+n
	3hrWFfQsM+nwgI0kwcWQ4q7iK7HNwrhLoaCGDy0nkPsG6g5DFL8J0MIg8DsOp3s2amne7oZxH+h
	AKqMt6WMuwNKzzUPORzqBlf5f8nAokMyP35ZDJMcektAZYaTnDpicl+iB2R5Utu4i560C8JL74C
	/6/bj5nL1lKY+Hyk5tMM5WBiDLdHzOmd+lHvMoBm/toWn4CsDfkuJzJM+zH9/nzRkt4U5CoXzNW
	db2ZMGseztmrIZicPyQWMdvxzE3vaOvqTZ6dxAwy4N68nUrveZaI8GJyVmCNj5YA5l+BAEy2bpC
	p3k79D8rtnvTqcHxmlMq+8yCYpnkM4uBbLDM61WsGog+LUOpmGRzA==
X-Received: by 2002:a05:6402:e08:b0:6b6:e808:9703 with SMTP id
 4fb4d7f45d1cf-6be5d67d763mr178874a12.4.1796760535013; Tue, 08 Dec 2026
 12:08:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-7-jthoughton@google.com> <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
In-Reply-To: <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 15:08:17 -0500
X-Gm-Features: Aa3M54pTeZOfJvB5m9A3ao3zNFPEbRHhtmltB1YuLzfQEUdiCMWW6hu8V6I71HM
Message-ID: <CADrL8HUp_K1tS=HDr2u+MXWro-fc1+xuy5adGUfDSispOHUruw@mail.gmail.com>
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
To: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_120858_847500_3A737859 
X-CRM114-Status: GOOD (  30.77  )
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
X-Spam-Status: No, score=-24.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 8:47=E2=80=AFPM Kefeng Wang <wangkefeng.wang@huawei.=
com> wrote:
> On 12/1/2026 11:07 PM, James Houghton wrote:
> > Boot-time gigantic folios are expected to be pre-HVOed through the
> > section-based vmemmap optimization, so the bulk optimization pass for
> > bootmem folios was dropped.
> >
> > However, arch_supports_vmemmap_remap() may not yet
> > return true when bootmem folios are allocated (e.g. on arm64, where
> > support depends on a system-wide CPU capability), while it does return
> > true by the time the bootmem folios are gathered. Such architectures
> > disable the section-based vmemmap optimization in their vmemmap
> > population path (see section_vmemmap_optimization_disable()), so the
> > folios are not pre-HVOed and would never be optimized.
> >
> > Optimize such folios when gathering bootmem folios. Their tail struct
> > pages have all been initialized by memmap_init_compound_page(),
> > as they were not pre-HVOed. Pre-HVOed folios are skipped by
> > vmemmap_should_optimize_folio().
> >
> > Also restore the early return in hugetlb_vmemmap_optimize_folios() when
> > no folio needs to be optimized, so that systems where all bootmem
> > folios were optimized through the section-based optimization (or where
> > HVO is disabled) do not take vmemmap_remap_rwsem for write and flush th=
e
> > TLB twice for nothing.
> >
> > Signed-off-by: James Houghton <jthoughton@google.com>
> > ---
> >   mm/hugetlb.c         |  7 +++++++
> >   mm/hugetlb_vmemmap.c | 15 ++++++++++++++-
> >   2 files changed, 21 insertions(+), 1 deletion(-)
> >
> > diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> > index 6a4af46ddded..54c1dd955a29 100644
> > --- a/mm/hugetlb.c
> > +++ b/mm/hugetlb.c
> > @@ -3364,6 +3364,13 @@ static void __init prep_and_add_bootmem_folios(s=
truct hstate *h,
> >       unsigned long flags;
> >       struct folio *folio, *tmp_f;
> >
> > +     /*
> > +      * Some architectures do not support section-based vmemmap optimi=
zation,
> > +      * so their bootmem folios should be optimized here with folio-ba=
sed
> > +      * optimization.
> > +      */
> > +     hugetlb_vmemmap_optimize_folios(h, folio_list);
>
> This could lead to NULL pointer dereference of hstate if folio_list is
> empty, eg, without hugepages=3D or can't alloc bootmem huge page on some
> node.
>
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 08e278c398b3..acd82aa7a702 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -639,10 +639,10 @@ void hugetlb_vmemmap_optimize_folios(struct hstate
> *h, struct list_head *folio_l
>          if (!READ_ONCE(vmemmap_optimize_enabled))
>                  return;
>
> -       if (!hugetlb_vmemmap_optimizable(h))
> +       if (list_empty(folio_list))
>                  return;
>
> -       if (list_empty(folio_list))
> +       if (!hugetlb_vmemmap_optimizable(h))
>                  return;
>
>          down_write(&vmemmap_remap_rwsem);
>
>
>
>

Thanks for catching that! I'll go ahead and make the change you
suggested. It would probably be better not to call
hugetlb_vmemmap_optimize_folios() with a NULL hstate*, but I'll just
leave that for now. I'll send v5 today or tomorrow.

