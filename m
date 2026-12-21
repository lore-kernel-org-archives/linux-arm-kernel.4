Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBFC606A696
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JuWE74q/;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Swcr4u2H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j56lW60jhV0WDyh/m29w1fSijVtsaNE4iQglZdC29LY=; b=JuWE74q/+M2DJ+
	Wbo/JAe37c+bEZeJsr0/s7oqNf3Kcqdj/5urPWLO4KQQDNxq4sUdlN165LCDoY1CLBCIhKoMjKn0j
	vz0pYhrb6EdrnRNPBgFwAr/TiVdoNe+02DyKhpthgIAbIITiS1AhqOv87T6FwJw+m814IDosOiv/W
	am8twQcOdNT5/sFRxMecw4oNsQ+1d++Nil+3FiXRNgofFKhFWUEh0YYK1sV51diypimY22fGp4tQY
	09BEyT/h4O+rudoyCLcAOBri+RqyxNVxebspCckpX5WEG8H0qJ56cUBa+W7YqoT+csBkzWJTwQi3S
	OKkg8jZ9uQshHNbu48Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0k-00000007slL-0aiS;
	Mon, 21 Dec 2026 11:57:02 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0f-00000007skX-0Ecz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:00 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=j56lW60jhV0WDyh/m29w1fSijVtsaNE4iQglZdC29LY=;
	b=Swcr4u2HsoIzuXfm2Z+hu7nCJK5Ow+xvbiGvuQmAxifUinN0gaqUZVvUktLIt0s0NIl7wlwhf
	Q/IRal4ecAK3fUgxIlRnUgWLb/+HVcNM8BxZdv/f9GICCvzJMcgbifgb6CMP3OMyzdUp5b5gtP9
	jB+WkmdVqj0xt6s9S7I6U10=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jtGsY2X8yzRhWb;
	Mon, 21 Dec 2026 19:55:13 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7320840538;
	Mon, 21 Dec 2026 19:56:49 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 19:56:48 +0800
Message-ID: <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
Date: Mon, 21 Dec 2026 19:56:48 +0800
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
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <aykLUq5PNfLitGn2@willie-the-truck>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035657_737120_14FEC785 
X-CRM114-Status: GOOD (  12.06  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will,

在 2026/12/21 19:19, Will Deacon 写道:
> On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
>> Syscall User Dispatch (SUD) redirects syscalls issued outside a
>> userspace-specified address range to a signal handler.  Returning from a
>> signal while SUD is active executes the sigreturn syscall from the signal
>> trampoline, which must not be dispatched; with a locked selector this
>> recurses infinitely into the handler.
> 
> ... but why? This thing is basically a rootkit in a trenchcoat. Why do
> we want it on arm64? The original motivation for x86 was, I believe,
> related to running Windows games but we've already got enough craziness
> kicking around for that (e.g. broken emulation of split lock atomics)
> and so I don't think we should be adding more crap like this for a
> use-case that I frankly couldn't care less about.

SUD is not only a Windows-games feature: gVisor's systrap platform uses
PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:

https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b

gVisor is a container sandboxing runtime and already supports arm64;
without SUD, systrap has to fall back to a slower seccomp syscall
interception path on arm64.

The patch does not add a new feature or a new ABI. SUD is already
provided by the generic kernel code; the patch only implements the arm64
hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.

SUD is per-thread, opt-in and does not grant any privilege beyond what
the thread already has.

Measured on arm64 in a KVM Firecracker microVM with pinned vCPUs, gVisor
systrap getpid benchmark (1M calls, SUD vs no-SUD):

    2 vCPU: 4509.5 -> 4269.8 ns/op (5.3% savings)
    4 vCPU: 4369.1 -> 4175.4 ns/op (4.4% savings)
    8 vCPU: 4485.4 -> 4352.6 ns/op (3.0% savings)

Thanks,
Jinjie

> 
> Will


