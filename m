Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7069C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XezziaJr;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d3xB47cL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=a5OzAH5vlDOsfz3BM2hP4ovbw//gmvvDB5XaJ6ecDX4=; b=XezziaJrhacgg8bK9qKs7NrS/j
	EImj+ltVBOfgecQtiw2zpOg95DglUhCK14Pd+k0LpTS+h3GBUs9oTDJJ0ziFTkuQg0atjvLCUhZEw
	ANyDibis20+vS3xXWQ0Zoq9zBUzxdC1BRBfsboS6SrxFT/M40DB0QkpoymgWkRI3RAiaySwP396Kx
	ccyrQMoHxRJGPWqFarcDfmsol7r6flkObKKjCWgheBq8OylSakZvkDkSAJVg4RD0TW1SckrtDq3xm
	SIBk221OpZMsymOfpYhSFQER2Tso2PUvff43JK4ocIxBV1c7WwbEn+o6ziEIDVjAwyUBFt8fMEWiJ
	+myXLs8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1l-00000002wFH-3ZqF;
	Fri, 18 Dec 2026 15:37:49 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1W-00000002w9f-2qCM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:37:37 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 332951476;
	Fri, 18 Dec 2026 07:37:28 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 527033F86F;
	Fri, 18 Dec 2026 07:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608250; bh=3SifK9HcplKJj6RtDOiG94yx13NYFBV482+89PZnQMw=;
	h=From:Subject:Date:To:Cc:From;
	b=d3xB47cLYj8J8N9r3SyMjVh/T47FalVtB3OSvFVMxSoMevV7wl5ul2qb8ESFPbcye
	 Y/JrPCMo9bYC1WRy4KTsgalQqUtm/3jpSAnIkHpW1LqJ1H0OqKdJ8NIg9HDStKBtar
	 itNO+wXr1O4Igsl3tk9adqY4vklg7Z404XtDvTvE=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Subject: [PATCH v2 00/10] KVM: arm64: Fix VGICv5 IRS setup and irqfd
 capability reporting
Date: Fri, 18 Dec 2026 15:36:50 +0000
Message-Id: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABJTJWsC/2WNwQ6CMBBEf4Xs2TW0AQqe/A/DAeoCq4GaFhsN6
 b/bYjx5fJmZNxs4skwOTtkGljw7NksEechAT90yEvI1MshcVkKKAu9+Rj+y9iUO/CKHg6JSVlK
 pnnqIs4elPYirS/tl9+xvpNfkSY2J3Wrse//0IvV+evWv9wJzLEjUihrRUD2cOzsftZmhDSF8A
 CHxFTLAAAAA
