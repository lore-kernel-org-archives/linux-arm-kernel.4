Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D90606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YCZOznuz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=deEpT5EU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5rin9Re8nvaJUMhHGdxWULnH1Ue5/omjwiqOFMCZAVA=; b=YCZOznuzsxr9E6
	u7sZT56BSG9e2bnoLMCNnnrmg/s4SrZfPx8szBMV51UUFzsOKFrfbJXSNNbbhVBGGDXQOWwrv5AFa
	rkvKnwrznXZjYiEH9oqUKR9XiY/0xZ6PH24qi8IgcVGM2sEuvKVJSQ4a6a43Rofh7dZRGPkld4QPO
	4ID2qf6V65Vx3RkTMnc2dJSvI7h9I/daDPjpQNUNEn8OT2PGnL+TR/TJIJahSHJ+Ujy1XeVHjrmZn
	+ioB2B5UsMEWnK+dw8sPeEGKoWopsIxiZoeiypNHUxz0gVJVlVRqYbmvnP0kcc65zgeSqfuLx7XJs
	A4yDDah4CMYDD3MDU5eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Z8-0000000E57y-0txA;
	Thu, 03 Dec 2026 09:57:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Z6-0000000E56R-1zOj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:57:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E52CF62325;
	Thu,  3 Dec 2026 09:57:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092331F000C1;
	Thu,  3 Dec 2026 09:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291843;
	bh=5rin9Re8nvaJUMhHGdxWULnH1Ue5/omjwiqOFMCZAVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=deEpT5EUsQTXULOO6YqjukUIzXFS7FrH7E2w1OSDSCSzs+1YzlD6IYeM0oPojr92h
	 RHWnZtPHU2JL/ZZF0gIMAz2sAw8q6DNF2cVLE0RBO/nTgjHAwyGMhQ3/irMuvcnDgQ
	 9C340wJB1MYTFNvkZmTkBol/Ooyk5Zj8BX71OoMJG3m2DfVlGd1JfKMh7enGd9svX3
	 tHmNWxhzKEMF8aDm/1mrkjhyn+8t60O63YxV3s6tsbFzRDOc85uowKziJZy+FDkPs5
	 yfAwJVQVGV5mMu7tWSIR8LJy8ZhcG3d9iVUKiZCSnvxqnbLqe2lnq/9oeXPjA5p9GQ
	 NIcQTbb57OMxQ==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>,
	rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <sven@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/4] arm64: kvm: save and restore ACCDATA_EL1 if used by host
Date: Thu,  3 Dec 2026 10:57:00 +0100
Message-ID: <20261203095703.655796-2-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203095703.655796-1-arnd@kernel.org>
References: <20261203095703.655796-1-arnd@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

From: Arnd Bergmann <arnd@arndb.de>

On machines running KVM guests, KVM already handles saving and restoring
ACCDATA now. If the same process uses SVA itself, the context is restored
upon guest access.  This only really makes sense if the host device using
SVA is attached to the same SMMU using a single stage translation, and
another device is assigned to the guest VMID for stage2 so it can use
the stage1 translation inside of the guest using ACCDATA as PASID.

Assume that the host context needs to be saved and restored whenever
both the kernel and the hardware support the feature. This assumes
it is cheaper to access the register unconditionally than to
check for 'current->thread.sctlr_user & SCTLR_EL1_EnAS0'.

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..43c020ca3d8d 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -143,10 +143,14 @@ static inline bool ctxt_has_accdata(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
 
-	/* The host never uses ACCDATA_EL1 */
-	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) || !ctxt_is_guest(ctxt))
+	/* The hardware does not support ACCDATA_EL1 */
+	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA))
 		return false;
 
+	/* host only cares if SVA is enabled */
+	if (!ctxt_is_guest(ctxt))
+		return IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA);
+
 	vcpu = ctxt_to_vcpu(ctxt);
 	return kvm_has_feat(kern_hyp_va(vcpu->kvm), ID_AA64ISAR1_EL1, LS64, LS64_ACCDATA);
 }
-- 
2.53.0


