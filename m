Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F0D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 10:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0T7kFm6i;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=D4qMa7km
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MEpeC8NCJ9fVy+HaB1xzyZ5GvJ24sizxxJ2uyN4dqZc=; b=0T7kFm6iqn/9yFxQMp3WqzeqM9
	tDDuatHdPDofwdvphh5nF+8o6imkFL5uOUgjPqKgTdMA20DSLoWfA8v9COY+AkMeFnSrWwaqYAlGn
	Sjp4J+ZLBvRkNfHsv14fMdKmGZWj2ft8R/auM5ap/k/60JgeA6Uzpz9PiSQB2jAs9C7hPtq5B4IUS
	fQm3/3sviAaUEQwrwFbQST+hZjYH41y2kVkclFno+jjNrAv7Ug3Bt/3m13kNV+fx9pmqb4y6pLIY9
	LFM9slNr18ZY/LALAA9407cZqKClsGHL+8BVYWbX3f2ZqS3YCaQbgt8X6cCzJXUv/Jk9lnhprKogy
	0p2VI8ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnAX-00000002HQv-1OqE;
	Sat, 05 Dec 2026 10:39:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnAT-00000002HQb-39nG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 10:39:04 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 687CC1655;
	Sat,  5 Dec 2026 02:38:55 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B3F203F632;
	Sat,  5 Dec 2026 02:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796467138; bh=j8iFJNvZdv+8Jj/Q4SQE6+vNRW7a24r50SfAKmAiL/s=;
	h=From:To:Cc:Subject:Date:From;
	b=D4qMa7kmtOAubJjS3nlIURWqiJuJIFdd41FXL1qMEGe+h5s42fiQKcOxKidZyf3m5
	 8nXsk0i1GS9yRQ7RRCwK4rJ/CcIuSHqq1aO0/4wKsg5wbqBGIklRbdWnxPbAQb6H9z
	 h9q3kOqY5OH9EupAbiJnA5z2duwujbCNh46suD3M=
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
Subject: [PATCH v5 0/3] KVM: arm64: nv: VNCR page mapping fixes
Date: Sat,  5 Dec 2026 10:38:41 +0000
Message-Id: <20261205103844.3405166-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_023901_943799_254F37DF 
X-CRM114-Status: UNSURE (   8.38  )
X-CRM114-Notice: Please train this message.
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

Fix the VNCR fixmap offset on hosts with 16K or 64K pages and inject
the fault recorded by the stage-1 walker when an AF update fails.
Add a selftest for both fixes.

Changes since v4:
- Drop patch 4 (cacheable PFNMAP VNCR support) per Marc's feedback.
- Patch 3: check EL2/vGICv3 support via test_supports_el2(), save errno
  before calling vcpu_get_stat(), track SIGALRM with a flag and
  setitimer(), and report results with kselftest TAP helpers (Sashiko).
  Verified on Neoverse-N2 with 4K host pages (3/3 TAP pass, clean SKIP
  under NV=0).

v4:  https://lore.kernel.org/kvmarm/20261203105805.165749-1-justin.he@arm.com/T/#m136fd391ce4c11dd408083036e10be742279e493

Changes since v3:
- Rebase onto v7.4-rc4.
- Patch 1: use the cached HPA in __compute_hcr(), align the address
  passed to __set_fixmap(), and clarify the granule requirements (Marc).
- Patch 3: document the 16K and 64K test results and that the test runs
  with nested stage-2 disabled (Marc).

v3: https://lore.kernel.org/r/20261128011447.3588988-1-justin.he@arm.com

Changes since v2:
- New patch 1 (Sashiko).
- Patch 3: size the read-only memslot to whole host pages, and map the
  VNCR page at a VA whose bits [15:12] differ from those of its PA
  (Sashiko).

v2: https://lore.kernel.org/r/20261125024426.3464050-1-justin.he@arm.com

Changes since v1:
- New patches 2 and 3 (Sashiko).

v1: https://lore.kernel.org/r/20261124025336.4107575-1-justin.he@arm.com

Jia He (3):
  KVM: arm64: nv: Locate the VNCR page in the host page from its PA
  KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
  KVM: arm64: selftests: Add a test for VNCR_EL2 translation faults

 arch/arm64/include/asm/kvm_nested.h               |  20 ++
 arch/arm64/kvm/hyp/vhe/switch.c                   |   7 +-
 arch/arm64/kvm/nested.c                           |  25 +--
 tools/testing/selftests/kvm/Makefile.kvm          |   1 +
 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c | 260 ++++++++++++++++++++++
 5 files changed, 290 insertions(+), 23 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/nv_vncr_abort.c

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.34.1

