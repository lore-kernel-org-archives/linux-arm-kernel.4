Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE8F606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZZQo/P3H;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bG+nOAzX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JMbax0SC+z0BzE2zUJWF1N4v1HVn9IXffBXitSoeSjs=; b=ZZQo/P3HjTUnHzsTBoo9qai4IC
	Ysc03HfFy+xivH9BudbA5WhH6H/kTyYJwG4D1oDxqECLlZjh1DqUqw5nzAdeCLmRtkJNFhyTSd4fn
	9qBKy4WAR8lTPqeAcnzCNDQf1CelNmWYFA7XMjwEj2q5It6Tu5n+7ISlKRvoqtHJUgH6SJw3Aqnin
	dHRM1V2z8S4gIP7Vr+3IvQfSYNutuoAXilEgVQRlZmpUyimivdvn/NQQnPx03jCY5689SP2SY5nCE
	vBkQ17ZLA1/3l58EXIDq/wwf7z5V6zp+JXBuKq+xmuhj6k1Atovaz9bIYbP49v32gJWIN1a+4o1t+
	z6Q0zdcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD7R-0000000C7fL-3rpX;
	Wed, 23 Dec 2026 03:34:25 +0000
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5E-0000000C68v-1Swj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:15 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=JMbax0SC+z0BzE2zUJWF1N4v1HVn9IXffBXitSoeSjs=;
	b=bG+nOAzXiQ99vbdoJj+ayI2tCc65z3eJuszTk270ohnTSDXcPQVzRTSUhxCrFVQuxCgVsVrsn
	aCd8W1tO5zJIQyFGKN7P76+BXR4W07Y8K/nymp1xCV9yigcE9vGbgn3Qd7wTWaI1zZRIfal5Y5+
	vhRQ+9FxTz6oNMkMeCHqp+E=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZD3dqJzKmVL;
	Wed, 23 Dec 2026 11:30:28 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 6AE0240563;
	Wed, 23 Dec 2026 11:32:06 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:04 +0800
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
Subject: [RFC PATCH 56/86] KVM: arm64: pvm: Treat GFNs as young for MMU notifier aging
Date: Wed, 23 Dec 2026 11:29:04 +0800
Message-ID: <20261223032939.2588-57-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193208_550735_7F8C4C3D 
X-CRM114-Status: GOOD (  11.00  )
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

The arm64 aging callbacks use the GFN to find a stage-2 entry. PVM
indexes its shadow tables by guest VA, and several VAs can map the
same GFN. A lookup by GFN can therefore miss accesses through an alias.

Return true from both the age and test-age callbacks for PVM. This
keeps the notifier from reporting a page as idle based on an incomplete
view of its mappings.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index c7a9cd5fc553..f27db40edf50 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2483,6 +2483,12 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 	return ret == -EAGAIN ? 0 : ret;
 }
 
+/* Shadow indices are guest VAs; notifier aging by GFN cannot cover aliases. */
+static bool pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	return true;
+}
+
 static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
 			  struct kvm_s2_fault_result *result)
 {
@@ -3530,8 +3536,8 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2_ops = {
 static const struct kvm_vm_s2_ops pvm_vm_s2_ops = {
 	.vm_flush_remote_tlbs		= kvm_vm_flush_remote_tlbs,
 	.vm_flush_remote_tlbs_range	= kvm_vm_flush_remote_tlbs_range,
-	.vm_age_gfn			= kvm_vm_age_gfn,
-	.vm_test_age_gfn		= kvm_vm_test_age_gfn,
+	.vm_age_gfn			= pvm_age_gfn,
+	.vm_test_age_gfn		= pvm_age_gfn,
 	.vm_stage2_unmap_range		= kvm_vm_stage2_unmap_range,
 	.vm_mem_abort			= pvm_vm_mem_abort,
 };

