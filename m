Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467A2606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PF3v4eE2;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uMrtSION
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:CC:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5XngbOrJ5tlqk7uKQRJ1XtvsMjqBNUve0BiICKwmC2o=; b=PF3v4eE2go6nQaQLDnvOr4t7kl
	4du1XEFm9nrrdBxQ24ejZqyDnghVOtuUXKz7hVOTHYhtxAT5jM2nkdadXcQtxFBrgu4UgGUFYgQKt
	IOlgxZhnC1rUZHehMWHvTdL2ApsIB9YCg8XqnL3r5DoVtSdNt+KTkfa+xM5nvTD7fjIIP18+m6GGf
	WalhWhMS0g6Uj0q666mZHLlbAyAGDpj9S3RwA3cduKP9Y5Pl1DHQp5mvVAR1D/FAVsq/RTN8GYMlj
	reDNbtMGBnGF5xVElKPt1MpP1hAo2hiLuu8k9cxBUHL4Xcbzow7KAD3xpmpAOeMKoEztPk5TxKRpp
	XCG0OslA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXT9-00000007JXL-3qxL;
	Mon, 21 Dec 2026 07:06:03 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXT5-00000007JWL-39ZE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:06:02 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=5XngbOrJ5tlqk7uKQRJ1XtvsMjqBNUve0BiICKwmC2o=;
	b=uMrtSIONIZDe23n9BaoKYKFcDI1VOCQ0odgeFEhOtf3De/cF09v6L6z2D08PV6ci+PktGmFQw
	T4Btpfx1hoQEycOc0ckUn02AOkvYCyXn+CysJh7KLuzfis6ItOYFk+D4vDymiramQGE6s0xLUic
	subo16HlW0Jny54VaaaqvWs=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jt8Ps2MynzRhR2;
	Mon, 21 Dec 2026 15:04:17 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4F87C202E6;
	Mon, 21 Dec 2026 15:05:53 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 15:05:52 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <shuah@kernel.org>, <maz@kernel.org>,
	<thomas.weissschuh@linutronix.de>, <ebiggers@kernel.org>, <tglx@kernel.org>,
	<kmal@cock.li>, <yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Date: Mon, 21 Dec 2026 15:06:05 +0800
Message-ID: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_230600_322493_6D2799FE 
X-CRM114-Status: UNSURE (   9.73  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Syscall User Dispatch (SUD) redirects syscalls issued outside a
userspace-specified address range to a signal handler.  Returning from a
signal while SUD is active executes the sigreturn syscall from the signal
trampoline, which must not be dispatched; with a locked selector this
recurses infinitely into the handler.

This patch set is rebased on arm64 for-next/entry.

The patch organization is as follows:
- Patch 1 implements arch_syscall_is_vdso_sigreturn() for arm64.
- Patch 2 adds aarch64 support to the SUD selftests.

The SUD support patch is split out from the generic entry series [1].

Testing
=======

- sud_test in a Firecracker microVM (KVM, pinned vCPUs): 7/7 tests pass
  at 2, 4 and 8 vCPUs (3 runs each).
- sud_benchmark on the same setup (median of 3): interception overhead
  is +19ns (~5.6%) at 2, 4 and 8 vCPUs, e.g. 332ns -> 351ns at 2 vCPUs.
- gVisor systrap getpid benchmark (1M calls, pinned): SUD saves 5.3%,
  4.4% and 3.0% at 2, 4 and 8 vCPUs compared to no-SUD.

[1]: https://lore.kernel.org/all/20260721081858.1169276-16-ruanjinjie@huawei.com/

Jinjie Ruan (1):
  arm64: Add support for Syscall User Dispatch

kemal (1):
  selftests: sud_test: Support aarch64

 arch/arm64/Kconfig                               |  1 +
 arch/arm64/include/asm/elf.h                     |  1 +
 arch/arm64/kernel/vdso.c                         | 16 ++++++++++++++++
 arch/arm64/kernel/vdso/sigreturn.S               |  1 +
 arch/arm64/kernel/vdso/vdso.lds.S                |  1 +
 .../syscall_user_dispatch/sud_benchmark.c        |  2 +-
 .../selftests/syscall_user_dispatch/sud_test.c   |  4 ++++
 7 files changed, 25 insertions(+), 1 deletion(-)

-- 
2.34.1


