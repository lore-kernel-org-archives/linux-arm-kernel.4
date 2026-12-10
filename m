Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12CF606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iMCb6+Lq;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HrljKmQi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=; b=iMCb6+LqBA5NaYaJ7qtupo165u
	Lp08sQZj3M8o+zprJxha51TxiphT3PBLTiTivJFvAERTCWMOYJNkiEg3Wl5veI1mjvjj2MDVGXN4e
	vKAcAIr6qZqnkEV55um1Nu7xAVMugJ6X5KY1Yx6Avoo4WZ677MlkGQxrSwPL2uIAnMj8R3aM8jD6X
	WlZvqr+Awnk7xofyFUkGmNeK4PgvFBV1GZHwBGAZYkdZ4aJU/to7SCs/yQx314fEwoT/IprlLMRwr
	WGUDHzrfABt82HvpEguGaSlL7WYPWlNOTHmhJvh3phOvK5ySS+ueYT75pVGhaVbgGqDD7QaVY6fNv
	XqcM58lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlp-0000000Dl2Z-1tvP;
	Thu, 10 Dec 2026 03:24:37 +0000
Received: from mail-pj1-x1048.google.com ([2607:f8b0:4864:20::1048])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlm-0000000Dl28-3Uvi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:36 +0000
Received: by mail-pj1-x1048.google.com with SMTP id 98e67ed59e1d1-3b85f5db031so173977a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873073; x=1797477873; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=;
        b=HrljKmQi4G5c2J4NQXz+sZPm4sH/97bSLZsxW4D8Rr51Wk/YlNGbzVKOCi2qh3Gbgm
         pqbJ56zX2b2ObKDEoGRzVESMJb1oo+HN7LjKLC7fUFC/iCFXwbq/k3NpBBIXw0Ak5jF6
         xgB+CM97UK2EBpHivRYUK8ZP8J3+9ZraLU7MzHjDso53ECYaSutcRRKcYwctF5AUtFjt
         hhcqOkTJeyfkQyjjTWfH7aJl/7xbS57HkoT0ITeb9U1b35PeUwWzmPpr0rTR3rbzjw9v
         /ynoqNmesIcOZ3/jjlKIr0lfs1e9dmrCBXVAPFBOJTSCDfzbQkCKnc5btS2QlH4kOKa9
         nFDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873073; x=1797477873;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfb6gUMxKpsPw3O3FIWZkRWokyOhNbiQwGLuzFJ6MPo=;
        b=J7TE0MVJip+/sFXco+IhN+E+MfV+Q3jTTVuzrPL8Dgx17dGPaRutMLjlT1d/mFf90R
         BJN0mX8w3KFitmvDoDC8/M5bZbxCjy2L4aq2sdV2fddyZgcyOltJYxjTXpI1ew2HHKYu
         9L7X0bfNpvZF39utsllt0QrmEMGLF+5myDKCg3nn+dH/jXheceLY0lTtWaU1Kz603Big
         Svo1E49yGChbHPE1Owyg1uuZky+mVE6sduTbD7wuhVjox62vEWYW642eOA4LpYaFQbsH
         7ShRbq9VKH8qj1tFEb9Ow5iJuZ2L6GCEznvF1qTq4VC0K4xQkT/clTGrYPvyP8q+EA9b
         yTVA==
X-Forwarded-Encrypted: i=1; AL+hErHpkE0FAn8NsYHnwfjwm+7qt+HzOTsHVNm+E5/1AVzilc9NTiEpl9c86rBEpgkkREJS3Ymqblut2aSHQw1wIrkR@lists.infradead.org
X-Gm-Message-State: AB4q+uFlrEnI90eE7Btj4qeVtRmRSe5GrVeURDLipeQM7NJRAclfkauL
	WhTqth7MFYW52EsRbiir4xOkwctC9ItyB50H7dOHo2Y1F+UnqbwHBX5IMSo5Wntekt4HoY0QGCl
	1I+F5bEAPf8MdVCkDKVwWfg==
