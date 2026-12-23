Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3F8606A69D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e5SiWaJB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=H+zmDAUO;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=l07gnFTv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RiXTnjX5gK6FVG/ZlDMjPbiRvTi0n1rfklyz70dfP7I=; b=e5SiWaJBIeZQ2/20yZ+wcHN7ra
	Dzq4qfxkuZ7oQRUZ1F5HeojV72t/lowc+lPf2o5NIlIaLTfsuI2LilBZKp7VBqaQbyY2EmwHgGh0S
	O2JECqzoNP3eZHByy+oy5TGyhgbgerAOVP9Cy6O6LB6NFeyZ84rlXdM4g+AK/RmQOLTTud/pYT8k/
	sg1BaEICQtqSwds9PKaZviIxS9HM9sa3RTa7Hzw2kFd7M59axeMH2EaIjcR6EMLy7UVLlhrWoRp7f
	XgZ+lYNRZJ2jspPy+R3pGZj2eu52PaE9ODJybvo5uEseME3JPXsUVFtnz95G+zccCey0gSBwwE0Mx
	B9SVXitQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6u-0000000C6pa-05VA;
	Wed, 23 Dec 2026 03:33:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4n-0000000C5t5-1WDY
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:31:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=RiXTnjX5gK6FVG/ZlDMjPbiRvTi0n1rfklyz70dfP7I=; b=H+zmDAUOgrHBK1V3VOIVI2Cg1e
	Q6iwdwEUYEzDaqjaGDwaHaUMuyQDwfzEFUkRM79v1VHLmT7bK7H/bmkIBO7aMl91M/GJXsPuGjb92
	M59RvoSopE1toxkjfvd3n4AlV7Bz4zyFYt3Mi1AZFdr+eosc9xoMp5nzioer+i/S3Ce1K8zvTU7f4
	e7lXLOSIa7QfN3m9IyB5atKhclZB0qchANqN8DfDRgQHoXSv8Wmn7R6KcpoIYcOtxmqhCKAxPXxkI
	ArKi3gDjJw6XmkV7/usAE83ktCq5OZoRCSqAh5qYQIs0UEGIZfFNUizquU6DABleX+2KdNMn1zGNa
	zU59mD7Q==;
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4b-0000000BrSS-1e7J
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:37 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=RiXTnjX5gK6FVG/ZlDMjPbiRvTi0n1rfklyz70dfP7I=;
	b=l07gnFTvGcX18TZpRAjyBKDtvpsJDxRE0M0wB77VPDwOvdlyJxfrzLN38XSb5B64mfiyG/t9X
	KMA2UNLgVIHeujCR7gEeW2HpLGiX3ILPf7u2R9BqVsLs7sL7XOwEGlpUqfdPsPYADwTav4cJPQz
	HTAmOqvWIYo0zRlGOwSdrZ0=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYL4ptKz1T4H4;
	Wed, 23 Dec 2026 11:29:42 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 2DD11202E6;
	Wed, 23 Dec 2026 11:31:12 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:09 +0800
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
Subject: [RFC PATCH 31/86] KVM: arm64: pvm: Stub guest debug register accesses
Date: Wed, 23 Dec 2026 11:28:39 +0800
Message-ID: <20261223032939.2588-32-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033134_125484_2F3BBC2E 
X-CRM114-Status: GOOD (  13.52  )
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

Linux resets the first breakpoint and watchpoint slots at boot even
when DebugVer is hidden. PVM does not load guest breakpoint or
watchpoint state, so treat those slots and MDSCR_EL1 as RAZ/WI. Inject
UNDEF for accesses to the remaining slots.

Ignore writes to OSLAR_EL1 and return zero on reads of OSLSR_EL1. Inject
UNDEF for accesses in the opposite direction (DDI0487M.c D24.3.27 and
D24.3.28).

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 50 ++++++++++++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 7d87f00f59fa..6e20b9fbcfbc 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -955,6 +955,9 @@ static bool trap_oslar_el1(struct kvm_vcpu *vcpu,
 	if (!p->is_write)
 		return read_from_write_only(vcpu, p, r);
 
+	if (is_pvm_mode())
+		return ignore_write(vcpu, p);
+
 	kvm_debug_handle_oslar(vcpu, p->regval);
 	return true;
 }
@@ -966,6 +969,9 @@ static bool trap_oslsr_el1(struct kvm_vcpu *vcpu,
 	if (p->is_write)
 		return write_to_read_only(vcpu, p, r);
 
+	if (is_pvm_mode())
+		return read_zero(vcpu, p);
+
 	p->regval = __vcpu_sys_reg(vcpu, r->reg);
 	return true;
 }
@@ -1668,20 +1674,35 @@ static int set_pmcr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 	return 0;
 }
 
