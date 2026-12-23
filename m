Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4804B606A69D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=loYduJeV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=g4qcsR5S;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=EP7asr85
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MRjUS7KlLb974qbg4kJwb09JLkD5cs1Hf6s2ftx0EnQ=; b=loYduJeVO23Fq/1nN8H0Jk2on7
	bjUmItxmHEAMxSZXT4c5BGo2vuJfq+2XItkxNeo4DXdL4Bv8IwAxHJhbmFX+TLh4HmC6eWA+iP7Iu
	CeUpusN/XLNsYC1dgiDs9dxcaJFqSCdSpsIOol5Kr50i81GZs/BOsai17a2tO+KqsBu40+GTE3b+y
	fdWelzlbFgMgByMBDbOgGVnZZ8b6fsjaLf+l5gAPOoiVq+mCx0YiM4pTUATgDwc389XXFZ6fwRrES
	DoF33affZs3kd05xifBq22WYG0g+wUnC6psiaeqESrG9wiayqZS+4k9322mKMDVr/ac+Vn7q5Tgvs
	i9cQaigA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6r-0000000C6kq-27wm;
	Wed, 23 Dec 2026 03:33:49 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4l-0000000C5tE-2M1u
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:31:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=MRjUS7KlLb974qbg4kJwb09JLkD5cs1Hf6s2ftx0EnQ=; b=g4qcsR5SDg0CIit3bxvksNhERk
	qJk1+jh6loELLan15Oryh1Gc5SEEZM7MwDFznr0BQovp44jfBiSZwCwdMFOUKefrTmYAT/xkVGLD0
	duVIOV6qNh1npFj/opHV3SnY9pG7JYggCr4WPEHLEoqwZ4YUDo8ixCPDJ6L127m5Rz3bUZ6EXnxU8
	k5TJF9agxJRAXodzdwVwa1Y3c+RZwrkJw9XpI6qwCwGEaLvfUYzBM2udwhlyCkJmNPTJOy4eVdS3n
	Y1YnrtvrZAbX58MQCFin+Du0FU6SPs6c6PztNDRyBtRF5VYe+ql5dGkVutVdMEgSBwxEPGrErVrkH
	1cN9g/qg==;
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4Y-0000000BrRg-35ff
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:37 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=MRjUS7KlLb974qbg4kJwb09JLkD5cs1Hf6s2ftx0EnQ=;
	b=EP7asr85/IH5FhJDyV7OkWiB1rF18LnD+BgOSLkEX+Pe6ImSAAhHSBoWT5RToELIiI8bt2zBw
	7740IWWIp7bFtflnS3/aKOR3KqQf3magKMIYNZy3Dxabv58XIwRHM6byZsiUv8Z0vCq5FVC66ej
	dt6I6aW8J5poYKWRtlFSylA=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHY25rbQz1cyTN;
	Wed, 23 Dec 2026 11:29:26 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id BCA904056A;
	Wed, 23 Dec 2026 11:31:09 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:07 +0800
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
Subject: [RFC PATCH 30/86] KVM: arm64: pvm: Emulate thread and context ID registers
Date: Wed, 23 Dec 2026 11:28:38 +0800
Message-ID: <20261223032939.2588-31-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033134_231641_AF197FEE 
X-CRM114-Status: GOOD (  13.20  )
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

At physical EL0, a write to TPIDRRO_EL0 is undefined (DDI0487M.c
D24.2.207). Emulate writes from guest EL1 by updating the live
register, which KVM saves and restores with the vCPU user state.
Keep it read-only for guest EL0.

Use the vCPU context for CONTEXTIDR_EL1 and TPIDR_EL1.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 95449ebdebab..7d87f00f59fa 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3335,6 +3335,25 @@ static bool access_sp_el0(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static bool access_tpidrro(struct kvm_vcpu *vcpu,
+			   struct sys_reg_params *p,
+			   const struct sys_reg_desc *r)
+{
+	if (p->is_write) {
+		/* TPIDRRO_EL0 is read-only at EL0. */
+		if (pvm_vcpu_in_user_ctxt(vcpu)) {
+			kvm_inject_undefined(vcpu);
+			return false;
+		}
+
+		write_sysreg_s(p->regval, SYS_TPIDRRO_EL0);
+	} else {
+		p->regval = read_sysreg_s(SYS_TPIDRRO_EL0);
+	}
+
+	return true;
+}
+
 /*
  * For historical (ahem ABI) reasons, KVM treated MIDR_EL1, REVIDR_EL1, and
  * AIDR_EL1 as "invariant" registers, meaning userspace cannot change them.
@@ -3797,8 +3816,10 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_ICC_IGRPEN0_EL1), undef_access },
 	{ SYS_DESC(SYS_ICC_IGRPEN1_EL1), undef_access },
 
-	{ SYS_DESC(SYS_CONTEXTIDR_EL1), access_vm_reg, reset_val, CONTEXTIDR_EL1, 0 },
-	{ SYS_DESC(SYS_TPIDR_EL1), NULL, reset_unknown, TPIDR_EL1 },
+	{ SYS_DESC(SYS_CONTEXTIDR_EL1), access_vm_reg, reset_val, CONTEXTIDR_EL1, 0,
+	  .pvm_access = access_rw },
+	{ SYS_DESC(SYS_TPIDR_EL1), NULL, reset_unknown, TPIDR_EL1,
+	  .pvm_access = access_rw },
 
 	{ SYS_DESC(SYS_ACCDATA_EL1), undef_access },
 
@@ -3868,7 +3889,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_POR_EL0), NULL, reset_unknown, POR_EL0,
 	  .visibility = s1poe_visibility },
 	{ SYS_DESC(SYS_TPIDR_EL0), NULL, reset_unknown, TPIDR_EL0 },
-	{ SYS_DESC(SYS_TPIDRRO_EL0), NULL, reset_unknown, TPIDRRO_EL0 },
+	{ SYS_DESC(SYS_TPIDRRO_EL0), NULL, reset_unknown, TPIDRRO_EL0,
+	  .pvm_access = access_tpidrro },
 	{ SYS_DESC(SYS_TPIDR2_EL0), undef_access },
 
 	{ SYS_DESC(SYS_SCXTNUM_EL0), undef_access },

