Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D041E606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P5TBX4hw;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=TzgRqSFu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=; b=P5TBX4hw9tRN6S9t+8Skvr268B
	BQxb29ltDzqvqHw/D14JUxewJ62f32e8c/BJiz7PfQqhK9RNTo6ZiGs2ci1h0hT6csrM2UadnYKer
	L2YJE5bYKQzad4ByKms37Y2T5+cyC7kzhJb1/h5UeA/RBl0XRXC/WQjl+czn/nqplIFUPStUqhnpl
	whcTF+3rh3CAQytnQrckZ6uWGjVdu6xbchFrq8KUN+RezlnBTS6eBrdTueNsJnmnTc7e7Y6dhCgKs
	BEdWaOwS2g+KyZhl9Rhi2ui9UbER9jRiEjjl/vCDfee3ivYmB3hIcG8Mp6QqsS3730RqyunKKRYk6
	yhewhw1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3l-00000003onu-0iBw;
	Mon, 30 Nov 2026 08:48:29 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3i-00000003on4-2KAt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:48:28 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5209736f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028504; x=1796633304; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
        b=TzgRqSFuyV9o9lfu4dWCIlafGVQmvPY+vJJGyGhqj0lWse6xCi2U81kIyFeaBsiUVG
         Ka3wLU1wVzWQ61oAK/X/TxNs/K7ftsX/KobTuebesFi2t7T77koKXDUuoXd6Gfo96RAB
         Nra3W64dpdax8YT9a52pvdA6s9kjbfGZMtV9yI5rMvgyBMLOlx4Q8FMNKhSlBjVfXB6u
         RfJRyv6q3hEWtNyWo/pvI5DDK9XjxQoxGP0FyFO7Cl62qarZvpaDYrxJQNDgXyjzz5F/
         3Gl2lEaWr3h+eXUZSwXhlC02ujTkOO1ArJGNPC/Amg4O0mJ0sIKr7WxZShKllkXifjDe
         iw5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028504; x=1796633304;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
        b=DibS3ehq9CFQlpbTfmqhUzzh6LHTTdta3cxib7mGx+HH/KDD0cxJbLSFVk1D43Qe5b
         LETl4eIo0zfDBYY4E+bUN16pcp4E5wPvB5/Qkvv9MnjteojmhSGB0fD2SwNX+1kHdtGs
         v+QGE3WgMBpdnZjbhwEk4LyfOP2nHc5gA02EqiLYxemCNouKnwMYO1PXz4s4IFnGeDli
         jQthH5FeSGRrA7fK3Czg8WGXq4uOInhSOoDFFXVA+/yiiVUDgeaWQMLq4WewztVBOvGD
         8Pkukenoz1vfgdHAm3cyeRyPKXJM6quL1v9gERkgbz9eLMLiUNzbpJYGnzzMWZ0T3IQX
         orUA==
X-Forwarded-Encrypted: i=1; AL+hErGfARbpZe/tzfuDyhWeqIO+5Od+hRpYyQOosgebxYIMUzE00OwOCdhze6GANTa+YO6byb/nR852R+CTbTcmVlCj@lists.infradead.org
X-Gm-Message-State: APuU4Z+l0+CwOIeMgBioFPANjUzBvWuq5pT1npEKGcDudvWqxZ5KX/NQ
	y6kX0rnZNeqoPPcT153mSC/OIEkLJMLQFBpBFzrjCpbv6oD7oCuka2VEwpkDkz3UfD7gOdhxUHp
	ipAKRIbc=
X-Gm-Gg: AZFdTZcfpXgHblg3YXA3HXpWuxVFTLLkYdnIh8P62kJkrHlStvWyFKFQ1qt9Ultly3E
	0F15LutFRmnEGlvyhfTb8ooTEEP9lByur9hfkxBYn2Q2DAfch8YGkBIJ5LHq7xl5WgNodE7UPIK
	SuEAWOyu+yGkaA8txF1YmHvX7e3aeGCep3FCvZB6TiGuisi66UWpxRJKcybF93MhcnHejMciWJ4
	IuA97cLqI0c8klj0ILZ84O+qY4xsx266HsjaXss0nOjSqjzmRSS7lPPc3n7zxXA5XVQ3Z3wJ5Nq
	cMebdpltCdy+ZMJkizyE2fg/55/luuMCSE/QR3AEHVNXh6x7kPAUpnTOeYmIlJGeJOfT0chGbYc
	suOh+GmqIqODLE3nXGY0+O6Uz2lXxthj2JGAaFswW48KDGunk6R2K6NcUzidoTOp/jvuBe/yQkv
	UNDqwR7NQDENXd7ZQ7RtfsV+dsPesBh0HURRt7Vt0NJSCw6jihFfi31z6WPLQOBabCAmnJzw51Z
	DKvJtJsWDrtD3FAXelMv3tYi8eoR5+fYeTgYNQUUW4P1Uy1x8KutXKJz9LRrlRJ+mU3bB5zA9u9
	aJ8WUS4odAbIcvUqOCF5
X-Received: by 2002:a5d:64c9:0:b0:4a7:69c3:94d5 with SMTP id ffacd0b85a97d-4abb0e469cfmr61609724f8f.28.1796028503750;
        Mon, 30 Nov 2026 00:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm61761810f8f.30.2026.11.30.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:23 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v3 0/9] KVM: arm64: Fix kvm_reset_vcpu() and SError
 handling for nested virt
Date: Mon, 30 Nov 2026 11:48:12 +0300
Message-Id: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQqDMBREryJ/3YAmKrRXKUWS71hTSpR8FUG8e
 5N22+Ub3ryDBNFD6FYcFLF58VNIYC4F8WjDE8r3iUmXuq0qU6p+Wt0bHXbGvCS524yyVz1wg7p
 pXU3pOUcMfv9W748fy+pe4CWnsuGsQLloA495+hfNCp3nB+o0QXuiAAAA
X-Change-ID: 20261130-double_exception_v3-a92fc5e456b4
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004826_636994_B65FF53A 
X-CRM114-Status: GOOD (  14.25  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Our formal proof work at Pereq found a way to trigger a WARN() by
injecting two SErrors.  That single patch evolved into 8 fixes and
a self test.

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
To: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
To: Joey Gouly <joey.gouly@arm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
To: Zenghui Yu <yuzenghui@huawei.com>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Rusty Russell <rusty@rustcorp.com.au>
To: Marcelo Tosatti <mtosatti@redhat.com>
To: James Morse <james.morse@arm.com>
To: Sebastian Ott <sebott@redhat.com>
To: Eric Auger <eric.auger@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>
To: Sean Christopherson <seanjc@google.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: kvmarm@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: kvm@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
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

 arch/arm64/include/asm/kvm_emulate.h           |   9 ++
 arch/arm64/include/asm/kvm_host.h              |   1 +
 arch/arm64/kvm/arm.c                           |   4 +
 arch/arm64/kvm/emulate-nested.c                |  18 ++-
 arch/arm64/kvm/inject_fault.c                  |  10 ++
 arch/arm64/kvm/nested.c                        |  16 +-
 arch/arm64/kvm/reset.c                         |   5 +
 tools/testing/selftests/kvm/Makefile.kvm       |   1 +
 tools/testing/selftests/kvm/arm64/vcpu_reset.c | 210 +++++++++++++++++++++++++
 9 files changed, 262 insertions(+), 12 deletions(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261130-double_exception_v3-a92fc5e456b4

Best regards,
--  
Dan Carpenter <dan@pereq.eu>


