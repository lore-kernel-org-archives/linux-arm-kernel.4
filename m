Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD9B606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IbEsn3Jm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hllGHiJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gP7+LxNN3qsYOOcXTRXihwKaclhAGSLEYaR9p8MTeXc=; b=IbEsn3JmgNqcrXjVaTOMNLqn9e
	W+O9MOCHJtukiSzSOg+AEf7RaP0fq4fN4f0pKES5pQd7Tpkk3BgneYu1Q1Z5l4xnt2YFOHeTAEUwk
	tbTm6NrTTTs7umrdlUOqviXqZOZjNKlwECPpBo8hAfXxnx07BmlwUWiCVEDjnf004OX2ZhQw8QEV6
	MfjY6xQ8qJfnOFtsIFCcAQ7xcrEpEaDxFZf7gfSRXLubHZF/3YaGGzWhvXAmqSxqWzk5lxHS689HI
	UsnH4EcCpPpYiZccKtyLYc8X21cOUwV3yQwIF0J3ax3cKVmqLm6co0wCtVNCZ4G4cT+WxLCn02ZpP
	fLtcd+aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeu2-0000000FR4W-2gUp;
	Thu, 10 Dec 2026 14:13:46 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbetx-0000000FR30-12gg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:13:42 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so16763095e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912019; x=1797516819; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gP7+LxNN3qsYOOcXTRXihwKaclhAGSLEYaR9p8MTeXc=;
        b=hllGHiJUjA4sNOQN4ZOOSN7TLZn73T9DOWraqWQEUNX43s2Dy1C0pTE6RhAEQEWmUR
         8t+LdUbR334Yqntme7f2tDHiibxjUTLWgnnuaNJnZFVcj5lyf/u9qVPHZ6A7ypVCMVe3
         cWCG2TiRq9I5Ig+lvKzrl7CxYPGmqdsbT0L3p1RgsB0SFDbqHzGTGU4ByT5XN9vUDKwX
         8p/jVnE/ZH12AZ3W2t/jX0+xLrNaqDhXZCGmqFiqoFZJ5Uo1X6v/fnQn/Rsncx5Truqt
         aWnF9deBblsKWajg6IYCcRzRe/q0jSkSfEgLiW9W0MqtxCQ7Q1a4wRWt+ejd1qUP+VRd
         ZEkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912019; x=1797516819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gP7+LxNN3qsYOOcXTRXihwKaclhAGSLEYaR9p8MTeXc=;
        b=H92CIeECpW5KC6qpb5Sc6maTx0YYS6BS8+kw/+sSaJQUnsuGhiqE1KrjTMVrDXtOV4
         6XIO3ggbWNiEIKXghIk6l52tLrR9xyh4whyCcI5OOV4V8a80u2s/e9eCAwdgWvxUMklU
         rmS1eEJJwq0KEFvftOY4mwwz4Rx93I6W890KKy6hqVFSnBIg4bP4lXlR+OYWJP5W/lLb
         w28SSFGVwDMCOn7YZsd8HhGmUH4GBCDF9WsvCNjyi10JWp5Dh9MJVYdOfAsaowls98la
         ev9oq2IX9Yg4hoH/pEH/uPGU9p2tUDf25c8Xq6ucUFQusw8NKuxp31ZyPvduHjtTtmC6
         FujQ==
X-Forwarded-Encrypted: i=1; AL+hErEqW32YEcntfNsDjtIfmcpZQtS+OrZdIs5VI6UhTjyHwI+4OXxp+mmrnyly4FeYWBNF+BqDtBf758qtderpduCu@lists.infradead.org
X-Gm-Message-State: APuU4Z+teffBFySRAPsyUouIVzTZ5ivRoJFOJRcXqkBvoR0ewgUajfF8
	qtTC6u28JH8vRvXeVmv96RidPsX61F5o/4P6DwqJToX6F0vjXaRZt08zP0Yz1J5bqfE=
