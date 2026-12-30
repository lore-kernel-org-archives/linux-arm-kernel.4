Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C891606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oOvULVqg;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PwruzxdP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:References:
	Content-Type:Content-Transfer-Encoding:Date:Message-ID:CC:To:From:Subject:
	Mime-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=qE2cHVWpRhUxOlG/71mdVY0RCY9IH45nh/4wCf8Tptk=; b=oOvULVqgNGNxhDyC0twcbwvu3p
	/HWDRWeMkc8FOzNR+BxA+Pso+THkIoTTAoXKMhkeongiWxz3Lie+iLn40tAJHthtxHURPIe7NpJos
	04gX4v+qTE5LBC15Nh1C2xrUtBI31LnZxYDP1rTCQhdk++xbU0yBSemWR55CU2k5hakgUTqdOCV5z
	NF1YIma8lk+PQNNY7VhuOwacxgoMeuFLYsVx9wjC7UbHu9j73AiFxlP64RzAnxi/h/VbUbiSKV/Bx
	ASF6dvng0JzxT0B7oHD5huMzycBF3N/tVwJ/4MR/aoJwhow6UzzKuWm3pV8icSov1eDOP3wL0ekit
	aGNNzUrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipTF-00000005HPP-12bE;
	Wed, 30 Dec 2026 08:55:45 +0000
Received: from mailout2.samsung.com ([203.254.224.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipTA-00000005HOy-0wTH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:55:43 +0000
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261230085534epoutp02a5083e8f1ef18f50a88d6bcbd33e2358~1-DXXQrCq2893228932epoutp02U
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:55:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261230085534epoutp02a5083e8f1ef18f50a88d6bcbd33e2358~1-DXXQrCq2893228932epoutp02U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798620934;
	bh=qE2cHVWpRhUxOlG/71mdVY0RCY9IH45nh/4wCf8Tptk=;
	h=Subject:Reply-To:From:To:CC:Date:References:From;
	b=PwruzxdPz/mG274fhJsbRDlVgjIO/Bz0rRTF5oiXUgpVeuIa+X1nRP1s9WHO0BVmn
	 onIaSEoT/qLtuO0lnCbZFYzbCUT5mtLY4qje2t1/Pi+5n/tEJt6Ea1PG/4EIcOpUep
	 KUceFWnMxD40kvs/D5dDVIwAPC+0AwTh9zBHIvd4=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas1p3.samsung.com (KnoxPortal) with ESMTPS id
	20261230085533epcas1p385f47b557d4b3535aad871ef965669ad~1-DWz4RGL3145831458epcas1p3_;
	Wed, 30 Dec 2026 08:55:33 +0000 (GMT)
Received: from epcas1p1.samsung.com (unknown [182.195.38.207]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jzkS52Y4rz3hhT9; Wed, 30 Dec
	2026 08:55:33 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Subject: [PATCH RFC 0/3] KVM: arm64: Speed up the hVHE CPU_ON/CPU_SUSPEND
 entry path
From: =?UTF-8?B?7LCo64+Z7ZiE?= <dhyun.cha@samsung.com>
To: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "maz@kernel.org"
	<maz@kernel.org>, "oupton@kernel.org" <oupton@kernel.org>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "catalin.marinas@arm.com"
	<catalin.marinas@arm.com>, "will@kernel.org" <will@kernel.org>,
	"mark.rutland@arm.com" <mark.rutland@arm.com>, "fuad.tabba@linux.dev"
	<fuad.tabba@linux.dev>, "joey.gouly@arm.com" <joey.gouly@arm.com>,
	"seiden@linux.ibm.com" <seiden@linux.ibm.com>, "suzuki.poulose@arm.com"
	<suzuki.poulose@arm.com>, "yuzenghui@huawei.com" <yuzenghui@huawei.com>,
	"qperret@google.com" <qperret@google.com>, =?UTF-8?B?7LCo64+Z7ZiE?=
	<dhyun.cha@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
Date: Wed, 30 Dec 2026 17:55:32 +0900
X-CMS-MailID: 20261230085532epcms1p2dca588f65dfbb082cfc662187a816715
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261230085532epcms1p2dca588f65dfbb082cfc662187a816715
References: <CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_005540_933049_E555C9A6 
X-CRM114-Status: GOOD (  21.39  )
X-Spam-Score: -3.7 (---)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: dhyun.cha@samsung.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a CPU enters pKVM through CPU_ON or through a deep CPU_SUSPEND, EL2 starts
with the MMU and the caches off, as PSCI requires. On a hVHE system the entry
path then runs __kvm_init_el2_state() twice in that state: once with
HCR_EL2.E2H clear, and once more as a "replay" in ___kvm_hyp_init() after the
E2H bit has been written. Each run is a long sequence of system register
accesses executed one instruction at a time from DRAM.

This RFC has three small changes, mainly for the hVHE case:

 1. Use the E2H bit of the init params to tell hVHE from nVHE, set E2H before
    the first run and skip the replay, so that __kvm_init_el2_state() runs
    once. nVHE keeps the existing sequence.
 2. Turn the MMU and the caches on first and run __kvm_init_el2_state() from
    the hyp mapping, with VTTBR_EL2 saved and restored around it since
    init_el2_state resets it.
 3. Enable the EL2 I-cache at the start of the entry path, as it does not
    depend on the MMU.

Results: on an arm64 SoC running an Android based kernel, fewer instructions
are executed in the NS-EL2 part of a CPU_SUSPEND wakeup with these changes,
and that part takes less time.

Open questions:
 - Is it safe to rely on the I-cache holding no stale lines at this point, or
   should an IC IALLU precede enabling it?
 - Is it acceptable to rely on the E2H bit of kvm_nvhe_init_params->hcr_el2
   to decide hVHE here?
 - Running init_el2_state with the MMU on changes the order of the entry
   path. Is there anything in init_el2_state that must run with the MMU off?

Testing: built arm64 defconfig with clang and booted on QEMU (virt,
virtualization=on, gic-version=3, -cpu max, 4 CPUs) as protected hVHE and as
protected nVHE. In both modes, 20 rounds of offlining and onlining CPU1-3
passed, which takes the CPU_ON entry path. QEMU does not model the caches, so
this says nothing about the cache related safety of patches 2 and 3. The
power-down CPU_SUSPEND resume path was not exercised on this tree, as QEMU's
PSCI does not power the CPU down.

Variants of these changes for an Android 7.3 based kernel were also run on real
arm64 hardware, where the system booted and suspend/resume worked. They differ
from this series: patch 1 there assumes hVHE instead of checking the init
params, and patch 2 also preserves Android specific register state.
The series is based on v7.4-rc5.

Donghyun Cha (3):
  KVM: arm64: Skip the hVHE replay on CPU_ON and CPU_SUSPEND entry
  KVM: arm64: Run __kvm_init_el2_state() with the MMU on on hVHE CPU
    entry
  KVM: arm64: Enable the EL2 I-cache early on CPU entry

 arch/arm64/include/asm/el2_setup.h |  8 ++++
 arch/arm64/kvm/hyp/nvhe/hyp-init.S | 75 +++++++++++++++++++++++++++++-
 2 files changed, 81 insertions(+), 2 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.34.1


