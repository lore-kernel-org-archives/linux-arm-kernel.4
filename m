Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA21606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h9pl+pKP;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=suNX5zBX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S0kwkxpeuqL7zh6FgH49mQpo7nkTNC6i8+cWCCXN094=; b=h9pl+pKPorkHsJ3+AiOatrMBS9
	LWDbKMWDXBK+1zqEcMV0IwQd2NCe2ERep7R+c9CpHImWNUtid7vNofJPbZjbMrBOWSdzSOQ85sTWg
	jDh7VJdlMehFHl0wSSa4oK+R7pZ94sdcP3LCuvl5x+8lg/Fc5antIJjlQshEXwke2D+5amWl/X6FZ
	eSU8ZSDGrXKyLxNx9/PybQVekR+5JrqSYbS3aFijhlN8sifuBbfBcjPKqZR+D3M85ZJVSaliLBT3e
	DZ51xpjzcdyX/UUWglc0EM4FtSsC7tZ/eRR7MCz0LbNEFlbFfxuyczUNGhPYa+83JYYCP5+9JnnCO
	8EvesO2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMk0-0000000H77D-0Gio;
	Sat, 26 Dec 2026 08:03:00 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMje-0000000H70E-3jz6
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:02:47 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S0kwkxpeuqL7zh6FgH49mQpo7nkTNC6i8+cWCCXN094=;
	b=suNX5zBXLeuo6HceyPaF9zJ6CDd4Dje8FutmJHARdMtoJxI9Yx7Bv9nYcoKtEXjhMcRUH9IMO
	fyhlGtNa/I9gQBnyzrZvI/GlW7YKQ82E3ITncm5nBeYBG8eUDnjT7fn30IiYBGXk7xI77V5NzqF
	iVhNKQySjetyNsAi8wJc4R0=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQq5jkGz1T4Fx;
	Sat, 26 Dec 2026 16:00:51 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id D2C1240561;
	Sat, 26 Dec 2026 16:02:25 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:24 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 00/13] KVM: arm64: FEAT_HDBSS support for stage-2 dirty tracking
