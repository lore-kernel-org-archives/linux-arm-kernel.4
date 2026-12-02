Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5463606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sgZz6K52;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=fVq0TYc/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=psEWMDtbK/VEnWlI7cGkj3njVmGtbz4cdV2wNJVv0u4=; b=sgZz6K52i9qMf+
	J2FR850pU1BfqVKHLwalB9BUNcLEIoHFKk2MZX9vq4joy1FCJh4O2qYbg5shVK1jN5QL6yAFjxFNp
	dqJKyjumUdgjZuQqCq/GexAnOd34wNDE3Qz8MV4ilhlQBlAmg56iZXVeOw5Sb31raSiQrqAhObff7
	Z9LRSRqbxsVOyy5aS0/MA4VZyG6WTzTAoAFSeNRUmTXV0cW2LdddUpIb0BQE/JvIhpkp9rc3iVmuV
	yfpd2D6E73heB9G9GokyXjoLESrXCpUB2IxeIarIn+7gsyl/Jb8VTXN8/lbS8NRvMFV2Zo6Sl6d0z
	hjJHQGIXBQQ1ST3N59LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhGy-0000000B36m-2WIi;
	Wed, 02 Dec 2026 10:09:12 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhGv-0000000B347-2oRl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:11 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a32576da88so7432352f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206148; x=1796810948; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=psEWMDtbK/VEnWlI7cGkj3njVmGtbz4cdV2wNJVv0u4=;
        b=fVq0TYc/3lYGeKYYBxESqarHghUo9oTXxwMwJiMw4nRza6QBBkKPZcMqsT16tDbTH3
         wrwhqA29+u1mvxjpR6tVytXb3au7LHgMeJjrrSXHp6+bz34NTCXur05HtNiX6I8VLFMz
         5LJ648tZNZOJOSCfazxoaKzv7dh7cy7X7Kq8Z1TgxW0QjVC46197aDcoIbTZbfiC3RqH
         e0drsLbnqHEE7vJZvMR9ledzdhFkyOumE/eP/CU6AgcwCbtg6hdaRG+zOZX7xkGEqI8U
         APOFDbhHAB3Qx+HZtibk5TRbTimJN4w5F0l8o6Ap54G8+1DiDKqJjPIRvATXblNOO9RL
         TXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206148; x=1796810948;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=psEWMDtbK/VEnWlI7cGkj3njVmGtbz4cdV2wNJVv0u4=;
        b=wPzCGLEFW09JXli16hPYSfy9A8EVT+NeikM4yYvCfy4Y1hoWHz3QW0Hh6TMogCHNd5
         2e21dzfGMJ4IBs3wHYvLdXaPzZJadBjgfj1dBOFr5/sC12P5suURWBzqMHtR7HrL7huq
         EL3A3bO39/n8GMrOyjp5ThfRDUjqMsgUkHWP5957Fgnlmt/uD0X8JTE7zQNlLk3a2Pnf
         Sp5/DE5jj2KEyqzGc44onY2qz/IJPRhelJCUKoAy/BRGPAdFyTkwUu4hdQRQNJ7IlhLk
         N7+evHIq6dXYZknoyELBhi02kyU5K82WjcfVIrU03h3cKfLc/HaGHpvuZ83ZHIQtfaI8
         LnAg==
X-Forwarded-Encrypted: i=1; AL+hErHXJ94Wyx2jxK3WNtlQCgm4+3VcgmTvNd/ascALsRYNNEtM/xD3shaDeWa2MH4aZnJMPvW0zM5hREIxu8CEkpRn@lists.infradead.org
X-Gm-Message-State: APuU4Z9agIifVnKNNTqBwPlIsjW6oXPjI1zPK7EyX+jc2Fv4XPItzs5f
	BUihFnI/7yQw/7jmWAfOCui/8wMoYBVkVd/AkknIwu88vZL7+jwVyFP6Sqz3gn0l6LM=
X-Gm-Gg: AZFdTZdYfWOS+NrehClo9Aeie+XFR1vs+H2upOi7z5+mFtwy14Fqi2LqBzzFz65ccfm
	GmJQJmgZg6QZk9MjMW32O+Te4GN7k52bA1IGPjtt0q33ewdMsViqN/ukgtBkKQ1lTJO3om/1zmV
	ayG77DLIgMNw1q8hWPWcotsaFRwPZ45Jq3b+79M/2uO1Kn1fXySx+Ctjeto5cLrKVbgnPyfPV3V
	UYKj4FPxRqahCPCdk615QPkbdZqtlkwhId1522YEyXZYlsXtuz1XV42QxE4iraDTNaQ2Txp13fp
	LtpMTtVj5eqVKZXOQSC7nu/+yj/3xJ2tDdNCK2RpnnysCQ9IGnv8N81+fYeLA1KBv6Pk8z7MDHV
	4n/pXBpYDmUYgOzP0SM8XUwfuv8gxh7RbaDsL/DjvKskCQXko+5SLfSPJ4jx+WGb7JcIwnoxvSz
	/NdJM4qUy6YQbqr5Yz83fMbvJbwf17bkA9fosaxl47332u3HiMY46QMmSfBdMDOXyZPvhfX4trd
	yN/uel5L/N5WZvXU2XqI6d3zsX3ELS3ut/ZFpQdvaNz7r0r0a88tb1p21dU6HsCQ6pBXKP8prFg
	C7mJHKyH08GvHA4sQ5w=
