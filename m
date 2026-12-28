Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B86606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LOSv9l0D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRj6eZAo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=; b=LOSv9l0D6czpyp/dMbuusA9zev
	x2MDFwD1lUeLE3nEP9PY1qNM7VbRwf/k9AnUCBlujcmpXm+IKAocmoOy+roWMsBL7XW4yPoRTFjno
	/4p3RS2/vWl4RSihkKv20g1TGnaPIEPUT2cjqnPiRL0hRbkkrDKlp/daFug6cVTYnLf/NRhSGeha3
	/cT0O4MIKCuhSfBw7NySPQ9HLCYOcWTCwN+gR1bbj8Zr3vrk+2EBeVAiBjHotYqF57fNAx641e/N2
	GlKMrhtp00+YBogjXeHlB8x5rhSypcxJ+MKFKYNAAxCSUMdo5wn2Ymtf5rYJ+vJ7hNdQNpZDzUw/l
	8GK6PvOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mY-00000001jLu-2rAW;
	Mon, 28 Dec 2026 07:04:34 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mV-00000001jJc-20z0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:04:33 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso35212165e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441469; x=1799046269; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=;
        b=cRj6eZAooTQXbleKmWlUy7JUAqAAWmAEHIyF5TyQgdluKjSCTFZSpeetmva6nMVq3H
         PhuZhEyrJMOoAUkWSqmwd5DfebaTZlOgGsfp1EA1cPngrR+PuivrnlswZY9kEYA84uQG
         LBF1tsAk3gNC2E0+5WJ/RpsmfvgN8ZJXA4/Myec5ixL1j5REB2DPo5vXjlRY9mV1gOvi
         fre1L8PFpF8Noo7yetK0ZYlAMpYI+hOdE5gq9a1sMugnxtIDVi+YWCOGUo+v4ZADs/ZV
         2udZuHOCk/7dgs2jGCh/n+i9jdZOyn3oyVL5OtxvcyWT3hrnZGIzdMiN1JvWA9T2lXoC
         PGeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441469; x=1799046269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=;
        b=islIjo4tobKgbmqYWDGvuCDrE+tq1K8DxjLm/+AWp+ODXZ8oVHauyeIrMU17o+2z3r
         qgog54TekdLzMb/h1pwTZzwXQEQIn9kkKGb+b3any9dR8Fel2gFU7ssnw0QkSMDDxbbE
         MLGa784cgP4j0j5N1c+MDecm0Wt42X7eIGaTzB8N88IpzdB/iqp5Snmi4/pFNM+R6FS2
         Bji4Vnyz28ac6LOdx4INH3SXFJioYR2rQyjeyreBYmTB811BVvfCEQ2trxYpH+xMA73L
         RDQsISx6uxicnOeqotf5swdkyi+PTJCklEwygd1ujy16fWtRfucT4tRvSY0xqG6c9/Sz
         H9NA==
X-Forwarded-Encrypted: i=1; AL+hErEZ+p2TmXAnKPL5BudHyz4Jez1iRn11P9s6ZNKRNmaY7GtnGfK7nXEgcCnsKUXU4iKHRIsBjbX9v7iIs9XoR8i2@lists.infradead.org
X-Gm-Message-State: AB4q+uHsnslqAhPO6v4DYDUXr2CdILAxgeMwsJqhbgdOndwhOK/GdW37
	Z0uGV09DwInFrbEDoDDKS4ENZEM1W3A/C3BzoaMHsg2mTdP/Z+E8X+sZ
