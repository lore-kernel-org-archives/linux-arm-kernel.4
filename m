Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AE8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 02:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ubiu5Oop;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t3WxXIpX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OelJvGZBAig/fcFufPmp62PDnOw1eFtpF13Ge7Wfm9k=; b=ubiu5Oopv3Bx4JLnoJkWsjbMgg
	0ByJiGIEJxMlOLdvFBjqbhGCoNYLHUYO7nfkV+5oIxmGjrVfWylHaVqUcSihJ7DzoxOJELmgnzII2
	349EkaE7YG+Xcs8Y07Tfumepz+PN++Qvub4sjUFwV+QMcq0FJApbp2xepgaFdPPmWn+by9wtW9khJ
	0Lac1Mc++PrbJyNnsNGo13yQkHwxTPDTYglda5rSl7khr/dTtWQGQK8SGwvZPrGFLlsljQOjggmbF
	06gdIDPNlQbw7QpXkadedYu/zeU/pdHzxdPEkrvislDlC6PTHh86F7xwFDaimqVri7NrIq/A10L56
	qZqapP1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0Bf-00000001RtR-10d4;
	Mon, 28 Dec 2026 02:10:11 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0Bb-00000001Rt2-2i88
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 02:10:09 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9905C497;
	Sun, 27 Dec 2026 18:10:01 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 383843F85F;
	Sun, 27 Dec 2026 18:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798423804; bh=wUtk8S1M1nvzd9m2ldiDjgqDz6EnD4WSisCO2w5y1Ow=;
	h=From:To:Cc:Subject:Date:From;
	b=t3WxXIpXcbRYAdSoPtr45t/9aNMoeYd6VhYbcK46y6YCT2Nm2/B15GhdTK3EFRESC
	 bnzXK63DUDinGTyM6qa7vZEw1rbttsfW/EqyrXQ/DdfR4M/MGDn4uhFmpL0vgOsETs
	 TKf00jM0jJstVbgabD/gJ2TXXsvDDNhd96ZcSqZQ=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	WeiLin.Chang@arm.com,
	Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] KVM: arm64: nv: Fix ICH_ELRSR_EL2 and add MI status selftest
Date: Mon, 28 Dec 2026 02:09:43 +0000
Message-Id: <20261228020945.1175235-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_181007_808456_54EA9A15 
X-CRM114-Status: UNSURE (   7.42  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KVM reports every invalid list register in ICH_ELRSR_EL2, including
LRs with HW=0 and EOI=1. Those LRs still have a pending EOI in
ICH_EISR_EL2. An L1 that picks a free LR from ELRSR before reading
EISR drops that EOI.

ICH_ELRSR_EL2 is set only when State==00 and (HW==1 or EOI==0)
(Arm IHI 0069H.c 12.5.6). ICH_MISR_EL2.U counts LRs with State!=00,
so the empty mask cannot be reused for underflow.

The second patch tests ELRSR, EISR and MISR from EL2.

Changes since v2:
- Iterate over HW=0 (EOI) and HW=1 ([32, 47] and [544, 559] pINTID
  ranges) independently using 0b00..0b11 state literals (Marc).
- Reuse the per-LR encodings for the mixed-state test.
- Cover State=0b11 and HW=1 invalid LRs at the MISR.U boundary.
- Use local_irq_disable() and public vGIC/vCPU setup helpers.

v2: https://lore.kernel.org/r/20261224080832.2582690-1-justin.he@arm.com/
v1: https://lore.kernel.org/r/20261223102653.63935-1-justin.he@arm.com/

Testing:
Same vgic_v3_nested_mi binary on v7.4-rc7 with emulated VHE and NV2:
- Unpatched: ICH_ELRSR_EL2, 0xf != 0xe.
- ELRSR fixed, U still taken from elrsr: ICH_MISR_EL2, 0x1 != 0x3.
- Patched: hello_el2 and vgic_v3_nested_mi pass.

Jia He (2):
  KVM: arm64: nv: Exclude LRs with a pending EOI from ICH_ELRSR_EL2
  KVM: selftests: arm64: Test nested GICv3 ELRSR/EISR/MISR emulation

 arch/arm64/kvm/vgic/vgic-v3-nested.c          |  15 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/arm64/vgic_v3_nested_mi.c   | 251 ++++++++++++++++++
 3 files changed, 264 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.34.1


