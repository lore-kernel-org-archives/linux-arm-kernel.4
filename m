Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BB9606A6AB
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ki47hlru;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Btf80adp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=; b=Ki47hlruIztX5YgG7HZizfBsKJ
	VpWV2HmNEgSPDxtrrm3dOTSbJKxyp7swcq+mQZFSVOJjNwsVUon/9T9ETPCxmFCD9lFRe5QShTY0h
	DMrIBHkPy9yPkUtmtfm0VDqDLCY/o+OmDHHsmokgQUiRgbsOeItU57NmmlVCJ1P8NtVA4CF694h+r
	aRkjExhpt4xPftgxwYNH4M9oJiCG09vlQEZOOkZj1ODrxt5KqSGZ9ilOWCz9aCggtALheLmr1mIYc
	L49Wu8SVUKZudSGJGKJzafdTvKO+lieeR4M5iGkVmhuYhT5O7XevKuKEXDxqO/Xx7n9JpMfAYelKI
	Ep8PyeYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxn-0000000HD51-2vP2;
	Fri, 04 Dec 2026 08:48:19 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxl-0000000HD4M-0eHA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:18 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-492f0a1b685so595250f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374095; x=1796978895; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
        b=Btf80adpiLcii1j9GTAZ15BN5H2OyfFthwgNo2BfANpfAc3nHfx4O3ujcFUakvtXHq
         H4r4n+q+UwENtAp++ywmUNuFRLpQQkToz8lHVZQZjbg3NdLcDPkKbGKxEE7728toaZlg
         Uh2sX6p0yHZzCN2PT12sRPWzsJSGE3ulWz/BPMoq3qf694NXZM7mOnplB4KzY+fTLAO8
         G6cJyN6WLuUMSoTEdp1FwJZGNvcVOissg/Cca+XGVlT/rEAPMiYdM2qRSJqbYvXM+F+b
         IoxVXTmkKEDn6F2kiRcnTvukoFumUYYrembUT+WEzWMeY+zn905TKqMiWfa72Ixt9hz5
         vm8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374095; x=1796978895;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
        b=qPRAfBKkBUemTow+sDxNeendDI1E+39qoy2E2kJVA58LUTS7LRwWKC2CIONPzsMVrr
         iezmsoEYyHzbn9/Ju2/OewXmVfPYs9NDYMqWNtuLG0C6E2A7h11i3t8eiIZT035lyFVM
         NShdTUwruGLR/mjNvnJKGNhlP2NahNtclEuOp1G+CcdED544rTSDG6w24oKyIxqysgvl
         87KNdNqGfu1Ex/zUpq56bQygM4g/jyK/BNPTxLCKsfQaLxRAXgiNPlSvAVTdB4Rd05O+
         zErD5uLcJozzMtsvmPKS78uFyf4VI/VBZcUbIXJUWPEwkiKynD9xzV8SSK2qt+A32ThH
         1bGQ==
X-Forwarded-Encrypted: i=1; AL+hErELalv7tTsoYiTrlCGNBydE4qM359GVcmiSWrAPgUs2XaCgSsbsyQpJpx3HxEyNLDUuNK30boHeYM0npessLcaR@lists.infradead.org
X-Gm-Message-State: APuU4Z/kChKLPGM84dyOxveN1MnOFlEVi8leBE2AfDVVBeAr1TnzE/tZ
	jVStJJWHJ/UWRd0p+NzbExlu7JhvAutYMAC+/HHsCHHO55IKLIGIZKl3GpAknTIdmI0=