X-Received: by 2002:a05:600c:4e8e:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bb8893014dmr795998525e9.23.1796206147796;
        Wed, 02 Dec 2026 02:09:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm84168493f8f.59.2026.12.02.02.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:07 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:08:56 +0300
Subject: [PATCH v4 1/5] KVM: arm64: nv: Fix AT emulation for TCR2_EL1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nv-tcr2-v4_send-v4-1-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020909_772319_415C554F 
X-CRM114-Status: GOOD (  27.82  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arm provides an AT instruction that translates a virtual address the way
the MMU would and returns the result.  We emulate this instruction by
setting up the state and calling the actual AT instruction.  There is a
bug in how the TCR2_EL1 permission bits are handled.

The TCR2_EL1 register has bits which turn on permission indirection (PIE)
and permission overlays (POE).  When these bits are set, the AT
instruction reads the permissions stored in permission registers PIR_EL1,
PIRE0_EL1, POR_EL1 and POR_EL0.  If you have the right features and
permissions then the return value from the AT instruction has bit that is
0 if the access is allowed or 1 if it would fault.

The bug is that the current code assumes that if the VM doesn't have
the feature then the host doesn't have it either, and isn't necessarily
true.  The host can have the features but disable them for a guest.  The
way the current code is written, if the VM doesn't have the features then
KVM doesn't bother to load the TCR2_EL1 or the permission registers, but
uses whatever was left there previously.

The impact of this information leak is very small.  It's hard to imagine
how knowing someone else's permission bits is useful to an attacker.
Claude suggests that potentially two guests could set up a secret
back channel where they communicate by flipping their permissions on and
off.  :)

Fix this by clearing the PIE and POE bits in effective_tcr2() when the
VM doesn't have those features, and load the result into TCR2_EL1
whenever the CPU has TCR2, not only when the VM has it.

When the AT runs on the guest hypervisor's own registers, in
__kvm_at_s1e2() and __kvm_at_s1e01_fast(), use the new load_guest_tcr2()
function to load the guest's TCR2_EL2 for the AT and restore the
original value afterwards.  If the VM doesn't have the PIE and POE
features, those bits of TCR2_EL2 are RES0 because
kvm_vcpu_apply_reg_masks() clears them.

There is a closely related bug in __kvm_at_s1e01_fast().  Here the issue
is that KVM is performing an AT command for a guest hypervisor but the
POR_EL0 isn't loaded, so we use the VMM's.  This bug is triggered when
the guest hypervisor runs with HCR_EL2.{E2H,TGE} = {1,1}.  Fix this by
loading the guest's POR_EL0 before the AT and restoring the VMM's value
afterwards.

Fixes: 477e89cabb14 ("KVM: arm64: nv: Add basic emulation of AT S1E{0,1}{R,W}")
Fixes: 23e7a34c8397 ("KVM: arm64: Add AT fast-path support for S1PIE")
Fixes: 846c993df982 ("KVM: arm64: Add POE save/restore for AT emulation fast-path")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: Re-write commit message
    Add a new fix for the guest's POR_EL0 when HCR_EL2.{E2H,TGE} = {1,1}
    and add a new Fixes tag for that.

    Btw, Marc the zeros in the load_guest_tcr2() don't come from the
    reset value, they're actually set in tcr2_el2_feat_map[] so that
    should re-assure you.  :)  Update that comment.

v2: Restore the original TCR2 at the end as pointed out by Sashiko.
    Cleanup the code based on Marc's review.
    Clear the guest's TCR2 in effective_tcr2().
