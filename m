Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D01606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 06:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3i0ODsR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXAKW0FQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nf9DSjK74T0i4HkNEzQK/Nv2ts/uPgfrDX0sX0tm4Z8=; b=E3i0ODsRuPRccZ
	HY4gRPOcEXCI+HPKtINl4BBbrKNvR3Sqt8YSBaWWBZaGdPGONIgPaO62P2gl99R5XgtBzHWXPTHnW
	dsmqO0i703j9WDUSeQvcbXcE4QLySnPYA22L47ZOlJ7LYmhTCpzsD/kNQmfgjrXlI7ddqSzMAgwcf
	AWdceDvXbQbuT12t13oDLbtERi7bvgS1us0nq2fEVX+iDorKWIrxkwNNZX+sNIofk5KMqi/1bIi7Y
	cBnyadAxsOQGSfhrVj66ZK8qAT72I/iYMmzhNAJ2dotBWRGqCj85x9vlZ4t06C/kf1jO/0VHYLwyu
	vtbEkylu6pR3A2exStFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAsu-0000000Avmm-1Ygb;
	Wed, 09 Dec 2026 06:10:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAsj-0000000Avk7-3f7h
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 06:10:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42F66414D8;
	Wed,  9 Dec 2026 06:10:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796796625;
	b=CQ08NU9DowLSja3OhGGdKZck9S9iOFf8wNPDmcN6/S7w8wwoWpqGOq86FRHARpu2Pgzt
	 0BaMb2WjafsKPm+AQlBxFjosg7R1ogqKRFrPb3AFu9d+DmancwkuIyzbpeK4Wm0H6hRhU
	 eiOkI9cKzBXRHuLkIlSncCFuA93EtQEdfx7McxT4gIr573jdpF2X9r/Fc12HDpgALwpBb
	 GylP3j0NyusX47t6m+4pl2AQ5oU2v6CuIGYK1aeuPXFv72b6uCuWvXvGh0INOvf/Npaf9
	 9RoIiPzleuGya+aePhc0Nn3js06ihiwGOOH9CKYd/WBu6qsOBWekXkr/Fz+dijyNhEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796796625;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Nf9DSjK74T0i4HkNEzQK/Nv2ts/uPgfrDX0sX0tm4Z8=;
	b=e6eISnsKwAHYbArGsU2FsAqAhJUIQxlOt+sJSzn86ilybw2vyT8KINhjSvOr7R6EdaaR
	 oOaK2ET88Js54/KnaCiyV9JGrD7zkUb/bXmiPKgOfFyqsJNEjLpctqc9VNXW7OL7dgxz6
	 gBpTHrCAy5pJhOMrkpwpORceWYSDfKI0etoTuy9At+y+pJ+pEHDB+gO67uTQkcHgEVCe3
	 SaH+fxqq35PDL2r3jJOJDq4FNYcQE12EwjdoIL6Xe3cFiZwShh4FLTN+25LqCc8hUPloc
	 X1fVTKoGaXcYTI8Bu4TqzXRQWTjyCSnhgD9r8mFMr+MOsgAIe3Trp29op85qZgeNdAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 516761F00A06;
	Wed,  9 Dec 2026 06:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796625;
	bh=Nf9DSjK74T0i4HkNEzQK/Nv2ts/uPgfrDX0sX0tm4Z8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jXAKW0FQsUOqxRZkRnRCNJtRhIIIipeFDa963lDDGSE89UbdG+z/BPncMHYRa9GFC
	 ZgClLqsBKwv1FkyL1I9rBBZIKXOgUF217WceF2JGUqSK4zfYMH/YABKnmMbD6cZcua
	 mymtWK8bC1sgA+QGUUDiSoxLLT2nACxLkURgroyuV98x61CPLSn6KCFKG/Mh7tALse
	 rpTUm+F9tGOc4S7nkGnGrIJzEpszbKIOr2MoAsyf+byWV0mqnkMroUTYh2ZLBSQ1K9
	 kXrJ9GL1dsnIYBwDdi0lKGj0mF4MlJvD/AwDQeczmlWD7H4Tx35GCM/D8DCWLvYJYj
	 aVCiUPwKkaFbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0A9F51757;
	Wed,  9 Dec 2026 06:10:23 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Wed, 09 Dec 2026 14:10:18 +0800
Subject: [PATCH v3 3/3] KVM: arm64: Only clamp MTE_frac when the VM has MTE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-kvmarm-resend-v2-20261208-v3-3-ff55f7fc1709@qq.com>
References: <20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com>
In-Reply-To: <20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796796622; l=2327;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=SKJnc3YpRWleBASZUz2hSJ8ugfo3OhT+a9vvj1eDDOM=;
 b=jGW/G6wl9ARZcACGzc82o7FXI88eIwt5WQuiqMEn2hjfByzGTv/yaeaGGwKoufXS+2McB6xUk
 VPft0zWmJMxD2ra+/QjHil+74HopPq4cTcYP8NjIVHxHcprtgOVONOE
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/sys_regs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 3eb872c11428..bdb8da50d74f 100644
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



