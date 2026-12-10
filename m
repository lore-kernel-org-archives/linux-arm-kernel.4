Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE52606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jAAtjtfP;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Itni712W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bmeArr1QhWThBL7QN9Y8ElBcgLXKUD+LhBBZyn7fKEc=; b=jAAtjtfPuxBvD1G3+bj9B+/+oQ
	bUrgXiBt36VizeErAHJLi8F/wwQ+5jCw+eRPH59zwMNVfwP1ngfL7DwkiD+nW1Wn30FOHpHreCR5f
	uMWXBHMoSu1+1aQ2hbweKTwsB/1ovI9n/SP0GeRYIosFpOvTZU3g2+QV4ySRuDHXSTOewUFh1qqiX
	ak1VM0N6Um5JWAOOmk4CcpgVVh2oZFAHX2NMpPrTXZRYM7qHVLWT0gCx1anRFW2l+h+/1xzaSpntR
	JGHVMoXh80KiQ5GWtGsNBInUryd6jEYazuclpOgN110H1D7euUCB1EvNeZF1g/pVdPyJ5JK/oEeQG
	F4NEGbUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZcd-0000000E9gv-46fk;
	Thu, 10 Dec 2026 08:35:28 +0000
Received: from out-223.mta1.migadu.com ([2001:41d0:203:375::df] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZca-0000000E9g9-0qzk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:35:26 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=bwr+vCZYyb12UIsKNW17hmyWbq3RF4Jmm3E+QAsbRnc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891720; v=1; x=1797496520;
 b=Itni712WJ6s36RnQZZtFtJX1Jj8GTmd7Xe+lok5/AFoIoJKMax1Ro9Qn8j2JkzRLbvqUFo6z
 s+egGz6e+vN7F9vvs5uiKWeYwYTWrLzTqODp3tDibDgmQmeoasR6oR3EKD2xvak8cBIaHaKK6+K
 Io/V7jVVYOVVfa24UPw1/Nus=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id aceabb657a3f6c6d;
	Thu, 10 Dec 2026 08:35:18 +0000
X-Mizu-Trace-ID: aceabb657a3f6c6d
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	=?UTF-8?q?=C8=98tefania=20Ion?= <stefion@google.com>,
	Mihai Moldovanu <mmol@google.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/18] KVM: arm64: selftests: Tests for protected VMs
Date: Thu, 10 Dec 2026 08:34:55 +0000
Message-ID: <20261210083513.2257593-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_003524_635661_460BE53B 
X-CRM114-Status: GOOD (  12.38  )
X-Spam-Score: -2.1 (--)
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

Hi folks,

Changes since v2 [1]:
  - Debug cases no longer skip, and SVE cases skip only on a host
    without SVE, now that protected VMs support both [2].
  - Various fixes.
  - Collected Tested-by from Ștefania and Mihai. (thanks!)

This series adds selftests for protected VMs. A test skips on a host
without pKVM, and a case skips where the host doesn't have the feature
it tests, e.g., PtrAuth, SVE or hugetlb pages.

Each group of related features gets its own test, rather than cases in
existing tests such as psci_test, hypercalls or set_id_regs. A
protected guest has its own boot path, has to share the ucall pool
before its first ucall, and gets the opposite result for many of those
tests' checks.

The series is structured as follows:

  01:     external_aborts: an abort injected before a vCPU's first run.
  02-04:  Generic selftest changes: creating a protected VM, the pKVM
          function IDs and the ucall pool's address.
  05-06:  Protected-VM library: boot trampoline and helpers.
  07-17:  The tests.
  18:     MOPS, PIE, POE and FPMR checks in pkvm_id_regs.

Tested on QEMU in protected mode, under hVHE and nVHE.

Based on kvmarm/next (2d3be14a28820), which has the debug and SVE
support [2].

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261109084854.840576-1-fuad.tabba@linux.dev/
[2] https://lore.kernel.org/all/20261125153911.106793-1-fuad.tabba@linux.dev/

