Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC296606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vxv1UMCd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wzvYRR+e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=; b=vxv1UMCd+nwXjK
	NptwI1ZoCOjkDDr3rhzg3APlsXtwhOa23ptt/I1ljCAoZ1ATjfCOAwfPDQ4Trml1UInIM1Xbsdkq/
	f5NF5uR3n+TXgEJfYF3NSR6DcSjTeSbssplu5O8B3V90JZFvXlSOW6paEB4DARrZ5hDLLOjF+lnaB
	N4mMLAOXkAoL1J0mItSD/j78KJpPEpwWCwIfaR0Z5EzKe7io9zWUopVq2hbRMVNQyA3WxumH57U2j
	MnbyCTmj1eSv/kZzKnbkGO8azgiEpX8xKNrXOb4JSYGJFwiWavx2EBgBR/pBxtY7kRfXBdMjx1JLp
	Q1zOT0uaaY2X7C06L/ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYghn-0000000AqhE-0Tvs;
	Wed, 02 Dec 2026 09:32:51 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYghk-0000000AqfY-3D3S
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:32:50 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so65189575e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:32:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796203966; cv=none;
        d=google.com; s=arc-20260327;
        b=pzmNQcrcV1pURuwSsv73QV/R4j7lG8PaxnsZDztDCVcK3BWZn0esaGMrYqhO6cUOdk
         1rHRkcCTj2mRYGfRZREzYB4oJpgSpwoghTuGrptPLvIUOq9a6Wlh7a//PU8h1m5aIjs9
         XwSXVj2NzXsBjQSHdUbPuaTf5yZZbYePX/cWsAZkl9VbotrwTHglhwLbkr2agtSPnn5Y
         14Zur3sib6cUq4+LlofsfE1RABtk+HZlEn8o+HkLoID2KP7Ux6fi8pXGUEQkknKCsy5s
         Kg6OBaJbahrfCg7Mh89T2gr4b1iTtLqusD7sksh1tiDSCsgMQc52LMDQpOkkKbGL4BTV
         VXmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        fh=2nAfpEGxrnNpV/GVTQcbsZk2K5jJmhl8ExXSZAccql0=;
        b=MZa4eX6WZg95e346q2D9hQt/2i46ukEXS35TQyj9cCANKO+mYIbyR0wMQCyU9plffy
         axzYgJAtvV2wZHjCwLn35k6VrR+qtZiHhifLi26dEPZPP0298gj44kFJ5s8h9BtS1Jpt
         Fve/CZiJKxIMU5nMrX4SBtVyealxGaWiUCE+ARXyUClCzUP509X3UjfjBHN7dhY8lJfx
         yHkzKBR4wvnm/jaGpjs9w5jJj8ksc64pDsTar01exNJVAWykJtwuAAE/oVpM0t+Hdu2Z
         TjUMM81J0kkNbS7dUxsclJLnMsR6ZJhsNUzfQXqJa4/qhdtFPp2GBvy5lw8QuIHoZ1lm
         XS9g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203966; x=1796808766; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        b=wzvYRR+e2kGHuGSCH9d2Db3+gT8awqJytI8ZGPrl/mnT3MrQDdoIe84bEZC5K/0NI0
         0jOHH+WVG9nI2d4kct0SSamgwyzIDwPqYhWmfR2ag84xAscqHYPmLtFf/bCPyNWfGc+5
         B/+umFlxEu6L3/sF/UpAt2YPekM5fSU0jqa4XeETQz/PfnUTjwJJZu/q64L8A6904n0K
         /n4BDtOhHSXc/mSk8b9dq/wV420MzinSAv7ePHmWJhUXnZX1twU8dZYAWPKu3o/Ja0O6
         6UQ6orKol5ZPUa2W1A0JqcR9LNkHexmAztVqL3rZKuhL4+f6UtUi2F/tvC9FFXitmMlV
         aR1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203966; x=1796808766;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        b=tb1h33PhdukNepT+7q10SHzQUbuPlztnYESitPHiTAehm1/kPRSGngScnTrDevMKaT
         IntUynlpQ0LlBwZJM82LpE6EGQTBxzJkSRRl9EiboUxoNfUMjr3kvemieAmoiBrk+4n6
         3cU9TJ3RsbHVo69Z0XQA3Wh8ZFjaJxtilSccz1v0yBz7Z5mPZrvhKYPQlvCmzBA3EJa8
         aLpPyj7+OJPF8LHoIZ0PD96qgcEa6M/dc3PexBKaoHlbTmMvR47LzmSfH02ZdVdOhskO
         0ZWD8PR89Y2/XTzD6xqnB0sQIS102/1/clFYGV/tDJm6gwWydlFHPSxdeciUQNlzwD3l
         cYNA==
X-Forwarded-Encrypted: i=1; AL+hErHK9R2OlJb9lVj4O1o1R9LeGf6xVsHGwGd0LcZ9iqPuQVTLnv7gKTnB01A8cn3y3MVwpWZI+G9bpjxTYZcwRSlV@lists.infradead.org
X-Gm-Message-State: APuU4Z80bqSonCTcQ3Yj0b0fnDR74q17nTbXS4tIRGeDIRseaPZOaLpv
	8ZVVktapOS3dOg1WK1cHpUT8PW/5bQIGPQXi9zvtPgPHSSJdvPSigUPLR2QmXfbFH+KX8w9JAP3
	Y2k678q0r/gQ1PW/noYpYs4EuNmP6fv4=
