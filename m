Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDD3606A326
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X9wRZxl6;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=s/c5env4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y45O7ejyAMyUoxJsbIjHjcu+tluEAW8T/+lF/jkYQVI=; b=X9wRZxl6pyd6X1grzGwwZLmsGc
	piYIf8oc26T+j3rUSRop73gN7ae8+42d8dHDFxnr/x3kpyEhJ//q70NAzaigzHJc002tYEYY5mDxO
	senM9TRcHClV9PQH6iJGX42aH+og3xb2htFipshEBK6usGovD8vBQ3rkHlbpwUQmYqeMyvSNkOOoy
	KPyMJwXwzmDx6v+cntvVSFKG1CKo/2Vis0vfthFJRQ67omPz7qCIxku+FnifzXj9u90S8wQKf3+xY
	YZkfS6uZalfzB+nSjFjPw/p26Ij2tz3570uY6Ht76teGl7n+GdotrkHWIbhZHeIdcTh0xjKJLOA9i
	hyUwiz2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCgz-00000003cUz-2JLX;
	Sun, 06 Dec 2026 13:54:17 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCgw-00000003cUQ-1vJm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:54:16 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DAF2A1477;
	Sun,  6 Dec 2026 05:54:06 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A6FB63F632;
	Sun,  6 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565249; bh=avwWOl3KKAt0cGJEpF6DcEOFS2HJ0VtIbul6fWqufYY=;
	h=From:To:Cc:Subject:Date:From;
	b=s/c5env4OzMfWXrDahASMPUrf6Lbl80NCw9+9hwjWRFBHEawRuTiO0zV7aPuN0L0q
	 7y5dV6sZs+NTCKOL/8niZ36rBdH9UscO1jfa2g2oCmNa7PS8joENyvVkQchiz5qxkq
	 JOJGV+fTa3XdkGdaf7c0VB/l/YZO2xI4hhj2maSw=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/10] KVM: arm64: GICv4.1 vSGI error handling and VGIC state fixes
Date: Sun,  6 Dec 2026 13:53:44 +0000
Message-Id: <20261206135354.1519499-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055414_712409_A816C0C8 
X-CRM114-Status: GOOD (  12.94  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes GICv4.1 vSGI error handling and VGIC state
synchronisation bugs.

Patches 1-4 handle ITS and redistributor failures in the vSGI code.
Previously, KVM ignored failed pending queries and only logged command
queue errors, including failures to clear pending state when moving a
vSGI to SW. On failure, KVM now keeps interrupt state consistent and
marks the VM dead.

Patches 5-7 fix missed or unwanted interrupts when enabling the
distributor or switching vSGIs between HW and SW, for both guest writes
and userspace restore:

- Patch 5: interrupts made pending while the distributor is disabled
  were not delivered after re-enabling it.
- Patch 6: SGI enable/disable writes from the guest or userspace did
  not reach the ITS for direct vSGIs.
- Patch 7: userspace writes to GICD_CTLR did not switch vSGIs between
  HW and SW (depends on patch 6 because userspace restores GICD_CTLR
  before the SGI enable bits).

Patches 8-10 update the KVM selftests: patch 8 fixes GIC write-one
register helpers in the selftest library, and patches 9 and 10 add
selftests for the fixes above.

Patch 2 touches drivers/irqchip and is needed by the following KVM
patches. I'd suggest taking the whole series through the kvmarm tree,
with an ack from the irqchip side.

Testing (on GIC-700 / GICv4.1):

- Existing and new vgic selftests plus guest boot and vSGI traffic pass.
- vgic_dist_reenable fails without patch 5 (SPI, vtimer PPI, and LPI
  are not delivered).
- vgic_sgi_restore fails without patch 6 or 7: without patch 6 the
  guest takes a disabled SGI in enable-warm and enable-guest (and in
  enable-cold with patch 7 applied). Patch 8 was verified separately.
- Patches 1-4 and patch 6's error paths were tested with local fault
  injection failing the Nth pending query, activation, pending
  transfer, or VSGI command on a 4-vCPU VM (triggered by userspace
  GICD_CTLR write or guest toggle under concurrent SGI traffic).
  Without patch 4 or patch 6's error handling, the guest takes an SGI
  twice after switching to SW or takes a disabled SGI. With them, the
  userspace write or KVM_RUN returns -EIO, the VM is marked dead, and
  no warnings or leaked IRQs occur.

Jia He (10):
  KVM: arm64: Preserve vSGI state when pending queries fail
  irqchip/gic-v3-its: Propagate vSGI command queue failures
  KVM: arm64: Stop vSGI enablement on state transfer errors
  KVM: arm64: Check clearing the pending state of vSGIs moved to SW
  KVM: arm64: vgic: Queue pending interrupts when the distributor is
    enabled
  KVM: arm64: vgic: Pass the enable state of HW SGIs to the ITS
  KVM: arm64: Synchronize vSGI state when restoring GICD_CTLR
  KVM: arm64: selftests: Avoid read-modify-write for GIC write-one
    registers
  KVM: arm64: selftests: Add vgic_dist_reenable test
  KVM: arm64: selftests: Check SGI delivery after VGIC restore

 arch/arm64/kvm/vgic/vgic-mmio-v2.c            |   4 +-
 arch/arm64/kvm/vgic/vgic-mmio-v3.c            |  36 ++-
 arch/arm64/kvm/vgic/vgic-mmio.c               |  69 ++--
 arch/arm64/kvm/vgic/vgic-v4.c                 |  71 ++--
 arch/arm64/kvm/vgic/vgic.c                    |  38 +++
 arch/arm64/kvm/vgic/vgic.h                    |   3 +-
 drivers/irqchip/irq-gic-v3-its.c              |  26 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   2 +
 .../selftests/kvm/arm64/vgic_dist_reenable.c  | 228 +++++++++++++
 .../selftests/kvm/arm64/vgic_sgi_restore.c    | 306 ++++++++++++++++++
 .../testing/selftests/kvm/lib/arm64/gic_v3.c  |  14 +-
 11 files changed, 740 insertions(+), 57 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_dist_reenable.c
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_sgi_restore.c


base-commit: eedaa7d61f1ec8ae053a9ece0d553785350ac486
-- 
2.34.1


