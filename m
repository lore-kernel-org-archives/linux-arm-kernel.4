Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992EA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b+pYt1JD;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uyzrR4mt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=e++FZDFVrESYE5EBOhZuhZeRwsZQ+JtKdXjjpHL8+V8=; b=b+pYt1JDve6uGXFLJYwvwhw+A/
	WPY/QOHFnIgqfTcjouw7cJLE9hWckTlhExw2CNSKp9VORMLmQRLNgC1OYaTnBFDohTNHzV7P45NR6
	1TYRpq7ahiCWLyNTHjmu1T40SfzcTAM/T/jM392N4NeGViOX0geO797U3+gQk98/TZgkMAU4Pfm0Y
	gIOkD7hFU45U9P7NGXZkhJdAYKupPv9eMm9pw1IO+UO8tB00+M48fvJd46uRVzgyxRFYOcSEk+3xu
	+AhemySi8XDaytpm/xnLvLLUmWjaFwPdF8z+vOFnENWi8G7KsmZFfN+QUOmC7Da2O4twBsLP5IF7Q
	Wq7dyIig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLSC-0000000CqFH-1ZMm;
	Wed, 09 Dec 2026 17:27:44 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLS9-0000000CqEe-3AU9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:27:43 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EA7681476;
	Wed,  9 Dec 2026 09:27:35 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 630093F632;
	Wed,  9 Dec 2026 09:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796837258; bh=26IumNiBz5w5FwGa0cnZd5ONhBjxNGVgb91RpHLeAAw=;
	h=From:To:Cc:Subject:Date:From;
	b=uyzrR4mt+fyXeqns+qpyercH+83Cbgx57EBn/1x6/opUMSRfbPionK9P7qBJ5cGYV
	 pNhrFvQwm3U7DV7K2olAP2vrtwZwFN0klsfrH1KMZ4kjghFJXNHYThmOWSGv5LilCD
	 vnMD+HI/nRnefJpaTk/+LsnFvmacGz3ylFrk+NHk=
From: Leonardo Bras <leo.bras@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Leonardo Bras <leo.bras@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH 1/1] KVM: arm64: nv: TLBI shadow stage2 after write-protection
Date: Wed,  9 Dec 2026 17:27:18 +0000
Message-ID: <20261209172720.3677984-2-leo.bras@arm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1377; i=leo.bras@arm.com; h=from:subject; bh=26IumNiBz5w5FwGa0cnZd5ONhBjxNGVgb91RpHLeAAw=; b=owGbwMvMwCX2pizjszvTwvWMp9WSGLIl+0utXsoYRnkuDfl9JHaClv6MZLtN3c9Xv86K/Z37i kdhwgbljlIWBjEuBlkxRRbZR/NX8XyfknHkyo8FMHNYmUCGMHBxCsBEpqQwMuyT2i73jM/nN+Pj t8UPw46qqR9wPX6AWS2Xb28Wa7a0bTrD/+hfj87aX3O7U1iTOnN7gfQhAe3Goy3vsx5+nnnr+7M pqnwA
X-Developer-Key: i=leo.bras@arm.com; a=openpgp; fpr=36E6C95AE0F111CC5B6F4D2E688C33F8A0C5B0C5
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_092742_017776_EC9EF739 
X-CRM114-Status: GOOD (  11.46  )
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

When dirty-tracking is enabled for an L1 guest, write-protection routines
call kvm_nested_s2_wp() to make every shadow Stage-2 entry read-only as
well. That forces a nested guest to fault on writes, allowing the host
to mark dirty the corresponding L1 page.

However, another CPU running a nested vCPU may retain a writable shadow
Stage-2 translation in its TLB, allowing writes to L1 memory to escape
dirty tracking.

Fix that by issuing a TLBI for each shadow Stage-2 VMID after
write-protecting its mappings, ensuring no CPU retains stale writable TLB
entries.

Fixes: ec14c272408a ("KVM: arm64: nv: Unmap/flush shadow stage 2 page tables")
Signed-off-by: Leonardo Bras <leo.bras@arm.com>
---
 arch/arm64/kvm/nested.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d..14f774075f2f 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1377,12 +1377,14 @@ void kvm_nested_s2_wp(struct kvm *kvm)
 		return;
 
 	for (i = 0; i < kvm->arch.nested_mmus_size; i++) {
 		struct kvm_s2_mmu *mmu = kvm->arch.nested_mmus[i];
 
-		if (kvm_s2_mmu_valid(mmu))
+		if (kvm_s2_mmu_valid(mmu)) {
 			kvm_stage2_wp_range(mmu, 0, kvm_phys_size(mmu));
+			__kvm_tlb_flush_vmid(mmu);
+		}
 	}
 
 	kvm_invalidate_vncr_ipa_all(kvm);
 }
 
-- 
2.56.1


