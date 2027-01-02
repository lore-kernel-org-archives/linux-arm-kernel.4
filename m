Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E867B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r2kfZERK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8F4l2ES
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=; b=r2kfZERKL9n0x968bSvl6h7UNh
	CLB+xbjwosoRgAgk6lQFmsZxysGPlT6SVVwZ9T1liQl1nc67DPFh0vWiiAwjbCTv9U/k8tTcEPk1q
	OXqvL+rZLjVZYsUvdkHhG054BTgQyMdyhDwvC6t9h0Rgp9pZCWwR5adp1vGs2uApZ8HDXzW9jZXV1
	sw7Ms1fUpIKqM/QXFoxwm24qmsnBGBX5akJx1PveDNVSpuRaTu8GAO9uJxk4E/fYeqlF3GJVfeIut
	Xxjce/WOtnmpWOPUXvsGL3T4bHnI5qas5mHlx2MvVsXIRNMuNCadNMuWuCtkB9u6WG+bMZ4OzsGg7
	mK5G5U3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtHh-00000002Bt9-1ZYd;
	Sat, 02 Jan 2027 07:12:13 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtHd-00000002Bso-37sO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:12:12 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-49d05d51553so63577605e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873928; x=1799478728; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=;
        b=r8F4l2EStobDgbF80RbZ0OozD1jX9EdT9RWG7PY4/7nnO1WUu84Gu3Efob8ySWu/ZW
         H+iI0y4yrbwAw59SgghmIsTsL1VbWpF8+M8oNLW7Ub0TOWTUEB0xKCIJ77D76BFI/q7p
         hJo07TW2ijuIN/4mmpKAMF+Z65jgcHCd7sSvO9cVbGfBCmnP3biNhyU4WASA45if94n4
         vizw22gEzU4WbhfIgOR9rn1LJH51jJyWMlXV+bEJMHWpso1Mk5V29+EFF5S4VQshvrp7
         W+5R2LP1ZE/axq7Fs9JNWwzmF6teVcZV7Uv+G1jIEo+duF6KEbWXdRv04jWVVHQXXUtP
         S5lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873928; x=1799478728;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aRn10yknUGFwt1eySlMJ2w/N6MwMKWgJZmWTOgcfLGg=;
        b=dF8wQ25QoHxkGOW2SibM1Lvobhw+sX3tC3tq60bFEjWaUcngPneItlqPeA0+N7Bku9
         0oIomaSnkevrU1xQhpxTB3Gk5TkuS30qzmvEyZe1/jopckamxCGuig6qzo1s4CNECUwj
         +v7nj7eX7lHp3MpjSKi3dFq5sAsTVl8I/esH0rl+huRSiP/bQ+C3HEtKSEfbu4l/qBEL
         AL6cg0FRelLSjRB6S9GVg7wvKGGmkcMU2xGuSmHuqkSAnONo4NkoSED4qHljWk1pYKHV
         zB2e3gFA5CEMEbwYNReOe8gQLSPFeel/ChPAvuWqvVEcFBzeG+qACo/u43vr44YVjkpT
         XA9g==
X-Gm-Message-State: AB4q+uEflyHDAMSdZcThucwu875Qz7KwBdwqVq442Xvn/ZhOf3d6kVrk
	nAcaciFeWxxhPqCrAhBSBOaMbLuMw3AwQqQIBY20N1f3QyC/hvbEXVkEPeL35mwUbSM=
