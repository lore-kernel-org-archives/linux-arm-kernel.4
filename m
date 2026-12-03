Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8466A606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kHUQj36h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q01vjFCB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ypJZoOu8wLlZ+rpWzs0vN1erMiXaYKsPQJN/kY2HRH4=; b=kHUQj36hLxpgXmuNyy0AAtPCM+
	YuLMvt+Q41zbgkOlp3w8tCi4EO45IuazTVrkNaJARFlMKVcjjjXDA2DGAsvTtb4omLqSzeo3JzIxv
	Z8eRqMqOaUVUlNa/srw5DBxTTc7p5Y03M4KFfYi8up+5muKlaIJML5h6NCSYK3nF58VP+ZW2f1fdz
	Qqj+cAOSzhAxwqHDr8KdsoIMmycXzoX/A2I0eYfpmj87oQcUTMUOlfei+s9HC1frub95jMcRo2q5g
	bt62mq+3FzVQXhDYUsn0PcT+3+KG9GF6uhWjNmxAx71hePEDDldSUylo5w+Jws8iderDB2JQPD2WF
	ZnzzwF5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Z4-0000000E55u-38dN;
	Thu, 03 Dec 2026 09:57:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Z1-0000000E54D-3Yu5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:57:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D53046260A;
	Thu,  3 Dec 2026 09:57:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA0251F00893;
	Thu,  3 Dec 2026 09:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291838;
	bh=ypJZoOu8wLlZ+rpWzs0vN1erMiXaYKsPQJN/kY2HRH4=;
	h=From:To:Cc:Subject:Date;
	b=Q01vjFCBm038CV1CGceu4sytRs5qrUe5nWWaEtV27t3MVC6qKJOEKiz4lkFbLCg2Q
	 2xKaUULPVM54eMt2WFEINpxnWK9bwO7Wrb1OurD2N/rM5o0tJbecAjtf6V8WXkTl1p
	 S8sWpJKg6GAII/+p+13UO+RzVreKjduEG/CO5UIiGEtHzuB+yPLnF1HhB6AFgwIVQu
	 Wy/mEUoxROWidI0Rm3MZ0Q6sOC09Xkkdjn/LfahXEhTqu7YvEgRiEKWmj7ZaiwIYKc
	 cLfkmJeHmQCXCtjNYJvmS3msHgVj74/0YaLaefkqLMVqpenoQ0yUUyhZ0vqCR4j/VH
	 Sc8uXEAYv7rFg==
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
	Sven Schnelle <sven@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] st64bv0 support in iommu-sva
Date: Thu,  3 Dec 2026 10:56:59 +0100
Message-ID: <20261203095703.655796-1-arnd@kernel.org>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arnd Bergmann <arnd@arndb.de>

This is an updated set of patches to enable ls64_accdata with the
st64bv0 instruction in Linux, based on additional review from
Catalin and remaining sashiko-bot replies.

The only remaining issue I'm aware of is the error code reported
by the signal handler. I used a hardcoded '0' here instead of
reporting reporting the esr value, which is consistent with
most other trap handlers. If we determine that reporting esr
is both safe to do here and desired, a follow-up patch can
change this for all the traps that have the same behavior.

Changes since v2:

 - split out kvm context save/restore change
 - turn off fine grained traps for ACCDATA_EL1
 - fix thread switch by moving ACCDATA_EL1 access to __switch_to
 - report invalid access consistently as SIGBUS when
   ls64_accdata is supported by CPU

Changes since v1:

 - fix SCTLR_USER_MASK and reset feature on fork/exec
 - add a testcase for the HWCAP
 - fix compilation with old assembler version
 - enable HCRX_EL2_EnAS0 when booting in EL2
 - restore ACCDATA_EL1 in cpu_resume
 - context-switch host ACCDATA when entering KVM guest

     Arnd


Arnd Bergmann (4):
  arm64: kvm: save and restore ACCDATA_EL1 if used by host
  arm64: dynamically enable st64bv0 for SVA
  arm64: add HWCAP3_LS64_ACCDATA
  kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA

 Documentation/arch/arm64/elf_hwcaps.rst    | 11 ++++
 arch/arm64/Kconfig                         | 13 +++++
 arch/arm64/include/asm/cpufeature.h        |  5 ++
 arch/arm64/include/asm/el2_setup.h         | 12 +++++
 arch/arm64/include/asm/exception.h         |  1 +
 arch/arm64/include/asm/processor.h         |  2 +-
 arch/arm64/include/asm/sysreg.h            |  2 -
 arch/arm64/include/uapi/asm/hwcap.h        |  1 +
 arch/arm64/kernel/cpufeature.c             |  1 +
 arch/arm64/kernel/cpuinfo.c                |  1 +
 arch/arm64/kernel/entry-common.c           | 11 ++++
 arch/arm64/kernel/process.c                | 42 +++++++++++++++
 arch/arm64/kernel/suspend.c                | 19 +++++++
 arch/arm64/kernel/traps.c                  | 63 ++++++++++++++++++++++
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h |  8 ++-
 arch/arm64/tools/sysreg                    |  5 ++
 tools/testing/selftests/arm64/abi/hwcap.c  | 50 +++++++++++++++++
 17 files changed, 242 insertions(+), 5 deletions(-)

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
Cc: Sven Schnelle <sven@linux.ibm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Yicong Yang <yangyicong@hisilicon.com>
Cc: Zenghui Yu <yuzenghui@huawei.com>
Cc: Zhou Wang <wangzhou1@hisilicon.com>
Cc: kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org