X-Gm-Gg: AZFdTZfT+eug45C3NJxyMfAQTr1ncOCweqx7mLnSAm6HYIOBygnHkXS28AkSMmFze5C
	bNhXN5d+mZqjAbw9+OnNlpXI8A8RjdGTeGotiwq3iGEL8jZ1cqE6WFNrlmTFnzZiTJFnUmv6OpZ
	y+DXksCjJ7Cm4lMaAUmO6DF8HeiC8OVVxgkmfN//5IetoQjsTjANKGF4+cajhoAWQ3Dc2JzG73z
	ZmzWNp6iCOETvMofKlOzCWQRJbqiEQiaeGmOT5hLjmYMeRxVOd7v/XKsMeuT03chxezcWvPHHHu
	pR8zLInO6TXwnWqiMZCiBWvTx1CBsOTSJEGv82eiZcz5XSqTgnfCaFPYAvpLl6r7DMEq6OnOnuu
	DSIQMYzfYxThKro9SBcvsZjp9kgOxhTGVkDAa+Zc2FIJb/G983oW4ra8SqyqcMWh6hKI1YYr7MC
	F1To1bY+cnPdidhOFW/my2RGx07aNQ7XSSPjp05qVOdpAPnpYVvDpmh0WK325n8YApxMRgUrm3h
	guFOrAtkwkuzMKmJ6ZbV4cvq3q2fflDP+jGVcvq4g0EvqvD2rtWg4pEf2ORa4KFN5EbxOLuTL/J
	MlyPzkrufa0Ljl1UHQQ=
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4d1dcb0ce87mr2644412f8f.0.1796374094905;
        Fri, 04 Dec 2026 00:48:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm4003744f8f.0.2026.12.04.00.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:14 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v4 0/9] KVM: arm64: Fix kvm_reset_vcpu() and SError
 handling for nested virt
Date: Fri, 04 Dec 2026 11:48:04 +0300
Message-Id: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQqDMBQFryJ/3UCSStVepRRJ4rOmlCj5KoJ49
 ybt1uU85s1OjOjBdC92ilg9+zEkKC8FucGEF4TvEpOW+qa0vIpuXOwHLTaHaU5yu5bC1nUDWfW
 qUYrSc4ro/farPp5/5sW+4eacyoY1DGGjCW7I02k0KXQcX8vrhkSiAAAA
X-Change-ID: 20261203-double_exception_v4-b889e07f1911
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_004817_249781_127BB036 
X-CRM114-Status: GOOD (  12.53  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Our formal proof work at Pereq found a way to trigger a WARN() by
injecting two SErrors.  That single patch evolved into 8 fixes and
a self test.

Changes in v4:
  Remove a pointless comment from patch 3.
  Add Steffen's R-b tag to patches, 3 and 4.
  Fix a Sashiko bug in the selftest.

Changes in v3:
  PATCH 1: KVM: arm64: nv: Use a vcpu request to reprogram the PMU
  This is a new patch.  Sashiko found a sleeping in atomic bug.  Move
  kvm_pmu_nested_transition() to a vCPU request to fix this as Oliver
  Upton suggested.

  PATCH 3: KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
  Do this in kvm_reset_vcpu_core() which is the shared helper with s390
  as Suzuki Poulose suggested.

  PATCH 6: KVM: arm64: nv: Replace a pending SError when injecting a new one
  Improve the commit message as Oliver requested

Changes in v2:
  Added 7 new bug fixes and a selftest.
- Link to v2: https://lore.kernel.org/all/20261125-double_exception-v2-0-224689d8a764@pereq.eu/

Included in v1:
  [PATCH v2 7/8] KVM: arm64: nv: Re-inject a stored SError after the exit is handled
- Link to v1: https://patch.msgid.link/20261123-double_exception-v1-1-cd82b59a232d@pereq.eu

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (9):
      KVM: arm64: nv: Use a vcpu request to reprogram the PMU
      KVM: arm64: Drop an incomplete MMIO access when resetting a vcpu
      KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
      KVM: arm64: Discard a pending SError when resetting a vcpu
      KVM: arm64: nv: Discard nested SError in kvm_reset_vcpu()
      KVM: arm64: nv: Replace a pending SError when injecting a new one
      KVM: arm64: nv: Don't deliver a pending SError to the wrong guest
      KVM: arm64: nv: Re-inject a stored SError after the exit is handled
      KVM: arm64: selftests: Test that a vcpu reset clears the vcpu's state

 arch/arm64/include/asm/kvm_emulate.h           |   8 +
 arch/arm64/include/asm/kvm_host.h              |   1 +
 arch/arm64/kvm/arm.c                           |   4 +
 arch/arm64/kvm/emulate-nested.c                |  18 ++-
 arch/arm64/kvm/inject_fault.c                  |  10 ++
 arch/arm64/kvm/nested.c                        |  16 +-
 arch/arm64/kvm/reset.c                         |   5 +
 tools/testing/selftests/kvm/Makefile.kvm       |   1 +
 tools/testing/selftests/kvm/arm64/vcpu_reset.c | 211 +++++++++++++++++++++++++
 9 files changed, 262 insertions(+), 12 deletions(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261203-double_exception_v4-b889e07f1911

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


