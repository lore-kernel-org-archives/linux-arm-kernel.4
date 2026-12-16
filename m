Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D125A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IYLD3Ag7;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g6GsGTbf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BSskl/CcMZtJuP7HEhjCQ6gx/R6/FGL8A/KXCMeX6rI=; b=IYLD3Ag7r6xMfI
	1xmqz22bATPc3pI5XQmb5up1EMgc+EX3jD83YUoHMpijheofD3y6pVBkF5cF54Nf0ENvxQvFmKX52
	66mxIx6/hM+bhBlcP5E6SOCl/gtLHbDkZYbwTfzGkqH92+8mEpXuuN8jRdS7G9YFTvSXozy0OURzl
	NvfYXMTuY0VDKn1pf77yKN6ya2CR/KcHSO26sFHYR0AkQdUK/ZZOvkiOe6xsBL85GWZ4Gz9HWLywT
	6P1IC11oDrVMd+jVJwsAOGqBi4WnPCadhDYPWVfP3kw9yDeo/7CsAmPAeF8GZajAN7U7FeD1EBnbU
	urv7tNmG1/zLz3/O4QJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsp2-0000000EdGx-3QUA;
	Wed, 16 Dec 2026 17:29:48 +0000
Received: from out-195.mta0.migadu.com ([2001:41d0:1004:224b::c3] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsoy-0000000EdDM-0gkX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:29:47 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=v23fNV2yb/GkWkT2HekebqL1Y9jBLuYgZtFf1tnnCog=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797442180; v=1; x=1798046980;
 b=g6GsGTbf8nXdkVi3ljQjGXRwGAV+xcbbSDabaxQXgSndleAo7eoEHmlcHZFBqBXkKZxxBun3
 KsetrFacm2NkP9pO6TdlXRZYIbZlvz7n4PT6ADIQpZy6bLMNavYlFNMJobAva/5ZFSstYlUR+DE
 PptR8uWBGva0OctPyjhN1EtM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ff9d32228a959ea5;
	Wed, 16 Dec 2026 17:29:40 +0000
X-Mizu-Trace-ID: ff9d32228a959ea5
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v3] KVM: arm64: Only emulate an SError's entry for vCPUs with NV
Date: Wed, 16 Dec 2026 17:29:39 +0000
Message-ID: <20261216172939.950858-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayKmECqbs-TNEc2M@stanley.mountain>
References: <20261007080833.371899-1-fuad.tabba@linux.dev> <ayKmECqbs-TNEc2M@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_092945_835954_2DE22036 
X-CRM114-Status: GOOD (  12.25  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dan,

On Wed, 16 Dec 2026 14:54:08 +0000, Dan Carpenter <dan@pereq.eu> wrote:
[...]
> This change got flagged...
>
>   For a VM without nested virtualization, with PSTATE.A set and
>   SCTLR2_EL1.NMEA set, serror_is_masked() is false. That used to
>   emulate the SError's entry; since 3bd107ed6b23 ("KVM: arm64: Only
>   emulate an SError's entry for vCPUs with NV") it goes through
>   HCR_EL2.VSE, and a virtual SError is masked by PSTATE.A alone.
>   So the guest doesn't take a non-maskable SError until it clears A.

Thanks for catching this!

[...]
> diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
[...]
> @@ -373,13 +373,16 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
[...]
> -	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
> +	if (!serror_is_masked(vcpu) &&
> +	    (vcpu_has_nv(vcpu) || (*vcpu_cpsr(vcpu) & PSR_A_BIT))) {

FEAT_SCTLR2 isn't removed from the host's view of a protected VM, so the
VMM can set SCTLR2_EL1.NMEA in the host's copy of a protected vCPU
before the first run. PSTATE.A is set in that copy, so with your diff
KVM would emulate the entry on the host's copy again.

I think the right fix is to also emulate the entry when A and NMEA are
both set, as your diff does, but not for a protected vCPU. I'm away
until January. I'll send a fix when I'm back.

Enjoy the holidays!

Cheers,
/fuad