Date: Sat, 26 Dec 2026 16:02:10 +0800
Message-ID: <20261226080223.1666764-1-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000240_184291_B97344AC 
X-CRM114-Status: GOOD (  20.31  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements hardware-assisted stage-2 dirty tracking on
arm64, combining Leonardo Bras' HAFDBS descriptor rework [1] with
the FEAT_HDBSS support built on top of it.

Patches 1-4 are from Leonardo's RFC [1]. The descriptor encoding
moves the stage-2 write permission from S2AP[1] to DBM and reuses
S2AP[1] as the dirty state, and the descriptor encodes three
states.

    RO  (DBM=0, S2AP[1]=0)  read-only, write -> permission fault
    WC  (DBM=1, S2AP[1]=0)  writable-clean, hw promotes on write
    WD  (DBM=1, S2AP[1]=1)  writable-dirty

Without FEAT_HAFDBS there is no clean encoding, and the fault path
installs read-only mappings on dirty-tracked memslots.

    with FEAT_HAFDBS:    PROT_W -> DBM,       PROT_DIRTY -> S2AP[1]
    without:             PROT_W -> S2AP[1],   PROT_DIRTY -> S2AP[1]

The remaining patches implement that support of FEAT_HDBSS.

HDBSS arms automatically with dirty logging. The enable path
allocates the per-vCPU buffers; the disable path sends the stage-2
reload request, and each vCPU flushes and frees its own buffer
while processing it. Every VM exit also flushes the buffer, gated
on the hardware state (HDBSSPROD_EL2) rather than the shared VTCR.

The buffer size follows the dirty-tracking mode. Dirty-bitmap mode
sets it through KVM_CAP_ARM_HDBSS_BUFFER_SIZE; dirty-ring mode
computes it automatically from the ring.

The hardware dirty mode is armed only while dirty logging is
active, on a VHE, non-nested VM.

Comments welcome, especially on:

  - starting the producer at an offset so rings smaller than the
    4KB buffer minimum keep hardware tracking (patch 9),
  - each vCPU freeing its own buffer while processing the stage-2
    reload request (patch 10),
  - the exit-path flush reading HDBSSPROD_EL2 instead of the shared
    VTCR, so a concurrent disable cannot skip entries (patch 7),
  - HDBSS staying off for nested guests while HAFDBS is not, as the
    nested paths are unaudited and only tested on non-nested
    guests (patch 10).


Changes since v5 [3]:

- Select the stage-2 write bit per FEAT_HAFDBS, keeping the legacy
  encoding on hosts without it.
- Arm the hardware dirty mode only while dirty logging is active;
  HAFDBS kept on outside it was measured to cost more than it saves.
- Allocate the buffers lazily at the first dirty-logging enable.
- Free each buffer in the RELOAD handler, after the vCPU's own drain.
- Gate the flush on the hardware state instead of the VTCR mode bit.
- Derive the ring-mode buffer size dynamically as half the ring,
  replacing the PAGE_SIZE pinning and the cross-arch hook.
- Offset the producer index (HDBSSPROD_EL2.INDEX) on small rings,
  where the reserved half is below the 4KB minimum buffer.
- Relax the buffer-size ioctl (settable while HDBSS is off) and add
  a selftest.
- Drop the folio harvest, already covered by speculative marking.


Changes since v4 [4]:

- Rebased onto Leonardo's descriptor rework [1]: write permission
  moves to DBM, S2AP[1] becomes the pure dirty state. Replaces v4's
  auto-DBM patch and drops the eager-splitting dependency, as the
  walker clears DBM on blocks so lazy splitting keeps working.
- Buffer lifetime tied to the vCPU: allocated at creation, freed at
  destruction, registers programmed on ownership. Closes the
  use-after-free window on a concurrent mode switch.
- Auto enable/disable replaced by a single derived mode: no illegal
  intermediate VTCR_EL2 state, no locking.
- Flush and HDBSS fault handling split into separate patches, with
  the flush unified at VM exit so that entries pushed to the dirty
  ring are accounted for before the vCPU re-enters the guest.
- New: dirty-ring support and the KVM_CAP_ARM_HDBSS_BUFFER_SIZE
  UAPI with documentation and a selftest.


Changes since v3 [5]:

- Merge sysreg definitions into the FEAT_HDBSS detection patch (was a
  separate patch in v3).
- Split the v3 "Enable HDBSS support and handle HDBSSF events" patch
  into three patches: per-vCPU buffer management, fault handling and
  buffer flush, and auto enable/disable on dirty logging change. This
  implements kernel-managed automatic HDBSS enable/disable.
- Remove the KVM_CAP_ARM_HW_DIRTY_STATE_TRACK ioctl for manual HDBSS
  on/off. HDBSS is now automatically enabled/disabled based on dirty
  logging state via kvm_arch_commit_memory_region().
- Store hdbss_order at VM level (kvm->arch.hdbss_order) instead of
  per-vCPU, since all vCPUs share the same order.


Changes since v2 [6]:

- Remove the ARM64_HDBSS configuration option and ensure this feature
  is only enabled in VHE mode.
- Move HDBSS-related variables to the arch-independent portion of the
  kvm structure.
- Add fault handling for HDBSS including buffer full, external abort,
  and general protection fault (GPF).
- Add support for a 4KB HDBSS buffer size, mapped to the value 0b0000.


Changes since v1 [7]:

- Removed redundant macro definitions and switched to tool-generated.
- Split HDBSS interface and implementation into separate patches.
- Integrate system_supports_hdbss() into ARM feature initialization.
- Refactored HDBSS data structure to store meaningful values instead
  of raw register contents.
- Fixed permission checks when applying DBM bits in page tables to
  prevent potential memory corruption.
- Removed unnecessary dsb instructions.
- Drop the debugging printks.
- Merged the two patches "using ioctl to enable/disable the HDBSS
  feature" and "support to handle the HDBSSF event" into one.


[1] https://lore.kernel.org/all/20260901171558.2674031-1-leo.bras@arm.com/
[2] https://lore.kernel.org/all/as-mH36YSMxAosND@LeoBrasDK/
[3] https://lore.kernel.org/all/20260929103655.85107-1-zhengtian10@huawei.com/
[4] https://lore.kernel.org/all/20260709104026.2612599-1-zhengtian10@huawei.com/
[5] https://lore.kernel.org/all/20260225040421.2683931-1-zhengtian10@huawei.com/
[6] https://lore.kernel.org/all/20251121092342.3393318-1-zhengtian10@huawei.com/
[7] https://lore.kernel.org/all/20250311040321.1460-1-yezhenyu2@huawei.com/

Signed-off-by: Tian Zheng <zhengtian10@huawei.com>

Eillon (3):
  KVM: arm64: Add HDBSS per-vCPU buffer management
  KVM: arm64: Flush the HDBSS buffer on VM exit
  KVM: arm64: Handle HDBSS faults

Leonardo Bras (4):
  KVM: arm64: Add KVM_PGTABLE_PROT_DIRTY
  KVM: arm64: pgtables: Select the write bit by FEAT_HAFDBS
  KVM: arm64: Introduce a dedicated walker for stage2 write-protect
  KVM: arm64: Add KVM_REQ_RELOAD_STAGE2

Tian Zheng (6):
  KVM: arm64: Add support for FEAT_HDBSS
  KVM: arm64: Derive the HDBSS buffer size from the dirty ring
  KVM: arm64: Derive the VM hardware dirty mode from dirty logging
  KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode
  KVM: arm64: Document HDBSS buffer size ioctl
  KVM: arm64: selftests: Add HDBSS buffer size ioctl interface test

 Documentation/virt/kvm/api.rst                |  25 ++
 arch/arm64/include/asm/cpucaps.h              |   2 +
 arch/arm64/include/asm/cpufeature.h           |   5 +
 arch/arm64/include/asm/esr.h                  |   5 +
 arch/arm64/include/asm/kvm_dirty_bit.h        |  37 +++
 arch/arm64/include/asm/kvm_host.h             |  17 +
 arch/arm64/include/asm/kvm_mmu.h              |   9 +-
 arch/arm64/include/asm/kvm_nested.h           |   9 +-
 arch/arm64/include/asm/kvm_pgtable.h          |  29 +-
 arch/arm64/include/asm/sysreg.h               |   9 +
 arch/arm64/kernel/cpufeature.c                |  12 +
 arch/arm64/kvm/Makefile                       |   1 +
 arch/arm64/kvm/arm.c                          | 111 +++++++
 arch/arm64/kvm/dirty_bit.c                    | 170 ++++++++++
 arch/arm64/kvm/hyp/pgtable.c                  |  40 ++-
 arch/arm64/kvm/hyp/vhe/switch.c               |  17 +
 arch/arm64/kvm/mmu.c                          | 104 +++++-
 arch/arm64/kvm/nested.c                       |   1 +
 arch/arm64/kvm/ptdump.c                       |  27 +-
 arch/arm64/kvm/reset.c                        |   3 +
 arch/arm64/tools/cpucaps                      |   1 +
 include/uapi/linux/kvm.h                      |   1 +
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../testing/selftests/kvm/arm64/hdbss_test.c  | 309 ++++++++++++++++++
 24 files changed, 921 insertions(+), 24 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_dirty_bit.h
 create mode 100644 arch/arm64/kvm/dirty_bit.c
 create mode 100644 tools/testing/selftests/kvm/arm64/hdbss_test.c


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
--
2.33.0


