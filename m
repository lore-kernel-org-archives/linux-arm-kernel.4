Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5314F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qgsRe/So;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e+xvisTz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1SYnW8/EATDifpiNT6B7GUJwexFeK1FlDeW/vG71ybU=; b=qgsRe/So2RaRev
	Rga94F9V+RELiJ9iMGPvxA5c/wUv9BiEBu+rpohWhXU26GVzfkQKv3WFVWLyc777Kr4ChWTYnMYAB
	l71kg5bFgIi5qbXSeGCn2iaH19YXRIMXyznQBkLryX9Ssm5CiliEtrnBPq/1hT7sfp3B+SVq29KcB
	H39g7SoY/iv0LLxPXiZPLGvppf0XZLDck36YWb+DddDkqWD3deW48YM2HbTC3QQeWj3yjQ4semgVJ
	iTVEAWNA5hTGGhvOEj6d8nBlzt32NKqvYsj4bVzdkz+XEJXmIFOKbYZoAb/prornbRXVQy67tfIa+
	flFjPK5sz/DhtzXrktOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarlc-00000008eje-1nFK;
	Tue, 08 Dec 2026 09:45:48 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarlW-00000008ego-1Vp2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:45:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1F6AD1476;
	Tue,  8 Dec 2026 01:45:38 -0800 (PST)
Received: from [10.57.33.222] (unknown [10.57.33.222])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D78303F632;
	Tue,  8 Dec 2026 01:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796723140; bh=AYzcNdBTwXqw357gSSsrdwv0y8H4mki/21j67aca96U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=e+xvisTzwk4ZAUzGXCbsgp+Ko73bJKZg5CzPGfKa6a+0cvAIkX88G/MC8psEeWhyR
	 KLwQysXji508OOJNb408jQ1XCNJRO05zVW+omBhbkvUW10IN0DLRreOt58ZDLc9m1w
	 4Bn9tU19nlMG13whAwBK7jBZ7D5lkW+37amgCfpw=
Message-ID: <a941f486-f3cd-41a8-8d0d-fd532fe5ca5e@arm.com>
Date: Tue, 8 Dec 2026 09:45:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] KVM: arm64: Remove AArch32 from the host's view of
 protected VMs
Content-Language: en-GB
To: Fuad Tabba <fuad.tabba@linux.dev>, Marc Zyngier <maz@kernel.org>,
 Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Vincent Donnefort <vdonnefort@google.com>, Fuad Tabba <tabba@google.com>,
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
 <20261208084618.2006915-3-fuad.tabba@linux.dev>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261208084618.2006915-3-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_014543_897332_3CCB3C7F 
X-CRM114-Status: GOOD (  18.82  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 08:46, Fuad Tabba wrote:
> pKVM doesn't support AArch32 in protected guests, and EL2 computes the
> ID registers that a protected guest reads. The host's copy of the VM's
> ID_AA64PFR0_EL1 still advertises AArch32 at every exception level
> where the CPU has it. The VMM reads that copy, and the host reads the
> VM's features from it, so the host treats AArch32 as allowed for the
> VM.
> 
> For a protected VM, limit the EL0 to EL3 fields of the host's copy to
> AArch64 only. A write of AArch32 to those fields from userspace now
> fails with -EINVAL.
> 
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

> ---
>   arch/arm64/kvm/sys_regs.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index c7d91138a6d49..c0dcc91f98239 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -2162,6 +2162,17 @@ static u64 sanitise_id_aa64pfr0_el1(const struct kvm_vcpu *vcpu, u64 val)
>   
>   	val &= ~ID_AA64PFR0_EL1_RME_MASK;
>   
> +	/*
> +	 * EL2 runs a protected guest in AArch64 only, and the host reads
> +	 * this register to check if a VM has AArch32.
> +	 */
> +	if (vcpu_is_protected(vcpu)) {
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL0, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL1, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL2, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL3, IMP);


ID_AA64PFR0_EL1_ELx_IMP => 1 => Implemented, AArch64 only. So, this 
matches what we want to do:

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


> +	}
> +
>   	return val;
>   }
>   


