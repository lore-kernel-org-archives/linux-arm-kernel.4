Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB098606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J7ZRI4Ic;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBVqn4sa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=; b=J7ZRI4IcIrckQzbjkHB3MFhHZ6
	M0ZAqb+2f/QiBPB4/HX06NoTnBL6/y+cN7XJC62yA2r0hRyLrt1G8adiWqPXpWKftZetAhh7scUp6
	NA7x88zfitUjLTgQZvF6EAJ9GLGgIipj3lrdZwLGipcRheFIIM6R+Ft15C1Z8gMZyvcody7SBr55g
	4J9qL2kzxhtsnlG/0X/ctUHfwNAoE33MoKN+uovSyC4lkienp9GEnxQUD7Kce1tkPHH81gK76ms1t
	yEWspnKrv2KeRQ2URv5NTrT4kgVwA8GB2QHwhtFd1PMCRyA4Q5aje6Jx9OHlguOlijfMBvXwnx6ra
	bjKTb4Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipkv-00000005Jyb-0SZk;
	Wed, 30 Dec 2026 09:14:01 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipks-00000005JyA-0owA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:13:59 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so63378435e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622036; x=1799226836; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=;
        b=sBVqn4samVnYD8ICy+ZizRrTmoihy5rmMeyBFDvx5fkbWshalC7Aog/SYqD4j43Rup
         bw8vAf+RB7jKa4n7LlmpVXAU86BkOQmjRBkeVJtSbmnO8TFZLpMFSKxoahlBixS9BhB4
         m2kEGEMsJX9361KhX5HOn1Wrlh0ucA90uwaZuTsnRVQXYtliv3Q4/EMIhw/kXT3RLrnW
         EQq4MsslBwmr5vf/gumwHU3818iTXUKmfgiDB+KNItjnoPW3VNRPt1wyCYQQYPnUdc5E
         EjKJof1gB6XCkKmeBXrw1QAuLq8ZjqKbtYz2s3TOJ08F0LYiU0CK2kthMkIZRyjnnnON
         Tt1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622036; x=1799226836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=;
        b=tQ0TrkQWReoQ2dq8hSjq96AAzgsQi1YBY9hF/IYRcBezX/A/of6Dpe90z0CtQ5GRFk
         9udAAQHptNe9k70spxCBtRa6R9Ig6t5ZgxWmGMC9oFaRouVvhZ+7ekzhb77A9HCjVeu9
         4uPaJpastG0jdSIkfTxB0AZGeI1DEqTfBIqzvIx04XcgLPhY7mjgifzpMaQETZC+sLrN
         9yDjA2xZ0lnb0U7mKZ/TbHAZ3aaE3gI/zdAAHocBeFTLjC4GUCeysTV2lfv4bJNQJ7LL
         M8+zgrjzMuYcwmaraYVBbrZM54Zc8orhYmZUtrxPjNBKn3NUOYetXDlf8ziq50R8LJY/
         LUYw==
X-Gm-Message-State: AB4q+uFU9gsXdmcbi9x+wUlHbs/AQ8pCZN2i7YdkuWPw9DnnORfIl6ww
	9Bl+phI+Fu5XpdSh46ZRjpHOif9fX/hFMPe4lpzZLyBgP1Vd2eMxEqwwe57MeyiXuF9nCA==
X-Gm-Gg: AZFdTZcCAoZsv6RZtUU3UM3+kG8IgzCKv9MosaRA+FcskBtEYPZMKiaIYASMH1LuFxp
	+UQRd2ga1k9RUwgVf2ZCz6Co9mWPP/hmKh/ekULXOCgHew0TesRLgYpcaZi0w5UMyA1lmCPuPF5
	WJ2jgm67sejt9xSD/28NdoNeT5+WhPYldShCA3VFQkMDgamYdhVUCvrS4/DveLhzN9gf2z1KGWL
	jFI7qgtJjiNBJ6hH9YbHzkbbzulwIUahfg78IE40re7l0Z7bRq/UNkY8j1YR9gGft9wtI9x0Ov/
	kzVoI/R8dRqdHmVtxhPDXQVuHiAOeOxruR/kafs4nnuXGYORPfD98OZu4XebE8lh0WY/uW58Lpq
	+snUW9ziuForsVWs64ZKSZxZHdhi2nWj/LZITlV1uwvyazuCXUgQd/jq1nrq4qpnsLeNK4XAI03
	A9cu771UsfewWhjIVCm/LJaBAGO6xY9jqvsA4mCuR5xdt7XQWVhGP2xTBJUFLp9wZY8Sxm3W40w
	hvEGv9hh7/Znta/tlhbDlfVflEMAzxsC7XWWCTPww+V1G9iPxLPC5XKmKlMhIuYljfqcZxtZRlx
	6PIEURZZXQ9b5vxKXUQ0S2WbRloGBwwnE74WNd9GeTAusi9zs1eZii5WLbJS2lobXgFNtU9+T0Y
	wv9050PbM8oXEWA==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr121370125e9.11.1798622035897;
        Wed, 30 Dec 2026 01:13:55 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:13:55 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 0/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Wed, 30 Dec 2026 14:13:43 +0500
