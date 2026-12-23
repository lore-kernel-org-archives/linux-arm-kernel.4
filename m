Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B0F606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TbPkqrde;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2fJucsdD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kfohQ58VLr3kXMCs2yZmhSCBm0D3XERyTGRh25WQL6k=; b=TbPkqrde3tc5lrnGpTbxuCozM0
	ovSoWcZ0NQ11C+UGug8jdHtpbp8Uu3+ceLZcNNg1F8euIlVSlUrxn/OyB9hY1YCql62aAkWXmUen+
	eMsE8WJXVnd4+ws865eChNc1e+cwo72qOikehV1ekWFrHl5TGKLo5va6TENgixYe9kLfpVNtkzQJL
	uhiRPzQ8RtM3nm+xXcuw5dwX9EN/PsjS5l3EWM9/0vXsLrZsiQaz7yWdKJUjDs2mTmSmHb3n8Gt9T
	WBKeppzinIjkN3jS5M/TZkdYgxnWM7AdVpFoP+qrf8VL7S0Qa0lqcCbz3XU/oBI2SM6dNs8xW+6V+
	ui5bL12w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCe-0000000CANX-3qra;
	Wed, 23 Dec 2026 03:39:48 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5w-0000000C6V2-0tCy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:53 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kfohQ58VLr3kXMCs2yZmhSCBm0D3XERyTGRh25WQL6k=;
	b=2fJucsdDnPLDib1fxJM/cknu4OsfHpwtjAwwM6/EvOfGV98Fmo55UGlEaxuC8uGhf8dskXm7l
	+Ptpl4xIlEpn8KiGan7YC+DzSLUaYbJ71aijcVa+ThNhd/wbUEsKRPjscokGg3J+iGdFm+D2gnn
	5/gby3YP4kfZp+oF7oyhQI4=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb81Fjpz12LDM;
	Wed, 23 Dec 2026 11:31:16 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id BFA2D4057D;
	Wed, 23 Dec 2026 11:32:49 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:47 +0800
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
Subject: [RFC PATCH 76/86] KVM: arm64: pvm: Reduce full TLB flushes around TTBR switches
Date: Wed, 23 Dec 2026 11:29:24 +0800
Message-ID: <20261223032939.2588-77-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193252_587701_BCDCD4BE 
X-CRM114-Status: UNSURE (   9.72  )
X-CRM114-Notice: Please train this message.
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

Guest entry and exit each flush the entire local TLB twice. The
private ASIDs keep shadow translations out of the host's address
space, but global host translations survive an ASID switch (Arm ARM,
R_QGKGF). A cached host translation could bypass the EL0 restrictions
on the host subtrees in the shadow TTBR1.

Reduce the four flushes to one on entry. Synchronize the empty TTBR0
and shadow TTBR1 together, then switch TCR_EL1. Flush the local TLB to
discard global host translations before loading the guest TTBR0.

On exit, restore TCR_EL1 with TTBR0 empty. Restore TTBR1 before
repopulating TTBR0 so that the host ASID is selected when its user
mappings become visible.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/vhe/switch.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 3129c8ee4bd8..8183b20368af 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -775,8 +775,7 @@ static __always_inline void __pvm_load_stage1(struct kvm_vcpu *vcpu,
 		ttbr0 = empty_ttbr0;
 
 	/* Keep TTBR0 empty until the table layout is synchronized. */
-	cpu_set_reserved_ttbr0();
-	local_flush_tlb_all();
+	cpu_set_reserved_ttbr0_nosync();
 	write_sysreg_el2(ttbr1 | FIELD_PREP(TTBRx_EL1_ASID, asid), SYS_TTBR1);
 	isb();
 	write_sysreg_el2(tcr, SYS_TCR);
@@ -841,13 +840,10 @@ static __always_inline void __pvm_load_el0_controls(struct kvm_vcpu *vcpu,
 static __always_inline void __pvm_restore_stage1(struct kvm_cpu_context *ctxt)
 {
 	cpu_set_reserved_ttbr0();
-	local_flush_tlb_all();
-	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR1_EL1), SYS_TTBR1);
-	isb();
 	write_sysreg_el2(ctxt_sys_reg(ctxt, TCR_EL1), SYS_TCR);
 	isb();
-	/* Remove guest restrictions before restoring the host TTBR0. */
-	local_flush_tlb_all();
+	/* TCR.A1 selects the host ASID before its user mappings are installed. */
+	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR1_EL1), SYS_TTBR1);
 	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR0_EL1), SYS_TTBR0);
 	isb();
 }

