Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15065606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AcWSqNH/;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GbG9mvmy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=; b=AcWSqNH/mJGlvd
	c1jYoN5oqGVB/gLzQ7SSWb0/+bhzFoigrwpseRx50+5O3+/1CRI2k+oMbRHCwwwqIUNiVP9Shkn6R
	zZ+LOXTNmFkAxMTX+CauyXHnRtf5/uclXNyjzuLYZd5ALdYqhasZo6AtrwILXQsbEES2EeTcSJLpa
	R94cdcnnMMWSXuQc0oiAeI9EReQOIUhxALQp7EESuRGizz+rodMoh4wq7x+2TTZxLf1Ip/nqu9zqG
	vsqbUkCpVufEEI8JUX+/mJ0x9mGD/OilAXl90PHZVNt4aiYnvVt5vEesqzIsGO52Lz8pYTkCsSVB+
	PhDAeM6mwGbW0VnknLvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd71J-00000007osX-2Y1E;
	Mon, 14 Dec 2026 14:27:17 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd71H-00000007oro-0gVM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:27:16 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c55e785b41fso399667566b.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258431; cv=none;
        d=google.com; s=arc-20260327;
        b=fJoK/2um8vGHC8IYkuhhZPaBfT4INCaopPEcQLS8k7TwOlLyZwTcrOJWPyn8xYrp3C
         MV39+oHSInKfjFRVK7FAFXFukR4kvhnVscW5W4eOPBz1FUdDsyk5C0msfxTaINCNDg7M
         7li1OBKMFfLntfDHKy4ktV8JB13LfjscAR5VX1DrSFReDuW+XNmpcOlaSHSJXL4fbFOF
         rKzS5lJepkb1nc97NIgcWnNeb/uUakqJxXw5jb4ugAEMQ6EGuOu6odFcFH+sdcpv771l
         zx+ACmGZy9AppLuQ+aKAwtwCU54oGAAuudOvqVsU6Tx0L54coioyKV4MSJVEHFqrbu/K
         8aKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        fh=MZHD0hZ/0jplHFxLM9+ZIpNLITd0+IMDyZt/IRt281o=;
        b=rpUoVTXoq5XG5WXySTZ54ioQ7tJ3xM1znI/yNRDQ0lykKM9N56l0CPBsaWplIuU7eY
         +mtTJaNxII+WpEQVnke8JxqT8mcAd6J0jLlbJAq/tv4RrLBtMyoXO/hknatui4nfy7vm
         Bd8Tf46VXyRX7W0wFZEiBFUmwyxjv8HeMDnJUOFIVyS7+AO2y2lOuOIleZFMAhIJbT9J
         dQSsa9GTv6c/A/ZwEswmNCXz8uHHCUHSFipQceQdyqbPvpc1zfEFgUOQFqfKZU39HUnR
         4Ahp+vKHZjts1my5IkCIXPAyUZwfgxErnI/0vKetsBOF3y6V+kIUTQQO0+9ELJcusZG2
         Ce1Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258431; x=1797863231; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        b=GbG9mvmyU2ieFCc1Y3Wxh5XOq6IHTAaVEwmV7H+YzZXVtuvBd8+XTa+SU/iBHuL5lU
         FSGH0gkn4Eyij3w27IWOcPIcvABL3jgPO/BhO8hyw1luZx/XjeBzmEKG52mKlOf3BaTR
         pi6R5aL0a1SHmuCwjaDqc7ElcS0ta3IKraJZGrHWSiGNaGeVGJQ/Fi5JAdXCCS1BDlcv
         cwhRn38Aqd0RA1AywAwEu3F6PxF+h1x+upOz80U791mK0D1HaWtpiJfSk8MAyBvPK53X
         cOZMvfQr5D4G7oEDmzPaiKAxXbaFSGZOggEosi6n6NAGQONqlDyppA6YSYn7WHBJkLUW
         f2Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258431; x=1797863231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0LBT7OFFgjOnom7hHQ33OO6dMsiEZZuM3oT+m8une74=;
        b=R8ue0MJMV8bopPkWplM5gRM7y3+MVK0en3hdD1+74GOyc4VL/8vwP+Z9ju9TvPza6K
         FYDN9HG6T1sc8LIrwQxTRoytjIP8YdBuW0SlzypcUWaKd99lAYsyyQ+hf8hj6v1v26qt
         8xYUW/morCrb8XsUiIsRg4HfQgGE2f+fSICfip8prkLNerfaYSPtjTYFqyt/3s+h989S
         ZHmHFz6biyVkJYkn3gGowl7O3aS241ihKvUJUb810/YGeyOwJ6FjWo4kfSdhmwP0Eb1T
         G5G2yvM70IDClv+gzkRlqLzM5IwnFXA2ZLnC6igUqqPEX/K3mDPXSsWg40iIN6cepKnH
         saQQ==
