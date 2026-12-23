Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7A1606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IOInYoyR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=A19LAX+q;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2BYIO2xU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TUKl+AI2c2P1xGIxz/sF/8Bp4IF15pep/XUWPAo0aXw=; b=IOInYoyRbVaP8c2EixV45IKFkD
	7DELAHElTrEaozHYAJR1OriGm7MuPvnXc9VWIvpiSjq5sGodl/mVtyKCzr76RvIrd+gckVPTfDMcF
	Lkxh9mRajTRW0r0EmXPyoo1KTqJLW8Q/JHesJytqLmHdszo1HdwbPllZ/3PRJxXcyzKSPaAIj2K7J
	cTmTLQD0ulGRWwLT5EteyWA8QN77vK2vk/Ji2P4uCSoWFDC958KdWhJMn3BTjjjlPm4BxLbTxxv2/
	RLTuZ0ZpAPfSi2SRWp5VTY5Yx55/52OEnchswxbMSB35Ed2JYyKhza1z/3+SCMwfkvw20wL0AvS/o
	JwXpPF5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6v-0000000C6rk-0OHR;
	Wed, 23 Dec 2026 03:33:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4w-0000000C5y4-0x1M
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:31:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=TUKl+AI2c2P1xGIxz/sF/8Bp4IF15pep/XUWPAo0aXw=; b=A19LAX+qg1ZtmKL6KbALVWWyHs
	/nSI+9d0qIJD0GDjzmNX4zS8dzClGUVedzthIZZJ60byDCCoy7ugmuOX6SEPW+1iHjiuUzneZoP7F
	/p9e93UBU0YhBWu11DrQeEruKQ9vXAQ2yFD1QBFL2RMTmlSvVfCA9xGfCdALvb9kURVrRzXw7QMMJ
	EN86ruBMZFczouq/0H7QVl5xriOZ0OVonhp4GqqdxNFH5+/rQSeL+OeWvLOF5Iw8mZTairOYlGUV8
	kQoK7/Csov797q1jYIYVQXciYVZSGVUKAgUH2sY8o3cDhDPmdOXCpLxQHfVa1QQbI57P4SgKav0fi
	g9VVABfQ==;
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4o-0000000BrYH-0Jof
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:45 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TUKl+AI2c2P1xGIxz/sF/8Bp4IF15pep/XUWPAo0aXw=;
	b=2BYIO2xU1JjlV1P1rPH9KC8jPGzmDVsezfCOuqCFOd2kemeXbFhD8ygnJBXmGtkabEyWSEKKU
	3NWJo+/uOZL9y5sjnrMjcJ1XPWptn+V1/QuxzXepimhf/YP46xwIBytzEdvP8G9C+pv++bCU/kw
	lUwCcFgm+ngrIGePbfzlFN4=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYN1lSwzpStH;
	Wed, 23 Dec 2026 11:29:44 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 083DB202E6;
	Wed, 23 Dec 2026 11:31:36 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:33 +0800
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
Subject: [RFC PATCH 42/86] KVM: arm64: pvm: Use the guest counter offset for PTP
Date: Wed, 23 Dec 2026 11:28:50 +0800
Message-ID: <20261223032939.2588-43-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033143_285965_EDFD7F8B 
X-CRM114-Status: GOOD (  10.53  )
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

The guest sees the same software offset in CNTVCT_EL0 and CNTPCT_EL0.
Subtract that VM-wide offset from the cycle count in the PTP snapshot
so the result agrees with either counter.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hypercalls.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/hypercalls.c b/arch/arm64/kvm/hypercalls.c
index c00b0044ef11..6691ff56e720 100644
--- a/arch/arm64/kvm/hypercalls.c
+++ b/arch/arm64/kvm/hypercalls.c
@@ -55,6 +55,10 @@ static void kvm_ptp_get_time(struct kvm_vcpu *vcpu, u64 *val)
 		return;
 	}
 
+	if (is_pvm_mode())
+		cycles = systime_snapshot.cycles -
+			 READ_ONCE(vcpu->kvm->arch.pvm_timer_offset);
+
 	/*
 	 * This relies on the top bit of val[0] never being set for
 	 * valid values of system time, because that is *really* far

