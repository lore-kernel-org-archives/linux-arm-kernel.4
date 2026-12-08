Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57D8606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F7yWksOB;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HX2EnAwB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rNbhdcte/JCiiyBEDqhLV3Gf6bV/SJ4v+4DBFZGThIw=; b=F7yWksOBkZdT7i
	Lu1ktM64TBm6DXNhQ8V8e3H+FiPVdJozToTRKXFvcLDJela3rXomZ2Y9ERtR3fAl2CmESsZDtLhxX
	r/vHz6a5+2kag1E3D0M2SDZeIq4lymnjo7sCLf/SgmaQZXwni2gvXZxfv77FmnBgyBG10kBNadVtR
	T5ffwL+F6DUZCdXXzg79w4F1+CT+9puU4f5+PIxPy8UWKv3FyFtPQbkgpxU/MujF6i8SrBVhZE3vD
	/BREFh2gGjL8xGexAAdoYanscxxIt4uMF8bKrfuvGJdW9wI/6LhsFT25vTF855vYGk3ovmcm5RYmD
	xZSMYM/3BHzftIXkXF0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqZ-00000008Y8P-2AmX;
	Tue, 08 Dec 2026 08:46:51 +0000
Received: from out-25.mta1.migadu.com ([2001:41d0:203:375::19] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqqE-00000008Y2L-1Vt1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:46:36 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=AhEtIza8Skn4WJ478mJ9fvG8ZUDwJQQGRCBZM/4LFik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719588; v=1; x=1797324388;
 b=HX2EnAwBEkPATukHHZWBBbYL+V9wEXhoWAU2QN8V84f+p6SQ8r+SkUJ9TmjR2t/krScA7qI3
 NFgpjNEaRLDjL8e4vfnC3GL4Ra70boe6xnfLWqET6k5lTRyz3maG1XFHfj/qhURb4kmNeZokh3D
 v0fVlPIhn+gyd9jbTK/h16us=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b8834026b1d4f9d9;
	Tue, 08 Dec 2026 08:46:28 +0000
X-Mizu-Trace-ID: b8834026b1d4f9d9
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/4] KVM: arm64: Remove AArch32 from the host's view of protected VMs
Date: Tue,  8 Dec 2026 08:46:16 +0000
Message-ID: <20261208084618.2006915-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208084618.2006915-1-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_004633_600111_6A7A8724 
X-CRM114-Status: GOOD (  11.99  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pKVM doesn't support AArch32 in protected guests, and EL2 computes the
ID registers that a protected guest reads. The host's copy of the VM's
ID_AA64PFR0_EL1 still advertises AArch32 at every exception level
where the CPU has it. The VMM reads that copy, and the host reads the
VM's features from it, so the host treats AArch32 as allowed for the
VM.

For a protected VM, limit the EL0 to EL3 fields of the host's copy to
AArch64 only. A write of AArch32 to those fields from userspace now
fails with -EINVAL.

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/sys_regs.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c7d91138a6d49..c0dcc91f98239 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2162,6 +2162,17 @@ static u64 sanitise_id_aa64pfr0_el1(const struct kvm_vcpu *vcpu, u64 val)
 
 	val &= ~ID_AA64PFR0_EL1_RME_MASK;
 
+	/*
+	 * EL2 runs a protected guest in AArch64 only, and the host reads
+	 * this register to check if a VM has AArch32.
+	 */
+	if (vcpu_is_protected(vcpu)) {
+		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL0, IMP);
+		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL1, IMP);
+		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL2, IMP);
+		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL3, IMP);
+	}
+
 	return val;
 }
 
-- 
2.47.3