X-Forwarded-Encrypted: i=1; AL+hErEJViO+zeoiIQVeLKaO74/71BWrjQSSqiMxONdZzab112KDT2NkdzC4g9Dk0jQNMd8JhizewCUwG7jhppfF+a2V@lists.infradead.org
X-Gm-Message-State: AB4q+uH+VSixxrXbvWw88ihlr2sr/2l+sTaugrn3Tn7VQzQosmw4Pv00
	5u27uE874Um9AG/cUg+snWKdrKsl5fzAZPvnWO285non4loasVMAaTITMIODrhxDlakzJNnX2DX
	bVh1U2COCR7ec0JS0FTkuB19/ckAattWcCbcB43rX
X-Gm-Gg: AZFdTZceEWnCLCnKun/UblujbHtixtZuvEmloojUkgTKoYwKgExp/wUIosflMLHIqDG
	H2piAFZUYzj6vaavbQmgCLM0z3QRuJyuqjirqjy22MvFy4ibXMoN9n2R6XHyxwXGoj1YJeSzCTV
	kpwF8tdT/EdDFmOoHIeYLov4vdfH4nrlnpPtEUN5sSSqhmkO+zABikkMEpXJD9GU99SQ5ZZmjMY
	cZ59y0HOj/G6KKEVlCmQTOceL3HShLpqBSbGzzxepPTpuHZ3U53XYA0xYSWljr29FaVugKfkDg3
	hYPTJ0mhndeBWKNjwpjR0uUOi+x8KscpM/eSd45dLNBVXmfDf2SAxTLCot8VagbuE8DlzPcoi+n
	HCm5E2RE2By32lS291m+du1eL0qMDKlQogG9QFIHIjW8TvligcQWgU/njj0MXiM9UpFl52VjLHv
	cPev3DgVrOucdFvZVe0GZx0xLpz3U+ZrfpiSm6MyaJ3P8lvth7EdN23hfXA8mD2jD7vnrdGts=
X-Received: by 2002:a17:907:c23:b0:c50:aa10:d898 with SMTP id
 a640c23a62f3a-c55edb27b94mr548963866b.26.1797258430770; Mon, 14 Dec 2026
 06:27:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev> <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
 <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com> <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