Fuad Tabba (17):
  KVM: arm64: selftests: Inject an abort before a vCPU's first run
  KVM: selftests: Allow arm64 tests to create protected VMs
  tools: arm-smccc: Add the pKVM memory sharing function IDs
  KVM: selftests: Record the ucall pool's guest physical address
  KVM: arm64: selftests: Add protected-VM library helpers
  KVM: arm64: selftests: Add pkvm_host_abi host-interface test
  KVM: arm64: selftests: Add pkvm_psci multi-vCPU PSCI test
  KVM: arm64: selftests: Add pkvm_mem_share hypercall test
  KVM: arm64: selftests: Add pkvm_smccc hypercall test
  KVM: arm64: selftests: Add pkvm_id_regs register and trap test
  KVM: arm64: selftests: Add pkvm_vcpu_regs register-state test
  KVM: arm64: selftests: Add pkvm_irq interrupt test
  KVM: arm64: selftests: Add pkvm_isolation host-access test
  KVM: arm64: selftests: Add pkvm_lifecycle teardown test
  KVM: arm64: selftests: Add pkvm_exceptions debug and SError test
  KVM: arm64: selftests: Add pkvm_sve vector-length test
  KVM: arm64: selftests: Check MOPS, PIE, POE and FPMR in a protected VM

Will Deacon (1):
  KVM: arm64: selftests: Add protected-VM boot trampoline

 tools/include/linux/arm-smccc.h               |  22 +
 tools/testing/selftests/kvm/Makefile.kvm      |  13 +
 .../selftests/kvm/arm64/external_aborts.c     |  21 +
 .../selftests/kvm/arm64/pkvm_exceptions.c     | 227 +++++++
 .../selftests/kvm/arm64/pkvm_host_abi.c       | 435 ++++++++++++
 .../selftests/kvm/arm64/pkvm_id_regs.c        | 351 ++++++++++
 tools/testing/selftests/kvm/arm64/pkvm_irq.c  | 257 +++++++
 .../selftests/kvm/arm64/pkvm_isolation.c      | 224 +++++++
 .../selftests/kvm/arm64/pkvm_lifecycle.c      | 107 +++
 .../selftests/kvm/arm64/pkvm_mem_share.c      | 392 +++++++++++
 tools/testing/selftests/kvm/arm64/pkvm_psci.c | 625 ++++++++++++++++++
 .../testing/selftests/kvm/arm64/pkvm_smccc.c  | 116 ++++
 tools/testing/selftests/kvm/arm64/pkvm_sve.c  | 325 +++++++++
 .../selftests/kvm/arm64/pkvm_vcpu_regs.c      | 204 ++++++
 .../selftests/kvm/include/arm64/pkvm.h        |  90 +++
 .../testing/selftests/kvm/include/kvm_util.h  |   1 +
 tools/testing/selftests/kvm/lib/arm64/pkvm.c  | 254 +++++++
 .../selftests/kvm/lib/arm64/pvm-entry.S       |  56 ++
 tools/testing/selftests/kvm/lib/kvm_util.c    |   5 +-
 .../testing/selftests/kvm/lib/ucall_common.c  |   1 +
 20 files changed, 3724 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_exceptions.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_host_abi.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_id_regs.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_irq.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_isolation.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_lifecycle.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_mem_share.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_psci.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_smccc.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_sve.c
 create mode 100644 tools/testing/selftests/kvm/arm64/pkvm_vcpu_regs.c
 create mode 100644 tools/testing/selftests/kvm/include/arm64/pkvm.h
 create mode 100644 tools/testing/selftests/kvm/lib/arm64/pkvm.c
 create mode 100644 tools/testing/selftests/kvm/lib/arm64/pvm-entry.S


base-commit: 2d3be14a288207e28386fccef2d5eae2dde8e082
-- 
2.47.3


