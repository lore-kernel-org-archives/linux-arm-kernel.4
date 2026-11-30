Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827C5606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uG2B0Wsn;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o/hPJ7M2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N34TyMVQ4+NFG+asyH1r2e4trilIwAwYJKVF6T6ciPQ=; b=uG2B0WsnyzOSiq
	BKlWrbHnfXdKp/o3rKwyRlifCshOU+DGaA150Hzo9VwxTHGlPJnlJh0nugYlxAYRCD6c37zbDeKKU
	vX6X6BQ8Pyb8GW11HqNe4mm/P/zUT7WX9MrBbOUvWI6y0ZecfxvDLKT6CmDnyTN1WKgKRGTTP9LpD
	rlaq3CUm9Cc6k+cuMqH09qq3V2aDGdCSC2+Qe/KaNhmxhJVp8qOoYczDuQ53cBBvLrhGCGEI+qhyY
	Mj+hE/ARtV7vXLrR6N23ZSQBGqu2Gr4Jn0OKnjPQt9I9ejXNBtl3ucL8SZk7Dt5bYjCUstUDksx8L
	gX3vE6cbFKu0EqKtVx+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2cn-00000004wB7-1lTV;
	Mon, 30 Nov 2026 14:45:01 +0000
Received: from out-153.mta1.migadu.com ([2001:41d0:203:375::99] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2cY-00000004w6Q-3uAd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:44:48 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=SEuT4jzaw2dUWdPTmH9JlJ1U++evdLaqpiXyct8gxXM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049884; v=1; x=1796654684;
 b=o/hPJ7M2/+D/NoB9hxEg2U5jWI6sK7oeIYBCVF/t5/ELf2ATYP7koutdbvy1WGTj1qCFsATO
 Z+Y4ZXhKRIlIsb4KAmFbMSOmogEjTZkWmM+NVMJixaqkpvPKi2iJkpI+UBZfpLPtT1SFxh6jqnk
 /GvK+xm0JXJTL2SGAT1xtdgk=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 53241e14f4c36f8e;
	Mon, 30 Nov 2026 14:44:44 +0000
X-Mizu-Trace-ID: 53241e14f4c36f8e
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] KVM: arm64: Don't call kvm_setup_vcpu() again once a vCPU has run
Date: Mon, 30 Nov 2026 14:44:36 +0000
Message-ID: <20261130144438.3176276-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130144438.3176276-1-fuad.tabba@linux.dev>
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_064447_107747_FE61CAE2 
X-CRM114-Status: GOOD (  16.59  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM clears VCPU_INITIALIZED on a vCPU whose guest enters a disallowed
AArch32 mode, and the VMM can initialize it again. However, with the
flag clear, KVM_ARM_VCPU_INIT sets the vCPU up a second time with
kvm_setup_vcpu(), as if it never ran.

For a nested vCPU, if growing the nested MMU array fails in the second
setup, the error path frees the VNCR page. The virtual timer's offset,
CNTVOFF_EL2, is in that page, and the timer reads it from the freed
page the next time the vCPU is loaded:

  BUG: KASAN: use-after-free in timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
  [...]
  Call trace:
   timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
   kvm_timer_vcpu_load (arch/arm64/kvm/arch_timer.c:910)
   vhe_vcpu_load (arch/arm64/kvm/arm.c:764)
   kvm_arch_vcpu_load (arch/arm64/kvm/arm.c:814)
   vcpu_load (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:179)
   kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1426)
   kvm_vcpu_ioctl (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:4575)

When the second setup succeeds, the vCPU is reset with the flag still
clear, and that reset overwrites what the VMM wrote to MPIDR_EL1 and
CLIDR_EL1, which KVM must reset only once.

Only set up an uninitialized vCPU that hasn't run. Reset one that has,
as for an initialized vCPU, and set VCPU_INITIALIZED before the reset
so that the two registers are kept.

Fixes: 469c4713d4802 ("KVM: arm64: nv: Allocate VNCR page when required")
Fixes: e016333745c70 ("KVM: arm64: Only reset vCPU-scoped feature ID regs once")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/arm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b812020..cfaaadd97233f 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1883,12 +1883,15 @@ static int kvm_vcpu_set_target(struct kvm_vcpu *vcpu,
 	if (ret)
 		return ret;
 
-	if (!kvm_vcpu_initialized(vcpu))
+	/* A vCPU that has run is only reset even if it is no longer initialized. */
+	if (!kvm_vcpu_initialized(vcpu) && !vcpu_has_run_once(vcpu))
 		return __kvm_vcpu_set_target(vcpu, init);
 
 	if (kvm_vcpu_init_changed(vcpu, init))
 		return -EINVAL;
 
+	/* The reset keeps the vCPU-scoped ID registers only with the flag set. */
+	vcpu_set_flag(vcpu, VCPU_INITIALIZED);
 	kvm_reset_vcpu(vcpu);
 	return 0;
 }
-- 
2.47.3


