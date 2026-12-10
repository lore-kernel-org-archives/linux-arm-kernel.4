Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246D8606A692
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jKsyQnV9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAfavhVp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C0TMZEbdknNUABKQxrue7dOp3ruvZYvU3pkAa8VkoRc=; b=jKsyQnV9aMzcmg
	krnBor3K9AOUwpfMkTSsxyTVuSAHuf5AmGt7XOuv8zjTmHgZwqKhx1ddp+gvGnn0jdQyf8gaVbgNe
	xXEHuZM09HspApb42f1rf/D5hWlYBbyBOJD2EKnZ04uPJDqlvwLJEHje3u6PpJE2QaCxdvhz0ZSdq
	iENgnGPKZqj5MD+S2iaL8HORBZ7fTyjlI7nNQmQCX8ZrLj+JvkAM5vzN4txpHMSz1sY0e67j805RF
	Snmb2UXdzzQ3sv6d41BkBB76jK7GBDR1oNaGkcgM4CVMgNGw/f9RaAAbn6/zpPcSg7v7g9LJz2bNU
	SKgDtsS79JsZIebwsVtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfXW-0000000Fbam-0Yrw;
	Thu, 10 Dec 2026 14:54:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfXV-0000000Fbac-1E40
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:54:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8EBF62CE6;
	Thu, 10 Dec 2026 14:54:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF76D1F0092B;
	Thu, 10 Dec 2026 14:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914472;
	bh=C0TMZEbdknNUABKQxrue7dOp3ruvZYvU3pkAa8VkoRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dAfavhVp0GJEE/q9hoITqNK66CPhaqo28xIbTJW1Qj9IzYAIRNWR42mMSeaUkLh5i
	 CDJZzPo8dB/Lg5vQ9L8dHigMO9RB1yRLQ4VCnIUsBasJ6Tm/1YI90bEw3d/N0rcS1b
	 UsQa6OkW2r5/9B8wRiD/+zEfFaC13vpv8kODi+tVht4gt8JMluAsCwelOPcqsjsmTr
	 vIjP1aXxIMeNxzJOVQZg6sD+tOnicK1Ujit5gD5Grmz/TSW/Us6CbI8B8TDqdtsPjA
	 J5iTkBHWlrbMn13dSmcUc8/B/4s+kyzh8+tZoAqsYb8XruKHlSMb+KrIwQSP/6YjYA
	 mrctafkI/KF8g==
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
	Sven Schnelle <svens@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/4] arm64: kvm: save and restore ACCDATA_EL1 if used by host
Date: Thu, 10 Dec 2026 15:54:03 +0100
Message-ID: <20261210145406.2786343-2-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210145406.2786343-1-arnd@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
the kernel, the hardware and the guest support the feature, regardless
of whether the thread has actually enabled it.  This assumes it is
cheaper to access the register unconditionally than to check for
'current->thread.sctlr_user & SCTLR_EL1_EnAS0'.

If the guest does not have LS64_ACCDATA enabled in its ID_AA64ISAR1_EL1
but the host uses it, saving the context can be skipped because
fine-grained traps will prevent the guest from accessing the host
registers.

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..ff9d6019d26d 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -143,8 +143,13 @@ static inline bool ctxt_has_accdata(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
 
-	/* The host never uses ACCDATA_EL1 */
-	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) || !ctxt_is_guest(ctxt))
+	/* The hardware does not support ACCDATA_EL1 */
+	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA))
+		return false;
+
+	/* Host context is unused without CONFIG_ARM64_LS64_ACCDATA */
+	if (!IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA) &&
+	    !ctxt_is_guest(ctxt))
 		return false;
 
 	vcpu = ctxt_to_vcpu(ctxt);
-- 
2.53.0


