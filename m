Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BE4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xa6iHc0o;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QmxOF+fx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=; b=Xa6iHc0onkAVLIxb7t3c52C0QG
	3cRId91tf66EdG8bsA9gYZF/ASewoERKcqcapQhuD6rLiYI5mtr7/7vCbaZWAHHmghpbprgGsLPgW
	9UZbmjZYh2BuS/RgLnNslg9BUKc5oYc7JLK7IziQvSIRlXvxLWz1bywliDswh2LEfy9fAuZXJPeXK
	7Xo9m9fyfJoaXlzTZFs1T3F1xsYya1s45Y3ZgmJb1JduY5NeUMI3MV6mCXfeW1/VoUMT+enloO9yQ
	faPsg8zcjVAM87L3u4Y4SA9l/mcQm/qmxuyMqnMFbooogKomYE9V9UDajYrD6ilkbT5P1uYHRbzss
	c2cmhpxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZlX-00000001Q7m-1yuO;
	Fri, 04 Dec 2026 20:20:23 +0000
Received: from mail-yx2-x0a.google.com ([2607:f8b0:4864:41::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZkv-00000001Q0H-00T5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:20:11 +0000
Received: by mail-yx2-x0a.google.com with SMTP id 00721157ae682-8b35e6f613dso3697597b3.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 12:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796415583; x=1797020383; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=;
        b=QmxOF+fxT30JxxtXtlavkA5Kokl6Cl5YS3R7tJ3FG2OUdFgBvoXqDEkzbyC2ZxbQqk
         Jqi4tN64IrYU+5qAjaCUJ7A69hieB6pIxRlh03jYUEaiLbxhSLA4kVQ37bgAMImhVx97
         N+9Sgd5KHlk7u+wOCoc78Ut7WO28d4BeJctY8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415583; x=1797020383;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=;
        b=KM+m7ciZE8i1fRMY1ADD5JfNLBVMTXHkZ8460G+s4wS2DpnFA0oao379bkQGzi1JAb
         3zhfLBbS5Ol0GdlAjhOo3V0FA1W44jQviNc3VabyQT3Y7SGo+DlbJ5UibkRz/hADRyOh
         dPxmtcA5ZQ+/fA/tqH6xmlttcaSf7r+Fn9cz8qy1mziTkqzQYc5eE+KcSXRPjBFdVcip
         k3wJDReFaTb03xd3be5PhjkJwiUpAIeQ3puK8tqv590PlftuXQW21GPfVGRWdL4a52qt
         LAsxG7od8DeeqPTfN4t8Vu27Xx3KiTvTIpofH/dg3474YKveX/fFC8bC4T+j1algFVUM
         inug==
X-Forwarded-Encrypted: i=1; AL+hErE2I44U4vEvQ9jR1Rb4+g++sJDJ/nvV5EeucR8P5n1FrOW7gcBKVCRC3yQawbl60qae87adQP3VN4jou4c5bMuc@lists.infradead.org
X-Gm-Message-State: AB4q+uH+Rt0aVYIB2+gBG60G93ZQBpJRvjKag+hjwtkNz6+mSnCwHPHe
	FPDHeIZoaxr0SqyKhi3qPTc96/JhnTcaUYGtsiNGcJ6rLiRXvfTVuDOm45zTXlgCsbQ=
X-Gm-Gg: AZFdTZcnLzFoMMPq461VBnRjV0jsaKVBnwdLsz9YNYLQuMIFCa+lzUn4AobTaE9zYxs
	vCK9XgM3gG0Z+51aRiA3paTufNtiGYzEIk/A9oV2CCP9e5UbJeaaXRWShi2NSbOzR2iYBLxtW+r
	ZmM6OjwBg8H7visdHuFu4d/s7XkTh5Ypmfax2h5Mh1jA0wgT74VWKpg0J7mmsfIKZfjb7aCyYcV
	/azp3ChmNH/70hoIeIyYyt0zjAF4cx93cS59YryimL9tGVNorO729GwhIjDTBUH5PCUL/JXWWrM
	G+qLynm0Zw8TA61MOKTiQKVMYuQRn36AHHAHTuIzWxVezRHU6pU9xeCX3SCI/Ah3JDFAN67GviA
	Mr/yI0yALfxNhVWZ3JW6qTezyLJZ9rr3+UMkV4sK4iFrRr19ZyYucOVBPptxqRKFMFSHVnCF07z
	vJ/ovWbMvO8ZpcjmrAliMJ4nHyScvfd0vNzML3Pr18m2Ug7+3nIFnoLycLK4b2DAcWkTl9Ntmad
	Bcy+N3g260okwekphy/xCco2tYdkUXygvVmjmwgwTvZMV+PviK3LnCRnpaA7if3NltQZLliHUm6
	3TyxEjuXRlF2fqmIYk2oPyVpkWypZIdOEDGr69eEf1FWi0JPeWqh+/RBqXgKLfDQ1d1CwgoU6no
	ehF7Auv2OLa9I2AphkEO4T0xt/da7pIK/rHuvBidijuPpxQNu/0JiEGMFqc27HSrDWE+YDJlvyg
	6X18HEwMbs9IhYr/xC1IH5ChRjHLbUvCrRWVwIKx+rkWekE572SYnynSEiiGtHT9VfpHjEHDsGY
	VYbbkL7jU+8LuT/PcX9Zpg=
X-Received: by 2002:a05:690c:698c:b0:8b4:c1ef:7a62 with SMTP id 00721157ae682-8b660d910eamr14381187b3.49.1796415583109;
        Fri, 04 Dec 2026 12:19:43 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e12321sm13869297b3.44.2026.12.04.12.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:19:42 -0800 (PST)
Date: Fri, 04 Dec 2026 12:19:40 -0800
From: Chris Down <chris@chrisdown.name>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Dan Williams <djbw@kernel.org>,
	David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Changyuan Lyu <changyuanl@google.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>,
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>,
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>,
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Peter Zijlstra <peterz@infradead.org>, Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev,
	x86@kernel.org
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
	honor memblock flags
In-Reply-To: <20261202001946.1226273-2-suseendranb@google.com>
References: <20261202001946.1226273-1-suseendranb@google.com>
	<20261202001946.1226273-2-suseendranb@google.com>
Message-ID: <axMgXKkaFfD7OKoG@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_121945_050892_03C5B57B 
X-CRM114-Status: GOOD (  16.56  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suseendran,

Suseendran Bhaskaran writes:
>It also passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
>choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
>mm_core_init_early() while kho_noprsrv_only is active and before
>kho_memory_init() reserves preserved pages in memblock.reserved, so
>ignoring choose_memblock_flags() can place multi-range CMA areas directly
>over KHO preserved memory.

This looks great, and I tested and the behaviour is much better,
thanks. As an aside, I'm about to post an RFC series which allocates
the hugetlb_cma area the same way as boot-time HugeTLB pages, so that
KHO doesn't count it when sizing bootmem. A side effect is that if
the next kernel can't fit the area in a single range outside bootmem,
it goes to the multi-range fallback instead of taking a range inside
bootmem. So that series makes this walk easier to hit after a KHO kexec,
and it can't go in without this fixed.

>Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
>Fixes: d59f43b57480 ("memblock: add support for scratch memory")

The 4 GiB part of this has since been fixed by Mike's "mm/cma: fix
handling of free ranges that cross 4G for multi-range areas" [0], which
is in mm-new now, so this patch no longer applies there. That also did
the #ifdef CONFIG_PHYS_ADDR_T_64BIT change, so what's left is the
memblock flags and the wraparound check below. With the 4 GiB part gone,
c009da4258f9 is no longer what's being fixed. The flags part goes back
to d59f43b57480, since the multi-range walk already used MEMBLOCK_NONE
before free memory in memblock could hold preserved pages.

>+		orig_start = max_t(phys_addr_t, start, SZ_4G);
>+		start = ALIGN(orig_start, align);
>+		if (start < orig_start || start >= end)

I don't think the wraparound can happen. For ALIGN() to wrap, a free
range would have to start within align of the top of phys_addr_t, and
memblock memory is nowhere near there. __memblock_find_range_bottom_up()
does the same round_up() without such a check, so I'd just drop it.

Perhaps you could send the flags fix by itself as a separate patch as
you offered in the cover letter? That would selfishly make my life a
lot easier, since then I can base my series on that.

Thanks!

Chris

[0]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org

