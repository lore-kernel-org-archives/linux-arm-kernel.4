Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59FC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 06:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tyZoihuI;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hbUYHu+H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=43nBZIsN1ZTHRfLcyZd8JuQ67AyfJ78p0hblBGGjsN0=; b=tyZoihuI3gXSTS
	pI64x7Pe8MBULlgU/wJ74sTVRmwzr8vz/hKKNo+3Q+f/QVo7wXcxnabnthkDXcb5Olr4cUX+oSqPt
	nvbRKplEvsc9wMzGBX0bKvLw7YFzeaRwVJJOijOHCAD9ZzBntl4V+D++a8yUZVxKUN9ihawUH+u+I
	wX14cLIiZ9bGPX7xGqWs8g88XNa3dWlgy2ZvaE9lXJC1TvGgSFmLUTk9o0+Gz16p1ZrPzPSrXme7J
	n1TS3T+IYAJWGlZ2Juc/QjpzK5HZlxEokItxCSRk6igHZuC+fFbct+EaF4jy55jsBE3VCj+ryjTgK
	Os7TJ2PUgEyDSKGTBmPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLqY-00000009hu1-0uNJ;
	Tue, 15 Dec 2026 06:17:10 +0000
Received: from out-49.mta0.migadu.com ([2001:41d0:1004:224b::31] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLqU-00000009htX-2Tlc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 06:17:08 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=43nBZIsN1ZTHRfLcyZd8JuQ67AyfJ78p0hblBGGjsN0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797315422; v=1; x=1797920222;
 b=hbUYHu+H9FQ+6ereg0vvVVqCILjbpPBr/orzlR3jykGNMdkijq3JgA4RL+7TfmdMYbEeF80K
 gRvhXwiLFbt6vb3x0klkSZEOl9c3pQLz/6DR6hUDdUzYxmNyEbMpbWXNQ75ZWZdJH/z6m2suqD+
 AQD4ZY0frJGpT43PXLCzORVo=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 760f51d0004b8bf3;
	Tue, 15 Dec 2026 06:17:01 +0000
X-Mizu-Trace-ID: 760f51d0004b8bf3
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v5 00/18] Another attempt at HVO support on arm64
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CADrL8HWV5TnZEa8BDNKS5eU-Frx8Wm+dO6iHCp2+LRTA=K+KpQ@mail.gmail.com>
Date: Tue, 15 Dec 2026 14:16:47 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Will Deacon <will@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>,
 Nikos Nikoleris <nikos.nikoleris@arm.com>,
 Linu Cherian <linu.cherian@arm.com>,
 Mark Rutland <mark.rutland@arm.com>,
 David Hildenbrand <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Nanyong Sun <sunnanyong@huawei.com>,
 Yu Zhao <yuzhao@google.com>,
 Frank van der Linden <fvdl@google.com>,
 David Rientjes <rientjes@google.com>,
 linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <80ECD6C5-1B8F-4E4D-B83B-4118444A80D5@linux.dev>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev>
 <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
 <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com>
 <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
 <CADrL8HWV5TnZEa8BDNKS5eU-Frx8Wm+dO6iHCp2+LRTA=K+KpQ@mail.gmail.com>
