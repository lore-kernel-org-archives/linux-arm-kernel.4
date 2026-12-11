Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E505C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=10YGAqXC;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mJAqu2jU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=; b=10YGAqXCY0lZk8
	wY7gJFD+iK6G1BHmjnVmbAI2NitQjHi2QQpaGHR4EBG9+AOATkDsxgduCcJl8zGSPogIxMfPUCJo+
	butJD9Q0cbDDhxKShbc4Og6Su8Slbll6dPoP9hJNxEBUfZL2gl04/LCd0g91MbQVYb9bAwnURJGRG
	xLkmKcnW0/HB9rGnFYTpAlhks3+8sBwU+KAb8UT2T1/3SB+Tg+YDOvjXDyZir5Qpn2oc7kd2Uth7s
	r1wL4Tbb+Z0lBv+X3+JeYtCGiqWT8G/FY0fQNNLtfD4MDOHQQ+Zm+L0dkds6VEh0KxYhZDuu1aU4S
	bFzLLMeFehFkIChaqQBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3J7-00000001HmU-2l2X;
	Fri, 11 Dec 2026 16:17:17 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3J5-00000001HlT-0u2M
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:17:16 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1459006a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005832; cv=none;
        d=google.com; s=arc-20260327;
        b=cIsFoAwIaaBf8YNUh0YEylWp7gCzfAuBT+lnP/2BbrDgI9GQso9e+ypQ2MjgE9gDR+
         yXrkTksrNOqQwcfrUh1yU0ujjbhHpWQjlEnXVnGSM4pzUKTtyD92lZ6I0KV+WedHi7U9
         +bpex5m/z9NnExTYXETiR7YJTdckK2fSVH1kd+kUV2ryKdk6t2y20e4UCEtnTB3IsjJ3
         wTQ6Zc4CtAZrxetRDxD5jWy32P5ef+BvZSDMdc9KzWGS3RrGkJz+A9NHy8t2mbMaex4m
         AF63yZmVIzC/KnnXsuiwl8AwShBPwj301MTVo2N8p1uPZgs441HKUm068OED9M9iOLfK
         KFVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        fh=tHM7Y6Qs+yhN9dRM47re5/g+aAxjKUbL1l6547XaxvE=;
        b=rIsAVf52xjbdDyDFcBCPQlrGNAu7qUbwYjRkKza8sqn8WKWWRolH0/00xd5WclY8rm
         lWgnuRl3OjYihHtSWvyWr5mbN/nezyG00rL2iyta5xQiRsqoZf//Ca4l0IWc3Z/VmwRa
         d1rq2MuObyWkisVUjIK3PnbmJ2dNHkqMzAKJYkKicACmk8BkTAeuSYif3/3ijnfz4q2c
         3U4QcLW3Hr7d47tyajxY4m+j4zb+GV3ds3UDy/t32uO5U1scidenigCEXN6oo0ZPQedV
         ZD1Wc7D/HsWvfiPCjSbgmrVaeVef7fRR8InKsxRC0kRBjFAv32PF4ZFUQiG3Ezh2kD2X
         194Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797005832; x=1797610632; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        b=mJAqu2jUvDHd8PDm9i0r9QuY4xqmsR6na+e+/d8idfUejC1wnHyKhO9yC0EHo2Qcb0
         cUzLZNVqS9aR+sKbjHaiznRvDqAM8eS/eSD8TmO9+t7x3Xg3QJNlKrvxsdvhtieNF/DR
         8SH25PDVEPs493uDgkwF9kdimVUlEi5bhsBLeTxZR4Xb2Wk+ZEOnEzrfO+VSJz5CsH5h
         ByTQC2wKmFKE+4GuLEqbZA/bcLQMJIdSNZnHbRoc5ksPbyr5vk9ffCtgbNDgNmCg3Awb
         UN3SuYeyhIa9GfbSpFHqc18BtJIDh4IOQs8nzHdOGcOG6CszMd+LT6Yb+aqmltpA9zWA
         gHEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005832; x=1797610632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBIga33KSnvl0vzr87xugYvSTo2n6jm7VJZ/gZ4H9aY=;
        b=KmSoVzLD1GY2U8BRV7jo8WgIRqr3+FHM9cLLvmHw7Nwd/Onp04oOGZ9+xYAMmQBTxZ
         sKymfB9cY4m9XhujxkeD0Uebe8XYrTCZZTCqHEUIKyNEr8HussyjmnIzlZe/fxu259Cg
         OxSoao3661JWqfnTGWp6jH9g9dRnG8IZADpHvDC36aOQtq3b+58HB1swcKCUFZJG1yeX
         e+mV0LCvZyoar2mV3j+Oues5JrrsdJ2RCPkCgdrSFEuMjbA8TvvXTGubQ0iCCRfAKKRG
         EuEhyqAln1aaiRENFVpVroVNHBc/nCVlOSj65pH4RQHx+WIzHCuXfNKfNRGGAtREvi3r
         Nb0A==
