Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B4E606A687
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tCdEy+Gx;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pSk6zNDZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KzAO91N59Hk3BGAr44NkD8PTtlWPNMOmZcQ/c4iF2/8=; b=tCdEy+Gx6KzZx5
	pT09WI5OTUoc0AmN8OnRFuSXLHnhA8aiFPeQwPIzlbq/hGVflThmdum44BFsRwRdb1hPLN6SS7tTb
	TRJAN9GVfb/CJWlCbqA+nFX2sFAXgldk1rDJIb+ofvadBYuC11YJA2zxqFEWQyw7MluBEFAcyw8Zc
	Fis3S1sBxwuKKLUeuLx/LD1gRKjjprOOkS6mWYkNQHikpbnDy74uD9u58dt/WxnnQEFlJW19QHsis
	I96I4i2ZOzBRyAjU4tKX/vD8hVoVsOlLlUnI1Qc6ZRxEotwuFag4D33CBMULEAacnbc9v62Eg6BFa
	wt3GWfHeDwCHBcBDE46Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyR0-0000000AaNi-288z;
	Tue, 22 Dec 2026 11:53:38 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyQv-0000000AaNC-3f0E
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:53:37 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=KzAO91N59Hk3BGAr44NkD8PTtlWPNMOmZcQ/c4iF2/8=;
	b=pSk6zNDZjcvKbKQy3xgjBDVa5uZBthgTCClfBjQtLVIwAkZRWQTrylDcJxBH0xOxrx6jLjSFv
	gz1KJbCYbv8b157ongSKrdGMjpDx6l/j3QspAt0Ck8iI7VBkVJSa657BLTk71o9zHQ1XF8hdPBb
	7PbKMQiRaE1CbdOrV5FHInc=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jttlH1XmJz1T4Fx;
	Tue, 22 Dec 2026 19:51:55 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C95FC4057F;
	Tue, 22 Dec 2026 19:53:23 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 19:53:23 +0800
Message-ID: <dc04c59e-4bfd-4b65-be13-aacea5b9d965@huawei.com>
Date: Tue, 22 Dec 2026 19:53:22 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
To: Will Deacon <will@kernel.org>
CC: <catalin.marinas@arm.com>, <mark.rutland@arm.com>, <kees@kernel.org>,
	<shuah@kernel.org>, <maz@kernel.org>, <thomas.weissschuh@linutronix.de>,
	<ebiggers@kernel.org>, <tglx@kernel.org>, <kmal@cock.li>,
	<yeoreum.yun@arm.com>, <linusw@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <aykLUq5PNfLitGn2@willie-the-truck>
 <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
 <aypUeq1iDFLIDPKA@willie-the-truck>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <aypUeq1iDFLIDPKA@willie-the-truck>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_035335_067526_F7BE9F9F 
X-CRM114-Status: GOOD (  19.63  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will,

在 2026/12/22 18:44, Will Deacon 写道:
> On Mon, Dec 21, 2026 at 07:56:48PM +0800, Jinjie Ruan wrote:
>> 在 2026/12/21 19:19, Will Deacon 写道:
>>> On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
>>>> Syscall User Dispatch (SUD) redirects syscalls issued outside a
>>>> userspace-specified address range to a signal handler.  Returning from a
>>>> signal while SUD is active executes the sigreturn syscall from the signal
>>>> trampoline, which must not be dispatched; with a locked selector this
>>>> recurses infinitely into the handler.
>>>
>>> ... but why? This thing is basically a rootkit in a trenchcoat. Why do
>>> we want it on arm64? The original motivation for x86 was, I believe,
>>> related to running Windows games but we've already got enough craziness
>>> kicking around for that (e.g. broken emulation of split lock atomics)
>>> and so I don't think we should be adding more crap like this for a
>>> use-case that I frankly couldn't care less about.
>>
>> SUD is not only a Windows-games feature: gVisor's systrap platform uses
>> PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:
>>
>> https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b
>>
>> gVisor is a container sandboxing runtime and already supports arm64;
>> without SUD, systrap has to fall back to a slower seccomp syscall
>> interception path on arm64.
> 
> So this is an optimisation for gvisor? Another piece of quality software.
> That's not exactly moving the needle for me, sorry.
> 
>> The patch does not add a new feature or a new ABI. SUD is already
>> provided by the generic kernel code; the patch only implements the arm64
>> hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
>> ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.
> 
> Of course it does. PR_SET_SYSCALL_USER_DISPATCH doesn't currently exist
> for arm64 and you're adding it. That is the definition of new ABI. One of
> the reasons I merged the move to the generic entry code for arm64 was
> precisely because it no longer dragged in SUD.
> 
>> SUD is per-thread, opt-in and does not grant any privilege beyond what
>> the thread already has.
> 
> When did I mention privilege? It's about being able to quietly intercept
> system calls in a way that can't easily be detected or disabled. I don't
> think that's a great feature to have and so I'm against enabling this
> for arm64.

Fair enough, understood. I'll drop the arm64 SUD patches.

Thanks,
Jinjie

> 
> Will