To: James Houghton <jthoughton@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_221706_971355_8ED44178 
X-CRM114-Status: GOOD (  29.76  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 14, 2026, at 22:26, James Houghton <jthoughton@google.com> =
wrote:
>=20
> On Sat, Dec 12, 2026 at 4:45=E2=80=AFAM Muchun Song =
<muchun.song@linux.dev> wrote:
>>> On Dec 12, 2026, at 00:16, James Houghton <jthoughton@google.com> =
wrote:
>>>=20
>>> On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song =
<muchun.song@linux.dev> wrote:
>>>>> On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> =
wrote:
>>>>> Hi James,
>>>>>=20
>>>>> I've been going through the v5 series and would like to propose a =
different
>>>>> alternative for the boot-time decision on arm64. The idea is to =
decide
>>>>> once, from the boot CPU, whether HVO can be used, and to let the =
existing
>>>>> section-based vmemmap optimization optimize bootmem gigantic pages =
instead
>>>>> of optimizing them later with the per-folio path.
>>>>>=20
>>>>> Current structure:
>>>>>=20
>>>>> v5 disables the section-based optimization in arm64's
>>>>> vmemmap_populate() because arch_supports_vmemmap_remap() is only =
known
>>>>> after the cpufeature framework is initialized, which is after the =
vmemmap
>>>>> has been populated. Bootmem gigantic pages are then optimized in
>>>>> gather_bootmem_prealloc() with the per-folio path, which requires =
the
>>>>> dynamic "false early, true later" hook contract and the
>>>>> skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
>>>>>=20
>>>>> The BBM-through-AF capability is =
ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE, so
>>>>> a boot-time secondary CPU that lacks the feature clears the =
capability and
>>>>> HVO is disabled; only CPUs onlined after the capabilities are =
finalized are
>>>>> rejected.
>>>>>=20
>>>>> Proposed alternative
>>>>>=20
>>>>> - In setup_arch(), after parse_early_param() and before
>>>>> mm_core_init_early(), check the boot CPU's raw feature registers:
>>>>> ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
>>>>> whether HVO was requested with hugetlb_free_vmemmap=3D.
>>>>>=20
>>>>> - Store the result in a stable vmemmap_remap_supported flag;
>>>>> arch_supports_vmemmap_remap() returns it.
>>>>>=20
>>>>> - If true, hugetlb_vmemmap_optimize_bootmem_page() records the =
section
>>>>> compound order and the generic section-based path maps bootmem =
gigantic
>>>>> pages to the shared tail page while the vmemmap is being =
populated.
>>>>> There is no late per-folio optimization for bootmem, so the =
"Optimize
>>>>> bootmem folios that were not pre-HVOed" patch and the skip logic =
in
>>>>> hugetlb_vmemmap_optimize_folios() go away.
>>>>>=20
>>>>> - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot =
CPU
>>>>> decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. =
If
>>>>> HVO is off, or the boot CPU lacks the feature, the capability is =
not
>>>>> enabled and no CPU is penalized.
>>>>>=20
>>>>> - arm64's vmemmap_populate() no longer calls
>>>>> section_vmemmap_optimization_disable(); it is identical to the =
base.
>>>>> Altmap-backed vmemmap is still disabled by the generic
>>>>> __populate_section_memmap().
>>>>>=20
>>>>> - Device DAX does not need in-place remapping, so the hook is
>>>>> HVO-specific and does not gate DAX's section-based optimization.
>>>>> arm64's vmemmap_free() already drops the per-PTE references to the
>>>>> shared tail page with __free_pages(), so the teardown works.
>>>>>=20
>>>>> Open questions
>>>>>=20
>>>>> - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable =
when
>>>>> HVO is enabled at boot?
>>>>>=20
>>>>> This is the main policy question. I think rejecting the CPU is =
acceptable
>>>>> because HVO is a boot-time opt-in, and the sysctl is read-only; =
the user
>>>>> can boot with removing hugetlb_free_vmemmap to keep all CPUs. The =
kernel
>>>>> should log the conflict clearly. The trade-off is explicit: =
current keeps
>>>>> the CPU and gives up pre-HVO; this proposal keeps pre-HVO and =
rejects the
>>>>> CPU. The benefit is that the section-based path never allocates =
the tail
>>>>> vmemmap pages of bootmem gigantic pages (the late path allocates =
them and
>>>>> frees them at gather time), which lowers the boot-time memory peak =
and
>>>>> leaves more memory available for gigantic huge page reservations; =
it also
>>>>> drops the late per-folio path and the dynamic hook.
>>>>>=20
>>>>> What is your thoughts?
>>>=20
>>> Muchun, thank you!! I really like this suggestion. I've applied your
>>> diff (with a few tweaks).
>>>=20
>>>> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON =
unavailable
>>>> on architectures that select =
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, the
>>>> policy handling becomes simpler: HVO can then only be enabled =
explicitly with
>>>> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set =
the vmemmap-remap
>>>> support flag directly from the parsed value and the boot CPU's raw =
feature
>>>> registers, without a separate init step after parse_early_param(). =
That also
>>>> makes the CPU-rejection policy an explicit opt-in: it only applies =
when the
>>>> user has asked for HVO.
>>>>=20
>>>> This seems like a natural fit for the boot-time-only model; I'd be =
interested in
>>>> whether you think it's worth folding into the series.
>>>=20
>>> Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
>>> me/Google to enable this in our production fleet (where we know =
there
>>> won't be mismatched HW AF support) this way.
>>=20
>> We still need to configure the number of hugepages via the command =
line, right?
>> Why can't we just add hugetlb_free_vmemmap=3Don to enable HVO while =
we're at it?
>> DEFAULT_ON only saves that one token.
>=20
> Right, but it means I'll have to go and change the command line
> configurations we have in the fleet (or carry a downstream patch). A
> minor inconvenience, heh.
>=20
>>=20
>> Moreover, regarding DEFAULT_ON: I don't think most distributions will =
enable it.
>> Since it only makes sense when the user already knows the hardware =
supports HW AF,
>> DEFAULT_ON seems tailored for customized/private kernels rather than =
general-purpose
>> distribution kernels.
>>=20
>>>=20
>>> How about this: I'll make DEFAULT_ON `depends on
>>> !ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a =
small
>>> comment). Does that sound reasonable to you?
>>=20
>> Therefore, I'm not convinced this change is beneficial.
>=20
> I'll just get rid of DEFAULT_ON for
> ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, that's fine.

Sounds good to me. Happy holidays.

>=20
> Thanks Muchun! I'll most likely post v6 in early January, and I'll be
> a little slow responding to your feedback if you have some more.
>=20
> James



