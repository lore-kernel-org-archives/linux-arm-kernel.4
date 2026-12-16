Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49D4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0DEp4gCR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCNSIlIA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZNND4K2/7JIgZC6Fn78R4PumQn1a6RrZ/RKfbMO1GmA=; b=0DEp4gCR4QYlceOF+mJuSnglht
	WMdcZiuTH/CG1pnQIWgkbKGlZIlWiZxsjnT0jbtfmo+4ZRBj9pfAbpghCTagQWquhbj/D4BoQRJFU
	fY4rbUEI2g6boG9Z/j/kE5ZZj6x6JqZAhmwSqSmyEucRWIKLvEUPKkufAzL5QikMYhgA0El+ITOKJ
	+lh8+3jIXwdMmKc13TSkyNYgPyasIQ/5ABcxjJFnTbaHyvLzi0ACDF4osjafC5u56R5Ll9XwKbzk+
	4ICK/bhmiFNrkqbi3zro4qaL3GX+0r9qibcAUrn2NY5CVWIpR5Y4ns6tLxjBiQNDH5zHom5Xk1ctw
	BMKYoGTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdopE-0000000Dp6u-3zdE;
	Wed, 16 Dec 2026 13:13:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdopD-0000000Dp6B-2NQR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:13:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13EC6435DF;
	Wed, 16 Dec 2026 13:13:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2609A1F01568;
	Wed, 16 Dec 2026 13:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426823;
	bh=ZNND4K2/7JIgZC6Fn78R4PumQn1a6RrZ/RKfbMO1GmA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CCNSIlIA5dtWmaaxNDbFgreBMiOzxjYn8HXG1yNbS5fRYtKm5jrz4JPxdYsVRYheg
	 qy5JpbK6eZNh4JVNawWP4VLpHMXvfi871MVH9lgC21WCcBI+zfWMJKlQz5kKDtONPH
	 jk4WLP96NVmw9ZF+T6KGessQ8M4N97tIx6OcN74Za5CwkBfYVQxwoeGyrs++5b87K4
	 tHk49fIEmjp/uNY0nOfCxZdeODKpRmmpJ/Jz/DJEEGk0AzEXD+qZEVOmi/oNBYPFHm
	 FVKNY1SbncRsPsUfG8dMF+SQznSMoyRQt2ZDiBQFsy8KGWV6YW2FAIib1w6qohtNSw
	 bImn+H91dJQqA==
Date: Wed, 16 Dec 2026 13:13:34 +0000
From: Will Deacon <will@kernel.org>
To: Tomohiro Misono <misono.tomohiro@fujitsu.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: Re: [PATCH v4 2/5] arm64: tlb: Add tlbi workaround for
 FUJITSU-MONAKA Erratum E#030001
Message-ID: <ayKOftiBboFbiEgj@willie-the-truck>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-2-3395c415bbe4@fujitsu.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-monaka-fix-for-upstream-v4-2-3395c415bbe4@fujitsu.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 02:36:31PM +0900, Tomohiro Misono wrote:
> FUJITSU-MONAKA Erratum E#030001 affects FUJITSU-MONAKA CPU
> when using TLBI range operations.
> 
> On affected FUJITSU-MONAKA CPUs, range-based TLBI operations
> targeting a VA or IPA may fail to invalidate TLB entries when
> addr[34:29] == all 1 && addr[28:0] == 0 for 512MB mappings.
> The affected instructions are:
>   RVA[L]E{1,2,3}*, RVAA[L]E1*, and RIPAS2[L]E1*.
> 
> Work around the erratum by dropping TLB range capability from
> ID_AA64ISAR0_EL1 before detecting system capability. This means
> TLB range operations are disabled on both host and guest.
> 
> Signed-off-by: Tomohiro Misono <misono.tomohiro@fujitsu.com>
> 
> ---
> Changes in v4:
>  - rework patch to drop TLB range capability from ID_AA64ISAR0_EL1
>    before detecting system capability so that both KVM/pKVM sees
>    the sanitized reg value
> Changes in v3:
>  - disable TLB range operations on both host and guest
>  - use ERRATA_MIDR_ALL_VERSIONS macro
> ---
>  Documentation/arch/arm64/silicon-errata.rst |  2 ++
>  arch/arm64/Kconfig                          | 18 ++++++++++++++++++
>  arch/arm64/include/asm/cpucaps.h            |  2 ++
>  arch/arm64/kernel/cpu_errata.c              |  7 +++++++
>  arch/arm64/kernel/cpufeature.c              | 17 +++++++++++++++++
>  arch/arm64/tools/cpucaps                    |  1 +
>  6 files changed, 47 insertions(+)

[...]

> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
> index a8a1a73ba1b8..caeb72935f2c 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -3998,8 +3998,25 @@ void __init setup_boot_cpu_features(void)
>  	setup_boot_cpu_capabilities();
>  }
>  
> +static void __init apply_fujitsu_030001_workaround(void)
> +{
> +	struct arm64_ftr_reg *regp;
> +	u64 val;
> +
> +	if (!cpus_have_cap(ARM64_WORKAROUND_FUJITSU_030001))
> +		return;
> +
> +	regp = get_arm64_ftr_reg(SYS_ID_AA64ISAR0_EL1);
> +	/* disable TLBI range operation */
> +	val = regp->sys_val & ~ID_AA64ISAR0_EL1_TLB_MASK;
> +	val |= SYS_FIELD_PREP_ENUM(ID_AA64ISAR0_EL1, TLB, OS);
> +	update_cpu_ftr_reg(regp, val);
> +}

I think we should do this with an erratum entry that is checked when
probing for range invalidation support. See how has_useable_cnp() checks
for ARM64_WORKAROUND_DISABLE_CNP.

Will

