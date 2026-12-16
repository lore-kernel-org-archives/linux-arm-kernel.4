Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15F0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dTtBJQ7Q;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CCLsU3w/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PNmnSs0EHLpsoxf60Stghuro/i6ZkODfWzI/Qe2H+l4=; b=dTtBJQ7Qj+2YRAMnC466C4qi0J
	L/aD1kvrEqJer9ew3BkL8SJnPMxXTgsJIxSO5Dtf0xD6QOjoguNuOWeawr9LqwuGKtgpkN+4vP6ci
	Tn2gfs5/nuhHwtAooucw5nQ7eRlhDPrOeUjpXc7+ufURegZxpA13S2u/Qdo/Eo2uREQ4rFm4B2NSu
	X1jdR+bGNYTfIBcaOpQsXk/M7WNXCE0X09F54g8Oioz09vAHqNNjQhHcQdpFMIL4KddX3f8wG54Q/
	tZvO0yqQ1wlAb1zTkUf48InB/qXaGyZ5a801924UOZOitXfcz7/U0xxrywE9E0eWzFplAGzhGJLNk
	hx5/eyXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqco-0000000E8t5-2lUy;
	Wed, 16 Dec 2026 15:09:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqcl-0000000E8ri-0p2s
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:09:01 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 963001476;
	Wed, 16 Dec 2026 07:08:54 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 761F53F632;
	Wed, 16 Dec 2026 07:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797433737; bh=u0iJFNu1iveHlDsUzIepEnnjwuLM/4ofFtIwoulMS6g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CCLsU3w/Y2Gy3NGrQf2UQkHju0sdvN+tln0IEDTIr75qXZRFxTS0IMOHv7vthQzD5
	 Kg9tobwYf25o9XZDbt9eyV7zwvW0KpoOVOi8gXFNT5r0qlBjmRreDXaQYPoDiueyrC
	 qeDBPeC6GpXVjGwKkTww9ias9BPTyO40vaEZUaUA=
Date: Wed, 16 Dec 2026 15:08:53 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Troels Vognbjerg <hekatombe@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: SMCCC v1.1 register clobbering on Qualcomm Glymur
Message-ID: <ayKphRtVkbZn13tj@J2N7QTR9R3.cambridge.arm.com>
References: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_070859_510339_9F356037 
X-CRM114-Status: GOOD (  18.87  )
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

On Sun, Dec 13, 2026 at 12:55:32PM +0100, Troels Vognbjerg wrote:
> Hi,

Hi,

> While testing a KASAN-enabled kernel on ASUS Zenbook A14 (UX3407NA,
> Qualcomm Glymur, BIOS 316), I encountered an early boot panic in
> arm_smccc_hypervisor_has_uuid().
> As far as I can tell this is caused by Glymur firmware clobbering the
> x4 register during the SMC call.
> Changing arm_smccc_hypervisor_has_uuid to explicitly declare x4–x17
> as potentially clobbered by the SMC call made the kernel bootable again.
> However the system still struggles with odd lockups and spontaneous resets
> that I haven't been able to pin down the reason for.
> 
> The panic message:
> [    0.000000] KernelAddressSanitizer initialized (generic)
> [    0.000000] psci: probing for conduit method from DT.
> [    0.000000] psci: PSCIv1.1 detected in firmware.
> [    0.000000] psci: Using standard PSCI v0.2 function IDs
> [    0.000000] psci: MIGRATE_INFO_TYPE not supported.
> [    0.000000] psci: SMC Calling Convention v1.1

Given FW rports it implements SMCCCv1.1, this is a clear FW bug, and
presumably it might be clobbering registers across other SMCCC calls.

From SMCCCv1.1 onwards, registers r4 to r17 must be preserved unless
they contain results. The SMCCC spec is pretty clear about that. See
section 2.6 ("SMC32/HVC32 argument passing"), and section 2.7
("SMC64/HVC64 argument pass") in DEN0028:

  https://support.arm.com/documentation/den0028/hb/

Is there any way to report this bug to Qualcomm?

Mark.