+static bool pvm_access_dbg_wb(struct kvm_vcpu *vcpu,
+			      struct sys_reg_params *p,
+			      const struct sys_reg_desc *r)
+{
+	/* Linux resets the first slot even when DebugVer is hidden. */
+	if (r->CRm)
+		return undef_access(vcpu, p, r);
+
+	return trap_raz_wi(vcpu, p, r);
+}
+
 /* Silly macro to expand the DBG{BCR,BVR,WVR,WCR}n_EL1 registers in one go */
 #define DBG_BCR_BVR_WCR_WVR_EL1(n)					\
 	{ SYS_DESC(SYS_DBGBVRn_EL1(n)),					\
 	  trap_dbg_wb_reg, reset_dbg_wb_reg, 0, 0,			\
-	  get_dbg_wb_reg, set_dbg_wb_reg },				\
+	  get_dbg_wb_reg, set_dbg_wb_reg,				\
+	  .pvm_access = pvm_access_dbg_wb },				\
 	{ SYS_DESC(SYS_DBGBCRn_EL1(n)),					\
 	  trap_dbg_wb_reg, reset_dbg_wb_reg, 0, 0,			\
-	  get_dbg_wb_reg, set_dbg_wb_reg },				\
+	  get_dbg_wb_reg, set_dbg_wb_reg,				\
+	  .pvm_access = pvm_access_dbg_wb },				\
 	{ SYS_DESC(SYS_DBGWVRn_EL1(n)),					\
 	  trap_dbg_wb_reg, reset_dbg_wb_reg, 0, 0,			\
-	  get_dbg_wb_reg, set_dbg_wb_reg },				\
+	  get_dbg_wb_reg, set_dbg_wb_reg,				\
+	  .pvm_access = pvm_access_dbg_wb },				\
 	{ SYS_DESC(SYS_DBGWCRn_EL1(n)),					\
 	  trap_dbg_wb_reg, reset_dbg_wb_reg, 0, 0,			\
-	  get_dbg_wb_reg, set_dbg_wb_reg }
+	  get_dbg_wb_reg, set_dbg_wb_reg,				\
+	  .pvm_access = pvm_access_dbg_wb }
 
 #define PMU_SYS_REG(name)						\
 	SYS_DESC(SYS_##name), .reset = reset_pmu_reg,			\
@@ -3490,7 +3511,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	DBG_BCR_BVR_WCR_WVR_EL1(0),
 	DBG_BCR_BVR_WCR_WVR_EL1(1),
 	{ SYS_DESC(SYS_MDCCINT_EL1), trap_debug_regs, reset_val, MDCCINT_EL1, 0 },
-	{ SYS_DESC(SYS_MDSCR_EL1), trap_debug_regs, reset_val, MDSCR_EL1, 0 },
+	{ SYS_DESC(SYS_MDSCR_EL1), trap_debug_regs, reset_val, MDSCR_EL1, 0,
+	  .pvm_access = trap_raz_wi },
 	DBG_BCR_BVR_WCR_WVR_EL1(2),
 	DBG_BCR_BVR_WCR_WVR_EL1(3),
 	DBG_BCR_BVR_WCR_WVR_EL1(4),
@@ -3507,13 +3529,19 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	DBG_BCR_BVR_WCR_WVR_EL1(15),
 
 	{ SYS_DESC(SYS_MDRAR_EL1), trap_raz_wi },
-	{ SYS_DESC(SYS_OSLAR_EL1), trap_oslar_el1 },
+	{ SYS_DESC(SYS_OSLAR_EL1), trap_oslar_el1,
+	  .pvm_access = trap_oslar_el1 },
 	{ SYS_DESC(SYS_OSLSR_EL1), trap_oslsr_el1, reset_val, OSLSR_EL1,
-		OSLSR_EL1_OSLM_IMPLEMENTED, .set_user = set_oslsr_el1, },
-	{ SYS_DESC(SYS_OSDLR_EL1), trap_raz_wi },
-	{ SYS_DESC(SYS_DBGPRCR_EL1), trap_raz_wi },
-	{ SYS_DESC(SYS_DBGCLAIMSET_EL1), trap_raz_wi },
-	{ SYS_DESC(SYS_DBGCLAIMCLR_EL1), trap_raz_wi },
+		OSLSR_EL1_OSLM_IMPLEMENTED, .set_user = set_oslsr_el1,
+	  .pvm_access = trap_oslsr_el1 },
+	{ SYS_DESC(SYS_OSDLR_EL1), trap_raz_wi,
+	  .pvm_access = trap_raz_wi },
+	{ SYS_DESC(SYS_DBGPRCR_EL1), trap_raz_wi,
+	  .pvm_access = trap_raz_wi },
+	{ SYS_DESC(SYS_DBGCLAIMSET_EL1), trap_raz_wi,
+	  .pvm_access = trap_raz_wi },
+	{ SYS_DESC(SYS_DBGCLAIMCLR_EL1), trap_raz_wi,
+	  .pvm_access = trap_raz_wi },
 	{ SYS_DESC(SYS_DBGAUTHSTATUS_EL1), trap_dbgauthstatus_el1 },
 
 	{ SYS_DESC(SYS_MDCCSR_EL0), trap_raz_wi },

