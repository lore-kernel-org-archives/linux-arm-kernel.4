Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2496606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MHRIM2jw;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A8VI8sCT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d9Q4J3itOggVYzpZt27VwyCkMizyhBxwPsR4act+Fxw=; b=MHRIM2jwr/lrtAJ2ZfV4mWFHnx
	CVqUD5VtXt4I/0xzpWwVAzonq6KsNmMb8vrc92aQmN7tgzsbaNsbSQ7bbgXuv3ii7ofLA2h6+h1j/
	UQ51HX7PoBl7P8CLcCJLaVkqr9HrNn/ZazSKgQf4wPL2I3tQrYwrhrZnl82jTP0J+7si3pP7QkePq
	JY8y04LoGePYoKbuF2D2WLUSugfXQ/yjC8lq8nunNwdXG4wqfZZBLfp2Vv5GXTQTMlbw/tvopT+5m
	bJKSKIoC1N7h0GmL28EmI1UapU8zDpKq0lsNsDnO7xZEjRFlSGaKD/Y5v6SzhzeivOe4OErsbDldN
	UHx6gKEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Ml-0000000ERjU-3XBK;
	Thu, 03 Dec 2026 11:52:47 +0000
Received: from mail-wr1-x447.google.com ([2a00:1450:4864:20::447])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Mi-0000000ERhe-1sip
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:52:46 +0000
Received: by mail-wr1-x447.google.com with SMTP id ffacd0b85a97d-492b5408dedso4300676f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 03:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298762; x=1796903562; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9Q4J3itOggVYzpZt27VwyCkMizyhBxwPsR4act+Fxw=;
        b=A8VI8sCTCpWwL6XHmmfeD1TKK+bAgoE7GNn8bcvUDawLDt2abxvfGNMcqmYqldRKko
         pD3x+txCiPYL6nHGFS6RrT0TZl8+ngItoKOXNsZTUfI6Ll3CzV9PBl89uX4txQ3VTA4C
         dzBb1xG1kzlfveHFcRYZUCecGCs/1U90unDEIXp+ANKFF6Eww8bV7GoOJufIj8THS3cn
         qNsTOwsoLUkjiiWTPaPH7u28waLeIne9oEu8ycMYJI+A1YFaw+DuD6reiSoUukuK/Mo6
         qhvABdqtnGPpT7NvVE60fEUDdwjroxGRVUrIa7mt/VNuMuBs5yViSHdNoVzKrrsCM485
         +6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298762; x=1796903562;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9Q4J3itOggVYzpZt27VwyCkMizyhBxwPsR4act+Fxw=;
        b=AoRESsKeg8ZRDEsT7xY/33xxwd+p5g64iGolYtnKngY19XZFKOPgsdDQXGpTA9evDh
         t6zN0t8hn+Y2DtvLhAtqUxmFnLZ0diqyEjnQO2sFtLvO0K4vGrYmyaANKhcM9Id7IOYM
         oBJRiociL91AaYzzj/PuBrU2mr1qhZQW77bHL5PpgEBkIfIIbD4P4jqC3HPjX75Rs45r
         V1MK2lsZd5cDwFoYXONF48DiNaM2B6TWDGvvnZ0g9RqUkp5PtzkNWB5U7P62i+iV1/DD
         foot/HFCuUbni2YF7HIstxSVimY0YJ4rkn8TunkAasENGZJgKz7P4WaWkO4ey8j05oJb
         Qg7w==
X-Forwarded-Encrypted: i=1; AL+hErGvkW67GBi16Ko8guTkoGKkeE4I/22ovuhwA3qZMoVIf3ebRKTHbaxE+nrW/xbseUGqcbAI38uZ0etF2b7bOXcm@lists.infradead.org
X-Gm-Message-State: APuU4Z/F02BxN2OsQKMqpXDEMeT/BXITAuPdrRLFInnZ3A9kgT5Zn9yb
	8tF/ernDvnGSqVgSx9Y7Uk0vaPQch9a+eqCGS1vJOWa2As7uTawQO+pCCWfiohfKbp8B8z85iOx
	WLaqCJDpELvNRYA3mjPcM8g==
