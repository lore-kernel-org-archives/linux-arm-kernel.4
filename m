Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F564606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A4Lbs5c5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkUWh0rJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lyf3oETjW+ePvWnTCXvZHkjxYyjZ3DTqWY+FOUon5v0=; b=A4Lbs5c5U2aWn0LDuVD9ba+QIg
	pwwazhsqTyjzxT+kZKiVq2vHpovNwIS2cZwLZUNyPyBXIknkTBhCMSrwXLaq5TBpiHxo4JXTk1Sk/
	IjaiIhuHHK+0MgCahiVf3btDWoVbncVOX86riw0HFBsTgIfv5lAQuuB90P+fpz1bKVzu1F1bmRnp8
	LkRa+TsRMt/hdeMSTu9VIk6hHhDqiFByadCy7Jm3gWWsKCyhBStpzI8r5qbN0o2HpqOA9K5XRDusX
	RCcJ83HKWaWv2gKHAdKNLuzG+LmMgj7mEk7LUyCifJ9DAYgWUpE3JkZKA/198IuDGEJ78yXyTB30t
	G6lfm3MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJiO-000000044U8-2Xhh;
	Sun, 06 Dec 2026 21:24:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJiN-000000044Te-0WJC
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:24:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 90EB8600FB;
	Sun,  6 Dec 2026 21:24:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796592250;
	b=xkJ6WWWi16h1kuL/2gV3Pw8x6K8j5G3qN93CwoxSLH1lU70fbgaGKCxZymVBkB2j/DkL
	 dMGfY/nM8hXs4rHIlrqrhQhTj5j4arJkxppjN0vCe9TpNITDgcoUZ/3TA4BUTltFOfLNJ
	 PMQ/iyAb/S23L0V8hr4kN/WkCcDeoGm1OB2vAbEgpZIVw2rS1R5lFyY0cZsRxaHkp/OhF
	 MmOyHLI1liDZId6gUCPMc3+O+4N5Z4ymkB/5BOV+hyeQmfO/XgPrWX4pLGE+XwhjPEfw8
	 6fSNgOKZUSu+ReyVnMwF6p1lsmODkSc1c1wCJ9xVAs9C0lC/nM8RWJdC7cABY5PWSmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796592250;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lyf3oETjW+ePvWnTCXvZHkjxYyjZ3DTqWY+FOUon5v0=;
	b=gSc3Ut1YtZYz4Tahig7SfkdbEA7et1L9BcvalhCehICBmEk2rXQsydLFztJ2R83OhZPY
	 F5Zug2St6g8Y1Eta3ltm0Pk8jeDimG5S6kRtL7C+QEcewiw9YljlwYqxfgWHPS7RVH8CA
	 w/I3nEbyEqDJkYD+CaqCx4j/sN1Cj/49NYx9iurHXvKqJet7Vr3vr2xU0LhqkSKVnSzTT
	 v1FhObD2+atud1DcS+keJtkD/z6TI6mpMkZba/4qO/Kt6tNWgj1xPmdNzeRhkgwQ0P1Qk
	 f/eZybqd7UhykjvlvGmGpV0RcEg/20Rly6tUpAgyrg0USb8YLJ5Tymp5WwC62TF+Kcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE1871F0093B;
	Sun,  6 Dec 2026 21:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592250;
	bh=Lyf3oETjW+ePvWnTCXvZHkjxYyjZ3DTqWY+FOUon5v0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KkUWh0rJRK2RJRNi8WtgKRffk2hQVk2tjkqyd/WzeJOGwUtaTqLg3BxoTrSOORFLf
	 Oj78dJRmdVrK+xFBlfppurzCZkIFLo4VmapjNS74FbVDNQxW1T3i4lSPniszjuKXPs
	 BWqg5uwYxOtjJfSgj6Uvo6xvtTDRxbHTje13P23nDE+fEQrKlkXxj13MXfmgATTRyW
	 RWK6oRUygbEwhKFuwJd+BIaI74EkUvmNVSKOF89hB7qIEJqUJpI2KGrjgksgXMK2Ea
	 m0vtdPWEWtzRxixj067DMZzIrOkGTSSm8lLSmEMzCrTbRfZl/ub3wdJMx17X6ww1ZL
	 Cienxtnw4MxFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 414CF5095F;
	Sun,  6 Dec 2026 21:24:09 +0000 (UTC)
From: Xuheng Li via B4 Relay <devnull+xuheng.cs.columbia.edu@kernel.org>
Date: Sun, 06 Dec 2026 21:23:50 +0000
Subject: [PATCH v2 1/2] KVM: arm64: vgic-v3: Use the minimal BPR for the
 emulated active priority
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-vgic-v3-active-priority-v2-1-5319af0896d2@cs.columbia.edu>
References: <20261206-vgic-v3-active-priority-v2-0-5319af0896d2@cs.columbia.edu>
In-Reply-To: <20261206-vgic-v3-active-priority-v2-0-5319af0896d2@cs.columbia.edu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Xuheng Li <xuheng@cs.columbia.edu>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796592248; l=4518;
 i=xuheng@cs.columbia.edu; s=20261028; h=from:subject:message-id;
 bh=rMD1Cn8usGnCkR9hIfInJIK0TGEbYxIjuA0aiGujPIk=;
 b=uvnTQQMy0YAGrHKHsDszgWMpN2ZJiG8B8cTD7vDcN60QRSSWnUIb1sDsyx3+7MmzMg8KEKUL1
 C9N55ca9Io/C9TByCDJKK51a7FlWIHff8JOcG2yLIfTpXfFGiA3NoVR
X-Developer-Key: i=xuheng@cs.columbia.edu; a=ed25519;
 pk=L1HVV+goqxYmEMO/OXakL6uf9isSpgk2QrLlFqyZ2Qs=
