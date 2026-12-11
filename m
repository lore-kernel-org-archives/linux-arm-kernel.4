Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2355606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pZ22eXhA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULYfEP2k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LeaNYr8r6juqI88NfVP8V8riTICuvfCDHPiEPOgbEA4=; b=pZ22eXhArZoLlz
	nRe/O8aofB4aTNEofny8jXUPRgmxcyaWRu7Lg50hWUwzlI7xso/th5tbRF8EPZqzzPWnOzdf4SmQm
	SLzQKmggtBEjyqG5U+c063g1VS7Xxce5xVg86mhq0lzHwfIdslFgiH0X5Z13JB45D90nlh6kD7tH8
	VB/q+HYi9QkBPbVHbmQX3qL9iqctK5k5cm1CHTZNFU/4YY1HnR+V067THv8xP4WnybhJIOJqwMzjZ
	YpP8he5Q5601/AV+gi1ZXLpuSrUVN+16Omn8tH+OQMAeNGfv4ik+BC23IFSkcrRr0PPfClWSi3A+S
	dXo+flwuYphGZK24O3nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuBH-0000000HRJo-0mJx;
	Fri, 11 Dec 2026 06:32:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuBF-0000000HRJP-1f7Y
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:32:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D5E80457B8;
	Fri, 11 Dec 2026 06:32:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970752;
	b=uKQLcQFjvxNQzQwb6cqqaSzl1hPhJMkeKju/XHvRsO0vSmI0S3nHbZ1A6cGsDOdwDSPZ
	 0u0Yv/W7oZujcMoQ80fdkLfPw84idrKAF/XbBj8FeK/2xexWp+Nlg0x/OgJDCfGs9IJjB
	 moEjEwJmLK+zxDP8imS+hnPbTMtWCzsDZztcbVmjk9ClqR0dzVgtiXa61oclFzRCAg4Y8
	 TQ8qfA6g3qJ8QqIO6e8cb5hqg3neKTOOpq8zICwTenN7ra+odUQetl7Jhv2NfCNCu7NaZ
	 PgGsmVuCGX9VHIXo+N3WTAnbImfgNlV32DTSCMJdJfc9pFs771uyY7gPx/fc2VoYZ8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LeaNYr8r6juqI88NfVP8V8riTICuvfCDHPiEPOgbEA4=;
	b=onuqCpA0cJgVcFtuiq2kE1q5v0pjp+V+nsKrPJNuS/CCp2bxMfyqUyZCEqxy1iS1hVSN
	 Q/td7HLeLCA64BCoWUaYtMrC1XsH7plvIje6LTLhA1NxXwjGhV1h0Yz110IuAov0Xe1z/
	 qxjtZAY7q5dnrktC2kZmm0/LHA8dVqoaAeYG84kpX3eqCx6ZFQ805Y3V7PNswyO/DyVog
	 c3U7rCcr+ywqZeAcJMTF/YQZDMZ3HxLWJjWDyPIX54BBOJiThvtIOrNCfWGq/ruQXV5r9
	 GmHmdIQpew1WfRAGX5n7MoYCIoiTZNGNJsIl/0NFX+8IJa9ffmrWyYU3tnTiE60iROw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C739C1F0092B;
	Fri, 11 Dec 2026 06:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970752;
	bh=LeaNYr8r6juqI88NfVP8V8riTICuvfCDHPiEPOgbEA4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ULYfEP2kSW6NpCSrsAtPFZ8xtua0zhMPLKxlelG1udEd69NZr7ctN7fD9WJYMRihU
	 UD881bMNjA8OvQdZuT9SQBoh9Da7/umKrY+LDdlsyl7rdlbUc2IvBjzZLAqeliyR3C
	 0QCWwpG3ZKJvzwNUF9/MM+fhc1AuJYgdFYBjmmZvj/SG8x4C4HmoM5yXtaKWa2zApB
	 Uz4fQ1X2xCRu3V/Tlwao1atsWleYdIBmhZCwtBlHTlQoTuXvYzporpsplnnXp2TpG8
	 NsE1CH+o/kOPFlUBLfz+ivsCEgt2Wny1EwhS7tzutZgc8dYBKECi/O3uSGFr/xY8lw
	 MSTbYLbcL9hRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50DBB52578;
	Fri, 11 Dec 2026 06:32:31 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 14:32:28 +0800
Subject: [PATCH v4 2/3] KVM: arm64: Discard guest deferred errors when RAS
 is hidden
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-kvmarm-resend-v2-20261208-v4-2-a0e7d79a6ac0@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970749; l=2162;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=XAF3h+JvaCtqP71e4Wnr96NXzUXweVzIW6VRwoPYicQ=;
 b=MaD1OsoAoIQZwpTJg0aQuf2qz2dMiJkzw7aqM9LPL0VUKF8OrNfcnWwkvZZWtOQLIQyrgkWRM
 DpLGm8SureiAdxrr5Jd41LhDFM30JH7ziJUFD1Mf0wt2wqVnkG08E+6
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

On a RAS-capable host, userspace can hide FEAT_RAS from the VM. KVM
still switches VDISR_EL2 in that case. Outside the nested vSError path,
the hardware value is saved in the DISR_EL1 slot and restored on the
next entry.

Do not preserve this deferred error state for a guest that is not
exposed to FEAT_RAS. Skip sampling VDISR_EL2 on exit and explicitly
clear the hardware register on entry, rather than restoring a saved
value. Keep the host capability check before accessing the register.

Apply this rule only to guest contexts. nVHE uses the same return-state
helpers for the host, whose state must remain independent of the
running VM's advertised features. Leave the userspace register
interface and vSError injection unchanged.

Fixes: 1fab657cb2a0 ("KVM: arm64: Make ID_AA64PFR0_EL1.RAS writable")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..6cf4c503bcad 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -211,6 +211,10 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		return;
 
+	/* Discard the guest's deferred error state if RAS is hidden. */
+	if (ctxt_is_guest(ctxt) && !ctxt_has_ras(ctxt))
+		return;
+
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
 		ctxt_sys_reg(ctxt, DISR_EL1) = read_sysreg_s(SYS_VDISR_EL2);
 	else if (ctxt_has_ras(ctxt))
@@ -364,7 +368,9 @@ static inline void __sysreg_restore_el2_return_state(struct kvm_cpu_context *ctx
 	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		return;
 
-	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
+	if (ctxt_is_guest(ctxt) && !ctxt_has_ras(ctxt))
+		vdisr = 0;
+	else if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
 		vdisr = ctxt_sys_reg(ctxt, DISR_EL1);
 	else if (ctxt_has_ras(ctxt))
 		vdisr = ctxt_sys_reg(ctxt, VDISR_EL2);

-- 
2.25.1



