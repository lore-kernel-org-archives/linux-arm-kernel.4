Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ADD606A693
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CymuGSCq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JEbmofj4;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UdSy9sC5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s5NxGzoUCrDiEsQ6G3a6iPcFeIzz90cDK5TF0gbmw5k=; b=CymuGSCqF5Q/XEAcnz+PV0Ccvy
	zOPNqpFVnHx0eX4005RrWm8agFB4zdD2QjwNC+swmktB+HA5T3cLTewiDFjLeSUxxiaGZLNf0J6bE
	dmAF2IPYhToIrKt1Bj0XxuZ1SWcElX+gghv923NFePrc+YsxSgvQz7kZaUL3Jh27TZl0tIWU9nLx4
	ukfwm37DxXOSntvEfo2M8aNExVeMyBZ7wiuDzhKB2nt2St0lLtiuZY5GzNwCs9Bflc6rYVhdJAqL6
	/xQtfOCWyPsZs6SXgdLCcLwZn935JEt7faC2CN07e6FaZdVJBoGzoD5/7XMj1O6QE5i5NA8LIkF5A
	E/tOYxJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6v-0000000C6sm-2MWf;
	Wed, 23 Dec 2026 03:33:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4n-0000000C5t6-2cYo
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:31:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=s5NxGzoUCrDiEsQ6G3a6iPcFeIzz90cDK5TF0gbmw5k=; b=JEbmofj4OBXnR+wRDSEPB4iLmC
	s9QPtpQ4B7G51rHdI2nL+dNeVYxbdffeXjRJAxC5QX2bhhNtcFFLS8wSPRRW9HHp5EQD/ojTo3uT1
	SvgKu7auR2FELUqqO5TnT9WalluUtu6zHMouZ26pNBgi32eoQNMCEMfOFOhhvNhAYbcQifz3MloKh
	S8WdgkFGL61P3N2Hi/yttlT/ifH0yilZcAZO8n3COgIFDxH+BnmNUiQopb/qku5bFBrykw205kp8j
	pkzdvi6p7SMhR+ECbuoLwTgz9swxy+QX3RpsUnS5jC7RnJLy9kAum2BSRaD5i5YzGQXvvUNsGqXEl
	ukgEBdSQ==;
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4Y-0000000BrRb-2j1b
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:35 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=s5NxGzoUCrDiEsQ6G3a6iPcFeIzz90cDK5TF0gbmw5k=;
	b=UdSy9sC5xknbtSRYMYHQLkrtYulpbFuqrqhLYuZkB33bax3BcxVjK3rBhDeMz9xiLvJ35360o
	G4ntp/eco8+Y0LmgECfmPMDnqmfUIDyOxgXKWwrJ+llO1z9r1sj+0MpcKVWKiwuPghwwUU8r/gr
	SUxXx2SDPR2iXZcwaKh2OVE=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXl0m8czcZyX;
	Wed, 23 Dec 2026 11:29:11 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id CA80F202E6;
	Wed, 23 Dec 2026 11:31:07 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:05 +0800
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
Subject: [RFC PATCH 29/86] KVM: arm64: pvm: Emulate cache discovery and maintenance operations
Date: Wed, 23 Dec 2026 11:28:37 +0800
Message-ID: <20261223032939.2588-30-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033133_891622_3E800915 
X-CRM114-Status: GOOD (  15.29  )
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

From: Xiaodong Xie <xiexiaodong16@huawei.com>

The cache selected with CSSELR_EL1 determines what the guest reads
from CCSIDR_EL1. Reuse KVM's accessors for both registers and
CLIDR_EL1 so they describe the same cache topology.

DC CISW, CSW and ISW select a physical cache line by set and way
(DDI0487M.c C5.3.20, C5.3.24 and C5.3.36). The guest shares the host
caches and hardware SCTLR_EL1.C stays set even when the guest disables
caching. There is no guest-owned cache to clean or invalidate on a guest
power transition. Retire these instructions without cache maintenance.

