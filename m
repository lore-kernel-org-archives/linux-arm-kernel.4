Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E23606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qOrlS9eD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=kY8SDBdy;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=NUDtqTL8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gAcndW6hGDVSwympUCjNAH5g1tvXZqWuPE4lxskPfuE=; b=qOrlS9eDgSTMDmKlNbgR4YwvNf
	EiWpSdftoBOchVGBlFP8bi+2cApjQsa1o73ZBFK+XNQt3m77cE4/PjSJpBejfW4cudx/IchMe5+6E
	PZeh6Gw6KJ7j4E6wRprze2wmdCwKygO53iL84eGKlZ3d6OPAZQODxwKMdB+vI+kqJnnQXQ+Fus3vJ
	NxUjyoe/E03ZQ67WJz1brBiH9hJDsLTvOGN/uMAYH82xAA+krMDWgaUHemktP0mj3zYG9KTgG1kAA
	cje6hwUWX08Ydx+XPLGzhtNff+45kngRvejClHFnPu4DJHWByHnqQxGaJEpJOzjjZ5fzqcmKy9RP9
	VMMEwQfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCf-0000000CAO1-0w9i;
	Wed, 23 Dec 2026 03:39:49 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5y-0000000C6V4-0Z7N
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=gAcndW6hGDVSwympUCjNAH5g1tvXZqWuPE4lxskPfuE=; b=kY8SDBdy3/UMWJLQ+DhW071cmT
	KOpPI3MOR0hqgkZV+oDIXap5kOjmXoSljdhxW9DLBwedpUtT6yAVlqM11M4xkTBt6AVMH1b8MX91N
	Pk4TpMH26Bf/BqqvzZV1SVQyldj0BMot6NZ/vne8jqZtsll0UZ3r4kCXMXFDYIfxzpx2g+ign0fYW
	hQGNz5dR0s1s5Ja/5uysjcyMXYk+3V/95JN3TWUhbMpmvty8+2pv0ZZxdckuS9pfisAGljf+VTanI
	101B2kjeg1VMxZQ2OGmgLojauA3g0dTJrDw3ZUaUsOc+AbzXiBIBnUe9/7FF7BBaXc6GKpCH7JBA1
	5TJfPPww==;
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5q-0000000BrpY-2Tyh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:49 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=gAcndW6hGDVSwympUCjNAH5g1tvXZqWuPE4lxskPfuE=;
	b=NUDtqTL8/QhNnjHfz3OGXZx1cK2BQREIMKJqYhze9jg6P8nOBocqqWLXEMLJe0WLgtFgIug7b
	1SiNFiWlcFWI/l/4HqF8ZB23r7iQOD7iiowhKkkPT3ppWuuG+Fq4n4oLMFpp9fWkdG+3SNxBLKd
	OibpoIjlWxod3v43R1cNpnQ=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb55Cd2z1T4Gw;
	Wed, 23 Dec 2026 11:31:13 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 3F8BB4057F;
	Wed, 23 Dec 2026 11:32:43 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:41 +0800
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
Subject: [RFC PATCH 73/86] KVM: arm64: pvm: Handle counter reads in the vCPU run loop
Date: Wed, 23 Dec 2026 11:29:21 +0800
Message-ID: <20261223032939.2588-74-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033247_872377_4801D785 
X-CRM114-Status: GOOD (  10.49  )
X-Spam-Score: -2.5 (--)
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

CNTPCT_EL0 and CNTVCT_EL0 share the software timer's VM-wide
offset. Use it to satisfy permitted reads in the vCPU run loop
without returning to the full trap dispatcher. If CNTKCTL_EL1
denies a guest EL0 read, leave the PC and syndrome intact for the
outer handler to reflect the trap.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index aac934b53483..e0b4d5859cd2 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -29,6 +29,7 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_nested.h>
+#include <asm/kvm_pvm.h>
 #include <asm/fpsimd.h>
 #include <asm/debug-monitors.h>
 #include <asm/processor.h>
@@ -732,6 +733,35 @@ static inline u64 compute_counter_value(struct arch_timer_context *ctxt)
 	return arch_timer_read_cntpct_el0() - timer_get_offset(ctxt);
 }
 
+static bool kvm_hyp_handle_pvm_counter(struct kvm_vcpu *vcpu)
+{
+	u64 esr = kvm_vcpu_get_esr(vcpu);
+	u64 val, access;
+
+	if (!is_pvm_mode() || !(esr & ESR_ELx_SYS64_ISS_DIR_READ))
+		return false;
+
+	switch (esr_sys64_to_sysreg(esr)) {
+	case SYS_CNTPCT_EL0:
+		access = ARCH_TIMER_USR_PCT_ACCESS_EN;
+		break;
+	case SYS_CNTVCT_EL0:
+		access = ARCH_TIMER_USR_VCT_ACCESS_EN;
+		break;
+	default:
+		return false;
+	}
+
+	if (pvm_vcpu_in_user_ctxt(vcpu) &&
+	    !(__vcpu_sys_reg(vcpu, CNTKCTL_EL1) & access))
+		return false;
+
+	val = kvm_rv_timer_get_reg(vcpu, KVM_REG_ARM_TIMER_CNT);
+	vcpu_set_reg(vcpu, kvm_vcpu_sys_get_rt(vcpu), val);
+	__kvm_skip_instr(vcpu);
+	return true;
+}
+
 static bool kvm_handle_cntxct(struct kvm_vcpu *vcpu)
 {
 	struct arch_timer_context *ctxt;
@@ -871,6 +901,9 @@ static bool kvm_hyp_handle_daif(struct kvm_vcpu *vcpu, u64 *exit_code)
 
 static inline bool kvm_hyp_handle_sysreg(struct kvm_vcpu *vcpu, u64 *exit_code)
 {
+	if (kvm_hyp_handle_pvm_counter(vcpu))
+		return true;
+
 	if (is_pvm_mode() && kvm_hyp_handle_daif(vcpu, exit_code))
 		return true;
 