X-Gm-Gg: AZFdTZep4hGG1nuyqJr+z9pk9nslsvz3J8clSmmcMJCbSNE6GOyRPV1CbgmxnQdcr1H
	6IwOJhSI3hQHmyB7yJ5ckSvc0IvolCO2cdaX3gGV65f6pYbQXZ6GskWjDW8pxiWUigELqIZBaU0
	X5iQG+8TUlsvyRymUvhkjQKjLfIUvFsjAG7EeY2p+YRxReMN0vzq8ywGzenG4ptic1Ix+LmK/HS
	b3bfk9E/sUL8vfx89bRnWAPcwNW5p5uHgTBwyBZ9TXYDL+VgexBcId+na2dal3x9N9TSe/ca3CY
	IhZhj04sACUexTYqjodLeU7mJrhsWp5wdrN2iW/Medis7J7+Xa3n6MoH3Ce56mkLbvilXeLWtOj
	JUR5wu7kN0yKtvwAFrPQ+gUU5yO/B/eTg8HZ5e+fKN3u5tEtJDlaIrSb4fzOq9Ixi3dImsa82UT
	3rA4YH0L+DjHpeNKZEo9D3J5LAeoRH++XFWLmiffw3GJMB4PAVs1Qf0pFv3irSQnbZ01WgQyHck
	dygiML4qKOazxwrZwID5ymGbZlkSae3i4wzGgpI09wVLtuJfkcMj29fKwvzpxsmfDtLiA72ciPI
	dHiBBJhqXwNJEG+mfyMyVSupQGuNxfaH6pjps0/M9AyvkZOV2hvxk3t8Vqod/0vEIUTVUNKL/s5
	/7y0ecDpllgbLqw==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr484609845e9.31.1798873927263;
        Fri, 01 Jan 2027 23:12:07 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:06 -0800 (PST)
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
Subject: [PATCH v4 0/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Sat,  2 Jan 2027 12:11:54 +0500
Message-ID: <20270102071158.347246-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231209_884735_3A8BDBC3 
X-CRM114-Status: GOOD (  25.88  )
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

Architecture details (trap priorities, register fields and encodings)
were first confirmed with Arm's "The Architecture Speaks" chatbot
(https://support.arm.com/architectures/tools/the-architecture-speaks)
and then reviewed by me against the Arm ARM (DDI 0487 N.a).

The series applies on top of 87b69755cfd3.

Changes since v3:

 - Patch 1: do the conversion in 128 bits so that it cannot wrap, as
   suggested by Marc, instead of special-casing a zero result.
 - Read each timer offset once in timer_set_traps() and
   __timer_enable_traps(), so that the timer and counter trap bits come
   from the same value.
 - Fix the comments and the Kconfig help about what AC04_CPU_14 traps:
   the counter is also trapped with a non-zero offset, as for a broken
   CNTVOFF_EL2.
 - Saturate the value given to the hardware to all ones when adding the
   distance to the counter would wrap, as in the other path.
 - Selftest: also run the far-deadline check in a VM whose counter
   offsets are set to zero with KVM_ARM_SET_COUNTER_OFFSET. The virtual
   offset is not zero by default.
 - Selftest: skip the far-deadline check if CVAL is narrower than 64
   bits, which the architecture permits for a narrower counter.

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

v3: https://lore.kernel.org/kvmarm/20261230091347.346701-1-haseebashraf091@gmail.com/
v2: https://lore.kernel.org/kvmarm/cover.1798440271.git.haseeb.ashraf@siemens.com/
v1: https://lore.kernel.org/kvmarm/cover.1796901286.git.haseeb.ashraf@siemens.com/

Haseeb Ashraf (4):
  KVM: arm64: timer: Don't report an unexpired timer as expired
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Let the host emulate the vtimer registers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |   2 +
 arch/arm64/Kconfig                            |  21 ++++
 arch/arm64/kernel/cpu_errata.c                |  34 ++++++
 arch/arm64/kvm/arch_timer.c                   |  70 ++++++++---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |   9 ++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |   3 +
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |  12 +-
 arch/arm64/kvm/hyp/vhe/switch.c               |   8 +-
 arch/arm64/tools/cpucaps                      |   1 +
 include/kvm/arm_arch_timer.h                  |  62 +++++++++-
 .../kvm/arm64/arch_timer_edge_cases.c         | 114 ++++++++++++++++--
 11 files changed, 302 insertions(+), 34 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0


