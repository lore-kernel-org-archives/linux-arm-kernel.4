Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EE8606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BkSCKHvk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqFLz15d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nqyenAU89yA5PuDCvBOp9b1ehsSsZn3B36SZQIlC1i0=; b=BkSCKHvkbdjAi9mKAeZZKGsn9X
	THZbH8BW8lM9lKshr/XUH2Cs7J0q9J4mPFMmJRwNqzZZHCctFrgz9E1peBm6cnTo+4lKEv19DFy7g
	GR6nxd8sJFyb7fj+U5HjlQc2BkPiG31bDuwjqv/0vrRWCJkkame3HHi0ZdBrukumgewNLurmFvKFJ
	IPUf0ngHc7fsp7+m/W0psVEePTAm3Sz+2R9dL9Snfaf6E46oUHW1c7W2peop4hs4z1/1Ttm6QUIGW
	BLvlKpV9msqP2cIcyJ6uSi/cF7GjNpnFXw4LdI/nP691EKJHpv0izcowMR9GabwrdjkYAgwjbQB6l
	KNS3GoJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWwb-000000012qe-1UUK;
	Fri, 04 Dec 2026 17:19:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWwZ-000000012p8-0LVj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:19:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BD7961B2B;
	Fri,  4 Dec 2026 17:19:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796404774;
	b=WraG75jaVeOXUMR/DQaPrkCrZSzHi6J+QFoqVSDIbYBrP0J1s4vRa12ugxMLTHsHKe7X
	 fDS7Yr4BtkQBaGSXjdAMUHHvrJPg7WcOwCNBDUCtKaVxrJ8+5p9JXMm1eBE388Jnqt/YJ
	 RhV/nxImpRCM/H9PIJDdYm+ZMNOYKLPUSMCcjxl3UIO3rdee5ddKB3HPK2jGwE/nEhffd
	 jXTU6kMO14ApJFVlXh24sr01h/bcaRZLtwSFEXfSbyuq8ny04HmUup6oZtUJPa9r2z/cn
	 wsxleAATcWgrs7JqGnKW3BWI4qy4hNc8A1x1PQiq1ibISYO2oDGiVCeug2xmyyfzm0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796404774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nqyenAU89yA5PuDCvBOp9b1ehsSsZn3B36SZQIlC1i0=;
	b=kdnw7mnK7ppRAwhtkgP76tybboOLTrNsVGLpiVxPUX8SqTjAM6Eov2vN3wTPQa+uTCbR
	 UIHkLHckXpDB3DEH+NkZrM7HORJ9Iwmdou5anY2UamVQijdVNnvU2jzZIngZIkLAD67iT
	 5ijpUMWNzm/1pf2OOYfRp2BdcWuIUeAkflIwc2l3sVop75aS7yQn+bDvlAX3pzw6eBtd7
	 MsmgX9jjc+vfSETbgltP+yezIJwbS7YQSTzOkucKC6xiNUA4mopPITb06mRSg9V1MlVpS
	 4IYaACGF+lmlrs7uuB76cTEAeQaWJee8lIgaChqo5SLlrur64t6vfTNh3443J41lKrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 605CE1F00A06;
	Fri,  4 Dec 2026 17:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404774;
	bh=nqyenAU89yA5PuDCvBOp9b1ehsSsZn3B36SZQIlC1i0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZqFLz15dgDGS6h0dmGQXNwQN4CGchAdlGpWdmEn78c2w8VlwixM/tOz0KESU6qcWi
	 vdFOj83MTRUgCjqyahZ6RaXfjNt1qLae1UpeRnfRoup+jpg/2S/tg1u5gxyKEtjZxb
	 s+30qO8uBsKRirsIYz6o0hNnUN6P3ZADZVDRegr0ujSbXYJUdZiSblYb4W93b3QEU5
	 bhx7dT2dZ+mQFZRrjeW9UIo+1wuoL9F1sENOYPdpjSTENOHh4vKeLq5ub3ZCtyT9u8
	 ZvEsDkhay3NGr6Y4ZzxCVRNJ1JARGAaj0LWcCduZea/Bkfnwz+/8vnsavZXx5moWZ5
	 AIVjHewc3jVoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2EEB4DBE6;
	Fri,  4 Dec 2026 17:19:32 +0000 (UTC)