X-Received: from pjzb5.prod.google.com ([2002:a17:90a:e385:b0:3b5:8d70:10ea])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:58ed:b0:3b4:fcba:8c53 with SMTP id 98e67ed59e1d1-3b86f6ce7dbmr4945848a91.21.1796873072581;
 Wed, 09 Dec 2026 19:24:32 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:08 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-1-jthoughton@google.com>
Subject: [PATCH v5 00/18] Another attempt at HVO support on arm64
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192434_890944_B2C72FAB 
X-CRM114-Status: GOOD (  32.88  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This is v5 of the series to enable HVO on arm64.

This version of the series is based on mm-new (fb7215802075), which now
includes Muchun's "mm: Simplify HugeTLB vmemmap optimization code" v2.

I've uploaded the series here as well:
  http://github.com/48ca/linux hvo-v5

As with last time, the last 5 patches are optional, and I've tagged
them as RFC, as it's unclear if using the AF trick to do BBM-less block
-> table transitions is architecturally sound without BBML3. The patches
should be mergeable if it is in fact sound.

Changes since v4:

- Rebased onto Muchun's "mm: Simplify HugeTLB vmemmap optimization
  code" v2:

  - Patch 5: hugetlb_vmemmap_optimizable_size() is gone, so
    arch_supports_vmemmap_remap() is now checked in
    hugetlb_vmemmap_optimizable(), and also in
    hugetlb_vmemmap_optimize_folio(), which no longer checks the hstate.

  - Patch 6: hugetlb_vmemmap_optimize_folios() no longer skips
    already-optimized folios, so this patch now skips pre-HVOed bootmem
    folios in both passes itself. It also checks for an empty list
    before checking the hstate, which is NULL for nodes without bootmem
    folios. (Thanks Kefeng!) The checks before taking
    vmemmap_remap_rwsem that Sashiko asked for on v4 are now part of
    mm-new.

- Patches 2 and 4: flush the remapped range on error in
  vmemmap_remap_range() even when VMEMMAP_DEFER_TLB_FLUSH is set,
  instead of flushing in hugetlb_vmemmap_restore_folios() on any error.
  This avoids spurious flush_tlb_all() broadcasts when restore fails
  with -ENOMEM before modifying any PTEs. (internal Sashiko review)

- Patch 3: restoring a partially optimized folio no longer splits
  vmemmap PMDs that are still block mappings, as they cannot map the
  shared tail page. (internal Sashiko review)

- Patches 4 and 14: documented the return value and calling context of
  vmemmap_update_pte() and vmemmap_update_pmd(). (internal Sashiko
  review)

- Patch 11: HVO is not supported with 36-bit VAs, where the 16G
  memstart alignment needed for vmemmap optimization would waste half
  of the linear region. (internal Sashiko review)

- Patch 13 (selftest): enable HVO through the sysctl if it is disabled
  and writable instead of skipping, don't start workers whose /proc
  files are missing, avoid spinning in the hotplug worker when there
  are no removable memory blocks, fall back to full dmesg if the marker
  is missing, and add the fault injection and HVO default-on options to
  the mm selftest config. (internal Sashiko review)

- Patch 14 [RFC]: the generic vmemmap_update_pmd() is now only defined
  with CONFIG_MMU, fixing the build for CONFIG_MMU=n. (Sashiko)

I have not changed vmemmap_update_pte() to return void, as Muchun
suggested; please see my reply from v2[2]. I'd appreciate any thoughts
from the arm64 folks on this.

v4: https://lore.kernel.org/linux-mm/20261201150801.2239894-1-jthoughton@google.com/
v3: https://lore.kernel.org/linux-mm/20261122184453.2668189-1-jthoughton@google.com/
v2: https://lore.kernel.org/linux-mm/20261003002123.505555-1-jthoughton@google.com/
v1: https://lore.kernel.org/linux-mm/20260708031129.3503195-1-jthoughton@google.com/

Claude Opus 5.5 was used while drafting this version of the series.
Like the last versions, it was used to draft the selftests, and in this
version, it helped address review feedback.

Thanks!

And now for the rest of the background of these patches, updated from
v4's cover letter:

-- Background and Structure --

This patch series uses a trick with the Access Flag on CPUs that support
hardware update of the AF to update vmemmap page table entries without
introducing a time window where CPUs accessing the vmemmap might fault.

By avoiding faults, the HugeTLB vmemmap optimization (HVO) can be
implemented correctly on arm64 in a much more straightforward way than
previously attempted, most recently here[1] (please see [1] for a
breakdown of the other approaches attempted before).

For large-memory systems that allocate most of their available memory to
HugeTLB, HVO saves a huge amount of memory (1.5% of system memory).

This series has a few parts:
  1. Use LDCLR to clear the AF for PTEs (patch 1).
  2. Some preliminary HVO changes to support HVO on Arm (patches 2-7).
  3. arm64 changes to enable HVO (patches 8-11).
  4. Fault injection and a stress test (patches 12-13).
  5. Drop the BBML3 requirement for HVO (patches 14-18).

Part 5 is optional, and whether or not the claims it makes about the Arm
memory model are accurate is not 100% clear.

-- The AF trick --

The trick is that translations with the AF unset cannot be cached in the
TLB (see Rule R_DWZCQ in the Arm ARM), so they can be atomically updated
without needing a full break-before-make sequence.

So the PTE update sequence becomes:
  1. Atomically clear the AF on the existing PTE.
  2. Invalidate the TLB.
  3. cmpxchg the AF=0 PTE with the new PTE. If this fails, goto 1.

If there is a CPU on the system that does not support hardware access
flag updates, clearing the AF is problematic, as those CPUs might fault
on the vmemmap usage. Therefore, HVO compatibility checks all CPUs for
HW AF updates.

-- Application to HVO --

HVO relies on the following page table transitions:
  - When enabling HVO for a page, PMD block entries in the vmemmap are
    shattered into PMD table entries. The first vmemmap page of the
    folio is copied to a newly allocated page and remapped to it, and
    the remaining PTEs are remapped to a shared page of tail struct
    pages (that is, there is an OA change for every PTE).
  - When disabling HVO for a page, the PTEs that map the shared tail
    page are remapped to newly reallocated pages of struct pages. The
    PMD block -> table transition is not undone.

In part 3 of this series, I use the Access Flag trick to do the PTE
updates. We rely on BBML3 for the PMD block -> table transition.

In part 5, I re-use the Access Flag trick to do the PMD block -> table
transition without needing BBML3. For systems that support BBML3, the
logic is unchanged.

Because the in-place updates can fail (if the cmpxchg keeps losing the
race with hardware AF updates), HVO now handles failures at any point:
a failed optimization is rolled back, and if the rollback or a later
restore fails, the folio is left partially optimized (and remains marked
as such) rather than being freed with a broken vmemmap.

-- Late-onlining of CPUs that do not support HW AF --

HVO support is modeled as an early local CPU feature (called "BBM
through AF"). It is checked on every early CPU. If not all early CPUs
support the feature, attempts to HVO pages will fail, and the HVO sysctl
will be hidden. If it is enabled, late CPUs that do not support it are
rejected.

To avoid penalizing systems that have asymmetric support for
BBM-through-AF (i.e., HW AF, as BBML3 cannot be mismatched),
BBM-through-AF will check that HVO is in fact enabled.

Because BBM-through-AF needs to know if HVO will be enabled when CPU
features are detected, HVO cannot be dynamically enabled, hence the
patches that do this. (There are other ways to solve this, please see
v1).

-- Litmus test --

The following Herd litmus test demonstrates the PTE update routine:

  AArch64 TTDFaultlessUpdate
  Variant=vmsa
  TTHM=HA
  {
   uint64_t x=1;
   uint64_t y=2;
   [PTE(x)]=(oa:PA(x), af:1);
   0:X0=PTE(x); 1:X0=PTE(x);
   0:X1=x; 1:X1=x;
   pteval_t 0:X2=(oa:PA(x), af:0);
   pteval_t 0:X3=(oa:PA(y), af:1);
  }
   P0                | P1             ;
   LDR X4,[X0]       | L0:            ;
   MOV X5,X4         | LDR X2,[X1]    ;
   CAS X4,X2,[X0]    |                ;
   DSB ISHST         |                ;
   LSR X9,X1,#12     |                ;
   TLBI VAALE1IS,X9  |                ;
   DSB ISH           |                ;
   ISB               |                ;
   CAS X2,X3,[X0]    |                ;
  exists
    0:X5=0:X4 /\ (* First CAS must succeed *)
    (fault(P1:L0) \/ ~(1:X2=2 \/ 1:X2=1))

  (* This test should not contain "Warning-BBM-expected". *)

-- Testing --

I've tested this series with the included selftest, which stresses
the optimization, unoptimizing, and failure cases.

[1] https://lore.kernel.org/linux-arm-kernel/20241107202033.2721681-1-yuzhao@google.com/
[2] https://lore.kernel.org/linux-mm/CADrL8HWNaurYHGnpvC9qwr6bVU74YhhucCuhoVYcvqmSX+R6+Q@mail.gmail.com/

James Houghton (18):
  arm64/pgtable: Clear AF with LDCLR on supported systems
  hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
  hugetlb_vmemmap: Leave pages partially HVOed upon restore failure
  hugetlb_vmemmap: Use vmemmap_update_pte to update in-use PTEs
  hugetlb_vmemmap: Allow architectures to dynamically disallow HVO
  hugetlb: Optimize bootmem folios that were not pre-HVOed
  hugetlb_vmemmap: Allow architectures to make HVO enablement boot-time
    only
  arm64: Add bbm_through_af capability
  arm64: Implement vmemmap_update_pte using the AF trick
  arm64/mm: Align vmemmap to maximal folio size
  arm64: Support hugetlb vmemmap optimization
  hugetlb_vmemmap: Add fault injection for in-place vmemmap PTE updates
  selftests/mm: Add HugeTLB vmemmap optimization stress test
  hugetlb_vmemmap: Use vmemmap_update_pmd for replacing in-use PMDs
  arm64: Implement vmemmap_update_pmd using AF trick
  arm64: Drop BBML3 requirement for HVO
  hugetlb_vmemmap: Add fault injection for in-place vmemmap PMD splits
  selftests/mm: Add HVO pmd-split fault injection tests

 .../admin-guide/kernel-parameters.txt         |   2 +
 Documentation/admin-guide/sysctl/vm.rst       |   3 +
 .../fault-injection/fault-injection.rst       |   8 +
 arch/arm64/Kconfig                            |   2 +
 arch/arm64/include/asm/cpufeature.h           |   5 +
 arch/arm64/include/asm/pgalloc.h              |  61 +++
 arch/arm64/include/asm/pgtable.h              |  74 +++-
 arch/arm64/kernel/cpufeature.c                |  48 ++
 arch/arm64/mm/init.c                          |  18 +-
 arch/arm64/mm/mmu.c                           |   9 +
 arch/arm64/tools/cpucaps                      |   1 +
 fs/Kconfig                                    |   3 +-
 include/linux/pgalloc.h                       |  27 ++
 include/linux/pgtable.h                       |  43 ++
 lib/Kconfig.debug                             |   9 +
 mm/Kconfig                                    |   7 +
 mm/hugetlb.c                                  |   7 +
 mm/hugetlb_vmemmap.c                          | 191 ++++++--
 mm/hugetlb_vmemmap.h                          |   3 +
 tools/testing/selftests/mm/Makefile           |   2 +
 tools/testing/selftests/mm/config             |   4 +
 .../selftests/mm/hugetlb_vmemmap_stress.sh    | 412 ++++++++++++++++++
 .../selftests/mm/ksft_hugetlb_vmemmap.sh      |   4 +
 tools/testing/selftests/mm/run_vmtests.sh     |   4 +
 24 files changed, 906 insertions(+), 41 deletions(-)
 create mode 100755 tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
 create mode 100755 tools/testing/selftests/mm/ksft_hugetlb_vmemmap.sh


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1.987.g2ec0ab4260-goog