X-Gm-Gg: AZFdTZcFkZtx5b2jotOmt1Fo5f8GIs9Tyrg2k4RGYhnJHVFvnwhkR6LX1FwPH8LHWiB
	Kzx/rDqDQPgbnUESMjfO4LlQ9/8tLB6cn7CA1WSBoGRM2f9Globx8gn35M65o2G6LTjG27Zt6AW
	/KLToRkn1uwd0rFWcgyAO82peu23OwVJStuvK63NhS02YhQnGw/FHG78zo71upwgu9yPYXBDX6J
	tMZOl1qWwcBqWvvNm0MPfAb5XCuqonyJPoe9TqYHwA5bpSEQxM2hc2pbz6zB+EE6w0YWaB7KLZt
	JJatrddXm1VlseFdHNPtHi48l848dtWzsjabkdoFngkeGT1ssGkj1vi12ru8wsS3s+NuZkQUjCr
	pIR5YSAJXzw6eabNtLaVLZr/V0jzKgmm8caKZ+xulsMVeIGz8koi8lQXmPR4HYTdOGeJ5GybASr
	cvimsELdLl7P1q3DjQjYq4pKqeDW2M292KH7a4UQevrbWB8+9A28CjD5hgwhHRYI4qAyJQoD4jf
	vVm6EqWUYPy8ZqfZCHo4xgcIpZDwDzPridaZa7Nhrle0N8UNCzElIn+SanMb6tj9kliTEajSbJS
	ghEQcOCRBZo0+l4AdQGJdem39ytAiewt+kD+zzcgjqMyjkJUrDal+CB5FSei1v6JVw2kh9V3VuZ
	MRaY/D/eFAATB/fXslkgABe4d8gSl
X-Received: by 2002:a05:600c:17d5:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bc0ed373ffmr81204545e9.28.1796912018769;
        Thu, 10 Dec 2026 06:13:38 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.15.109])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm26137395e9.3.2026.12.10.06.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:13:38 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/5] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Thu, 10 Dec 2026 19:13:23 +0500