From: Xuheng Li via B4 Relay <devnull+xuheng.cs.columbia.edu@kernel.org>
Date: Fri, 04 Dec 2026 17:19:17 +0000
Subject: [PATCH] KVM: arm64: vgic-v3: Use the minimal BPR for the emulated
 active priority
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-vgic-v3-active-priority-v1-1-9ce5187224ce@cs.columbia.edu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSwqEMBBF0a1IjS3IR4V2K+LAjqX9JioVCTbBv
 RscnsG9maIoJFJfZVJJiNi3AltXFH7TtgpjLiZnXGedaTitCJw8T+FEEj4Uu+L8c+uN9W0Xvh/
 bUKkPlQXXex7G+34AN6RSp2kAAAA=
X-Change-ID: 20261204-vgic-v3-active-priority-5301356cb914
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Xuheng Li <xuheng@cs.columbia.edu>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404771; l=3171;
 i=xuheng@cs.columbia.edu; s=20261028; h=from:subject:message-id;
 bh=cXSoK0yLiAlnpzKeRMnlvIaBDuhjU/9BbwZIjg94KyU=;
 b=hTtsf5AXv071hbUMzKbEb+24OG85OlWQIW7L0LMb1TiJAytNyicyIH/xlP0OJB64nPIuLGn5M
 Zy5s2GHAm/xAFCHC0U82Eg93JRpzrb5uOFjGwSUaOZAyP/lPxLUYwnq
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xuheng Li <xuheng@cs.columbia.edu>

When the ICV_IAR{0,1}_EL1 trap emulation acknowledges an interrupt,
__vgic_v3_set_active_priority() records its priority in
ICH_AP{0,1}R<n>_EL2. It first masks the priority with the group's
current binary point, using __vgic_v3_pri_to_pre(), and only then
normalizes it with the minimal BPR value. The comment above the function
says the priority is normalized using the minimal BPR value, and the
architecture agrees: VirtualReadIAR0/1() set the bit for
VPriorityGroup(Priority), the priority group for the minimum BPR (IHI
0069H.b, 13.1.15 and 13.1.16).

With a guest BPR above the minimum, the emulation therefore sets the
wrong bit. A guest that acknowledges a Group 1 SGI at priority 0x78 with
ICC_BPR1_EL1 = 7 reads ICC_AP1R0_EL1 = 0x1 and ICC_RPR_EL1 = 0x0 with
the trap enabled (kvm-arm.vgic_v3_group1_trap=1), where a GIC-600
without the trap gives 0x8000 and 0x78. While that interrupt is active,
the emulated running priority is the highest possible, so the guest
takes no interrupt that the hardware would let preempt it.

Normalize the priority itself, as the comment describes. The preemption
check in __vgic_v3_read_iar() keeps using the current BPR.

The fix and this message were drafted with an AI assistant (Claude) and
reviewed by the submitter.

Fixes: 132a324ab62f ("KVM: arm64: vgic-v3: Add ICV_IAR1_EL1 handler")
Signed-off-by: Xuheng Li <xuheng@cs.columbia.edu>
---
Tested under QEMU (TCG, nVHE host) with kvm-arm.vgic_v3_group1_trap=1:
the guest above now reads 0x8000 and 0x78, as on the GIC-600, and both
read 0x0 and 0xff again after its EOI.

QEMU's own GICv3 virtual CPU interface, with the trap off, also reports
0x1 and 0x0 for this guest, so it can't serve as the reference here. The
GIC-600 numbers are from an AWS c6g.metal.
---
 arch/arm64/kvm/hyp/vgic-v3-sr.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
index 2dfb5ff9db57..ef8f003cd52f 100644
--- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
@@ -669,14 +669,13 @@ static u8 __vgic_v3_pri_to_pre(u8 pri, u32 vmcr, int grp)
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
@@ -752,7 +751,7 @@ static void __vgic_v3_read_iar(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 	lr_val &= ~ICH_LR_STATE;
 	lr_val |= ICH_LR_ACTIVE_BIT;
 	__gic_v3_set_lr(lr_val, lr);
-	__vgic_v3_set_active_priority(lr_prio, vmcr, grp);
+	__vgic_v3_set_active_priority(lr_prio, grp);
 	vcpu_set_reg(vcpu, rt, lr_val & ICH_LR_VIRTUAL_ID_MASK);
 	return;
 

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-vgic-v3-active-priority-5301356cb914

Best regards,
-- 
Xuheng Li <xuheng@cs.columbia.edu>



