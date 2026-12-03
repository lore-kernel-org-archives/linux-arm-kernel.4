Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D55B606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nn0YOdis;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HiEHLHd4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=A+vbO49cI1QwV5SU0U1H8NH+hH1HsvYW9696t/sdnsM=; b=Nn0YOdisHJqlnymxAAHDpF6jHK
	M1E0X7bzRSR1x3t3BqecSzPvhp9gxOi5ISin34XaFoa82K/1yHqJlhYJQfscBBW456Et+18K60UWT
	+AE+GduGkbrd/QBXohtg0WPaVsPF92YvdJHwhK0Jh0Go8JiUoj4MTqH+3k6oclKEXJEoAn4LJbR2d
	DsXLO6gZNvXSyLtOEEdPqlKfKGKDkflLq1qOOF1GaGi6V0flaUdJEWqb9SEzMtnijL154IwEvRHHV
	hAD2tULBQ8WpMIXdQbWDqLA11Lbq/+xvNTIPCpeCVSzIrucndWfaHAKgWzhomlLalskOjF5K/+1Jb
	pHWERP+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4WA-0000000EKAu-0ZQ1;
	Thu, 03 Dec 2026 10:58:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4W5-0000000EK9c-1pZH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:58:24 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E94761477;
	Thu,  3 Dec 2026 02:58:14 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4D0943F86F;
	Thu,  3 Dec 2026 02:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796295497; bh=+k279guhtZaHIYzLH8TONk9dBIwltmIfZB5m2o9L4Tg=;
	h=From:To:Cc:Subject:Date:From;
	b=HiEHLHd4wG3nENycRiDonhqutOk9x3++H+gvHiEwo0QZEXpn4+Te3U250ayQyKLC0
	 lhW+5mMoeak37eZP+1cwBT9yPy3J1lJX5P3B0BehTLYtO9Jf1lhgxJuoEVQk/hw0SB
	 e6kCmwc+8avXjAA5W54h3Ou/6ya03xfgAUefgs7Y=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/4] KVM: arm64: nv: VNCR page mapping fixes
Date: Thu,  3 Dec 2026 10:58:01 +0000
Message-Id: <20261203105805.165749-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_025821_900390_F39CB31F 
X-CRM114-Status: GOOD (  11.26  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the VNCR fixmap offset on hosts with 16K or 64K pages and inject
the fault recorded by the stage-1 walker when an AF update fails.
Add a selftest for both fixes. The last patch allows cacheable PFNMAP
memory to back the VNCR page.

Testing for patch 4:

On an FGT-capable host with L1's RAM backed by cacheable PFNMAP, the L2
hypervisor repeatedly took an SEA before the patch and booted with it.

On Neoverse-N2, an NV2 VTTBR_EL2 read from a cacheable PFNMAP VNCR page
in a read-only memslot took an SEA with gfn_to_hva_memslot() and read
the expected value with gfn_to_hva_memslot_prot().

On a Neoverse-N2 host with 4K pages, both writable and read-only
memslots passed the cacheable PFNMAP read, non-cacheable PFNMAP and
PROT_NONE rejection, and concurrent PFNMAP/shmem replacement tests.
Both 5-second remap runs completed without a spurious SEA or bad read;
an instrumented run confirmed that both the fault-in error and
cacheability failure paths hit concurrent invalidations and retried.
nv_vncr_abort passed 3/3.

Changes since v3:
- Rebase onto v7.4-rc4.
- Patch 1: use the cached HPA in __compute_hcr(), align the address
  passed to __set_fixmap(), and clarify the granule requirements (Marc).
- Patch 3: document the 16K and 64K test results and that the test runs
  with nested stage-2 disabled (Marc).
- Patch 4: shorten the cacheability helper comment (Marc), move the
  test descriptions to the cover letter (Marc), and defer the SEA
  injection for PFN fault-in errors and non-cacheable results until
  after the existing mmu_invalidate_retry() check under mmu_lock.

Changes since v2:
- New patch 1 (Sashiko).
- Patch 3: size the read-only memslot to whole host pages, and map the
  VNCR page at a VA whose bits [15:12] differ from those of its PA
  (Sashiko).

Changes since v1:
- New patches 2 and 3 (Sashiko).
- Patch 4: get the HVA with gfn_to_hva_memslot_prot() so that a VNCR
  page in a read-only memslot is not rejected (Sashiko).
- Patch 4: limit the stage-2 comparison in the commit message to
  VM_PFNMAP and VM_MIXEDMAP VMAs.

v3: https://lore.kernel.org/r/20261128011447.3588988-1-justin.he@arm.com
v2: https://lore.kernel.org/r/20261125024426.3464050-1-justin.he@arm.com
v1: https://lore.kernel.org/r/20261124025336.4107575-1-justin.he@arm.com

Jia He (4):
  KVM: arm64: nv: Locate the VNCR page in the host page from its PA
  KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
  KVM: arm64: selftests: Add a test for VNCR_EL2 translation faults
  KVM: arm64: nv: Allow the L1 VNCR page in cacheable PFNMAP memory

 arch/arm64/include/asm/kvm_mmu.h              |   2 +
 arch/arm64/include/asm/kvm_nested.h           |  20 ++
 arch/arm64/kvm/hyp/vhe/switch.c               |   7 +-
 arch/arm64/kvm/mmu.c                          |   2 +-
 arch/arm64/kvm/nested.c                       |  82 ++++---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/nv_vncr_abort.c       | 221 ++++++++++++++++++
 7 files changed, 296 insertions(+), 39 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.34.1