---
 arch/arm64/kvm/at.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 30d8f062b2c2..893bf88f2f75 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -91,11 +91,18 @@ static enum trans_regime compute_translation_regime(struct kvm_vcpu *vcpu, u32 o
 static u64 effective_tcr2(struct kvm_vcpu *vcpu, enum trans_regime regime)
 {
 	if (regime == TR_EL10) {
+		u64 val;
+
 		if (vcpu_has_nv(vcpu) &&
 		    !(__vcpu_sys_reg(vcpu, HCRX_EL2) & HCRX_EL2_TCR2En))
 			return 0;
 
-		return vcpu_read_sys_reg(vcpu, TCR2_EL1);
+		val = vcpu_read_sys_reg(vcpu, TCR2_EL1);
+		if (!kvm_has_s1pie(vcpu->kvm))
+			val &= ~TCR2_EL1_PIE;
+		if (!kvm_has_s1poe(vcpu->kvm))
+			val &= ~(TCR2_EL1_POE | TCR2_EL1_E0POE);
+		return val;
 	}
 
 	return vcpu_read_sys_reg(vcpu, TCR2_EL2);
@@ -1384,6 +1391,23 @@ static int handle_at_slow(struct kvm_vcpu *vcpu, u32 op, u64 vaddr, u64 *par)
 	return 0;
 }
 
+/*
+ * Load the guest's TCR2_EL2 and return the original TCR2 so we can restore
+ * it after running the AT command.
+ */
+static u64 load_guest_tcr2(struct kvm_vcpu *vcpu)
+{
+	u64 orig = read_sysreg_el1(SYS_TCR2);
+
+	/*
+	 * TCR2 features are not always exposed to the guests.  If they
+	 * aren't exposed then the bits are RES0.
+	 */
+	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR2_EL2), SYS_TCR2);
+
+	return orig;
+}
+
 /*
  * Return the PAR_EL1 value as the result of a valid translation.
  *
@@ -1397,7 +1421,9 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 {
 	struct mmu_config config;
 	struct kvm_s2_mmu *mmu;
+	bool swap_tcr2 = false, swap_por_el0 = false;
 	bool fail, mmu_cs;
+	u64 orig_tcr2, orig_por_el0;
 	u64 par;
 
 	par = SYS_PAR_EL1_F;
@@ -1437,8 +1463,9 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TTBR1_EL1),	SYS_TTBR1);
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR_EL1),	SYS_TCR);
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, MAIR_EL1),	SYS_MAIR);
+	if (cpus_have_final_cap(ARM64_HAS_TCR2))
+		write_sysreg_el1(effective_tcr2(vcpu, TR_EL10), SYS_TCR2);
 	if (kvm_has_tcr2(vcpu->kvm)) {
-		write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR2_EL1), SYS_TCR2);
 		if (kvm_has_s1pie(vcpu->kvm)) {
 			write_sysreg_el1(vcpu_read_sys_reg(vcpu, PIR_EL1), SYS_PIR);
 			write_sysreg_el1(vcpu_read_sys_reg(vcpu, PIRE0_EL1), SYS_PIRE0);
@@ -1452,6 +1479,17 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	__load_stage2(mmu);
 
 skip_mmu_switch:
+	if (!mmu_cs && vcpu_has_nv(vcpu) &&
+	    cpus_have_final_cap(ARM64_HAS_TCR2)) {
+		swap_tcr2 = true;
+		orig_tcr2 = load_guest_tcr2(vcpu);
+	}
+	if (!mmu_cs && vcpu_has_nv(vcpu) && kvm_has_s1poe(vcpu->kvm)) {
+		swap_por_el0 = true;
+		orig_por_el0 = read_sysreg_s(SYS_POR_EL0);
+		write_sysreg_s(vcpu_read_sys_reg(vcpu, POR_EL0), SYS_POR_EL0);
+	}
+
 	/* Temporarily switch back to guest context */
 	write_sysreg_hcr(vcpu->arch.hcr_el2);
 	isb();
@@ -1485,6 +1523,11 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	if (!fail)
 		par = read_sysreg_par();
 
+	if (swap_tcr2)
+		write_sysreg_el1(orig_tcr2, SYS_TCR2);
+	if (swap_por_el0)
+		write_sysreg_s(orig_por_el0, SYS_POR_EL0);
+
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
 	if (mmu_cs)
@@ -1544,7 +1587,7 @@ int __kvm_at_s1e2(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	 * switching context behind everybody's back, disable interrupts...
 	 */
 	scoped_guard(write_lock_irqsave, &vcpu->kvm->mmu_lock) {
-		u64 val, hcr;
+		u64 val, hcr, orig_tcr2;
 		bool fail;
 
 		val = hcr = read_sysreg(hcr_el2);
@@ -1554,6 +1597,9 @@ int __kvm_at_s1e2(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		if (!vcpu_el2_e2h_is_set(vcpu))
 			val |= HCR_EL2_NV | HCR_EL2_NV1;
 
+		if (cpus_have_final_cap(ARM64_HAS_TCR2))
+			orig_tcr2 = load_guest_tcr2(vcpu);
+
 		write_sysreg_hcr(val);
 		isb();
 
@@ -1577,6 +1623,9 @@ int __kvm_at_s1e2(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		if (!fail)
 			par = read_sysreg_par();
 
+		if (cpus_have_final_cap(ARM64_HAS_TCR2))
+			write_sysreg_el1(orig_tcr2, SYS_TCR2);
+
 		write_sysreg_hcr(hcr);
 		isb();
 	}

-- 
2.53.0