X-Endpoint-Received: by B4 Relay for xuheng@cs.columbia.edu/20261028 with
 auth_id=1349
X-Original-From: Xuheng Li <xuheng@cs.columbia.edu>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xuheng@cs.columbia.edu
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xuheng Li <xuheng@cs.columbia.edu>

When KVM traps the guest's GIC CPU interface accesses and emulates a
read of ICC_IAR{0,1}_EL1, __vgic_v3_set_active_priority() sets a bit in
ICH_AP{0,1}Rn_EL2 for the acknowledged interrupt. It picks that bit from
the priority after masking it with the guest's binary point (BPR). The
architecture uses the priority at the minimum binary point instead, as
the comment above the function says.

So with a BPR above the minimum, the wrong bit gets set. For example,
with ICC_BPR1_EL1 = 7, acknowledging an interrupt at priority 0x78 sets
bit 0 of ICC_AP1R0_EL1 instead of bit 15, and ICC_RPR_EL1 reads 0x00
instead of 0x78. While that interrupt is active, nothing can preempt it.

Fix this by using the unmasked priority. Also update the two checks that
compare against the active priority: the preemption check in
__vgic_v3_read_iar() now masks both priorities with the current BPR, and
__vgic_v3_write_eoir() compares the list register's priority at the
minimum binary point.

Fixes: 132a324ab62f ("KVM: arm64: vgic-v3: Add ICV_IAR1_EL1 handler")
Signed-off-by: Xuheng Li <xuheng@cs.columbia.edu>
---
 arch/arm64/kvm/hyp/vgic-v3-sr.c | 36 ++++++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
index 2dfb5ff9db57..f58817967ab0 100644
--- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
@@ -608,11 +608,9 @@ static int __vgic_v3_get_highest_active_priority(void)
 		 * The ICH_AP0Rn_EL2 and ICH_AP1Rn_EL2 registers
 		 * contain the active priority levels for this VCPU
 		 * for the maximum number of supported priority
-		 * levels, and we return the full priority level only
-		 * if the BPR is programmed to its minimum, otherwise
-		 * we return a combination of the priority level and
-		 * subpriority, as determined by the setting of the
-		 * BPR, but without the full subpriority.
+		 * levels, each recorded as its priority group for the
+		 * minimal BPR. Return the highest of them, as
+		 * GetHighestActiveVPriority() does.
 		 */
 		val  = __vgic_v3_read_ap0rn(i);
 		val |= __vgic_v3_read_ap1rn(i);
@@ -669,14 +667,13 @@ static u8 __vgic_v3_pri_to_pre(u8 pri, u32 vmcr, int grp)
  * matter what the guest does with its BPR, we can always set/get the
  * same value of a priority.
  */
-static void __vgic_v3_set_active_priority(u8 pri, u32 vmcr, int grp)
+static void __vgic_v3_set_active_priority(u8 pri, int grp)
 {
-	u8 pre, ap;
+	u8 ap;
 	u32 val;
 	int apr;
 
-	pre = __vgic_v3_pri_to_pre(pri, vmcr, grp);
-	ap = pre >> __vgic_v3_bpr_min();
+	ap = pri >> __vgic_v3_bpr_min();
 	apr = ap / 32;
 
 	if (!grp) {
@@ -730,7 +727,7 @@ static void __vgic_v3_read_iar(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 {
 	u64 lr_val;
 	u8 lr_prio, pmr;
-	int lr, grp;
+	int lr, grp, hap;
 
 	grp = __vgic_v3_get_group(vcpu);
 
@@ -746,13 +743,20 @@ static void __vgic_v3_read_iar(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 	if (pmr <= lr_prio)
 		goto spurious;
 
-	if (__vgic_v3_get_highest_active_priority() <= __vgic_v3_pri_to_pre(lr_prio, vmcr, grp))
+	/*
+	 * Only an interrupt whose group priority is higher than that of the
+	 * running priority can preempt it, both taken with the current BPR
+	 * (CanSignalVirtualInt()).
+	 */
+	hap = __vgic_v3_get_highest_active_priority();
+	if (hap != GICv3_IDLE_PRIORITY &&
+	    __vgic_v3_pri_to_pre(hap, vmcr, grp) <= __vgic_v3_pri_to_pre(lr_prio, vmcr, grp))
 		goto spurious;
 
 	lr_val &= ~ICH_LR_STATE;
 	lr_val |= ICH_LR_ACTIVE_BIT;
 	__gic_v3_set_lr(lr_val, lr);
-	__vgic_v3_set_active_priority(lr_prio, vmcr, grp);
+	__vgic_v3_set_active_priority(lr_prio, grp);
 	vcpu_set_reg(vcpu, rt, lr_val & ICH_LR_VIRTUAL_ID_MASK);
 	return;
 
@@ -837,9 +841,13 @@ static void __vgic_v3_write_eoir(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 
 	lr_prio = (lr_val & ICH_LR_PRIORITY_MASK) >> ICH_LR_PRIORITY_SHIFT;
 
-	/* If priorities or group do not match, the guest has fscked-up. */
+	/*
+	 * If priorities or group do not match, the guest has fscked-up. The
+	 * dropped priority was recorded as the LR's priority group for the
+	 * minimal BPR (VirtualWriteEOIR{0,1}()).
+	 */
 	if (grp != !!(lr_val & ICH_LR_GROUP) ||
-	    __vgic_v3_pri_to_pre(lr_prio, vmcr, grp) != act_prio)
+	    (lr_prio & (GENMASK(7, 0) << __vgic_v3_bpr_min())) != act_prio)
 		return;
 
 	/* Let's now perform the deactivation */

-- 
2.53.0



