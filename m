Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD668606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gXoDYPYi;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XLrtbld2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=702F9ZHHLLz64ItGlvP9mRnWc+P8Xv6hFbD46HD4k/8=; b=gXoDYPYir2p07Hhojh4ZA5D0z3
	McBIIzTX/x6XywUCBXNydG3K0rEIU2XXTekKdtEtESw+/f1E+lUq8dWrAccNaG1lD/J47AZSgnpbK
	bdCbTLXV/qd0qjpIA3Zzl4pPgea8qpya8Jjsm/VeK9uNovJ0eiEY0lHx7dz6YuZct5MbqU6A2Xkar
	0Xw12K5i1RFCUSHu+dMTHcVVdv+3dQQsYh0UV2YveGR5KWYTV3tWH4lphzwQDVmJqXq/ycpD6F3UV
	WiBCF4eqDmU8of3fNVnASESze77w4NIhWhUYILJdLk/oiJx1uVTx4fnW19/sMgkBJPLnqbB2bw6Q6
	4Qq6/ZrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD41-0000000C4sZ-03z9;
	Wed, 23 Dec 2026 03:30:53 +0000
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3n-0000000C4j9-0jUq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:41 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=702F9ZHHLLz64ItGlvP9mRnWc+P8Xv6hFbD46HD4k/8=;
	b=XLrtbld212ZW7GtqLTi2yYYw/2YSLl69HT3KwT+64ft0hhrGDbSOS0XF/ZRpsunSrCMcuL5a8
	heDJPeDPbMaomm2yGj0kpezgPGbu0te7fFQ36VcraCVKNkLQxucLmgPGQzTMx6TrnSmtuuqr45N
	zpaIBANrnd6/sBUH818/qXo=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXP6yWTzmVCj;
	Wed, 23 Dec 2026 11:28:53 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 682A440563;
	Wed, 23 Dec 2026 11:30:37 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:35 +0800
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
Subject: [RFC PATCH 15/86] KVM: arm64: pvm: Disable host debug events during guest execution
Date: Wed, 23 Dec 2026 11:28:23 +0800
Message-ID: <20261223032939.2588-16-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193039_585096_586ADF77 
X-CRM114-Status: GOOD (  11.19  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A host breakpoint can match an instruction in a PVM guest. The
guest runs at EL0 with the host's breakpoint and watchpoint
registers still in place.

Save MDSCR_EL1 and run the guest with only TDCC set. This clears MDE
and SS and traps debug communications channel accesses from both guest
modes (DDI0487M.c D24.3.20). Restore the host value on exit.

Skip the EL2 debug setup and the VHE debug register switch.

Co-developed-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/debug.c                     |  3 +++
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 13 +++++++++++++
 arch/arm64/kvm/hyp/vhe/debug-sr.c          |  6 ++++++
 3 files changed, 22 insertions(+)

diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
index f4d7b12045e8..367e04a2bc9d 100644
--- a/arch/arm64/kvm/debug.c
+++ b/arch/arm64/kvm/debug.c
@@ -79,6 +79,9 @@ void kvm_init_host_debug_data(void)
 	unsigned int pmuver = cpuid_feature_extract_unsigned_field(dfr0,
 								   ID_AA64DFR0_EL1_PMUVer_SHIFT);
 
+	if (is_pvm_mode())
+		return;
+
 	if (pmuv3_implemented(pmuver))
 		*host_data_ptr(nr_event_counters) = FIELD_GET(ARMV8_PMU_PMCR_N,
 							      read_sysreg(pmcr_el0));
diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index a0fa1f475561..14764c2a6320 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -56,6 +56,12 @@ static inline u64 ctxt_midr_el1(struct kvm_cpu_context *ctxt)
 
 static inline void __sysreg_save_common_state(struct kvm_cpu_context *ctxt)
 {
+	if (is_pvm_mode()) {
+		if (!ctxt_is_guest(ctxt))
+			ctxt_sys_reg(ctxt, MDSCR_EL1) = read_sysreg(mdscr_el1);
+		return;
+	}
+
 	*ctxt_mdscr_el1(ctxt)	= read_sysreg(mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
@@ -199,6 +205,13 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 
 static inline void __sysreg_restore_common_state(struct kvm_cpu_context *ctxt)
 {
+	if (is_pvm_mode()) {
+		/* Both guest modes run at EL0. Keep DCC accesses trapped. */
+		write_sysreg(ctxt_is_guest(ctxt) ? MDSCR_EL1_TDCC :
+			     ctxt_sys_reg(ctxt, MDSCR_EL1), mdscr_el1);
+		return;
+	}
+
 	write_sysreg(*ctxt_mdscr_el1(ctxt),  mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
diff --git a/arch/arm64/kvm/hyp/vhe/debug-sr.c b/arch/arm64/kvm/hyp/vhe/debug-sr.c
index 0100339b09e0..c310e9ec8574 100644
--- a/arch/arm64/kvm/hyp/vhe/debug-sr.c
+++ b/arch/arm64/kvm/hyp/vhe/debug-sr.c
@@ -12,10 +12,16 @@
 
 void __debug_switch_to_guest(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode())
+		return;
+
 	__debug_switch_to_guest_common(vcpu);
 }
 
 void __debug_switch_to_host(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode())
+		return;
+
 	__debug_switch_to_host_common(vcpu);
 }

