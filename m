Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19505606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zR2efdUv;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TstZqht1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=06cinAW18fsP/HGpUARvjF5GO1CNEV3t1vTS+6M4Fck=; b=zR2efdUvwxcro3
	sVpYNQBl5PeWub8IZXU0QSBTD3FkqrzixaFOQ5Bx1eiaGRneuXNa1rU54UexcmmCGA3RMFYEcYkAt
	Ztasmu0WcS37aKeW0uSH++l28u+Bd99Ja7uAM7w+Y+q8O2Vze2h1PpXWYhqo1aEmU62jFhhRPb0DB
	7/2Gku+j6EssmEoC0Y5uhzS/YLxwScGNGL4XDIaKcyGk8i7Mcta06vdV2l8Jj5MoiiY4wC3EULAFy
	CNpHZTAVJHgMbADm1vZLFLIxkI2UZ/BfPaETBx+X6HAfci0vG6RzgAtFDUg1muCC9bUNAlwubWzYT
	BzxovIyxg0O/l7fmjX5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdR2-0000000F3OM-2ZBX;
	Thu, 10 Dec 2026 12:39:44 +0000
Received: from out-81.mta1.migadu.com ([2001:41d0:203:375::51] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdQz-0000000F3MU-2CXq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:39:43 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ZVeEUZH4poqjEx/cbPHIC3Zpn1Rgw+/rcyu2O0LxGWg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796906379; v=1; x=1797511179;
 b=TstZqht1M2tWfwK2yIBn5xszYuplGGyD0sxyWt3eXbEJmOOBAGx1kOL2X9zzQ9ZOwv/GMtjF
 o3HiBklzSOCu0CN/pzfjsf/Yd54Q83C5K42cXeS66VTQHS4hZnFHHA8CCYhtTn/A5NWsWbjwp9I
 O1hjRpLzQ/Lxn/J4VzqfKwN4=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9d90dd6380c0dd63;
	Thu, 10 Dec 2026 12:39:39 +0000
X-Mizu-Trace-ID: 9d90dd6380c0dd63
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	nd@arm.com,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before vcpu_load() in KVM_SET_VCPU_EVENTS
Date: Thu, 10 Dec 2026 12:39:34 +0000
Message-ID: <20261210123934.3405409-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207142851.3709151-2-justin.he@arm.com>
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-2-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_043941_798783_C348B5FF 
X-CRM114-Status: GOOD (  11.88  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jia,

On Mon, 07 Dec 2026 14:28:49 +0000, Jia He <justin.he@arm.com> wrote:
[...]
> In __kvm_arm_vcpu_set_events(), return 0 early when no exception is
> pending, validate the input before running the one-time init, and only
> run kvm_vcpu_first_run_init() and vcpu_load()/vcpu_put() for NV vCPUs.
> Non-NV event injection does not switch EL1/EL2 contexts or need loaded
> hardware state; for protected VMs, running kvm_vcpu_first_run_init()
> early would call pkvm_create_hyp_vcpu() and make pkvm_filter_vcpu_ioctl()
> reject subsequent KVM_SET_ONE_REG/KVM_GET_ONE_REG/KVM_ARM_VCPU_INIT
> calls with -EPERM.

For a non-NV vCPU an SError is only made pending, but an SEA is
committed immediately, so it depends on the init and on the load/put
too. Without the init, HCR_EL2.RW hasn't been cleared yet for a 32-bit
EL1 vCPU before its first run, and the abort is dropped. Without the
load/put, a KVM_GUESTDBG_SINGLESTEP step exception is taken one
instruction late, since kvm_vcpu_put_debug() is when the step's
completion at the abort's entry is recorded (HOST_SS_ACTIVE_PENDING).

Could you run both for an SEA as well, and update the api.rst text and
the comment above the init to match? e.g.

diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index 693e29b51bc14..f16bf17124e7a 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -790,7 +790,7 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 	bool has_esr = events->exception.serror_has_esr;
 	bool ext_dabt_pending = events->exception.ext_dabt_pending;
 	u64 esr = events->exception.serror_esr;
-	bool need_load = vcpu_has_nv(vcpu);
+	bool need_load = vcpu_has_nv(vcpu) || ext_dabt_pending;
 	int ret = 0;
 
 	if (!ext_dabt_pending && !serror_pending)

Tested on QEMU with that change, running external_aborts and the
selftest from this series, and booting protected and non-protected
guests.

With that:

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

