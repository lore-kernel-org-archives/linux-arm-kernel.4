Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B27606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eU581h4o;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=laQ2XDi8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HuI5nY1Vf+WCT5glKBJsnYf4YLceD3gwHiLg+QjJ8ME=; b=eU581h4oXDoRzxqiJ8kJxZNq5i
	tC0wlsAILmBomtvixGjxWH4FP/pOu+aakFLS2eYUvgMJ4j/iOHP0a6cN6mrSpxu/6ZjyOFvPUJJL/
	RhrBChSdd5ZpBPdJQTj9faGK8kEsXCBSr+awVixyf7vT+jJqfTX4ccpwBoYIODkldUR0vo0wHD6rt
	pXRAeAiePyr4JaQNWEaWtrWmx1j5ERlI/zqYei3dtD4AHkiIz4iv8EMwFs8bU28dwkzUHZh+EUZgT
	qZAYo7LIa5lDFuLJVOzeBGzWeUY/B5oZvxDB1VGqlildmrPp9VrgWr9rtVxIBmp2HiFf4yBk7dSHo
	/9i5MDPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg41O-0000000BGQ7-1pSR;
	Tue, 22 Dec 2026 17:51:34 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg41M-0000000BGPE-1hRK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:51:34 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 76D1F152B;
	Tue, 22 Dec 2026 09:51:26 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 11F713F85F;
	Tue, 22 Dec 2026 09:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797961889; bh=J9Yz/gwDq4fd6wMous16nn8xFA1NgUNuF/6iQ3IiVdA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=laQ2XDi8mYYDQdHZYmp96tdPc3BuJSvl/rQ6j60ueoO7yup63hiWy89zdob7h31iY
	 BoP24fn0X3kB3IiPAlV/XiJ1B1kBOTJOyICntKTSvkmZyjCsl7hIqPcaQ9WHBFQ5AX
	 o5ISZmoG79cb1Vhjf7MSS7gW9FqqEw4zcR5CUUG0=
Date: Tue, 22 Dec 2026 17:51:14 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Tomohiro Misono <misono.tomohiro@fujitsu.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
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
Message-ID: <ayq4khhR47Jw179l@arm.com>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-5-3395c415bbe4@fujitsu.com>
 <ayLlXOXFdRqzCBUG@arm.com>
 <8633rp4l0x.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8633rp4l0x.wl-maz@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_095132_606589_9D9A204D 
X-CRM114-Status: GOOD (  28.01  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 11:22:54AM +0000, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 19:24:12 +0000,
> Catalin Marinas <catalin.marinas@arm.com> wrote:
> > On Fri, Nov 27, 2026 at 02:36:34PM +0900, Tomohiro Misono wrote:
> > > This option adds a workaround for FUJITSU-MONAKA erratum E#030004.
> > > 
> > > On affected CPUs, if a wake-up event generated by clearing the
> > > global exclusive monitor or by a SEV instruction arrives in the
> > > same cycle as a WFE instruction commits, the CPU may fail to
> > > advance the program counter and re-execute the same WFE
> > > instruction. If no further wake-up event occurs, the CPU may
> > > remain waiting indefinitely (for example, in spinlock code).
> > > This may cause a system hang before the generic timer event stream
> > > is enabled. WFI, WFIT, and WFET instructions are not affected.
> > > 
> > > After the event stream is enabled (shortly after the secondary CPU
> > > bring-up), event stream could wake up affected cores.
> > > However, in order to prevent the condition during secondary CPU
> > > bring-up, the workaround replaces all WFE instructions in host kernel
> > > code with NOP using the boot alternative framework before the secondary
> > > CPU bring-up on the MONAKA CPU.
> > 
> > Are there power implications with this change or you don't care for such
> > deployment? All waiters become busy polling.
> > 
> > The event stream is currently only enabled from a core_initcall(), after
> > smp_init(), so it doesn't cover secondary CPU bring-up. An alternative
> > may be to enable the event stream in .cpu_enable() for this erratum. At
> > a quick look, we don't have any locks on this path before the
> > secondaries reach it. For the primary CPU, we don't care anyway since
> > there's no contention to trigger the WFE. We also need to avoid clearing
> > the event stream in arch_counter_set_user_access().
> > 
> > Anyway, not saying it is simpler/better, just wondering whether it has
> > been considered as an alternative to NOPs.
> 
> Honestly, I don't really understand why SCR_EL3.TWE is not considered
> here. The EL3 firmware could perfectly handle the traps and emulate a
> non-blocking WFE.

I agree. Even better, if MONAKA supports FEAT_TWED, so the firmware can
avoid trapping all blocking WFEs immediately (just set the trap delay
longer than the event stream period; well, unclear what the Arm ARM
means by TWED "cycles", presumably CPU cycles).

Tomohiro, could you confirm that a WFE stuck because of this erratum
would still trap to EL3 (including with a TWED delay)?

-- 
Catalin

