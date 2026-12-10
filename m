Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C564606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=euUdbvw+;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Brus3YnF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qHAEtYyxWSNrI0qpVJHtdJqDoxRIg39nAHPSZJyp+Ic=; b=euUdbvw+ggGSLnvJSt7hO7enN2
	YzvR7FElnhv8EZ+5lzMjIocl2XFx2Ijl1yWsJLZMZFjvssDRdw3kYZChj7zB8KMa0kz81ey3gUofG
	UWE4DbaMhdARvjoa8gMzhi8lDXdOy8eh0cTT74GHTToCgG/9UPVSlPEQtoKTEV2w2BWbz/izfv+q9
	QCHCbiwudAySQ4sXex/XF3b3wYLRmlGCr1SIMXZpQlSoCFukKi0BFUku7RGZukYJHtxkf0HrkRJ5Y
	Y5DhfvZZeK91PGVyaY97nM0NjAajujbjrGGmkDbtNxZrpHEvi4u0tcKNePSI8FSMUJavG5mV2fT/w
	ZpR5lfEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbzx-0000000EfG1-2GMs;
	Thu, 10 Dec 2026 11:07:41 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbzu-0000000EfED-14l6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:07:39 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ED1B61476;
	Thu, 10 Dec 2026 03:07:33 -0800 (PST)
