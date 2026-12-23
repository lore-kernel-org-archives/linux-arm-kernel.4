Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B99606A695
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S72+PIOJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=jYzFV2kP;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kV+hP46+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i50WbrTuMcQGgN+ELL5jXzf8f7u7PnVA/MdH3humXmM=; b=S72+PIOJrOO4wXqrP+/8aD3Sdz
	Epuvd6/z6S4CEc37w2jHL8GUjZq8yUeyivifqTJMFvSUiTv9ffwG2GT5HRGVVGzW2cUuj/wWmDs+O
	qyyqExR3M1189nZSqzbZ6TiZJzauGeNlbvfN7D05Uj1Y7dCPKEGCHF7DQzVcftPO1XR26hGxyD9uP
	iTppOTSM90tIgAZFqUdPTvfiJcimrvJ5Ns20PIAuNg6ZBUcTKposCRApoxRpL+xwnIabFvEuDn8PY
	Py1hMpRBBf9zCDc+n8w4H5PnOSz2OjgZhPyckZHx27bzFH/rFAER6QBeMJLpl7PE38ayRCgIR+8QC
	CyswpgVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6u-0000000C6qK-1RTt;
	Wed, 23 Dec 2026 03:33:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4n-0000000C5uu-2wiQ
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:31:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=i50WbrTuMcQGgN+ELL5jXzf8f7u7PnVA/MdH3humXmM=; b=jYzFV2kPsLRJM71X8F8FiumhWa
	sWQD1Tj+604gAfm0HoIbvxPMrkwet0wdywNNe1mR57ntjp7yOeWF7MArTxjavoYYSE5BRRAUX7ncJ
	ARBGMYUBo5WHKHBQVw67lIxTP6h5ZMyXgzD3SSKPlUwUpZgtp+2nkZ7g27SUXwoNphD6lCc9hlRQJ
	YYrGvRmGxixE7Ykk7BaHoxy65QrGgvsQcTIirq2pBSVN3Jggmp/1iLDQfoJJn03BZ+XxWs6l/xH5Q
	HW8jW/L0Gt9jLNuZQe1M0UGZZYZCwLmJ1rrF3ZICQ2hGCDmNBjaAiSxEEGj0xXBQN6KGGv2vWjB1P
	cFi3YyQA==;
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4h-0000000BrUM-0QdP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:38 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=i50WbrTuMcQGgN+ELL5jXzf8f7u7PnVA/MdH3humXmM=;
	b=kV+hP46+/18An4s1kOI8c63LrjDi0q4LJKFNUikt3mRcAJeeLk5MfHhfqfpltXDKPY0/up2B5
	L9imvgWkiBi7Il6yvVlVuWOeW/CqLl6VPOhkxSR29peUrQmvaflC+a9NzfrZw52IyOzDgBam2s2
	b7tHZvElVTZtYpJOl2nA90I=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYM5K7jzRhRy;
	Wed, 23 Dec 2026 11:29:43 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id CEEC44057F;
	Wed, 23 Dec 2026 11:31:20 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:18 +0800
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
Subject: [RFC PATCH 35/86] KVM: arm64: Dispatch pending AArch64 EL1 IRQ exceptions
Date: Wed, 23 Dec 2026 11:28:43 +0800
Message-ID: <20261223032939.2588-36-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033136_062600_3BD3CA71 
X-CRM114-Status: GOOD (  10.05  )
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

From: Qinxiong Yang <yangqinxiong@huawei.com>

kvm_inject_exception() silently ignores pending AArch64 EL1 IRQs.
A software VGIC needs this path to deliver an IRQ to the guest.

Handle EXCEPT_AA64_EL1_IRQ by calling enter_exception64() with the
EL1h target and IRQ vector type.

Signed-off-by: Qinxiong Yang <yangqinxiong@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/exception.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/exception.c b/arch/arm64/kvm/hyp/exception.c
index 8023d30579d0..f8b69fc011fd 100644
--- a/arch/arm64/kvm/hyp/exception.c
+++ b/arch/arm64/kvm/hyp/exception.c
@@ -320,6 +320,10 @@ static void kvm_inject_exception(struct kvm_vcpu *vcpu)
 			enter_exception64(vcpu, PSR_MODE_EL1h, except_type_sync);
 			break;
 
+		case unpack_vcpu_flag(EXCEPT_AA64_EL1_IRQ):
+			enter_exception64(vcpu, PSR_MODE_EL1h, except_type_irq);
+			break;
+
 		case unpack_vcpu_flag(EXCEPT_AA64_EL1_SERR):
 			enter_exception64(vcpu, PSR_MODE_EL1h, except_type_serror);
 			break;
@@ -338,7 +342,7 @@ static void kvm_inject_exception(struct kvm_vcpu *vcpu)
 
 		default:
 			/*
-			 * Only EL1_{SYNC,SERR} and EL2_{SYNC,IRQ,SERR} makes
+			 * Only EL1_{SYNC,IRQ,SERR} and EL2_{SYNC,IRQ,SERR} make
 			 * sense so far. Everything else gets silently
 			 * ignored.
 			 */

