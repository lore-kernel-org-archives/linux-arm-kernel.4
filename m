Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6D6606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mKziX/Vr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKOWZ8zc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rQpc4EFpLCX+6KR3RuqKif7mrGN2brJaDUCyxljoohs=; b=mKziX/VreQ/e4sp4qGhbx22c3W
	LWNa7rThDwmb77Ieeb0wt0ua4FCGP9yWH07+GK58c3eqKCxWfq3vPYXwBNFWccklTt+WgjWUTxk2W
	JGa6tkfSvwzmxEyLSO9C2twme53+shZmJr7ECl8iAcg1uzGbxar/PDnGAvtEDEmlvS1CIslMP66ML
	rZcyjx9rt6xos0V9y1TF44eApBZbeSbrIXKS5yflvgNJT+y4eUxG5ByrNKf8icEt8QmZIJSdbCcT3
	zxWdVjx1QMZYYOh6gEgMMdqcrU/PCXXfecmeLompiuQLC3wtXDzwKAZNzifj4Ttn7zExv6JX4gPdg
	vyrgvXtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfXR-0000000FbZf-07BS;
	Thu, 10 Dec 2026 14:54:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfXQ-0000000FbZP-1IWb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:54:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 84B9E62CE1;
	Thu, 10 Dec 2026 14:54:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769AB1F00936;
	Thu, 10 Dec 2026 14:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914467;
	bh=rQpc4EFpLCX+6KR3RuqKif7mrGN2brJaDUCyxljoohs=;
	h=From:To:Cc:Subject:Date;
	b=LKOWZ8zcjO6hyEJr7TY5UKhWnkf9CvGssqpl0D9ziNCYZVsGFWiJ2VVl/KivUqVEJ
	 pYXtzi9J4mV+A3Wr6A+TCIrUZahqFiv5FgJvCZBr+awMz45ZyGZPeKpnTZmh7w+JQY
	 4uy1Yi6bYh0/4FrzT7cOcUHCEyZe8QLgXnh7GNvUJsuUhhBs8IJyOhscM2OU4si2Bm
	 wWchTdGL0lzCV9HlCj6tvGa0e/L1KKGJ9Y+OHwwlSNkqg4wNmIiYSNALAvLiXskQMg
	 uqffypbxcI2y3QB0ALMVQgrD8yO66vod27O6Mfiwefomnnzpb2t9SlhBh8H14D4nkY
	 6rkA/eOe/c49g==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>,
	rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] arm64: st64bv0 support in iommu-sva
Date: Thu, 10 Dec 2026 15:54:02 +0100
Message-ID: <20261210145406.2786343-1-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arnd Bergmann <arnd@arndb.de>

This is an updated set of patches to enable ls64_accdata with the
st64bv0 instruction in Linux, based on additional review from
Catalin and more sashiko-bot replies.

There is still an open question on whether the signal delivery
should include the esr value as the status for all SIGILL and
SIGBUS traps, as far as I can tell this was left out intentionally
from the other ones

Changes since v3:

 - Change HWCAP again: only report ls64accdata if both kernel
   and hardware support it, make this consistent with signal
   delivery.
 - fix NULL pointer dereference when racing process exit
   against __switch_to
 - Only save/restore the host ACCDATA_EL1 in KVM if the guest is
   able to access the register
 - clarify various code comments

https://lore.kernel.org/all/20261203095703.655796-1-arnd@kernel.org/

Changes since v2:

 - split out kvm context save/restore change
 - turn off fine grained traps for ACCDATA_EL1
 - fix thread switch by moving ACCDATA_EL1 access to __switch_to
 - report invalid access consistently as SIGBUS when
   ls64_accdata is supported by CPU

https://lore.kernel.org/all/20261126155339.1349218-1-arnd@kernel.org/

Changes since v1:

 - fix SCTLR_USER_MASK and reset feature on fork/exec
 - add a testcase for the HWCAP
 - fix compilation with old assembler version
 - enable HCRX_EL2_EnAS0 when booting in EL2
 - restore ACCDATA_EL1 in cpu_resume
 - context-switch host ACCDATA when entering KVM guest

https://lore.kernel.org/all/20261117222224.1465328-1-arnd@kernel.org/

     Arnd

Arnd Bergmann (4):
  arm64: kvm: save and restore ACCDATA_EL1 if used by host
  arm64: dynamically enable st64bv0 for SVA
  arm64: add HWCAP3_LS64_ACCDATA
  kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA

 Documentation/arch/arm64/booting.rst       |  6 ++
 Documentation/arch/arm64/elf_hwcaps.rst    |  9 +++
 arch/arm64/Kconfig                         | 13 +++++
 arch/arm64/include/asm/cpufeature.h        |  6 ++
 arch/arm64/include/asm/el2_setup.h         | 12 ++++
 arch/arm64/include/asm/exception.h         |  1 +
 arch/arm64/include/asm/mmu_context.h       | 14 +++++
 arch/arm64/include/asm/processor.h         |  2 +-
 arch/arm64/include/asm/sysreg.h            |  2 -
 arch/arm64/include/uapi/asm/hwcap.h        |  1 +
 arch/arm64/kernel/cpufeature.c             |  1 +
 arch/arm64/kernel/cpuinfo.c                |  1 +
 arch/arm64/kernel/entry-common.c           | 11 ++++
 arch/arm64/kernel/process.c                | 42 ++++++++++++++
 arch/arm64/kernel/signal.c                 | 10 +++-
 arch/arm64/kernel/suspend.c                | 18 ++++++
 arch/arm64/kernel/traps.c                  | 64 ++++++++++++++++++++++
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h |  9 ++-
 arch/arm64/tools/sysreg                    |  5 ++
 tools/testing/selftests/arm64/abi/hwcap.c  | 54 ++++++++++++++++++
 20 files changed, 274 insertions(+), 7 deletions(-)

-- 
2.53.0

Cc: apais@microsoft.com
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>
Cc: hargar@linux.microsoft.com
Cc: Joey Gouly <joey.gouly@arm.com>
Cc: Marc Zyngier <maz@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Navneet Singh <navneetsingh@microsoft.com>
Cc: Oliver Upton <oupton@kernel.org>
Cc: rlmenge@gmail.com
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Yicong Yang <yangyicong@hisilicon.com>
Cc: Zenghui Yu <yuzenghui@huawei.com>
Cc: Zhou Wang <wangzhou1@hisilicon.com>
Cc: kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org