X-Gm-Gg: AZFdTZe53a5Fsb/nTkCYQSWkTsX/8doPC/U/dIkLNF45WJQQ4Wiwun6iTwt/yAQtHdR
	+1EZYnBtaCWww/JeqTqMTRq624evekMWKJFvNBMbjwpsMAsuq96yRpXv2+RSYh1mrOLp3EdNgaU
	E+DEWfhwoznscEvKmlPc/pCuVlyaM1WVyDMSNtpJErC9WgY7/rb0wTDtLpYqHN6DOd8Z2qxlrqw
	wPGQI6G3joURQglTXnkQA7CWLHl+NniyNERVzZM2TFXm88bLxjgc2OIahja/A7KqBd1QABC9f43
	WIaIjR/ZqEASA8JKDt4zVNr96dzkPu3+IoYD3K/BlS78tAxo9P1C7JoKEtuTE6MqtvvLEBqtdYG
	DSkuTFRbNq/xzNEb8U/RluZnIyWoqPPVYdJLiV+EVLxSA800zScND1/1bP2h038zUaINdHhjfZV
	iwVrhJRoRVXlk/FEUzJ1DrpapahJRouH5S4GEsWYjJQvGJxVn/rWO1V2WUgrx8bGLmZJLIEfZNb
	YFVKexh9teHikR1hYWH8pgVT2IJ2WHIyRpvnuyT9fyRp3eVPshTHR+rp1DtsvQ6cMCFLmS4gn8w
	yF2G18LmYrpud3iQT8rPN0aJFeVQraTYYRXlnT0OH9iJZdelYxfZg1S4CUQHci6yyRYrBEgt3XS
	rIN0FhAexsw58dF6VISLFg4fyixuCFfQNDJs=
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr305372915e9.34.1798441469141;
        Sun, 27 Dec 2026 23:04:29 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:28 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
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
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 0/5] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Mon, 28 Dec 2026 12:04:11 +0500
Message-ID: <cover.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230431_573974_416BE7DA 
X-CRM114-Status: GOOD (  18.54  )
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

On affected CPUs with FEAT_ECV, KVM traps the timer-register accesses
and retains the guest's architectural CVAL in vCPU state. It derives
ISTATUS from the guest CVAL and counter, and programs hardware with a
CVAL no more than 2^63 - 1 counts ahead (or the current counter for an
expired timer). The hardware value is recalculated on vCPU load and
timer-register access. If FEAT_ECV is missing, KVM warns and leaves
guest timers affected.

Patch 1 makes the conversion of far-away cycle deadlines to nanoseconds
overflow-safe, including for the background timer used when a vCPU
blocks. Patch 2 adds erratum detection and the workaround for VHE and
nVHE. Patch 3 handles protected guests, whose timer state stays in EL2.
Patches 4 and 5 add KUnit tests for the two helpers and a selftest for
deadlines 2^63 counts ahead.

Testing
=======

The problem was first seen on AmpereOne with QNX as an L1 guest
hypervisor and as an L2 guest: both stalled on a timer interrupt that
never cleared. Both stalls reproduce without this series and are
resolved with it.

Under QEMU TCG, with a test-only CPU property that makes the generic
timers compare signed, as the erratum does, and the AmpereOne MIDR:

 - Without the series, the existing arch_timer_edge_cases test fails in
   VHE and protected mode.
 - With the series, the KUnit tests and the timer selftests pass in the
   default VHE mode and with kvm-arm.mode=nested, nvhe and protected
   (nVHE and hVHE). An out-of-tree test of a protected guest waiting in
   WFI for its virtual timer passes as well.
 - With correct timers (AmpereOne MIDR only, or a stock CPU) the same
   tests pass, and the workaround is enabled only for the AmpereOne
   MIDR.

The QEMU change and the protected-guest test are available on request.

The series is based on Linux 7.4.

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

Haseeb Ashraf (5):
  KVM: arm64: timer: Make the cycles to ns conversion overflow safe
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Handle the protected vtimer in EL2
  KVM: arm64: timer: Add KUnit tests for timer helpers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |   2 +
 arch/arm64/Kconfig                            |  21 +++
 arch/arm64/kernel/cpu_errata.c                |  15 ++
 arch/arm64/kvm/Kconfig                        |  12 ++
 arch/arm64/kvm/arch_timer.c                   | 167 ++++++++++++++++--
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  10 +-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |  62 +++++++
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |   4 +
 arch/arm64/kvm/hyp/vhe/switch.c               |  11 ++
 arch/arm64/tools/cpucaps                      |   1 +
 include/kvm/arm_arch_timer.h                  |  33 +++-
 .../kvm/arm64/arch_timer_edge_cases.c         |  48 +++++
 12 files changed, 368 insertions(+), 18 deletions(-)

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0


