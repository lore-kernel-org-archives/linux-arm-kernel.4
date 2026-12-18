Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A875606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FyAIM1sv;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K8fW3iGh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OfRHYpWYPXOabYwzxdmwIOPJJ4AOGUNo6AedSkAUJAo=; b=FyAIM1svy3CkeG
	ZD1NrF7ILtwzAekBd2SX5l4DuFM/KB1cag3Dfq8DWoJ6enz2VSfs6YNi9Iro4Yed7zESt6DBNyvWJ
	WhSrxVliMGpdZP8HNd7hRl5++TLwk7zBXgj/wr62PSeMkX6JbzXzLQh0acNaxShHejMraZNnhU944
	jR4qPO61FpXNhNBX7nucNeptWsoWbQ0xe1kmhGDqv6E7WZHyj4oBvuOg4ixpxiatA2KBdLU1/UJeC
	iZHK1BoJZBUNTbCWejStAsaTFvtORaAto3OpooCKu/UKCLuwyq4m6f8N0OS8CIY2miKyOzWNc9Gen
	4Na2F6gAObwUmFeE2VLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1l-00000002wF5-3BgQ;
	Fri, 18 Dec 2026 15:37:49 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1X-00000002wA4-0ZeV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:37:37 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F38321A00;
	Fri, 18 Dec 2026 07:37:31 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 206993F86F;
	Fri, 18 Dec 2026 07:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608254; bh=EQJ2f4ZmnCGKIsQ/oKKxbnZOc1VlFZfd1taWuIEAaLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=K8fW3iGhsK96bwg69FhJDQHw+/Uq3wVsJgNwyopvKC+iZsNNs3X3ItgcvyCLZHTkb
	 T31rnRokvcd2boFpqOETipYRoshKl9FGfyaF+7Gx2LFZUv6qFNpF6QMjXUbDHQ8FwH
	 hWUQ9VWs9qYZcvwYTapz3EjBfJuq7wIHa1ITrxmA=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:52 +0000
Subject: [PATCH v2 02/10] KVM: arm64: gic-v5: Derive IRS PA range from
 KVM's address limit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-2-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_073735_888304_B075F4B8 
X-CRM114-Status: GOOD (  11.71  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We initialise IRS_IDR0.PA_RANGE from the sanitised CPU PARange. KVM's
stage-2 address limit can be lower, for example when the host supports
a wider range than KVM can use with its page size. The virtual IRS can
therefore advertise an address range KVM cannot support. Userspace can
also restore a value above that limit.

Use vgic_v5_get_pa_range() for the reset value and reject userspace
writes with a larger PA_RANGE. Both paths then use the same limit,
based on the address width KVM can actually support.

On migration, the saved IRS_IDR0.PA_RANGE can exceed the destination's
KVM limit, for example when the source supports a wider address range.
Restoring such a value now fails with -EINVAL.

Fixes: f116c96e451b6 ("KVM: arm64: gic-v5: Add GICv5 IRS IODEV and MMIO emulation")
Suggested-by: Oliver Upton <oupton@kernel.org>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Link: https://lore.kernel.org/r/auu-lARR4dQk2D3g@kernel.org
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index 7a615895d997d..5c4d0a630c44a 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -602,6 +602,10 @@ static int vgic_v5_mmio_uaccess_write_irs(struct kvm_vcpu *vcpu, gpa_t addr,
 		    (val & GICV5_IRS_IDR0_SWE))
 			return -EINVAL;
 
+		if (FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, val) >
+		    vgic_v5_get_pa_range(vcpu->kvm))
+			return -EINVAL;
+
 		irs_data->idr0.domain = FIELD_GET(GICV5_IRS_IDR0_INT_DOM, val);
 		irs_data->idr0.pa_range = FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, val);
 		irs_data->idr0.virt = !!(val & GICV5_IRS_IDR0_VIRT);
@@ -993,7 +997,6 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 	struct vgic_v5_irs *irs = dist->vgic_v5_irs_data;
 	struct kvm_vcpu *vcpu0 = kvm_get_vcpu(kvm, 0);
 	size_t nr_spi_bits;
-	u64 mmfr0;
 	int ret, i;
 
 	/*
@@ -1046,9 +1049,7 @@ int kvm_vgic_v5_irs_init(struct kvm *kvm, unsigned int nr_spis)
 
 	irs->idr0.domain = GICV5_IRS_IDR0_INT_DOM_NON_SECURE;
 
-	mmfr0 = read_sanitised_ftr_reg(SYS_ID_AA64MMFR0_EL1);
-	irs->idr0.pa_range = cpuid_feature_extract_unsigned_field(mmfr0,
-								  ID_AA64MMFR0_EL1_PARANGE_SHIFT);
+	irs->idr0.pa_range = vgic_v5_get_pa_range(kvm);
 
 	irs->idr0.virt = 0;
 	irs->idr0.setlpi = 0;

-- 
2.34.1