X-Forwarded-Encrypted: i=1; AL+hErEsDTJGe6Gn/2cJsntpNC/9ARygX7vRmKeZa3L2OQFfb1tV8HOsnfpcakFaqxpJsVP7YlHOctIVve6eofNzCjAl@lists.infradead.org
X-Gm-Message-State: AB4q+uFUaTl4pgGurn6KrS4+X1qrUraYjabiY3xwnexwExAmYeE4GXL+
	7uxjgWklm0/zjnz0k+jTwcegq+1T4sySBIVmA7M+4WDFYPrXVQzgS/PrafwGWcteaYz+M2MjD22
	SLuaRjXPT71d/N7oeWVFs42oKM+EuToa90ce25AS5
X-Gm-Gg: AZFdTZcX+si2LgivdhMIPM/8Q5MmuY06NAWo/19IG/oryH+Z+GNKyLbPloq6uu5fOkL
	n50wrX1qqrl6FMWcXC4yTZuS9NJUC5sWupiDZqXC1XlBsH6FOXwCwVoBqFdOT5g3f774nHP17xd
	cqhgsT+cl9/tleqB10An0Xrf7yFVE2wyadwoxPYBxOKMfIDASZMdpBN2zLqM5PosOp3x71wC1mO
	VjTsVdcLcUfDkMAm2c//xJMkX7CU5TfqihxdxCzPJNlq27DiX9l0SiVRDC1NSLPHsot+aOUlAOM
	ht+mGhA//uq03vvWYWweNV9j4dIKlkpGaQ1yvNXDRbS1FukjQWQPkEJvW/FFVtM3xq/QUSAw9aw
	padQOVZkGdPal2sYKPqeNXsGSn3sWCC/mx2L/zupTApqiwiW4t67gEh0DR4+Gb0z+wQS8RxZDfZ
	PiVC30myxxc5LJTVhYtyl1Kpmlr5HNsdC4vkzPETu9+fk19EVmJXjxOwDR/qm9ANaCYINjyf8rV
	zZUt47XD97GnnYgUrXF2m9GQpnBdoN33g==
X-Received: by 2002:a17:907:3ea7:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c55d10fe032mr248275066b.11.1797005831673; Fri, 11 Dec 2026
 08:17:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev> <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
