Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4078606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zLgRtVQP;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gegT0HIX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UNMSHSLTKqPrq1j2gwIGJht/yReqNz6wXGVn5MsGzWc=; b=zLgRtVQPuRSIKOwk2x5GWbQLZV
	3mvf9eSQ32a53vOeqUV+FqCGSkWWUSrL613NAGs4QoM//FMlG05msArQtYGp34lw40kk8Y1j6vsUN
	SOeqG65lInwG0oi87Ve5vgR82pqj0tv8VmB0cUxhu8eGGTzfgN8NNy015Uz9H0mR5NEXmVN0Uk9JT
	tI9rVoA79mhFdx16gquDmiM+TGmCWhHLomlcHP+euxKBQCzu5rLRTKi+jtoh+LXv6gcI9MzRVLn/x
	0465jdGmoq4Et00A4CXPsix+/Aq5XkgqQSu9U4lTzypX9831XMC2qyWI3opS6KTiREf/PycV3Y/FR
	TSpsE1VA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3z-0000000C4pc-3I6w;
	Wed, 23 Dec 2026 03:30:51 +0000
Received: from [113.46.200.219] (helo=canpmsgout04.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3b-0000000C4ce-16pX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:28 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=UNMSHSLTKqPrq1j2gwIGJht/yReqNz6wXGVn5MsGzWc=;
	b=gegT0HIX+qIytC/D0D6ORQPKdiLWfMZy28pLbfaA/vDMGvX18n4sZ4wEEgZYqRCBoUBhl4ctv
	+fEmhyJ/zrVfiJZe4vdrEyKRr7VVnZtYlpADC5S6GCLfAaIW8J41uXHyhqgv4A3voGWeH/1AM+m
	SnXjhf7CZ001AHz8/vs3Xu4=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXJ05nnz1prM0;
	Wed, 23 Dec 2026 11:28:48 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 5BD764057F;
	Wed, 23 Dec 2026 11:30:24 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:22 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 09/86] KVM: arm64: pvm: Keep guest DAIF masks in the vCPU context
Date: Wed, 23 Dec 2026 11:28:17 +0800
Message-ID: <20261223032939.2588-10-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193027_538601_DEFA3647 
X-CRM114-Status: GOOD (  10.46  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Copying the guest's DAIF into SPSR_EL1 would let the guest mask host
interrupts. At physical EL0, PSTATE.I and PSTATE.A can mask physical
IRQs and SErrors targeted at EL1 (Arm ARM, R_XBYXL).

Keep the guest's DAIF alongside the virtual mode in the vCPU and clear
DAIF in the hardware return state. Merge the saved masks back on exit
and when skipping an emulated instruction.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 4d9b4924b516..55cde989e3c0 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -169,8 +169,12 @@ static __always_inline __u32 *vcpu_fpcr(struct kvm_vcpu *vcpu)
 	return &vcpu->arch.ctxt.fp_regs.fpcr;
 }
 
-/* Keep the virtual mode in memory, never in the EL0 target. */
-#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT)
+/*
+ * Both guest modes run at EL0, where DAIF can mask exceptions targeted
+ * at the host's EL1. Keep the virtual mode and DAIF in the vCPU context
+ * and return to EL0t with DAIF cleared.
+ */
+#define PVM_PSTATE_VIRT_MASK	(PSR_MODE_MASK | PSR_MODE32_BIT | DAIF_MASK)
 
 /* A branch can set BTYPE on the host even though PVM hides FEAT_BTI. */
 static __always_inline u64 pvm_sanitize_pstate(u64 pstate)

