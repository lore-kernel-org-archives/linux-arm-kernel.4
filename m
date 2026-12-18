Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF160606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=raVtfUds;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sKE+j0hR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g83nuba6GUFfRDKlQDi0xz86qg6iTKMBkf7zp0/kpDU=; b=raVtfUdsx5Dc4j
	TODEyDzOrJwfC3kAXPFuhXNaXutZWP3Pb8FVLTBXViYVvVwbx05HexEdPyFa11h/4cyYXKW9prArR
	WqqGvOn5IClT0CfkTaT3S3yQ8aIFCtL+7aB3iuNB0Cf7j4ZvkAWCXH/WuF0losMqg2dKnMj3KpI97
	73S3l+hnjU/Dy016p0w+rLqWRmCC7HjQOH66tT3Ivh62B//D7PjCsjFt69kC/liIzRS3cgMSERC5H
	ZeDQSrGQgNkwmWga/R0y/oZE8k+4tm5Gzt5cj1jbVtJpHZ8PgLC+sWvLf5C4QmPBs6gGPtrf4dSyE
	wHl/ee+EiO0n0j+B8zRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea2Z-00000002we7-48p1;
	Fri, 18 Dec 2026 15:38:40 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea1j-00000002wEK-0wAy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:37:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7FD491A00;
	Fri, 18 Dec 2026 07:37:43 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9F7DE3F86F;
	Fri, 18 Dec 2026 07:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608266; bh=qGen6QiA/DKayAYV48hTvLnFQ5xewg/PBY+wexG7S9c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=sKE+j0hRZhp3ghSkiW3Srcp0grQik+RY+cnBET3r6bfF8IN5N+iQa3/LODyPBwkJc
	 LvSKVd+M6KWs9oFQ8A5xD1TByaqQcqeBJxDW8AnL6fdYAA3klOKkszc7IwAS4PXnWM
	 0SNt9uvIA44PGkHrwfVKe30imghMR1CsiFiV6eq4=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:58 +0000
Subject: [PATCH v2 08/10] KVM: arm64: gic-v5: Gate VPE selection control on
 virtual 1ofN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-8-99358ca7fa6b@arm.com>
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
X-CRM114-CacheID: sfid-20261218_073749_175490_00E9F563 
X-CRM114-Status: GOOD (  13.60  )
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

When setting up a VPE, KVM sets IRS_VPE_CR0.DPS to disable virtual
1ofN selection before programming the doorbell. The write is
unconditional, even on an IRS where virtual 1ofN is unavailable,
and hence routing is already targeted and DPS is RES0.

Cache the host IRS_IDR0 and check VIRT_ONE_N before writing DPS.
Only wait for the operation to complete if we issued the write.

Fixes: d749533c006d4 ("KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops")
Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
Closes: https://lore.kernel.org/r/CA+EHjTxyzmrs_MmyR+mgd2i3o+WsCJXUDeFYMazx90HcMsRpcw@mail.gmail.com
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 16 +++++++++-------
 include/kvm/arm_vgic.h        |  1 +
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 605b910e130b7..427a0d3ae7024 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -85,6 +85,7 @@ static void vgic_v5_irs_cache_id_regs(const struct gic_kvm_info *info)
 	irs_caps.irs_base = info->gicv5_irs.base;
 	irs_caps.non_coherent = info->gicv5_irs.non_coherent;
 
+	irs_caps.idr0 = irs_readl_relaxed(GICV5_IRS_IDR0);
 	irs_caps.idr2 = irs_readl_relaxed(GICV5_IRS_IDR2);
 	irs_caps.idr3 = irs_readl_relaxed(GICV5_IRS_IDR3);
 	irs_caps.idr4 = irs_readl_relaxed(GICV5_IRS_IDR4);
@@ -359,7 +360,7 @@ static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
 				  irq_hw_number_t db_hwirq)
 {
 	u64 vmap_vper, dbr, selr;
-	u32 statusr, cr0;
+	u32 statusr;
 	int ret;
 
 	lockdep_assert_held(&vgic_v5_irs_lock);
@@ -393,13 +394,14 @@ static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
 	if (!FIELD_GET(GICV5_IRS_VPE_STATUSR_V, statusr))
 		return -EINVAL;
 
-	/* Set targeted only routing (disable 1ofN vPE selection) */
-	cr0 = GICV5_IRS_VPE_CR0_DPS;
-	irs_writel_relaxed(cr0, GICV5_IRS_VPE_CR0);
+	if (irs_caps.idr0 & GICV5_IRS_IDR0_VIRT_ONE_N) {
+		/* Disable 1ofN selection for this VPE. */
+		irs_writel_relaxed(GICV5_IRS_VPE_CR0_DPS, GICV5_IRS_VPE_CR0);
 
-	ret = vgic_v5_irs_wait_for_vpe_op();
-	if (ret)
-		return ret;
+		ret = vgic_v5_irs_wait_for_vpe_op();
+		if (ret)
+			return ret;
+	}
 
 	/*
 	 * The VPE has not yet run. Therefore, make sure that all interrupts
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index e4084613b3e24..02921824b005c 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -144,6 +144,7 @@ struct vgic_v5_irs_caps {
 	void __iomem	*irs_base;
 
 	/* Raw host IRS ID registers */
+	u32		idr0;
 	u32		idr2;
 	u32		idr3;
 	u32		idr4;

-- 
2.34.1


