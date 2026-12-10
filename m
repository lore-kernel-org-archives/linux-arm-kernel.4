Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB0A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F0BLMHjf;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U/5RE+wV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=C4h7pUf9LX3sfQ0LsoegjE9+pX9neZwP2J6Ux0nGQsA=; b=F0BLMHjfs1XD6UZ+ZSqCGOChhj
	a8onqZrY4+ALRkV2f1cbg2hOLmh3NTSRhDoAR48QZDOjogN16BCNTwwPYBL/W5W3QNRzzhEBdjXNx
	JeeaxqBg3HE3hTOHIbb2dI1GOtm9p9B9FYEVkwtebYxuCYjV47/Wq7J9rXDgHHFcA73iB022i8pmF
	jkMU928TddzER2JoCYnO3YvWgG7crM3kBJUS9fQ1tzdDvTABgVEwugZJdhmt5sbgbe60l/KJG8zcH
	V2buAykx3ok87kFMLesYw5VxgAtwL8JKQq9nMjY/BzLJdUdJrtMWN14+geUpWfYMB17agzXqYr4f9
	wdkIIUMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfLO-0000000FYtO-0Pxb;
	Thu, 10 Dec 2026 14:42:02 +0000
Received: from out-120.mta0.migadu.com ([2001:41d0:1004:224b::78] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfLL-0000000FYsI-1S8v
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:42:00 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=GbDWi8JKBq5RYtueLBQUFn9b6sEoXzjcnItEnQdzoUU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796913716; v=1; x=1797518516;
 b=U/5RE+wVJZn9JEAM+VIrCLadX1Zh7ER7wnrQEZJqMMPM0fyeIBDOeNcLlOlkk31PzdAnkTri
 gGbZJy85pO5aQV8OAUB/4PMeor+p7EQd7t3ZV/y95ygR/TNJUjx1qmEAbsE1f+dkMsjLXYQUvqF
 Ovp57IOYjlX1rEsHh+OtyUIw=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 35ee7b223c262e06;
	Thu, 10 Dec 2026 14:41:56 +0000
X-Mizu-Trace-ID: 35ee7b223c262e06
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Kajetan Puchalski <kajetan.puchalski@arm.com>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH] KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes
Date: Thu, 10 Dec 2026 14:41:52 +0000
Message-ID: <20261210144152.3588019-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_064159_522384_377AF7A1 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM's walk of an L1 guest's stage-2 tables returns 1 for a fault. An
invalid VTCR_EL2.SL0, an out of range T0SZ and a descriptor that KVM
can't read return -EFAULT instead. For those, KVM never retires an
AT S12E{0,1}{R,W}, so the guest executes it forever, and on an L2 abort
KVM injects a fault into L1 and then returns -EFAULT from KVM_RUN. KVM
also WARNs each time check_base_s2_limits() fails, and the T0SZ range
check leaves the syndrome at 0, an Address size fault.

Return 1 for all three and drop the WARN. Set a stage-2 level 0
Translation fault for an invalid SL0 (AArch64_S2InvalidSL(),
AArch64_S2InconsistentSL()) and for an out of range T0SZ, which KVM
doesn't clamp (AArch64_S2TxSZFaults()). A failed descriptor read keeps
its external abort syndrome, as a failed descriptor update does.

Fixes: 61e30b9eef7ff ("KVM: arm64: nv: Implement nested Stage-2 page table walk logic")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    Lorenzo hit the WARN from an L1 guest and asked for its fix to be
    sent ahead of the rest of the series [1]. I've squashed it with
    the two patches that followed it, since all three fix the same
    bug. The remaining fixes from that series will follow as their own
    series.
    
    Tested on QEMU: npVM and pVM boots. With kvm-arm.mode=nested,
    AT S12E1R with an invalid VTCR_EL2.SL0 reports the fault in PAR_EL1,
    and an L2 load through a stage-2 table that KVM can't read no longer
    fails KVM_RUN.
    
    Based on Linux 7.4-rc3 (aebb727447640).
    
    [1] https://lore.kernel.org/all/axlmAlb8ILqZKDph@gremlin/

 arch/arm64/kvm/nested.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 4d83281a7a28b..5c3c9e9d19c66 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -286,13 +286,10 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
 
 	stride = wi->pgshift - 3;
 	input_size = get_ia_size(wi);
-	if (input_size > 48 || input_size < 25)
-		return -EFAULT;
-
-	ret = check_base_s2_limits(vcpu, wi, level, input_size, stride);
-	if (WARN_ON(ret)) {
+	if (input_size > 48 || input_size < 25 ||
+	    check_base_s2_limits(vcpu, wi, level, input_size, stride)) {
 		out->esr = compute_fsc(0, ESR_ELx_FSC_FAULT);
-		return ret;
+		return 1;
 	}
 
 	base_lower_bound = 3 + input_size - ((3 - level) * stride +
@@ -318,7 +315,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
 		ret = read_guest_s2_desc(vcpu, paddr, &desc, wi);
 		if (ret < 0) {
 			out->esr = ESR_ELx_FSC_SEA_TTW(level);
-			return ret;
+			return 1;
 		}
 
 		new_desc = desc;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3


