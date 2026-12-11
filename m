Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD13606A696
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=adA+PXP3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcWHyNGp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RSvksaTyMjLChRrisFLm2sE07uEoMlwEo4VRW4+rpYI=; b=adA+PXP3p/cTif
	JGmCbKYGaJethRez3UaEifDwCtzi5QK1KrDEg4pcGEnVbJY/LUu3ey2yJ5q6uBs9dCtZLRobxD+RB
	3DXuck+k2UiQ6dYDOptXkwuOrMnfr6DDFKuVewGbUL3T3MF7J/6wdEvggPN1eupsNFTjD103RBcjJ
	/JjdgVtY+cmzbFFF7CuQV2ZuMSTxT1EKfdSmCDaw43L9K5rLMktRWYA5WlX7HthdwGqKLM4L/vlm+
	1e7ZVcBvva9qoyAIq2CkaYTRUp697miD/nHGlv4uRxatgtIJyPWzqJERepZ+/81hxbRXOV9fRkn8p
	+SVZgke9FtelrMd/wDrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuBH-0000000HRJw-1Z9d;
	Fri, 11 Dec 2026 06:32:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuBF-0000000HRJS-2An8
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:32:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B430403D0;
	Fri, 11 Dec 2026 06:32:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970753;
	b=BBTokgXWqay8hosgzjUF+WTJc+Q+QolI9W5Ze0r6boh8fSPdmqS6v9Tro8xO5Fq8fQxK
	 FEFkHuOY9k9gNzVrP2ybM7OsbzKGeteinr1f4CmlR6VcQj1OT4PiP4tHQgOR/HVWjuIH6
	 MnhKhPZmXc4UoUp7Pnb63VH5tJKVNY3IEOmtg0sZlsb/m2VpdVTIHvaXmEeHg0e3lnmSr
	 /YqebUhBP62YMzSdJZVsvkCSrsb3hccC8o8twEj9uoRkng8RMGbzzqFLqb0da+nYj9ZDd
	 s97N1lIfV8RrN4dADxGjT3RSyQW7w+IRZhqiKObTTjBWnCPKw5pzitDz9VpLfcljmGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970753;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RSvksaTyMjLChRrisFLm2sE07uEoMlwEo4VRW4+rpYI=;
	b=q/82cD3AX3v3zpfu4/1agBAXhKYLsNdRQeMFv9Gj4JdO+JEGFIG2xOEkoUjuGkRLk7P3
	 f2018Ti9tIfocTBZvfB3V37YCCtaSDeHHOP4lOqTevZHYvjw5z5QBMTwQ8obCOrVRB5Wm
	 IIcEzAcR2SH/i8kxMimX4IzpIWG+llZ79NXLEnvr8mDq94I6PSjtJc59LNk6/99uakTVP
	 fLn24nIPOKdT3ViwlU42AXOdUY/Q+/KtZRfhuEdyOBBLORe4kLCMWAu8HcjJ8fBK3dlxA
	 gzYlBfQFplLjLqoUCGqgKZ7tPsOWk5DpHIDMMv1V6G+PC9GI/ftblnSRIcfLAqKuINQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0304A1F00A07;
	Fri, 11 Dec 2026 06:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970753;
	bh=RSvksaTyMjLChRrisFLm2sE07uEoMlwEo4VRW4+rpYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KcWHyNGpG4pnXN62gsO1m85rtE4n2GagRkkKeCW8lMVR9NPwLRK42Xm5sssQ6sQO3
	 4EQmuZjvU4SnMvxMPW47Z5rWRSm6NcdnCk6Ph16m9VFL/EdZlOIZD122Jf30YlPZHd
	 Vbp86WCcLsSU1rLIcRCd8wJgz61oTgJjR8lhUrPOsEhk7uryrptVQMOHuQtKa5pW+D
	 fnZ1YjpBwG93O6hR79Zi6G/KYJD8oeFLw8YiK5d7o6J+S7O7rUSHc+bgBRC3RkA02Q
	 WR5tnTfR/ZOS3BWac6jCgCQMJK1iNm10KUVC3D9gpajTUQM3ncYL45DO4EyJoEfIDS
	 16fKgNo6BGklw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80B765257C;
	Fri, 11 Dec 2026 06:32:31 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 14:32:29 +0800
Subject: [PATCH v4 3/3] KVM: arm64: Only clamp MTE_frac when the VM has MTE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-kvmarm-resend-v2-20261208-v4-3-a0e7d79a6ac0@qq.com>
References: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
In-Reply-To: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970749; l=2327;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=qWYuHN4Jl3010whSOngPZ5UxQRN7qq1lIwHq6bwdSTk=;
 b=zwvL42BPXShRmdKyR3zZpIdMa6ngjoGmAYosUYXuSTNM0q9qGJ5wvRS9TUVAPxkRyBhB91vYf
 7/N5lbHBSpJBR5F7n6+Fgz7ZUD+mxyRO6yj7DMO8zUSWFfp68fhbHLR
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