Received: from e122027.cambridge.arm.com (e122027.cambridge.arm.com [10.0.129.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 203F83F7B4;
	Thu, 10 Dec 2026 03:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796900856; bh=2MX36BSJQIDC7/xXMhBCitDdDbCy3phuMqkJRF26DqY=;
	h=From:To:Cc:Subject:Date:From;
	b=Brus3YnFAQddz0ICE5Hi0n4pN8laQKeixGM3kG353hCXeAzdApS3A1jU59dW+ouMk
	 3D4V24XgO+FtqEKaIBKzeUg+h4X8THfMRWAQWFenQdOO/J9xrEeJbAZjsV0GznveIJ
	 TV9I8zv80n6+c6VamREntI1Gq+mZbPemSHLfZJ3w=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Steven Price <steven.price@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	linux-coco@lists.linux.dev,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>
Subject: [PATCH v7 00/11] KVM: arm64: CCA: Prepare Realm memory management
Date: Thu, 10 Dec 2026 11:07:10 +0000
Message-ID: <20261210110722.31693-1-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030738_388488_DA9DA438 
X-CRM114-Status: GOOD (  18.51  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the memory management plumbing for CCA, building on the
basic RMM support [1]. Thanks to everyone who reviewed and tested the
earlier versions. Although the changes are relatively minor this time, I
haven't kept the Tested-by tags as I'd appreciate it if you could double
check everything still works.

The patches introduce internal Realm VM state, prepare Realm stage-2
setup and teardown, and provide RTT mapping and invalidation helpers.
Realm memslots are restricted to the lower half of the IPA space because
the protected and shared halves alias each other. The final patch
connects the helpers to KVM's stage-2 MMU operations.

This is the memory management portion of the larger Realm host series.
Realm descriptor creation, REC entry and exit, activation, and the new
uAPI follow in the integration stack. This series alone does not enable
Realm creation.

The integration branch [2] includes Realm creation, REC entry and exit,
and the remaining host support on top of this series. The MM branch [3]
contains just this series.

Changes since v6:
- Clarify which Realm lifecycle states are internal to KVM.
- Account the SRO allocation to the VM. Improve private invalidation's
  cache top-up retry and continue after an undelegation error.
- Serialize final Realm teardown with configuration changes. Correct
  the RTT walk at the end of a partial range, and retain references
  to root RTT pages that may remain delegated on teardown failure.
- Retry mapping an already delegated page instead of assuming another
  vCPU installed its mapping. Pin remaining pages when failed
  undelegation leaves progress unknown.
- Warn and reject unexpected Realm access-flag faults.
- Add Reviewed-by tags from Jonathan Cameron, Kohei Enju, Suzuki K
  Poulose and Fuad Tabba.

Changes since v5:
- Drop the guest_memfd mmap patch altogether.
- Move RTT teardown after the RTT mapping and invalidation helpers.
  Private invalidation can top up its local cache after dropping
  mmu_lock, then restart the RTT walk. Shared invalidation retains
  atomic splits and its block-unmap fallback.
- Move protected VM fault lock, cache, pre-fault and stage-2 debugfs
  decisions into a separate VM flavour patch. The Realm fault and
  stage-2 operations patches now focus on Realm-specific behaviour.
- Add Reviewed-by tags from Suzuki K Poulose and Fuad Tabba.

Changes since v4:
- Permit private-only guest_memfd backing by dropping the arm64 memslot
  check that previously required mmap-capable guest_memfd.
- Restrict Realm memslots to the protected IPA half and advertise Realm
  private-memory support in separate patches. Remove the early
  post-creation Realm memslot change restriction; faults validate the
  guest_memfd state when mappings are made.
- Unmap only private mappings during Realm teardown. Drop RTT folding
  during unmap; shared invalidation uses atomic splits and unmaps the
  enclosing block if a split cannot be allocated.
- Preserve completed RMI mappings on partial failure or interruption,
  and account for partially mapped writable backing memory.
- Skip stage-2 debugfs dumps for Realms because the host cannot read
  their RTTs.

Changes since v3:
- Keep pKVM-specific protected VM handling in the nVHE path and move
  stage-2 destruction dispatch before basic Realm infrastructure.
- Derive the Realm RTT start level from VTCR, matching KVM's minimum
  two-level stage-2 layout for narrow IPAs on 64K-page hosts.
- Split Realm guest_memfd and userspace-backed faults into dedicated
  paths, leaving the native fault handlers unchanged.
- Unmap earlier shared mappings when a later RMI map call fails.
- Clarify the early memslot validation rationale and the arm64-wide
  effect of in-place guest_memfd conversion.

Changes since v2:
- Move RMM mode reservation and RMI availability and feature checks to
  the integration stack.
- Require mmap-capable guest_memfd backing for all arm64 VMs and route
  all guest_memfd faults through gmem_abort().
- Store the Realm Descriptor physical address from initial Realm setup,
  and improve SRO cleanup and RTT teardown error handling.
- Use a local MMU cache for RTT invalidation, handle failed splits, and
  validate returned RTT levels.
- Bound protected RMI mapping calls to the encoded range and tighten
  RTT creation, retry, and error handling.
- Split common stage-2 destruction dispatch into its own patch before
  registering the Realm stage-2 MMU operations.

Changes since v1:
- Add a guest_memfd prerequisite patch that checks whether the backing
  file supports mmap when preparing an arm64 memslot.
- Combine the RMI availability and feature checks into one patch, and
  move Realm vCPU feature restrictions to the integration stack.
- Correct Realm IPA sizing and RTT teardown, including teardown before
  activation, RTT accounting, and handling of missing or folded RTTs.
- Rework RTT mapping to respect IPA and physical alignment, handle
  partial RMI progress, and retry interrupted operations.
- Preserve private mappings when a Realm guest_memfd memslot deletion is
  rejected, and tighten Realm fault handling and stage-2 destruction.

[1] https://lore.kernel.org/all/20261007073537.2454351-1-suzuki.poulose@arm.com/
[2] https://gitlab.arm.com/linux-arm/linux-cca
    branch: cca-host-mm/v7/integration
[3] https://gitlab.arm.com/linux-arm/linux-cca
    branch: cca-host-mm/v7/mm

Steven Price (7):
  KVM: arm64: Dispatch stage-2 destruction by VM flavor
  KVM: arm64: CCA: Add basic infrastructure for creating a realm
  KVM: arm64: CCA: Add Realm RTT mapping and invalidation helpers
  KVM: arm64: CCA: Destroy RTTs
  KVM: arm64: CCA: Advertise private memory support for Realms
  KVM: arm64: Select protected VM behaviour by VM flavour
  KVM: arm64: CCA: Support runtime faulting of memory

Suzuki K Poulose (4):
  KVM: arm64: CCA: Introduce Realms
  KVM: arm64: Pass range filter to stage2_unmap_range
  KVM: arm64: CCA: Restrict Realm memslots to the lower IPA half
  KVM: arm64: CCA: Add Realm stage-2 MMU operations

 arch/arm64/include/asm/kvm_emulate.h |  29 +
 arch/arm64/include/asm/kvm_host.h    |  27 +-
 arch/arm64/include/asm/kvm_mmu.h     |   4 +-
 arch/arm64/include/asm/kvm_rmi.h     | 107 ++++
 arch/arm64/kvm/Kconfig               |   1 +
 arch/arm64/kvm/Makefile              |   2 +-
 arch/arm64/kvm/arm.c                 |  13 +-
 arch/arm64/kvm/mmu.c                 | 322 +++++++++--
 arch/arm64/kvm/pkvm.c                |   2 +-
 arch/arm64/kvm/psci.c                |   3 +-
 arch/arm64/kvm/ptdump.c              |   4 +-
 arch/arm64/kvm/rmi.c                 | 837 +++++++++++++++++++++++++++
 drivers/firmware/arm_rmm/rmi.c       |  10 -
 include/linux/arm-rmi-cmds.h         |   8 +
 14 files changed, 1308 insertions(+), 61 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_rmi.h
 create mode 100644 arch/arm64/kvm/rmi.c

-- 
2.43.0