X-Received: from wrf12-n2.prod.google.com ([2002:a05:6000:43cc:20b0:48e:d59:85ff])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2482:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4bf2f5498f1mr46274626f8f.34.1796298761327;
 Thu, 03 Dec 2026 03:52:41 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:45 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-1-vdonnefort@google.com>
Subject: [PATCH v6 00/24] Huge mapping support for protected VMs
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035244_512385_A42EE09C 
X-CRM114-Status: GOOD (  16.05  )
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, pKVM handles stage-2 mappings and ownership tracking strictly
at the PAGE_SIZE level. This series extends pKVM to support PMD_SIZE
block mappings, thereby enabling Transparent Huge Pages (THP) for
protected guests. hugetlbfs is currently unsupported as it does not
appear as swapbacked.

Summary of changes:

1. Enable host stage-2 block-level annotations:

The host stage-2 being annotated with the GFN of the guest on the
host->guest donation transitions, we allow block-level annotations to
ensure the host stage-2 mapping size matches the guest stage-2.

2. Expand ownership transition HVCs:

Enable the ownership test to work with PMD_SIZE so we can test
transitions supporting more than PAGE_SIZE.

3. Implements the PKVM_HYP_REQ_SPLIT hypervisor request:

Allows the hypervisor to ask the host to split a mapping. This ensures
the guest s2, pkvm_mapping tree and host s2 are always using the same
mapping size.

4. Wires up THP support for protected VMs:

Use a PMD_SIZE mapping for protected VMs whenever
transparent_hugepage_adjust() acknowledge the presence of a huge-mapping
in the VMM stage-1.

Changelog:

v6:
  - Replace stage2_map_prefault_idmap() with stage2_create_unlinked(). (Oliver)
  - Fall back to PAGE_SIZE in protected_pkvm_mem_abort() when
    account_locked_vm() fails for a PMD_SIZE mapping. (Sashiko)

