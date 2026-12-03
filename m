Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D41F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aRzeIUA5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMsM7Bmx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=; b=aRzeIUA5P6i9qm80Q/22EHQKQA
	j2bd4QZvfMldRWrldmrmGHUyjn3uA6uvL01OGQbFcDKhw2N14Y2GsRKuIfbnxVMdAfQ99j1zVH4r0
	O/NGwXnvHMu2W5sJzPLuKqKtAI9KmsS1g3wTi+cDbqY83oTQop5A1P8n5LuKm+2iYHcD5BiOWUXnC
	U8QO9wHl7XOe1a0RAax3EGctl8+vd2NKcoSoy4LXXYnZG7ihpGCxTDYbNe/BnScMdZMWQFmUw6+r7
	02aHWUhv2YemroI2/3Bo2kI7GSJxfmHazyfxUPNygcmvtmzesbwsngcAZ/S8ZlDmHcNDr/Cq7L6XF
	GcXNv3PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwgI-0000000DFQZ-2qqr;
	Thu, 03 Dec 2026 02:36:22 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwgF-0000000DFOx-1PAf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:36:21 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso128387215e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 18:36:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265377; cv=none;
        d=google.com; s=arc-20260327;
        b=KX2VJTd765RJQKBFRDE93upy9yGwfitXC7DYAyThcHGQNPNM3VcrYWPmvtlEnGeU6B
         EIi1SMRQwZ0uSIG0lyd1sp8FmQ8lInxmwQmPgWWDao5Pd867SeDlJmQgPivKbRt62L/z
         SWg6364xaS5ZY+8pTQMI/76jDhMlquKmnbw+sFDDoxYscQp5yF5cCSElCfC5OhtcvX0a
         42fPb+e+3W5Y7h8/Alg9DZqW0P/Wop9U9nYanWW7oKROQkFg7ugymkyypbyIIaOMqeND
         jIlmWJmfJbyngD/Xp3bylUU3nC3t/hdVUXSUiMuxDbsOqXzXjyPPNEmKJhlPclfLppKu
         xlGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        fh=rZh2LuByX6jmdCd0z6ezxgN8Ktcoa64+XiMoTHlGHkQ=;
        b=Ed5ItVp2IwwAECUWtgs/zMKR+Mfs10D17geo3PxYV/A/eB+nsf6ibQP2S8Uym3ffzO
         7lNLnn9uPRFn+yrOmW1c2XakBSIji71zXGeIMgfgAaO+XhkL+g6vF9ggMsPnebpzDhVM
         n0VdSrojZ2USMI2qB8JcgOmCXRINJKDzYAploUD0jsI7+Aiewm+ubfJzfG46G86tE8AV
         EF4yebZbagwDSL+EBjXYMjLAulEZiSe+MMoXQdJiG3HgmLrWDx35Vm7tLw9vg4P8sXqp
         FprfNeowpSD0mQWLISxkaVr7jzsF5GpIsaS1OrboIcsldMon86ox8+DITEQjVqJFj5gB
         wMwA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265377; x=1796870177; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        b=pMsM7BmxMCVbHyw5x/JA1UFCraXcC8IcPkqr/MA3Ndlp4Gm1A7mECke2wqdtD3OS+5
         iVzQIeQ1Su3DyUAYKXE1Zuxxvz3RRpliDOtcoKWJihPX0g9cTgoD03ASMOYCug4LL+q5
         WjfAd+bXTk88ryI+mpT/5KFuyrYwKqcFhcNJLzpQa//I//Gvgbe7Kv7qVDqmwk5FPufh
         y9ja/za9VZgCwA+A7B43sgDWsCfqpZz7fJ+N7FMPqVSDlwNwnIgnfNP/7aZ2ki+Hnlom
         rKGIXY8xy/3lecZ32rK4mYfHtf7983Byt/atF2iU9noQVL56mlyopiYXGro9eXievAry
         Rwsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265377; x=1796870177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6FyIrfE9A7+JEMDSVKTKcNNLvB652xcGkzkaE+oTR0o=;
        b=Ilb36zenoQS0oo1cY06MY5EYIv1NnswI232UqnGTa4CCnI3RcELlzKtBl3B1RvB7Sy
         jrKElGSNMupKMAQcNkF6SLuY38o3LviQkm7Ebjr9ayC6FKEapiEgaj3ARdEinX7dUpKa
         NCzsJbjFh1xXMu7VCtVkkl2CNXaGzym3y7/FLbexHcBGmR5v9RgOW+iiuo2i8RtXVtvW
         ifsXM41jzmYCrK/rG8p1w45TauSX5wHkJVKcZc9HW8TC1oEvZ3XabSV3ppblDYR7rdJZ
         yFG07D3+93B0LesEN0w4pdw6zAaLOexhUT6xqcoc9U6zwatTBn555QLdoan428p2ztL6
         qE0A==
X-Forwarded-Encrypted: i=1; AL+hErHKJPoEou6oVW/JcXadVDiviB1gDzJt52J/Oh0/+R953uL0I7MVrOqOXtfWrkuEFnXQgDsKiXTuL70rCqeQBZbE@lists.infradead.org
X-Gm-Message-State: APuU4Z9wGXWzjIszq9CaAo+r2tOudWQQOtLgBDeTJXIIxlbaKZYj2U8m
	4eSSxn4Zg1zfGuYfUcD1Rv8AEa4qe8JM5f18lxz5OY4LOebePHKBDkMVhOp8h6y48mLhSog3eFZ
	k6hf14/cwtzGTiRktRMMSebD39O6NjyQ=
