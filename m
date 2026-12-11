Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB686606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l9JNlO3S;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=as1MPprF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2YQ/gOwVDhRXQJ6Oldv42in1jgjXM+YeV9gPBJBJfHQ=; b=l9JNlO3SrYCy064KI2+C6D0Bdo
	qeoYyzvaDhmmvsrtkCIgeShi8CuVwDUxMytniDEnLf0YCyb6FE5DPjE9E5Fmb8ZGMD9OlYObQs9O6
	mJt6/IuMvehNchYSt5pir2FPODjNVNQZcrh0z+aGU6x775nRcSsYR+5UeKBIYGPQeU+TuaWKaC7yb
	Qbyb735W6CDxjvL5WTSZvTzPpDPU0pZOgf0WB7cdsSBmdnMP/bGEVxlUTVSEvi3kIbtPkuMUKuL48
	wKwuBSyynf6LFICCYQCtBLlr2BCq55U0Di5WaZsqMj5lHMYU7V5x2TrxYPxcLpJSwIrwIz4u8z+IJ
	evnS0Q8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5af-00000001iEJ-33na;
	Fri, 11 Dec 2026 18:43:33 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5ad-00000001iDw-0DWu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:43:32 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A2E41476;
	Fri, 11 Dec 2026 10:43:26 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EDA223F632;
	Fri, 11 Dec 2026 10:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797014609; bh=GXyLV9HFumNrgJtgVEpU+IMaE/12J6j7WmCnAo9iujw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=as1MPprF7RoPZkWxBf4dXYsuJFJ8H0p2BaWxNMz+Kq0fW/PIoJuznts/475UWOkso
	 uTk0whUHI8EpaQFTviOMbSxFC1mDhdM4SpPVEAiKElL+cI3CNYUnYROgRzcYk/UW6E
	 rlrJUBPFcQZ0PHfLGaGiiiAvMRzdV+ZexlSbpIYo=
Date: Fri, 11 Dec 2026 18:43:23 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>, apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>, Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>, rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dynamically enable st64bv0 for SVA
Message-ID: <axxESxfh0eDz8dJZ@arm.com>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-3-arnd@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210145406.2786343-3-arnd@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_104331_209049_0B40C284 
X-CRM114-Status: GOOD (  12.76  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 03:54:04PM +0100, Arnd Bergmann wrote:
> +void do_el0_other(struct pt_regs *regs, unsigned long esr)
> +{
> +	switch (ESR_ELx_ISS(esr)) {
> +	case ESR_ELx_ISS_OTHER_ST64BV0:
> +		if (!system_supports_ls64_accdata())
> +			break;
> +
> +		if (try_enable_st64bv0())
> +			return;
> +
> +		arm64_notify_die("st64bv0 without a valid PASID",
> +				 regs, SIGBUS, BUS_OBJERR, regs->pc, 0);
> +		return;
> +
> +	case ESR_ELx_ISS_OTHER_ST64BV:
> +	case ESR_ELx_ISS_OTHER_LDST64B:
> +	default:
> +		break;
> +	}
> +
> +	/* Treat all other "other" trapping instructions as illegal opcode */
> +	force_signal_inject(SIGILL, ILL_ILLOPC, regs->pc, 0);

I think we should pass the ESR as the last argument here. Before this
series, an EL0 ST64BV trap went through bad_el0_sync(), so the SIGILL
frame included an esr_context record. Passing zero here drops that
record.

We originally added esr_context for instruction emulators handling
SIGSEGV and SIGBUS. Later changes exposed it on some other paths (not
sure they were all intentional). A signal delivery doesn't always have a
valid hardware ESR associated with it or the ESR isn't meaningful for
that exception.

The new SIGBUS above is because Linux couldn't enable the instruction
for the thread, so passing zero on that path seems appropriate (ESR
wouldn't be meaningful to the user).

-- 
Catalin