Handle IC IALLU and IALLUIS by invalidating the shared instruction cache
to the point of unification (DDI0487M.c C5.3.39 and C5.3.40).

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 39 ++++++++++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index f9a4d224e464..95449ebdebab 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -583,6 +583,18 @@ static bool pvm_access_vbar(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+/* PVM guest kernel IC IALLU and IALLUIS, on the shared instruction cache */
+static bool pvm_access_ic_iallu(struct kvm_vcpu *vcpu,
+				struct sys_reg_params *p,
+				const struct sys_reg_desc *r)
+{
+	if (!p->is_write)
+		return read_from_write_only(vcpu, p, r);
+
+	icache_inval_all_pou();
+	return true;
+}
+
 /*
  * See note at ARMv7 ARM B1.14.4 (TL;DR: S/W ops are not easily virtualized).
  */
@@ -599,8 +611,11 @@ static bool access_dcsw(struct kvm_vcpu *vcpu,
 	 * be done by firmware, knowing that there is only a single
 	 * CPU left in the system, and certainly not from non-secure
 	 * software).
+	 *
+	 * PVM keeps the physical caches enabled across guest cache
+	 * state changes. Retire Set/Way without maintaining the cache.
 	 */
-	if (!cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
+	if (!cpus_have_final_cap(ARM64_HAS_STAGE2_FWB) && !is_pvm_mode())
 		kvm_set_way_flush(vcpu);
 
 	return true;
@@ -3791,11 +3806,14 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 
 	{ SYS_DESC(SYS_CNTKCTL_EL1), NULL, reset_val, CNTKCTL_EL1, 0},
 
-	{ SYS_DESC(SYS_CCSIDR_EL1), access_ccsidr },
+	{ SYS_DESC(SYS_CCSIDR_EL1), access_ccsidr,
+	  .pvm_access = access_ccsidr },
 	{ SYS_DESC(SYS_CLIDR_EL1), access_clidr, reset_clidr, CLIDR_EL1,
-	  .set_user = set_clidr, .val = ~CLIDR_EL1_RES0 },
+	  .set_user = set_clidr, .val = ~CLIDR_EL1_RES0,
+	  .pvm_access = access_clidr },
 	IMPLEMENTATION_ID(AIDR_EL1, GENMASK_ULL(63, 0)),
-	{ SYS_DESC(SYS_CSSELR_EL1), access_csselr, reset_unknown, CSSELR_EL1 },
+	{ SYS_DESC(SYS_CSSELR_EL1), access_csselr, reset_unknown, CSSELR_EL1,
+	  .pvm_access = access_csselr },
 	ID_FILTERED(CTR_EL0, ctr_el0,
 		    CTR_EL0_DIC_MASK |
 		    CTR_EL0_IDC_MASK |
@@ -4495,7 +4513,12 @@ static struct sys_reg_desc sys_insn_descs[] = {
 	  .pvm_access = access_spsel },
 	{ SYS_DESC(SYS_SPSel_EL1), undef_access,
 	  .pvm_access = access_spsel },
-	{ SYS_DESC(SYS_DC_ISW), access_dcsw },
+	{ SYS_DESC(SYS_IC_IALLUIS), undef_access,
+	  .pvm_access = pvm_access_ic_iallu },
+	{ SYS_DESC(SYS_IC_IALLU), undef_access,
+	  .pvm_access = pvm_access_ic_iallu },
+	{ SYS_DESC(SYS_DC_ISW), access_dcsw,
+	  .pvm_access = access_dcsw },
 	{ SYS_DESC(SYS_DC_IGSW), access_dcgsw },
 	{ SYS_DESC(SYS_DC_IGDSW), access_dcgsw },
 
@@ -4507,10 +4530,12 @@ static struct sys_reg_desc sys_insn_descs[] = {
 	SYS_INSN(AT_S1E1WP, handle_at_s1e01),
 	SYS_INSN(AT_S1E1A, handle_at_s1e01),
 
-	{ SYS_DESC(SYS_DC_CSW), access_dcsw },
+	{ SYS_DESC(SYS_DC_CSW), access_dcsw,
+	  .pvm_access = access_dcsw },
 	{ SYS_DESC(SYS_DC_CGSW), access_dcgsw },
 	{ SYS_DESC(SYS_DC_CGDSW), access_dcgsw },
-	{ SYS_DESC(SYS_DC_CISW), access_dcsw },
+	{ SYS_DESC(SYS_DC_CISW), access_dcsw,
+	  .pvm_access = access_dcsw },
 	{ SYS_DESC(SYS_DC_CIGSW), access_dcgsw },
 	{ SYS_DESC(SYS_DC_CIGDSW), access_dcgsw },
 