In-Reply-To: <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 11:16:34 -0500
X-Gm-Features: Aa3M54oUKhjRD8ctrvtJzUnPt3ylhpe_0Kj8Sb2rd4FwoFME-NA7quVKXpRLOAI
Message-ID: <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com>
Subject: Re: [PATCH v5 00/18] Another attempt at HVO support on arm64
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
X-CRM114-CacheID: sfid-20261211_081715_290530_59AF4EA5 
X-CRM114-Status: GOOD (  37.53  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song <muchun.song@linux.dev>=
 wrote:
> > On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> wrote:
> > Hi James,
> >
> > I've been going through the v5 series and would like to propose a diffe=
rent
> > alternative for the boot-time decision on arm64. The idea is to decide
> > once, from the boot CPU, whether HVO can be used, and to let the existi=
ng
> > section-based vmemmap optimization optimize bootmem gigantic pages inst=
ead
> > of optimizing them later with the per-folio path.
> >
> > Current structure:
> >
> > v5 disables the section-based optimization in arm64's
> > vmemmap_populate() because arch_supports_vmemmap_remap() is only known
> > after the cpufeature framework is initialized, which is after the vmemm=
ap
> > has been populated. Bootmem gigantic pages are then optimized in
> > gather_bootmem_prealloc() with the per-folio path, which requires the
> > dynamic "false early, true later" hook contract and the
> > skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
> >
> > The BBM-through-AF capability is ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE, =
so
> > a boot-time secondary CPU that lacks the feature clears the capability =
and
> > HVO is disabled; only CPUs onlined after the capabilities are finalized=
 are
> > rejected.
> >
> > Proposed alternative
> >
> > - In setup_arch(), after parse_early_param() and before
> >  mm_core_init_early(), check the boot CPU's raw feature registers:
> >  ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
> >  whether HVO was requested with hugetlb_free_vmemmap=3D.
> >
> > - Store the result in a stable vmemmap_remap_supported flag;
> >  arch_supports_vmemmap_remap() returns it.
> >
> > - If true, hugetlb_vmemmap_optimize_bootmem_page() records the section
> >  compound order and the generic section-based path maps bootmem giganti=
c
> >  pages to the shared tail page while the vmemmap is being populated.
> >  There is no late per-folio optimization for bootmem, so the "Optimize
> >  bootmem folios that were not pre-HVOed" patch and the skip logic in
> >  hugetlb_vmemmap_optimize_folios() go away.
> >
> > - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot CPU
> >  decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. If
> >  HVO is off, or the boot CPU lacks the feature, the capability is not
> >  enabled and no CPU is penalized.
> >
> > - arm64's vmemmap_populate() no longer calls
> >  section_vmemmap_optimization_disable(); it is identical to the base.
> >  Altmap-backed vmemmap is still disabled by the generic
> >  __populate_section_memmap().
> >
> > - Device DAX does not need in-place remapping, so the hook is
> >  HVO-specific and does not gate DAX's section-based optimization.
> >  arm64's vmemmap_free() already drops the per-PTE references to the
> >  shared tail page with __free_pages(), so the teardown works.
> >
> > Open questions
> >
> > - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable when
> >  HVO is enabled at boot?
> >
> >  This is the main policy question. I think rejecting the CPU is accepta=
ble
> >  because HVO is a boot-time opt-in, and the sysctl is read-only; the us=
er
> >  can boot with removing hugetlb_free_vmemmap to keep all CPUs. The kern=
el
> >  should log the conflict clearly. The trade-off is explicit: current ke=
eps
> >  the CPU and gives up pre-HVO; this proposal keeps pre-HVO and rejects =
the
> >  CPU. The benefit is that the section-based path never allocates the ta=
il
> >  vmemmap pages of bootmem gigantic pages (the late path allocates them =
and
> >  frees them at gather time), which lowers the boot-time memory peak and
> >  leaves more memory available for gigantic huge page reservations; it a=
lso
> >  drops the late per-folio path and the dynamic hook.
> >
> > What is your thoughts?

Muchun, thank you!! I really like this suggestion. I've applied your
diff (with a few tweaks).

> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON unavailab=
le
> on architectures that select ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO,=
 the
> policy handling becomes simpler: HVO can then only be enabled explicitly =
with
> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set the v=
memmap-remap
> support flag directly from the parsed value and the boot CPU's raw featur=
e
> registers, without a separate init step after parse_early_param(). That a=
lso
> makes the CPU-rejection policy an explicit opt-in: it only applies when t=
he
> user has asked for HVO.
>
> This seems like a natural fit for the boot-time-only model; I'd be intere=
sted in
> whether you think it's worth folding into the series.

Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
me/Google to enable this in our production fleet (where we know there
won't be mismatched HW AF support) this way.

How about this: I'll make DEFAULT_ON `depends on
!ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a small
comment). Does that sound reasonable to you?

James