X-Gm-Gg: AZFdTZdZm/E+coO2h855wO0kpwrUjcbvG51U36z2RFwtL+PfLOs0ZFaxT1THsX/3t9D
	tVMkiizeStus8I/3Osbeyy52TcDEvy5tEEJr7FhRMHLKjfbseaovbzLp+L4fDYU1zkd4cNFw+mM
	fdVYPcaxheYA6lM1BJnI3OVoPlao95Z9r4/YJ7bfla4Hm76IAndlvy7RbsgzGKLbrOBVqR5mc8h
	kamRu2b8ZREokG0gn+kPFYb+BEcbEovP7SmKjAQcPuzTVV8VM3wsvKGgZthheBkgngLN7jho2cF
	PzQrhRut25Se9djEU2jvN9zNifFMESvTuWZ/Ssc334bYP7/AwRcapYEkucVpaaY/AKzJpeicaPC
	qCdiXgmQB1uRJon9JxyWQW6JZkrwtVx7S7wByvQ==
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr809276495e9.24.1796265377288; Wed, 02 Dec 2026
 18:36:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com> <634c3d35-857c-455a-b0aa-3bc14239dff2@arm.com>
In-Reply-To: <634c3d35-857c-455a-b0aa-3bc14239dff2@arm.com>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Thu, 3 Dec 2026 10:36:05 +0800
X-Gm-Features: Aa3M54pQ78yAGzdVb4jAp9qvV1dhLdy_0rWQsmzjlJczaoUr72JbVBBYZGaoaLE
Message-ID: <CAHKocdH1ff59HfGs++agfd9hY-qzE+YAGiMRhAvVYuhwxo+sTA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/vmalloc: Reduce memory usage and speed up huge vmalloc
To: Dev Jain <dev.jain@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org, 
	Barry Song <baohua@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Wen Jiang <jiangwen6@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_183619_618029_AAAB5CF4 
X-CRM114-Status: GOOD (  29.61  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 20:10, Dev Jain <dev.jain@arm.com> wrote:
>
>
>
> On 02/12/26 2:42 pm, Wen Jiang wrote:
> > From: Wen Jiang <jiangwen6@xiaomi.com>
> >
> > Huge vmalloc (VM_ALLOW_HUGE_VMAP, used by kvmalloc() and vmalloc_huge())
> > has two problems:
> >
> > 1. The size is rounded up to the mapping size. On arm64 a 2.1MB
> >    kvmalloc() backs 4MB, and an 8.1MB one backs 10MB. Besides the wasted
> >    memory, every extra page has to be zeroed on allocation (with
> >    init_on_alloc or __GFP_ZERO) and freed again by vfree(), so
> >    allocation and vfree() are also slower.
> >
> > 2. If a huge page allocation fails halfway, e.g. the first 2MB block
> >    succeeds but the second does not, everything obtained so far is
> >    freed and the whole area is allocated again with base pages. The
> >    time spent on the first block is wasted, and smaller block sizes
> >    such as arm64 CONT_PTE are never tried.
> >
> > This series allocates and maps an area level by level, e.g.
> > PMD -> CONT_PTE -> PAGE on arm64, keeping what was already obtained,
> > and stops rounding the size up, so an area can mix block sizes:
> >
> >   2.1MB area on arm64 (not to scale):
> >
> >   baseline, 2MB blocks available: 4MB used, 2 TLB entries
> >   +--------------------------+--------------------------+
> >   |         2MB PMD          |  2MB PMD, 1.9MB unused   |
> >   +--------------------------+--------------------------+
> >
> >   baseline, 2MB blocks not available: 537 TLB entries
> >   +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
> >   | | | | | | | | | | | | | | | | | | | | | | | | | | |
> >   +-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+-+
> >                     537 x 4KB PTE
> >
> >   this series: 2.1MB used, 11 TLB entries
> >   +--------------------------+------+-+-+-+-+-+-+-+-+-+
> >   |         2MB PMD          | 64KB | | | | | | | | | |
> >   +--------------------------+------+-+-+-+-+-+-+-+-+-+
> >                               CONT_PTE  9 x 4KB PTE
> >
> > Patch 1 extracts the mapping into vmalloc_area_map_range(), so that
> > an area can be mapped in several runs.
> >
> > Patch 2 adds an internal VM_HAS_HUGE_VMAP flag. A mixed area has a
> > page_order of 0, so vrealloc() and is_vm_area_hugepages() use the flag
> > to tell whether the area has any block mappings.
> >
> > Patch 3 falls back level by level. Each level takes as many whole
> > blocks as fit the remainder, and since the level only goes down, every
> > run stays aligned for its shift. It builds on the vmalloc batched
> > mapping series [1].
> >
> > Patch 4 stops rounding the size up, except for VM_REQUIRE_HUGE_VMAP.
>
> Just for your note, I had tried this, but with a different motivation:
>
> https://lore.kernel.org/all/20251112110807.69958-2-dev.jain@arm.com/
>

Thanks for your pointer, I wasn't aware of it. I'll add a link to your
patch in the next version.

> Now that you are doing this, and with some vmalloc-vfree optimizations
> done in the past months, we may actually revisit "vmalloc-huge by default".
>

That would be good. When an order-9 allocation fails, this series keeps
the PMD and CONT_PTE mappings it already got, and the size is no longer
rounded up, so enabling it by default should be less risky than before.

Thanks,
Wen

