Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A8B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MBS3iD+a;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=scXP8BDP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s24QVB7qXncpXg+DDKWDbZ3KNq0jw7OEU2tcfRFtblQ=; b=MBS3iD+aS0LGiA
	nW5Tc3vgY4SG8mKuRoVk2m71jOyro+3nMA0Jn9dEPfLmn8PPSvduvJaoLy/u4qozhe86/0ZmPj2j0
	C1wzbdtzYawveUE0LJpWuMZMq3nEAX4nD0wuX7Rl+xO+a93G18n25XjOpzVaJntsMmDtFs5GGItFI
	9TtQCSY5DaNDWB8lg0q2RxB6MqfTsOnmiFoHJbf9CJ+cGGv318JC0lUDNshpTPbvOIsnUWxsIsr9K
	pj9RtihRYR0rj6zsWLsaXt1J2xuyWMOfw70PkgoqvkM2UtnVCQOtBp7OYFoBwPC/mmJgKd9nyqzzf
	y3mJ08U7qPBZJhPUlTxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsAn-000000038HZ-3dEm;
	Mon, 30 Nov 2026 03:35:25 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsAj-000000038GI-1bbV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:35:23 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=s24QVB7qXncpXg+DDKWDbZ3KNq0jw7OEU2tcfRFtblQ=;
	b=scXP8BDPqlu/SpLg2RNbJjpiWlfX9FnbS1f1veAHkc5jm5N5GArOX9oVGshDJWWhte/iUQTEb
	Gd2RADqxpcmWOSWkC+c+SFyuOKxsM15hXBE405Pdi2ABhYLXMHDaf+1so9n4ec1dAd9VgGZQ6mg
	6ZAdpp5BdTRUD83HxPrx4Ms=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jd8lw2crJzRhsR;
	Mon, 30 Nov 2026 11:34:52 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D1D7740561;
	Mon, 30 Nov 2026 11:35:13 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:35:12 +0800
Message-ID: <a10363a6-a5a5-4ba6-b0f1-0ef641f83518@huawei.com>
Date: Mon, 30 Nov 2026 11:35:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] arm64: entry: sdei: save and restore PMR for
 pseudo-NMI
To: Ada Couprie Diaz <ada.coupriediaz@arm.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>, Vladimir Murzin
	<vladimir.murzin@arm.com>, James Morse <james.morse@arm.com>, Usama Arif
	<usama.arif@linux.dev>, Marc Zyngier <maz@kernel.org>, Kiryl Shutsemau
	<kas@kernel.org>, Breno Leitao <leitao@debian.org>, Doug Anderson
	<dianders@chromium.org>, Linus Walleij <linusw@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>, Thomas Huth <thuth@redhat.com>, Dawei Li
	<dawei.li@linux.dev>, mrigendrachaubey <mrigendra.chaubey@gmail.com>,
	<kernel-team@meta.com>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261123171557.140944-1-ada.coupriediaz@arm.com>
 <20261123171557.140944-3-ada.coupriediaz@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261123171557.140944-3-ada.coupriediaz@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_193522_227755_DA035EEC 
X-CRM114-Status: GOOD (  23.14  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/11/24 1:15, Ada Couprie Diaz 写道:
> When using pseudo-NMIs, the PMR affects if IRQs are disabled
> and is not updated by the CPU on exception entry/exit. It must be saved
> and restored to/from pt_regs, as the DAIF bits are, so that
> `regs_irqs_disabled()` can reliably work with pseudo-NMIs.
> 
> We do so in the regular entry path, and set it to a known value
> reflecting that DAIF is masking all interrupts.
> Do the same for SDEI, as it can interrupt the kernel at any point
> and does not mandate firmware to touch PMR, but does mandate masking DAIF.
> 
> This makes `regs_irqs_disabled()` reliable in the SDEI handler with
> pseudo-NMIs enabled, which is critical as the return path to the kernel
> depends on if the interrupted task had IRQs disabled or not.
> This also avoids returning to the interrupted task with a different PMR
> and a possible DAIF/PMR mismatch, as expected by the rest of the kernel.
> 
> Fixes: 133d05186325 ("arm64: Make PMR part of task context")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ada Couprie Diaz <ada.coupriediaz@arm.com>
> ---
>  arch/arm64/kernel/entry-common.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/arch/arm64/kernel/entry-common.c b/arch/arm64/kernel/entry-common.c
> index cb122163a68d..91afd1a36ec6 100644
> --- a/arch/arm64/kernel/entry-common.c
> +++ b/arch/arm64/kernel/entry-common.c
> @@ -1067,6 +1067,16 @@ __sdei_handler(struct pt_regs *regs, struct sdei_registered_event *arg)
>  	else if (cpu_has_pan())
>  		set_pstate_pan(0);
>  
> +	/*
> +	 * Regular kernel entry saves and resets the PMR to align with DAIF,
> +	 * but __sdei_asm_handler() does not ; do it now.
> +	 */
> +	if (system_uses_irq_prio_masking()) {
> +		regs->pmr = read_sysreg_s(SYS_ICC_PMR_EL1);
> +		write_sysreg_s(GIC_PRIO_IRQON | GIC_PRIO_PSR_I_SET,
> +				SYS_ICC_PMR_EL1);
> +	}

Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>

> +
>  	/*
>  	 * Nothing saved the interrupted context's exception registers on the
>  	 * way in, and it may be in the middle of exception entry or return
> @@ -1110,6 +1120,9 @@ __sdei_handler(struct pt_regs *regs, struct sdei_registered_event *arg)
>  	write_sysreg(far, far_el1);
>  	write_sysreg(vbar, vbar_el1);
>  
> +	if (system_uses_irq_prio_masking())
> +		write_sysreg_s(regs->pmr, SYS_ICC_PMR_EL1);
> +
>  	return ret;
>  }
>  #endif /* CONFIG_ARM_SDE_INTERFACE */