In-Reply-To: <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Mon, 14 Dec 2026 14:26:32 +0000
X-Gm-Features: Aa3M54pC4Chf_ElPWXRL7MK_I75tMuRZIPo1hx_17-FQgXzHlXPBtKPrOvH_xpQ
Message-ID: <CADrL8HWV5TnZEa8BDNKS5eU-Frx8Wm+dO6iHCp2+LRTA=K+KpQ@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261214_062715_256990_1FA49C1F 
X-CRM114-Status: GOOD (  42.47  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 4:45=E2=80=AFAM Muchun Song <muchun.song@linux.dev>=
 wrote:
> > On Dec 12, 2026, at 00:16, James Houghton <jthoughton@google.com> wrote=
:
> >
> > On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song <muchun.song@linux.=
dev> wrote:
> >>> On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> wrote:
> >>> Hi James,
> >>>
> >>> I've been going through the v5 series and would like to propose a dif=
ferent
> >>> alternative for the boot-time decision on arm64. The idea is to decid=
e
> >>> once, from the boot CPU, whether HVO can be used, and to let the exis=
ting
> >>> section-based vmemmap optimization optimize bootmem gigantic pages in=
stead
> >>> of optimizing them later with the per-folio path.
> >>>
> >>> Current structure:
> >>>
> >>> v5 disables the section-based optimization in arm64's
> >>> vmemmap_populate() because arch_supports_vmemmap_remap() is only know=
n
> >>> after the cpufeature framework is initialized, which is after the vme=
mmap
> >>> has been populated. Bootmem gigantic pages are then optimized in
> >>> gather_bootmem_prealloc() with the per-folio path, which requires the
> >>> dynamic "false early, true later" hook contract and the
> >>> skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
> >>>
> >>> The BBM-through-AF capability is ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE=
, so
> >>> a boot-time secondary CPU that lacks the feature clears the capabilit=
y and
> >>> HVO is disabled; only CPUs onlined after the capabilities are finaliz=
ed are
> >>> rejected.
> >>>
> >>> Proposed alternative
> >>>
> >>> - In setup_arch(), after parse_early_param() and before
> >>> mm_core_init_early(), check the boot CPU's raw feature registers:
> >>> ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
> >>> whether HVO was requested with hugetlb_free_vmemmap=3D.
> >>>
> >>> - Store the result in a stable vmemmap_remap_supported flag;
> >>> arch_supports_vmemmap_remap() returns it.
> >>>
> >>> - If true, hugetlb_vmemmap_optimize_bootmem_page() records the sectio=
n
> >>> compound order and the generic section-based path maps bootmem gigant=
ic
> >>> pages to the shared tail page while the vmemmap is being populated.
> >>> There is no late per-folio optimization for bootmem, so the "Optimize
> >>> bootmem folios that were not pre-HVOed" patch and the skip logic in
> >>> hugetlb_vmemmap_optimize_folios() go away.
> >>>
> >>> - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot CPU
> >>> decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. If
> >>> HVO is off, or the boot CPU lacks the feature, the capability is not
> >>> enabled and no CPU is penalized.
> >>>
> >>> - arm64's vmemmap_populate() no longer calls
> >>> section_vmemmap_optimization_disable(); it is identical to the base.
> >>> Altmap-backed vmemmap is still disabled by the generic
> >>> __populate_section_memmap().
> >>>
> >>> - Device DAX does not need in-place remapping, so the hook is
> >>> HVO-specific and does not gate DAX's section-based optimization.
> >>> arm64's vmemmap_free() already drops the per-PTE references to the
> >>> shared tail page with __free_pages(), so the teardown works.
> >>>
> >>> Open questions
> >>>
> >>> - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable when
> >>> HVO is enabled at boot?
> >>>
> >>> This is the main policy question. I think rejecting the CPU is accept=
able
> >>> because HVO is a boot-time opt-in, and the sysctl is read-only; the u=
ser
> >>> can boot with removing hugetlb_free_vmemmap to keep all CPUs. The ker=
nel
> >>> should log the conflict clearly. The trade-off is explicit: current k=
eeps
> >>> the CPU and gives up pre-HVO; this proposal keeps pre-HVO and rejects=
 the
> >>> CPU. The benefit is that the section-based path never allocates the t=
ail
> >>> vmemmap pages of bootmem gigantic pages (the late path allocates them=
 and
> >>> frees them at gather time), which lowers the boot-time memory peak an=
d
> >>> leaves more memory available for gigantic huge page reservations; it =
also
> >>> drops the late per-folio path and the dynamic hook.
> >>>
> >>> What is your thoughts?
> >
> > Muchun, thank you!! I really like this suggestion. I've applied your
> > diff (with a few tweaks).
> >
> >> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON unavai=
lable
> >> on architectures that select ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_=
RO, the
> >> policy handling becomes simpler: HVO can then only be enabled explicit=
ly with
> >> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set th=
e vmemmap-remap
> >> support flag directly from the parsed value and the boot CPU's raw fea=
ture
> >> registers, without a separate init step after parse_early_param(). Tha=
t also
> >> makes the CPU-rejection policy an explicit opt-in: it only applies whe=
n the
> >> user has asked for HVO.
> >>
> >> This seems like a natural fit for the boot-time-only model; I'd be int=
erested in
> >> whether you think it's worth folding into the series.
> >
> > Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
> > me/Google to enable this in our production fleet (where we know there
> > won't be mismatched HW AF support) this way.
>
> We still need to configure the number of hugepages via the command line, =
right?
> Why can't we just add hugetlb_free_vmemmap=3Don to enable HVO while we're=
 at it?
> DEFAULT_ON only saves that one token.

Right, but it means I'll have to go and change the command line
configurations we have in the fleet (or carry a downstream patch). A
minor inconvenience, heh.

>
> Moreover, regarding DEFAULT_ON: I don't think most distributions will ena=
ble it.
> Since it only makes sense when the user already knows the hardware suppor=
ts HW AF,
> DEFAULT_ON seems tailored for customized/private kernels rather than gene=
ral-purpose
> distribution kernels.
>
> >
> > How about this: I'll make DEFAULT_ON `depends on
> > !ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a small
> > comment). Does that sound reasonable to you?
>
> Therefore, I'm not convinced this change is beneficial.

I'll just get rid of DEFAULT_ON for
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, that's fine.

Thanks Muchun! I'll most likely post v6 in early January, and I'll be
a little slow responding to your feedback if you have some more.

James