> [    0.000000] Unable to handle kernel paging request at virtual
> address dfff800000000000
> [    0.000000] KASAN: null-ptr-deref in range
> [0x0000000000000000-0x0000000000000007]
> [    0.000000] Mem abort info:
> [    0.000000]   ESR = 0x0000000096000044
> [    0.000000]   EC = 0x25: DABT (current EL), IL = 32 bits
> [    0.000000]   SET = 0, FnV = 0
> [    0.000000]   EA = 0, S1PTW = 0
> [    0.000000]   FSC = 0x04: level 0 translation fault
> [    0.000000] Data abort info:
> [    0.000000]   ISV = 0, ISS = 0x00000044, ISS2 = 0x00000000
> [    0.000000]   CM = 0, WnR = 1, TnD = 0, TagAccess = 0
> [    0.000000]   GCS = 0, Overlay = 0, DirtyBit = 0
> [    0.000000] [dfff800000000000] address between user and kernel address ranges
> [    0.000000] Internal error: Oops: 0000000096000044 [#1] SMP
> [    0.000000] Modules linked in:
> [    0.000000] CPU: 0 UID: 0 PID: 0 Comm: swapper Not tainted
> 7.4.0-rc6-next-20261211-ux3407-kasan-00292-gc06b7be638e4 #43
> PREEMPT(undef)
> [    0.000000] Hardware name: ASUS Zenbook A14 (UX3407NA) (DT)
> [    0.000000] pstate: 604000c9 (nZCv daIF -ALLINT +PAN -UAO -TCO -DIT
> -SSBS BTYPE=--)
> [    0.000000] pc : arm_smccc_hypervisor_has_uuid+0x164/0x1b0
> [    0.000000] lr : kvm_init_hyp_services+0xbc/0x1a0
> [    0.000000] sp : ffff800088717bd0
> [    0.000000] x29: ffff800088717c40 x28: 000000000000000a x27: 0000000000000018
> [    0.000000] x26: 0000000000000001 x25: ffff80008a0bafe0 x24: 00000000b06ce000
> [    0.000000] x23: 00000000b05cf81c x22: ffff80008a6acc80 x21: ffff80008a6ac000
> [    0.000000] x20: 0000000000010001 x19: 1ffff000110e2f8a x18: 000000000000000a
> [    0.000000] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000000
> [    0.000000] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000000
> [    0.000000] x11: 0000000000000000 x10: 0000000000000000 x9 : 0000000000000000
> [    0.000000] x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
> [    0.000000] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
> [    0.000000] x2 : 0000000000000000 x1 : dfff800000000000 x0 : 0000000000000000

It looks suspiciously like all of x0 to x17 have been clobbered here,
given they're all zero.

If we want to bodge around this in the kernel, we'd need to rework the
way we make calls generally, to not inline those, and go through the
SMCCCv1.2 assembly wrappers. That'll be painful, and this is a pretty
blatant spec violation, so if we can get Qualcomm ot fix their firmware
it'd be far preferable.

Mark.

> [    0.000000] Call trace:
> [    0.000000]  arm_smccc_hypervisor_has_uuid+0x164/0x1b0 (P)
> [    0.000000]  kvm_init_hyp_services+0xbc/0x1a0
> [    0.000000]  psci_probe+0x2f4/0x320
> [    0.000000]  psci_0_2_init+0x20/0x38
> [    0.000000]  psci_1_0_init+0x1c/0x68
> [    0.000000]  psci_dt_init+0xd4/0x130
> [    0.000000]  setup_arch+0xf8/0x170
> [    0.000000]  start_kernel+0x9c/0x520
> [    0.000000]  __primary_switched+0x8c/0xa0
> [    0.000000] Code: f2b0c000 52800000 d2d00001 f2fbffe1 (f821689f)
> [    0.000000] ---[ end trace 0000000000000000 ]---
> [    0.000000] Kernel panic - not syncing: Attempted to kill the idle task!
> [    0.000000] ---[ end Kernel panic - not syncing: Attempted to kill
> the idle task! ]---
> 
> The relevant KASAN configuration is:
> CONFIG_KASAN=y
> CONFIG_KASAN_GENERIC=y
> CONFIG_KASAN_INLINE=y
> CONFIG_KASAN_STACK=y
> CONFIG_KASAN_VMALLOC=y
> CONFIG_KASAN_EXTRA_INFO=y
> 
> Best regards
> Troels Vognbjerg

