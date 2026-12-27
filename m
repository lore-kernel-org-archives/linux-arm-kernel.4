Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712A0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 13:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uvMWmvyv;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BQva00WB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VswoagrM69g4vAcG9H5q2mrWEygJMmWlv50rPgU9Whc=; b=uvMWmvyve+TeKQINAa2ICNJ4t+
	ywjKMsPMSUL9aCfqebn+daf8/ylJ7epgUQk+FdJZb4mtVc6LRTALGQF3djwALxUnZjEq5xsGKkC/J
	U3/qoJco5D/ySENjkYm2L4asNwxLVrlo2ZHfH9VFJPJdo32tewtHrNPER+WCNSI1t/taq+ojhsYR5
	+g4j3VjZxUpVMC4+KyvPqgjoFAT9vLmb7mAnt8UxFrEqoymvX5+3bBu9iTrdME95MMx5vTbXJ4wrQ
	pd4WdGucLdKpY6EH+OkeAtXiQZIytHH25RV0vPv5o2xN7hIcgm0JD8YDFUdkWDf0L07nvDl6HAKiP
	dOAZgMlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoc0-00000000gmO-28rV;
	Sun, 27 Dec 2026 13:48:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhobx-00000000glz-2TWz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 13:48:35 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6D70D497;
	Sun, 27 Dec 2026 05:48:27 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9537F3F632;
	Sun, 27 Dec 2026 05:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798379310; bh=W/plVHxINf+QJDENrgtCqheQ4x86lDK62Qwmf87EI8o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BQva00WBCFZT6BgXA4rptSoAoLSY1p1EMRjsAaSwCueJIiDDWedZ86LCiz1lF2kmn
	 zAI7pDGgytH4Fs7oTVLErhQkT7jq4iGYiH2uA7mYzfpY+lhx4Uc72Hm5ejOwvi+feM
	 5dyI+Ez7pHPiU2mj7/FJfcOy4u6q1Yg929eDBg0M=
Date: Sun, 27 Dec 2026 13:47:58 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Dan Carpenter <dan@pereq.eu>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
	=?utf-8?Q?Cl=C3=A9ment?= Blaudeau <clement@cryspen.com>, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/3] KVM: arm64: nv: Make non-shareable range TLBIs UNDEF
 if not advertised
Message-ID: <zymgpnwnwdbczqbmrf53ghqjhxjcodbpjyxf4awnthejiuiu3l@6dqxxvwt5yzd>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
 <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_054833_857606_C012F916 
X-CRM114-Status: GOOD (  19.65  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:13:10AM +0300, Dan Carpenter wrote:
> CPUs which support nested virtualization also support range TLBIs.
> However, a VMM can turn this feature off by clearing ID_AA64ISAR0_EL1.TLB,

Also ID_AA64ISAR0_EL1.TLB < 2, but this is just a nit.

> so we test for that in kvm_supported_tlbi_ipas2_op().  The problem is that
> non-shareable range TLBIs weren't checked.
> 
> 	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7)
> 
> The "ONS" in "TLBI_CRm_IPAONS" stands for "Outer and Non-Shareable".  The
> Op2 values are RIPAS2E1OS (3) and RIPAS2LE1OS (7) which end in "OS" and
> are outer-shareable.  Add RIPAS2E1 (2) and RIPAS2LE1 (6), which are
> non-shareable, as well.  (The inner-shareable Op2 values were tested
> earlier in the function).
> 
> This probably does not have a large impact in the real world.  However,
> I need it to make my new selftest pass.
> 
> Fixes: 5d476ca57d7d ("KVM: arm64: nv: Add handling of range-based TLBI operations")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  arch/arm64/kvm/sys_regs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index c84182e2d569..ba0a56f6550d 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -4110,7 +4110,7 @@ static bool kvm_supported_tlbi_ipas2_op(struct kvm_vcpu *vpcu, u32 instr)
>  	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, OS))
>  		return false;
>  
> -	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7) &&
> +	if (CRm == TLBI_CRm_IPAONS && (Op2 == 2 || Op2 == 3 || Op2 == 6 || Op2 == 7) &&
>  	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, RANGE))
>  		return false;
>  
> 
> -- 
> 2.53.0
> 

Either way:

Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>