Message-ID: <20261230091347.346701-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_011358_266953_46DBCCD9 
X-CRM114-Status: GOOD (  20.51  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

AmpereOne AC04 and AC04_1 r0p0 are affected by erratum AC04_CPU_14:
when a timer compare value is at least 2^63 counts away from the
counter, the timer condition can be inverted. An enabled virtual timer
with CVAL set to all ones can therefore assert ISTATUS and deliver an
interrupt that does not clear, which can leave the guest stalled. Such
a CVAL is a valid deadline that any guest may program, and the
architecture requires that the timer does not fire before it.

KVM already emulates the timers for a broken CNTVOFF_EL2 and for a
missing CNTPOFF_EL2: the registers trap, the vCPU holds the guest's
CVAL, and the hardware gets a value derived from it. Patch 2 forces
that emulation on the affected CPUs, with a zero offset too and for any
host mode, and adds the only new logic: a limit on the distance between
the CVAL given to the hardware and the counter, in timer_apply_offset().
As for the broken CNTVOFF_EL2, a guest hypervisor leaves the erratum to
L0.

Patch 1 is a separate fix: kvm_counter_compute_delta() can return 0,
which means expired, for a timer that is far from its deadline, and the
workaround relies on it for every trapped CTL read. Patch 3 lets the
host emulate the virtual timer registers of protected guests, as it
does for the physical timer. Patch 4 adds a selftest for deadlines 2^63
counts ahead.

Testing
=======

The problem was first seen on AmpereOne with QNX as an L1 guest
hypervisor and as an L2 guest: both stalled on a timer interrupt that
never cleared. Both stalls reproduce without this series and are
resolved with it.

Under QEMU TCG, with a test-only CPU property that makes the generic
timers compare signed, as the erratum does, and the AmpereOne MIDR (TCG
checks the behaviour, not the timing or the performance):

 - Without the series, the existing arch_timer_edge_cases test fails in
   VHE and protected nVHE mode, and the plain and protected WFI tests
   reproduce the all-ones deadline failure.
 - With the series, arch_timer, arch_timer_edge_cases (including the new
   far-deadline check) and the WFI tests pass in VHE, nested (VHE+NV2),
   nVHE, protected nVHE and protected hVHE. hello_el2 passes in nested
   mode, and both protected modes pass the protected WFI test.
 - With correct timers, the same tests pass in VHE and protected nVHE,
   with the AmpereOne MIDR (workaround active) and with a stock CPU
   (workaround inactive).

The QEMU change and the protected-guest WFI test are available on
request.

The series applies on top of 87b69755cfd3.

Changes since v2:

 - Reuse the broken CNTVOFF_EL2 and missing CNTPOFF_EL2 emulation as it
   is, forced on the affected CPUs and also with a zero offset, instead
   of a separate code path. This is one patch, and has no host mode
   restriction (nVHE is covered too). The counter is trapped with an
   offset only, as before.
 - Drop the handling of missing FEAT_ECV: these CPUs always have it.
 - Do not apply the workaround in a guest hypervisor: only match CPUs
   that implement both FEAT_VHE and FEAT_E2H0, so that L0 alone handles
   the erratum.
 - pKVM: do not emulate the registers in EL2, let the host do it as for
   the physical timer. With the erratum, EL2 no longer writes its own
   copy of the vtimer state back to the hardware.
 - Drop the KUnit test and use counter values valid for any counter
   width in the selftest.
 - Replace the patch that made the cycles to ns conversion overflow safe
   with a smaller one: do not return 0 when the conversion wraps for a
   far away deadline.

Changes since v1:

 - Add a Fixes tag to the cycle-to-nanosecond conversion fix.
 - Remove the AArch32 virtual timer register additions and correct the
   hardware CVAL translation when the CNTVOFF workaround is active.
 - Handle the virtual timer accesses of protected guests in EL2 rather
   than forwarding them to the host, in a separate patch.
 - Require KUNIT=y and make the KUnit tests table-driven boundary
   checks.
 - Replace the far-deadline and nested selftests with one short check
   in arch_timer_edge_cases that does not wait.
 - Update the testing results.

v2: https://lore.kernel.org/kvmarm/cover.1798440271.git.haseeb.ashraf@siemens.com/
v1: https://lore.kernel.org/kvmarm/cover.1796901286.git.haseeb.ashraf@siemens.com/

Haseeb Ashraf (4):
  KVM: arm64: timer: Don't report an unexpired timer as expired
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Let the host emulate the vtimer registers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |  2 +
 arch/arm64/Kconfig                            | 20 +++++++
 arch/arm64/kernel/cpu_errata.c                | 34 +++++++++++
 arch/arm64/kvm/arch_timer.c                   | 51 +++++++++++++---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  9 +++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |  3 +
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |  7 ++-
 arch/arm64/kvm/hyp/vhe/switch.c               |  8 ++-
 arch/arm64/tools/cpucaps                      |  1 +
 include/kvm/arm_arch_timer.h                  | 58 ++++++++++++++++++-
 .../kvm/arm64/arch_timer_edge_cases.c         | 58 +++++++++++++++++++
 11 files changed, 235 insertions(+), 16 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0