X-Gm-Gg: AZFdTZdqQNnJuTGBI21bAM2cTxzEv9glid0DdFzdsSLfdRccqnWZrhYUpW7g6xJs2GR
	1VOUJzr/o9pvWpgmqqRmI5BYkIu8bqMMjWXu/2leIGVuSEZ25M1WrbUEMWbu6ESBaK3noFiCGzH
	2rxJVVNgrEfip7J/xHwRExjv0rZcNdd7lDEtczkdTreudHYqDsekRsQQcUNOg6cu+/o2vAZVddr
	tOwjgQDpXlG2drBYjmszSnsqQ/o7wrFoNuIwHlFpYaIKo0HCFmZxRSdD9AuzEWMrRIJG2Gvjbd1
	D/Wz4IksGB10K/2Fk06R7ybhdhUb3avnnjJE+nVuM4h5wPLxUN50z1rIS94dpIzyvN4nPz0XsDQ
	1fe3A+eyK4/XHL6oRGoQNs4r9ne+VA8++f+8tzjjzrrrEOVkPbhpm0F9wosQ=
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id
 5b1f17b1804b1-4bb88807d87mr796008335e9.7.1796203966261; Wed, 02 Dec 2026
 01:32:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
In-Reply-To: <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Wed, 2 Dec 2026 17:32:35 +0800
X-Gm-Features: Aa3M54oYpvH9I9hCyRFUrr_iFPvS2VatmYkfmy1-pUd1sL6OBstrytuKA0jpZ-8
Message-ID: <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, catalin.marinas@arm.com, will@kernel.org, 
	urezki@gmail.com, linux-mm@kvack.org, baohua@kernel.org, dev.jain@arm.com, 
	ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org, 
	leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_013248_844122_41FA6347 
X-CRM114-Status: GOOD (  25.93  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 17:13, David Hildenbrand (Arm) <david@kernel.org> wro=
te:
>
> On 11/7/26 14:49, Wen Jiang wrote:
> > From: "Barry Song (Xiaomi)" <baohua@kernel.org>
> >
> > In many cases, the pages passed to vmap() may include high-order
> > pages. For example, the systemheap often allocates pages in descending
> > order: order 8, then 4, then 0. Currently, vmap() iterates over every
> > page individually=E2=80=94even pages inside a high-order block are hand=
led
> > one by one.
> >
> > This patch detects physically contiguous pages (regardless of whether
> > they are compound or non-compound) by scanning with
> > num_pages_contiguous(), and maps them as a single contiguous block
> > whenever possible. The mapping order is determined by taking the
> > minimum of the contiguous page count and the pfn alignment, allowing
> > graceful degradation when pfn alignment is less than the contiguous
> > range.
> >
> > Pages with the same page_shift are coalesced and mapped via
> > vmap_pages_range_noflush_walk() to avoid page table rewalk.
> >
> > As users typically allocate memory in descending orders (e.g.
> > 8 =E2=86=92 4 =E2=86=92 0), once an order-0 page is encountered, we sto=
p scanning
> > for contiguous pages since subsequent pages are likely order-0 as well.
> >
> > With large mappings, vmap_try_huge_pmd() may free an empty PTE table
> > left behind by an earlier vunmap() and install a PMD while vread_iter()
> > walks the same range without the mmap lock. Set VM_UNINITIALIZED on the
> > area until the mapping is complete, as __vmalloc_node_range_noprof()
> > already does, so that vread_iter() skips it.
> >
> > Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> > Co-developed-by: Dev Jain <dev.jain@arm.com>
> > Signed-off-by: Dev Jain <dev.jain@arm.com>
> > Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
> > Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> > Tested-by: Leo Yan <leo.yan@arm.com>
> > Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > ---
>
> Apparently this thing here fixes an issue:
>
> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
> cause a NULL pointer dereference in show_numa_info():
> CPU 0                               CPU 1 (/proc/vmallocinfo)
> -----                               -------------------------
> vmap(..., VM_MAP_PUT_PAGES, ...)
>   area =3D get_vm_area_caller(...)
>     alloc_vmap_area()
>       // publishes va->vm into
>       // vn->busy.head without
>       // VM_UNINITIALIZED
>   vmap_pages_range_batched(...)
>   area->pages =3D pages;
>   area->nr_pages =3D count;
>                                     show_busy_info()
>                                       spin_lock(&vn->busy.lock);
>                                       // v->flags lacks VM_UNINITIALIZED
>                                       smp_rmb();
>                                       show_numa_info(m, v, counters)
>                                         for (i =3D 0; i < v->nr_pages; ..=
.)
>                                           v->pages[i] // NULL dereference
> In vmap(), get_vm_area_caller() allocates a zero-initialized vm_struct
> without setting VM_UNINITIALIZED in area->flags and links it into
> vn->busy.head via alloc_vmap_area(). When VM_MAP_PUT_PAGES is set, vmap()
> subsequently assigns area->pages and area->nr_pages without holding
> vn->busy.lock, without using VM_UNINITIALIZED and
> clear_vm_uninitialized_flag(), and without a write memory barrier orderin=
g
> the two stores. When show_busy_info() concurrently traverses vn->busy.hea=
d
> under vn->busy.lock, it sees VM_UNINITIALIZED clear on v->flags and invok=
es
> show_numa_info(). Because the stores to area->pages and area->nr_pages ar=
e
> unserialized and unordered, compiler or CPU reordering allows
> show_numa_info() to observe a non-zero v->nr_pages while v->pages is stil=
l
> NULL, crashing the kernel when dereferencing v->pages[i].
>
> --
> Cheers,
>
> David

Hi David,

Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
area until the mapping is complete, so show_busy_info() skips it the
same way vread_iter() does, and clear_vm_uninitialized_flag() orders
the stores to area->pages and area->nr_pages before the flag is
cleared. So this race is covered as well.

Thanks,
Wen

