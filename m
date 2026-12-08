Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C856E606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GBsAD5EF;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eVVGEvoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PPpmaDFfcUh2+HlrARq35jaC4r/IdORcVEy7KziGolg=; b=GBsAD5EFWisKwJ
	vKa6PsQlEBVvTvOf9ANsi6omPE3rT2O0dxZIi34M/fBmgHXcT1oPQW3bH8PJWFEQFEbGU21cPZ3iG
	xsQoXY9zQWw2J9stCpAZ571PKnUF9nK6W6KxYASxWYpK0V6QoIJUb6cG3fvJeRwN0BuVarMfI/LKc
	VLtJjcQcRzi1J8wzxk+NTvRWqJts/dqMfGp/NWq8PiyFfbsgc4UpcuZxqVKQOVNqylnS8dVAqvR+x
	vrgCMqKTykwHiIjTuhlXPkTswz5sA5xKNVq2aDdNxdDt3TRa+/bMomOaK6ZUoJwBuMRgj2YwcqqTr
	7Ewde5lkfJstIFmueMyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqZ-00000008Y8F-1hYg;
	Tue, 08 Dec 2026 08:46:51 +0000
Received: from out-54.mta0.migadu.com ([2001:41d0:1004:224b::36] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqF-00000008Y2R-3Swn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:46:36 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=k14QExqC0QH6QkXHM1MLEeIARGhlNtWM5ID+3eQ6kJQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719589; v=1; x=1797324389;
 b=eVVGEvoNyhNSZqMlcqw/NP5z38Dn4PAxnqkfzOrjHC8KxITdP9jxfOvCUnuLnPgtQXVOXzkX
 3ExtCYQ/xsdAiOoBVW4KStaOL2D248GulqKXYaicyLb65mpHI4ltS3hEbL2jLEzczOgEePt3j+m
 sCAHh9WWdPPt9LQG8K5g7Pls=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 466a2e45614013ad;
	Tue, 08 Dec 2026 08:46:29 +0000
X-Mizu-Trace-ID: 466a2e45614013ad
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is allowed
Date: Tue,  8 Dec 2026 08:46:18 +0000
Message-ID: <20261208084618.2006915-5-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208084618.2006915-1-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_004633_588848_AEC314C4 
X-CRM114-Status: GOOD (  17.09  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the host catches a guest in AArch32, it kills the VM only if the
VM has NV, or on an asymmetric 32-bit system. A protected guest isn't
allowed AArch32 either, but the host doesn't kill its VM. EL2 fails the
run, and the next KVM_RUN runs the guest again.

Replace the NV test with a test of the VM's ID_AA64PFR0_EL1, which
doesn't have AArch32 at EL0 for a VM with NV or for a protected VM. If
a VMM removes AArch32 from the register, its VM is now also killed when
the guest runs AArch32 code at EL0.

EL2 clears VCPU_INITIALIZED on its copy of the vCPU when it fails the
run, but never reads the flag. Remove the clear.

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/arm.c             |  2 +-
 arch/arm64/kvm/hyp/nvhe/switch.c | 11 +++--------
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 3121434684d07..1cde977074fc3 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1325,7 +1325,7 @@ static bool vcpu_mode_is_bad_32bit(struct kvm_vcpu *vcpu)
 	if (likely(!vcpu_mode_is_32bit(vcpu)))
 		return false;
 
-	if (vcpu_has_nv(vcpu))
+	if (!kvm_has_feat(vcpu->kvm, ID_AA64PFR0_EL1, EL0, AARCH32))
 		return true;
 
 	return !kvm_supports_32bit_el0();
diff --git a/arch/arm64/kvm/hyp/nvhe/switch.c b/arch/arm64/kvm/hyp/nvhe/switch.c
index 89fb9dd351ad5..7c11e9efb4bed 100644
--- a/arch/arm64/kvm/hyp/nvhe/switch.c
+++ b/arch/arm64/kvm/hyp/nvhe/switch.c
@@ -255,19 +255,14 @@ static inline bool fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code)
 	 * AArch32.  The ARMv8 architecture does not give the hypervisor a
 	 * mechanism to prevent a guest from dropping to AArch32 EL0 if
 	 * implemented by the CPU. If the hypervisor spots a guest in such a
-	 * state ensure it is handled, and don't trust the host to spot or fix
-	 * it.  The check below is based on the one in
-	 * kvm_arch_vcpu_ioctl_run().
+	 * state ensure it's handled, and don't trust the host to spot it.
+	 * The check below is based on the one in kvm_arch_vcpu_ioctl_run().
 	 */
 	if (unlikely(vcpu_is_protected(vcpu) && vcpu_mode_is_32bit(vcpu))) {
 		/*
 		 * As we have caught the guest red-handed, decide that it isn't
-		 * fit for purpose anymore by making the vcpu invalid. The VMM
-		 * can try and fix it by re-initializing the vcpu with
-		 * KVM_ARM_VCPU_INIT, however, this is likely not possible for
-		 * protected VMs.
+		 * fit for purpose anymore.
 		 */
-		vcpu_clear_flag(vcpu, VCPU_INITIALIZED);
 		*exit_code &= BIT(ARM_EXIT_WITH_SERROR_BIT);
 		*exit_code |= ARM_EXCEPTION_IL;
 	}
-- 
2.47.3


