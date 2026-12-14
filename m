Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B19606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=diDLbTKA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYtmeH66
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=idfZG6FVrZ3s0t1EjIcxxev76LaN/ygtU8u1N79jbVs=; b=diDLbTKA/NfQgh
	QFCB248ErdVs/75x2hoMWoo4PnBsxVt5oJJZ/wBg4pB0GhClPDsk6mqioesl6D39UJU1tH48Ve9y9
	kCgRwXzatnt/psHxRkGNp0zfuyUCWIafNANdpdBaIixG8rhDdnOgda056+sSrhuHVf0/e8Q+JDMe4
	ND/fXUIBO5cZ58TH2GLtTvjtCcrIYb6jh3LNbOlKOkgVcjr8CcxfWfVM50yI/0o23n4RHNbUbuem3
	xd4n7w1P4UzxhLkycAR8P1D9Xtzk5dmDL3W8lR1EK/qrpJ00XXjPILxadB1C1hwC3gYAUz3E6t9mr
	Rxjrqbt2957nOIHVtpdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Gb-00000006t2q-1RMo;
	Mon, 14 Dec 2026 09:22:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2GZ-00000006t2H-1YQk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:22:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 22586441B5;
	Mon, 14 Dec 2026 09:22:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797240163;
	b=SsIk8Dk7jDtWjHEjMDM76nICtXf94P/mqw1GoTZTqC4QprXQH1RFNzix9hHhhVvjtLIW
	 G94Ma6y8icxHI3/GArRQ5gglEEb4DMAWWL0HjM+y2z4C6kF7nszNRgIXI3XzN7hCpD/5T
	 G6z1Ow1Za1mOlSW6oPjvJeMvN7qW7YsMPzQzVdbCf7nQ/D2y4cBxxxfgYbghAvJzsOh2w
	 f05J9TNxuwelmXXPO3f/IXZknHLHyijilacCrZgIdTxph6Lg584otVZkxCuTB2G8J7RfL
	 Z+r1AfgFno4dwiDcq7VrdJvBVUg4ZDBqDVb/IO4wH2sL6J7NI7mjukEDbSIWGypM3bA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797240163;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=idfZG6FVrZ3s0t1EjIcxxev76LaN/ygtU8u1N79jbVs=;
	b=q4yh//Im48cZSUSlJxv/SsE3+FYYxE2njNGkRzvEXhmzHy6DfEMKm81snuJ0sza+NeA+
	 3xnj1+v0yhcKixY3Buf5oKRf84w8obpFaC7NrID69IEW+oLEc7ovbOXJNQCcUBInLL7db
	 5CFTZsrwtfk1/c2qebtWZrYyr4S1eRpkHX1L0PGZJzluSZIZTlcjhI+yf3EuvGdmbeyfw
	 zajIO3W1DtCd+FcWVBM/Y/NkJefrtJlmwJ2Pza31XwXYon80lUS+5VeG1zfA/4YkH9AzM
	 gzkRzpsPp/rR/GdGQbHFYyDt6xr/YHzQARB4qe1j/E41+8UCYrE27z4+Nw2ZChBv4PQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48A1A1F01577;
	Mon, 14 Dec 2026 09:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240163;
	bh=idfZG6FVrZ3s0t1EjIcxxev76LaN/ygtU8u1N79jbVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aYtmeH662f7AsHYrmHsjSWYvZa9qLTaFG1IGuTe648dTyak00CRqrsm5n1eX1wYsz
	 U0rMVxjd/TpzTDC+WKDU1gzSqBTk8pWRYhd5pUsw96gc7i0ntF1TKsX5KgaynMVnMU
	 dxB1a9znYF2EcvtOZk9uIAUC58XM7X2ngsx84WIBgrVGfXkm1NYQ/kEqqifoMetV8H
	 8EfgP4KxrXwyp7hLJ4DvzEe0U8jJGLTun7j0rV3KMwOgSuFhTY4rUTwF5f9Zohrspd
	 4qxB4p6tH4vfE+SeB5SGTuuGOTLrhyJxTlWgsUeR+4WprAJxJXuDKsNsn3p8FY3iyP
	 Gzg9y7Jpjplgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF24453ABC;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Mon, 14 Dec 2026 17:22:38 +0800
Subject: [PATCH v5 3/3] KVM: arm64: Only clamp MTE_frac when the VM has MTE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-kvmarm-resend-v2-20261208-v5-3-1c651d25174b@qq.com>
References: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
In-Reply-To: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, stable@vger.kernel.org, 
 Minhang Zhang <zhangminhang@kylinos.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240159; l=2373;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=MJOGuoAQ33r78+u3AFUmR6/Okhe80lLwmyMDNWyE2EA=;
 b=0Ra6yj50TMduaJ+WOGOVp5B98/US3vmrCxMBSurt06+aO0iaXGDZo1MV0qC+lZIzz3DAbD+nX
 vsWWj4i8IJzDL1NXltxBUnT5Dc2iSnXLsUHvL+VKCsNeQ7HPyXuSaM+
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: sesame_h@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Minhang Zhang <zhangminhang@kylinos.cn>

On a host with ID_AA64PFR1_EL1.MTE == 2 and MTE_frac == 0xf,
set_id_aa64pfr1_el1() rewrites a userspace MTE_frac value of 0 to 0xf.
This preserves compatibility with older KVM versions that hid MTE_frac,
without advertising asynchronous tag check faults that the host does
not support.

The rewrite also applies to VMs without MTE. For these VMs,
sanitise_id_aa64pfr1_el1() clears both MTE and MTE_frac, so userspace
reads MTE_frac == 0. Writing that value back changes it to 0xf, which
does not match the sanitised value of this non-writable field.

When restoring the register to a VM whose ID registers have not yet
been finalised, this causes arm64_check_features() to return -E2BIG,
which set_id_reg() translates to -EINVAL for KVM_SET_ONE_REG. This can
prevent userspace from restoring a VM even though MTE is disabled.

Checking the VM's MTE capability alone is insufficient: nested
virtualisation also hides MTE and MTE_frac, even when that capability
is enabled.

Use the MTE field from KVM's sanitised ID register, which includes both
the VM's MTE capability and the nested virtualisation restrictions.
Only apply the compatibility rewrite when that field reports MTE2,
leaving MTE_frac at zero for VMs where KVM hides MTE.

Fixes: fe21ff5d4b46 ("KVM: arm64: Make MTE_frac masking conditional on MTE capability")
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/sys_regs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..72340b64efab 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2364,8 +2364,9 @@ static int set_id_aa64pfr1_el1(struct kvm_vcpu *vcpu,
 			       const struct sys_reg_desc *rd, u64 user_val)
 {
 	u64 hw_val = read_sanitised_ftr_reg(SYS_ID_AA64PFR1_EL1);
+	u64 vm_val = kvm_read_sanitised_id_reg(vcpu, rd);
 	u64 mpam_mask = ID_AA64PFR1_EL1_MPAM_frac_MASK;
-	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, hw_val);
+	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, vm_val);
 	u8 user_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, user_val);
 	u8 hw_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, hw_val);
 

-- 
2.25.1



