Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3242606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T97HmdTv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ysfi9xrtpCBaV0UCMMGA6ScSwoJY0gSLawqSN9CQthQ=; b=T97HmdTvvC98Z+gdoOP748iDZh
	O0xDEfXPGRdT343OIq0fU5r3nJlK2BD6YwPsUK3jWMXjx1OaomCLPPb9Cjv+6GFcpP7gBF667DNGu
	gR3SHuAngcO5mZmS9yRoKChmkRxP8mfPn6m1WsviFO0JQ1efVpo5QWeGlPV03wlm9COY+LJ8Md4Nt
	t3oN08+AlfvGxgMdVhfHOa6yat8gICz45m6vus6lSnMTP9+03BCqTFZsjCkMeRwHL4XSgMcjfrnZD
	WGm/E2OecrfGomIXj9YxNEev4e9W0KR70l46tIHOLFVukNXT+aj4Ja47dCBPD1n6b0ggSSOeGivSN
	JGk3DQ0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqAK-00000005M6J-3YBP;
	Wed, 30 Dec 2026 09:40:16 +0000
Received: from mailgw.kylinos.cn ([124.126.103.232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqA6-00000005M3L-3me9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:40:15 +0000
X-UUID: eef6e3b4043411f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:8769da51-bb1b-436f-8c08-7393b515ab11,IP:0,U
	RL:0,TC:0,Content:-5,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:282cfe27e3239b739dedf832b7853093,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: eef6e3b4043411f29a56ed5b684f684d-20261230
X-User: heminhong@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <heminhong@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1690194560; Wed, 30 Dec 2026 17:39:39 +0800
From: Minhong He <heminhong@kylinos.cn>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhong He <heminhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: Validate the host vCPU's VM in ctxt_has_mte()
Date: Wed, 30 Dec 2026 17:39:29 +0800
Message-Id: <20261230093929.528614-1-heminhong@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_014003_248138_1513D770 
X-CRM114-Status: GOOD (  11.09  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under pKVM, a host vCPU's ->kvm is host-writable, while ctxt_has_mte()
follows it through kern_hyp_va() and dereferences kvm->arch.flags via
kvm_has_mte() without validating it first.

A malicious host can therefore point ->kvm at any address in the hyp
linear map: an unmapped one faults at EL2 and panics the hypervisor,
taking every protected VM down with it, while a mapped one lets the
host probe bit 1 of an arbitrary word indirectly through the TFSR_EL1
save/restore decision.

Resolve the VM through vcpu_get_kvm()/vcpu_put_kvm(), as already done
for enter_exception64() by commit cf533b4d3630 ("KVM: arm64: Validate the
host vCPU's VM before reading it under pKVM"). A loaded (protected)
vCPU resolves to the hyp VM directly; an unloaded host vCPU's ->kvm
is read once and pinned, and a pointer the host never shared leaves
TFSR handling disabled, matching the enter_exception64() behaviour.

Note that this helper runs on both the host and guest save/restore
paths, so a non-protected VM pays one pin/unpin pair per call, whereas
protected VMs take the hyp VM fast path and are unaffected. The sibling
ctxt_has_*() helpers share the same pattern and will be addressed
separately.

Fixes: ea7fc1bb1cd1b ("KVM: arm64: Introduce MTE VM feature")
Cc: stable@vger.kernel.org
Signed-off-by: Minhong He <heminhong@kylinos.cn>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index f033b6ff077b..7ab3b6df23b7 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -7,6 +7,8 @@
 #ifndef __ARM64_KVM_HYP_SYSREG_SR_H__
 #define __ARM64_KVM_HYP_SYSREG_SR_H__
 
+#include <hyp/adjust_pc.h>
+
 #include <linux/compiler.h>
 #include <linux/kvm_host.h>
 
@@ -79,8 +81,14 @@ static inline void __sysreg_save_user_state(struct kvm_cpu_context *ctxt)
 static inline bool ctxt_has_mte(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu = ctxt_to_vcpu(ctxt);
+	struct kvm *kvm;
+	bool has_mte;
+
+	kvm = vcpu_get_kvm(vcpu);
+	has_mte = kvm && kvm_has_mte(kvm);
+	vcpu_put_kvm(vcpu, kvm);
 
-	return kvm_has_mte(kern_hyp_va(vcpu->kvm));
+	return has_mte;
 }
 
 static inline bool ctxt_has_s1pie(struct kvm_cpu_context *ctxt)
-- 
2.25.1