v5 (https://lore.kernel.org/all/20261130155710.2371874-1-vdonnefort@google.com/):
  - Add missing dsb(ishst) to kvm_pgtable_stage2_annotate() (Fuad)
  - Skip ownership selftest with a message when allocation fails (Fuad)
  - Split host_stage2_encode_annotation() and
    host_stage2_decode_gfn_meta() into separate patches (Fuad)
  - Use unpin_user_folio() in __pkvm_pgtable_stage2_split() (Fuad)
  - Align PKVM_HYP_REQ_SPLIT to PMD_SIZE in hyp (Fuad)
  - Various comments and commit message improvements.
  - Rebase on 7.4-rc4

v4 (https://lore.kernel.org/all/20261117174403.58762-1-vdonnefort@google.com/):
  - Pass level instead of size to kvm_pgtable_stage2_table_install(),
    check addr alignment, and fix kernel-doc (Sashiko)
  - Wrap host_stage2_split_gfn_meta() with host_stage2_try() (Sashiko)
  - Drop PKVM_HYP_REQ_SPLIT from pkvm_memunshare_call() (Sashiko)

v3 (https://lore.kernel.org/all/20261102204628.401871-1-vdonnefort@google.com/):
  - Move get_page() in stage2_map_prefault_idmap() from PATCH2 to PATCH1 (Wei-Lin, Mostafa)
  - Set map_data.phys in kvm_pgtable_stage2_annotate() (Sashiko)
  - Propagate -EHWPOISON and -EAGAIN from pkvm_pin_user_pages() to protected_pkvm_mem_abort() (Sashiko)
  - Fall back to PAGE_SIZE when a PMD_SIZE mapping overlaps an existing PAGE_SIZE one (Fuad)
  - Reject !nr_pages in pfn_range_is_valid()
  - Use mmu_invalidate_retry()
  - Rebase on 7.4-rc1

v2 (https://lore.kernel.org/all/20260911135053.146435-1-vdonnefort@google.com/):
  - Reorder patches to make the series bisectable.
  - Check memcache and WARN_ON if stage-2 split fails in __pkvm_host_split_guest()
  - __pkvm_pgtable_stage2_split(): return 0 if the block is already split.
  - kvm_pgtable_stage2_table_install() to let mem_protect handle the stage-2 splitting.
  - Refactor fix_host_ownership() (Wei-Lin)
  - Handle non-linear mappings in fix_host_ownership()
  - Drop _page_ from __pkvm_host_reclaim_page_guest and __pkvm_reclaim_dying_guest_page() (Wei-Lin)
  - Make a separate patch for hyp_poison_range() (Wei-Lin)
  - Use folio_add_pins in __pkvm_pgtable_stage2_split() (Wei-Lin)
  - Hold the mmap_read_lock() for transparent_hugepage_adjust() (Sashiko)
  - Catch 2MiB fault on existing 4KiB fault (Sashiko)
  - Add share/unshare testing of split blocks.
  - Rebased on 7.3-rc2

v1 (https://lore.kernel.org/all/20260803100904.3563942-1-vdonnefort@google.com/)

Vincent Donnefort (24):
  KVM: arm64: Introduce kvm_pgtable_stage2_table_install()
  KVM: arm64: Preserve idmap stage-2 entries on block split
  KVM: arm64: Allow block-level stage-2 annotation
  KVM: arm64: Use block-level annotations when setting up the host
    stage-2
  KVM: arm64: Make pKVM ownership selftest an HVC
  KVM: arm64: Reject zero-sized ranges in pfn_range_is_valid()
  KVM: arm64: Add a range to __pkvm_host_share/unshare_hyp()
  KVM: arm64: Add a range to __pkvm_host_donate_guest()
  KVM: arm64: Add a range to hyp_poison_page()
  KVM: arm64: Add a range to __pkvm_host_reclaim_guest()
  KVM: arm64: Add a range to __pkvm_guest_share_host()
  KVM: arm64: Add a range to __pkvm_guest_unshare_host()
  KVM: arm64: Handle huge mappings in
    __pkvm_host_force_reclaim_page_guest()
  KVM: arm64: Handle huge mappings in __pkvm_vcpu_in_poison_fault()
  KVM: arm64: Add a range to pKVM ownership selftest
  KVM: arm64: Warn on pKVM guest stage-2 block collapse
  KVM: arm64: Add vcpu conduit for pkvm_hyp_req
  KVM: arm64: Factor out host_stage2_encode_annotation()
  KVM: arm64: Return VM handle from host_stage2_decode_gfn_meta()
  KVM: arm64: Add __pkvm_host_split_guest HVC
  KVM: arm64: Extend pKVM page ownership selftests to cover guest block
    split
  KVM: arm64: Add PKVM_HYP_REQ_SPLIT
  KVM: arm64: Raise PKVM_HYP_REQ_SPLIT on guest to host sharing
  KVM: arm64: Stage-2 huge mappings for protected VMs

 arch/arm64/include/asm/kvm_asm.h              |  14 +-
 arch/arm64/include/asm/kvm_hcall.h            |  10 +-
 arch/arm64/include/asm/kvm_host.h             |  31 +
 arch/arm64/include/asm/kvm_pgtable.h          |  13 +
 arch/arm64/include/asm/kvm_pkvm.h             |  35 +-
 arch/arm64/kvm/handle_exit.c                  |   3 +
 arch/arm64/kvm/hyp/include/nvhe/mem_protect.h |  25 +-
 arch/arm64/kvm/hyp/include/nvhe/memory.h      |   5 +
 arch/arm64/kvm/hyp/include/nvhe/pkvm.h        |   6 +-
 arch/arm64/kvm/hyp/nvhe/ffa.c                 |  12 +-
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  43 +-
 arch/arm64/kvm/hyp/nvhe/mem_protect.c         | 598 ++++++++++++------
 arch/arm64/kvm/hyp/nvhe/pkvm.c                |  41 +-
 arch/arm64/kvm/hyp/nvhe/setup.c               | 165 +++--
 arch/arm64/kvm/hyp/pgtable.c                  | 172 +++--
 arch/arm64/kvm/mmu.c                          | 128 ++--
 arch/arm64/kvm/pkvm.c                         | 237 ++++++-
 arch/arm64/kvm/trace_pkvm.h                   |   4 +-
 18 files changed, 1108 insertions(+), 434 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.911.g883d8bcb20-goog