Message-ID: <cover.1796901286.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_061341_349830_8417562C 
X-CRM114-Status: GOOD (  24.24  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

AmpereOne AC04 and AC04_1 r0p0 (Ampere erratum AC04_CPU_14) can invert
the timer condition when the compare value is 2^63 or more counts away
from the counter. A guest that enables its virtual timer with CVAL set
to all ones, which some guests (QNX) do to leave a timer unused, then
gets an interrupt that never goes away. The guest writes the hardware
registers directly, so KVM cannot correct this when it restores the
timer state. Ampere's workaround is for software to keep the programmed
CVAL within 2^63 counts of the counter.

On affected CPUs that have FEAT_ECV, patch 2 makes KVM the only writer
of the hardware timer registers:

 - CNT{P,V}_{CTL,CVAL,TVAL}_EL0 are trapped in all contexts, and the
   guest's CVAL is kept in the vcpu. Guests read back what they wrote;
   ISTATUS is worked out from the guest's CVAL and counter.
 - The hardware is programmed with timer_hw_cval(): the guest's CVAL if
   it is at most 2^63 - 1 counts ahead of the counter, else the counter
   plus 2^63 - 1, and the counter itself for an expired timer.
 - The value is derived again on every vcpu load and trapped access.
   It stays valid for 2^63 - 1 counts, but not across a counter wrap.
   The hardware cannot evaluate such a timer.
 - CNTPOFF_EL2 is not used on affected CPUs.

Without FEAT_ECV the virtual timer registers cannot be trapped. KVM
then prints a warning and the guest timers remain affected.

Patch 1 is needed by a vcpu that blocks with such a deadline: the
cycles to nanoseconds conversion of its background timer overflows for
a deadline like UINT64_MAX. It is a fix on its own. Patch 3 adds KUnit
tests for it and for timer_hw_cval(). Patches 4 and 5 add KVM selftests
for far away deadlines, and for the virtual timer offset and an L2
timer in a guest hypervisor. These test patches (3-5) are optional;
patches 1 and 2 provide the fix and workaround.

Testing

The series is posted against v7.4-rc6. None of the runtime testing
below was done on that base: it used 6.18.29 with commit 49930b1b557c ("KVM: arm64: timers: Compute an offset-applied CVAL from the current count") backported,
which this series relies on. That commit is already in the base.

Build, on the posted base:

 - An arm64 kernel with KVM and the timer KUnit tests was cross-built.
   Both KUnit cases passed under QEMU.

Runtime, on AmpereOne with 6.18.29 and the backport above:

QNX was chosen for correctness testing because it programs CVAL to
all ones, triggering the erratum.

 - A bare-metal L2 test that enables the virtual timer with an all-ones
   CVAL stalled without the workaround. With the 2^63 - 1 limit it
   passed 10/10 runs, using the QNX hypervisor as L1. In the same setup
   an L2 QNX guest passed 20 rounds of sleep, periodic timer and
   timeout tests on each vCPU. The originally reported QNX failures at
   L1 and L2 were also reported resolved. Timer checks passed again on
   an existing two-vCPU L2 QNX guest. A further L2 probe checked all-ones
   and deadlines around 2^63, including reads bracketing the crossing:
   CVAL read back and ISTATUS remained clear.
 - hello_el2 and arch_timer_edge_cases, built from the running
   6.18.29+5 kernel's source package, passed.

Performance

Xen as L1 with Linux Dom0 and DomU as L2 guests was chosen to measure
the workaround's impact on normal Linux workloads, which do not
normally program CVAL to all ones.

The A/B runs below used an earlier revision, believed to limit the
distance to 2^62 counts on both sides; the compiled limit was not
checked. Host: AmpereOne with KVM nested virtualization (VHE+NV2), Xen
as L1, and Linux Dom0 and DomU, both L2 from KVM's point of view. The
workload was a synthetic 1 kHz clock_nanosleep loop, plus idle and
CPU-bound controls. There were three runs per kernel.

 - Median wakeup latency: +8.2 us (+5.7%) in Dom0 and +8.9 us (+7.2%)
   in DomU. The 99th percentile: +5.2% and +6.2%. No wakeup took longer
   than 1 ms.
 - CPU-bound throughput: -0.14% and -0.12%. Idle CPU use was low.
 - VM-wide exits per second, counted in separate instrumented runs,
   rose by 20% to 38% (33,060 to 44,099 per second in the Dom0 1 kHz
   run). The counter covers all vCPUs of the L0 VM, so it is not
   specific to timer accesses or to one guest. An increase is expected
   from the added trapping.

Haseeb Ashraf (5):
  KVM: arm64: timer: Make the cycles to ns conversion overflow safe
  KVM: arm64: timer: Work around AmpereOne AC04_CPU_14
  KVM: arm64: timer: Add KUnit tests for timer helpers
  KVM: selftests: arm64: Test far away timer deadlines
  KVM: selftests: arm64: Test the nested vtimer offset and an L2 timer

 Documentation/arch/arm64/silicon-errata.rst   |   2 +
 arch/arm64/Kconfig                            |  21 +++
 arch/arm64/include/asm/sysreg.h               |   3 +
 arch/arm64/kernel/cpu_errata.c                |  15 ++
 arch/arm64/kvm/Kconfig                        |  12 ++
 arch/arm64/kvm/arch_timer.c                   | 157 +++++++++++++++--
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |   3 +
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |   4 +
 arch/arm64/kvm/hyp/vhe/switch.c               |  11 ++
 arch/arm64/kvm/sys_regs.c                     |   6 +
 arch/arm64/tools/cpucaps                      |   1 +
 include/kvm/arm_arch_timer.h                  |  37 +++-
 .../kvm/arm64/arch_timer_edge_cases.c         |  99 +++++++++++
 tools/testing/selftests/kvm/arm64/hello_el2.c | 160 +++++++++++++++++-
 14 files changed, 513 insertions(+), 18 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0