X-Change-ID: 20261214-kvm-vgicv5-fixes-f7e526277beb
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_073735_892722_E97876FD 
X-CRM114-Status: GOOD (  15.53  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three issues in VGICv5. The virtual IRS can
advertise a wider physical address range than KVM supports. VPE setup
writes the virtual 1ofN control even when the host IRS lacks that
feature. KVM also advertises irqfd resampling on the VM fd even though
hardware handles interrupt deactivation without notifying KVM. The
series also simplifies the virtual IRS register emulation and adds
selftests for the PA range and irqfd capability.

Patch 1 adds a PA range helper for the IRS and ITS. KVM gives us the
address width in bits, and the helper picks the largest PA_RANGE
encoding that fits within that limit.

Patch 2 uses the helper for the virtual IRS. The sanitised CPU PARange
can be wider than the address range KVM can support for a guest. Use
KVM's limit to choose the default IRS_IDR0.PA_RANGE and reject values
above that limit when userspace restores IDR0.

Patch 3 checks the default PA range against KVM_CAP_ARM_VM_IPA_SIZE
and tries each encoding through the IRS register attributes. Accepted
values should read back as written. Rejected writes should leave IDR0
intact.

Patch 4 simplifies SPI selection. The virtual IRS owns every SPI
starting at ID zero, so its SPI count is the exclusive upper bound for
SPI_SELR.  The same check rejects every ID when there are no SPIs.

Patch 5 simplifies IST_CFGR validation to match what the virtual IRS
advertises. It checks for a linear table with 4-byte entries and keeps
checking the LPI ID width against the limits in IDR2.

Patch 6 introduces a descriptor helper for unimplemented IRS registers
that read as zero and ignore writes.

Patch 7 keeps the virtual IRS registers in their encoded form. A split
write to IST_BASER can then merge the new half directly into the
stored value, and migration can compare the masked register values
directly.

Patch 8 checks for virtual 1ofN support before writing IRS_VPE_CR0.DPS
during VPE setup. When the host IRS supports targeted routing only,
there is no DPS write to wait for before setting up the doorbell.

Patch 9 reports irqfd resampling as unavailable on the VM fd as soon
as VGICv5 creation succeeds. Hardware handles interrupt deactivation
without notifying KVM, so KVM has no way to deassert the resampled
interrupt and signal the resamplefd. It also rejects userspace
attempts to configure a resamplefd with a GICv5 guest.

Patch 10 checks the resampling capability before and immediately after
VGICv5 creation. It also checks that the system fd still reports
resampling support. After VGICv5 initialisation, it checks that
resampling assignments fail with EINVAL and that ordinary irqfd
assignment and deassignment still work.

These changes are based on the kvmarm-7.5 tag in the KVM/arm64 tree.

I built each patch in turn and ran the arm64 KVM vgic_v5 selftests on
the Arm GICv5 FVP. The tests passed at each step, including the new
IRS PA range and irqfd resampling checks.

Thanks,
Sascha

---
Changes in v2:
- Patch 9: Reject KVM_IRQFD assignments with KVM_IRQFD_FLAG_RESAMPLE
  on VGICv5 with EINVAL.
- Patch 10: Check that a resampling assignment with valid eventfds
  fails with EINVAL, then assign and deassign a plain irqfd on the
  same GSI.
- Link to v1: https://patch.msgid.link/20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com

---
Sascha Bischoff (10):
      KVM: arm64: gic-v5: Add a shared PA range helper
      KVM: arm64: gic-v5: Derive IRS PA range from KVM's address limit
      KVM: selftests: Check VGICv5 IRS PA range
      KVM: arm64: gic-v5: Simplify SPI selection for the single virtual IRS
      KVM: arm64: gic-v5: Simplify validation of the guest IST format
      KVM: arm64: gic-v5: Add a helper for RAZ/WI IRS registers
      KVM: arm64: gic-v5: Store encoded IRS register values
      KVM: arm64: gic-v5: Gate VPE selection control on virtual 1ofN
      KVM: arm64: vgic-v5: Report irqfd resampling as unsupported
      KVM: selftests: Check irqfd resampling capability on VGICv5

 arch/arm64/kvm/arm.c                               |  17 +-
 arch/arm64/kvm/vgic/vgic-init.c                    |   3 +
 arch/arm64/kvm/vgic/vgic-irs-v5.c                  | 521 +++++++--------------
 arch/arm64/kvm/vgic/vgic-v5-tables.c               |   7 +-
 arch/arm64/kvm/vgic/vgic-v5.c                      |  34 +-
 arch/arm64/kvm/vgic/vgic.h                         |   1 +
 include/kvm/arm_vgic.h                             |  84 +---
 tools/testing/selftests/kvm/arm64/vgic_v5.c        |  75 +++
 tools/testing/selftests/kvm/include/arm64/gic_v5.h |   1 +
 9 files changed, 311 insertions(+), 432 deletions(-)
---
base-commit: fac859ecd6fe989a322ca8c9e8dfb2a3428bf207
change-id: 20261214-kvm-vgicv5-fixes-f7e526277beb

Best regards,
--  
Sascha Bischoff <sascha.bischoff@arm.com>


