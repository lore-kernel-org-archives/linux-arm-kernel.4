Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF69606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2OEAbH6r;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=o7NjyJQ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iEse+yWjCBQojxbBybJTcvtb7x2IxaUpn0MG3yr1aDg=; b=2OEAbH6rmMYALBpNa4aLccU3Mc
	GesTSp0+sWlsRRnmgsrRCQsWJwmChQOf9V/CSuCwn7kR6US/K/4WIhTy5wZMedLCcJ+D2UXhUkyX8
	lBnHJpoafe7WFmoRX1aZnvlwoe1ZztYi2/Q1OlR0iv9tdPEKnqgFz6VTLODWigsHbdt4PT97yWwwx
	u1XZ3eWFgFRxg8dVMY2eLPvzUr3RMTPnnxU6+lUqTASqxsHmbVhfhI1OupvmZd1kVCvKMU0fIKqwL
	zGLHaPCKiPq3i02mbNLmPc941AK/szbEPtHNH7ZZH5l9d+xe8VP2/dTY7ZJ44+rQThcHBDrQJznzw
	XF3bsYTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz5D-00000004EgV-3NTv;
	Mon, 30 Nov 2026 10:58:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz58-00000004Ech-46Kg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:58:07 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C22F41570;
	Mon, 30 Nov 2026 02:57:58 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B22C73F86F;
	Mon, 30 Nov 2026 02:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796036281; bh=3lFmPoTaWQk5yYTMpTnvdouSWdJHNfW739vHEhJK5aA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=o7NjyJQ+HTNBuiea929Yzk5htvQpLbxZuFMyrJM1jWdV4+NFVFy//ko6y00+jFLle
	 BV/zM7xGkTvNNs2vMDELKUjno0DG5ijh/pZTS/q6KhefxoYFG8Ig4HVNKi8PoIf1yY
	 QQm7E1zJ3N1BBIkDBoACOpYISJfBqgjUYbL5WfMg=
Date: Mon, 30 Nov 2026 10:57:57 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] arm64: cpufeature: Document BBML3 exclusions
Message-ID: <aw1WtSI5iwsXqZN4@arm.com>
References: <20261127151157.406111-1-ryan.roberts@arm.com>
 <20261127151157.406111-3-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127151157.406111-3-ryan.roberts@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_025805_745205_195A62BA 
X-CRM114-Status: GOOD (  16.76  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:11:55PM +0000, Ryan Roberts wrote:
> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
> index a8a1a73ba1b8..710d44a30d29 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -2010,7 +2010,28 @@ static bool hvhe_possible(const struct arm64_cpu_capabilities *entry,
>  
>  bool cpu_supports_bbml3(void)
>  {
> -	/* CPUs that support BBML3 but dont advertise through ID_AA64MMFR2_EL1 */
> +	/*
> +	 * CPUs that support BBML3 but don't advertise through ID_AA64MMFR2_EL1.
> +	 *
> +	 * The following CPUs advertise BBML2 and are known not to raise
> +	 * conflict aborts, but are excluded because of errata that can cause a
> +	 * load or store to livelock when changing mapping size without
> +	 * break-before-make:
> +	 *
> +	 *   3043240: Cortex-X925
> +	 *   3043263: Cortex-X4
> +	 *   3053180: Neoverse-V3 and Neoverse-V3AE
> +	 *   3683289: C1-Ultra and C1-Premium (before r1p1)
> +	 *   3696239: Cortex-X3
> +	 *   3696242: Neoverse-V2
> +	 *   3696244: Cortex-A710 and Cortex-X2
> +	 *   3696250: Neoverse-N2
> +	 *   3696285: Neoverse-V1
> +	 *   4196850: C2-Ultra
> +	 *
> +	 * Cortex-A510 also advertises BBML2 but can generate conflict aborts,
> +	 * independently of errata, so it does not meet the BBML3 requirements.
> +	 */
>  	static const struct midr_range supports_bbml3_list[] = {
>  		MIDR_ALL_VERSIONS(MIDR_NVIDIA_OLYMPUS),
>  		MIDR_ALL_VERSIONS(MIDR_NVIDIA_RIGEL),

This works for me. Thanks.

Acked-by: Catalin Marinas <catalin.marinas@arm.com>

