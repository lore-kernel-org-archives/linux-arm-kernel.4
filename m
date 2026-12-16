Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41A2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iZ4JG/Rm;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nv7cUPHL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vfI1/tTM2P81Tzt1+tYNbBkF4zL1EOZ/ppE3RxT+0ZQ=; b=iZ4JG/RmFvLvQrZcRt7vMWD1ZA
	EyKL1BqGPWGOaU8kR9I4TRwazjv57H3EoM9EBUaArrnwV3GU8G/FjB3o/WheZCzCJSenwBLM0OICG
	dHwLSrNtYbgznoEEwmFR1VMzWTaPP3twUPp1/DUWEzr0fI6Z44AFIxRQ4Hr0s6ZJC9ux8oYEb6kfN
	u0u344XaUlMHjUC/6+SMBUuT1YhPC7cDW2Mr6yepr/+6kpICrPn8mb8QbLGsKxn6cbkMXsaU3bSjG
	YVDqjoKMtxxQgiF9A8YrFyFlOOQnNI2xCDv8WMIU2VYsk2B97tCyaXDPM58xWpi0Q8I1nkww585dM
	PNR/37NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdubw-0000000EtXm-3C2y;
	Wed, 16 Dec 2026 19:24:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdubu-0000000EtX6-0Kxp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:24:23 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F3E76143D;
	Wed, 16 Dec 2026 11:24:15 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 80DDE3F632;
	Wed, 16 Dec 2026 11:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797449058; bh=AP8Md0fYKdzJwZjM5J0qntLNPqIyejdqLpeW6QIXT/I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=nv7cUPHLibV4jpclWQIqPZU9BleBPefBb4ReDTMw9YKH1ifddze/I/Kmj0XOne0rq
	 r3b7z5BS3bTZ/96+x4F4DUIVFBaiQ2c7kj7Pj+DbIq20uBs8KxjCMpcmlTTwUzapMz
	 cz8I1s1kXdHvw7NBxt+elSAwZx8K+CFzijG9qCyQ=
Date: Wed, 16 Dec 2026 19:24:12 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Tomohiro Misono <misono.tomohiro@fujitsu.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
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
Subject: Re: [PATCH v4 5/5] arm64: Add workaround to replace WFE with NOP for
 FUJITSU-MONAKA Erratum E#030004
Message-ID: <ayLlXOXFdRqzCBUG@arm.com>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-5-3395c415bbe4@fujitsu.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-monaka-fix-for-upstream-v4-5-3395c415bbe4@fujitsu.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_112422_161602_B6A0874C 
X-CRM114-Status: GOOD (  17.52  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 02:36:34PM +0900, Tomohiro Misono wrote:
> This option adds a workaround for FUJITSU-MONAKA erratum E#030004.
> 
> On affected CPUs, if a wake-up event generated by clearing the
> global exclusive monitor or by a SEV instruction arrives in the
> same cycle as a WFE instruction commits, the CPU may fail to
> advance the program counter and re-execute the same WFE
> instruction. If no further wake-up event occurs, the CPU may
> remain waiting indefinitely (for example, in spinlock code).
> This may cause a system hang before the generic timer event stream
> is enabled. WFI, WFIT, and WFET instructions are not affected.
> 
> After the event stream is enabled (shortly after the secondary CPU
> bring-up), event stream could wake up affected cores.
> However, in order to prevent the condition during secondary CPU
> bring-up, the workaround replaces all WFE instructions in host kernel
> code with NOP using the boot alternative framework before the secondary
> CPU bring-up on the MONAKA CPU.

Are there power implications with this change or you don't care for such
deployment? All waiters become busy polling.

The event stream is currently only enabled from a core_initcall(), after
smp_init(), so it doesn't cover secondary CPU bring-up. An alternative
may be to enable the event stream in .cpu_enable() for this erratum. At
a quick look, we don't have any locks on this path before the
secondaries reach it. For the primary CPU, we don't care anyway since
there's no contention to trigger the WFE. We also need to avoid clearing
the event stream in arch_counter_set_user_access().

Anyway, not saying it is simpler/better, just wondering whether it has
been considered as an alternative to NOPs.

-- 
Catalin

