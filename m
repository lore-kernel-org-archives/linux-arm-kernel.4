Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5691606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NNHWiORw;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NUZlKCcQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kcVemmIT8ZCTFBMOwCxFJTY9WxrDnb6UcAvMWvV4g7c=; b=NNHWiORwDmjKPt
	q1G1seSB94fmkqCLlRpEJn2uXNqi6Tlf/JuaXMhsOptrwTgANZwIIL9UPAhfV8lvwwHXOcp3rTctX
	dHE0x72/dvu9VL5oJNY2c03QZqIZSOOfqN6zB1uVfTSkCD5GLrUM/lxGoAmG4Hu+9mzw85w9Uj40Y
	7xMlGuKI/JfXk6rujLXjULrXrXABKARzky+crvW+ME5zLBQ35j/+gy66B+vihI1XU/XIXHAOP0dib
	sCMHb/UduiXSqzpAVG5hRpCiIzzijbq1npZQusYdjRkUeXk19Aut7bhj4owTqpN/jaHoxiH5g/m1K
	VDLIVmWn0GMYp1wjcX9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacAd-00000006d04-0tze;
	Mon, 07 Dec 2026 17:06:35 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacAY-00000006czX-3bb7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:06:32 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 426091476;
	Mon,  7 Dec 2026 09:06:24 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4E88D3F7B4;
	Mon,  7 Dec 2026 09:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796663187; bh=Om/T3GWaoo0+pC39TF10jninnuL5q/aL+uINJ08cFfw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NUZlKCcQCeyK6Ae5iIKzyhVmA0W1A4s9ycTSRMK9LEi+M75fk09XLsTZpGXvGYH3N
	 cj4sm0NCZr2+mtg6SvkQbyIAs+ezntdyA/Wzwq8Ew/jQ/Sf2PJUOKnlwrCUUrv9/d4
	 Ah14jIbPQAtU4P1ZqW92fJ+7ZQzQ+J5P2PaEwymk=
Message-ID: <fb92024c-ec80-45ec-b6dc-742cfa1abd64@arm.com>
Date: Mon, 7 Dec 2026 17:06:23 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: resctrl: reset a CPU's default PARTID/PMG when
 it comes online
To: Fenghua Yu <fenghuay@nvidia.com>, James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Will Deacon <will@kernel.org>,
 Dave Martin <Dave.Martin@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Kevin Huang <kevinhuan@nvidia.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261207155635.28851-1-fenghuay@nvidia.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261207155635.28851-1-fenghuay@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_090630_942729_F2749B7D 
X-CRM114-Status: GOOD (  18.61  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fenghua,

On 07/12/2026 15:56, Fenghua Yu wrote:
> The per-CPU default PARTID/PMG survives CPU offline, and
> mpam_thread_switch() installs it for a default-group task. resctrl puts
> an onlined CPU in the default group, but mpam_resctrl_online_cpu() never
> resets the per-CPU value, so a CPU offlined from a group with a bandwidth
> limit comes back in the default group still applying the old group's
> PARTID. A default-group task on it stays throttled until the CPU is
> explicitly reassigned.

Oops

> 
> Reset the CPU to the default group's closid/rmid from the arch online
> hook before resctrl_online_cpu(), as x86 does with clear_closid_rmid()
> in resctrl_arch_online_cpu().
> 
> Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
> ---
>  drivers/resctrl/mpam_resctrl.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 5468367776e2..63d3846b4e3a 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -1803,6 +1803,16 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
>  		}
>  	}
>  
> +	/*
> +	 * The per-CPU default PARTID/PMG outlives CPU offline and is what
> +	 * mpam_thread_switch() installs for a default-group task. resctrl
> +	 * puts an onlined CPU in the default group, so give the CPU the
> +	 * default group's values too. Otherwise it keeps the policy of the
> +	 * group it was in when it went offline.
> +	 */
> +	resctrl_arch_set_cpu_default_closid_rmid(cpu, RESCTRL_RESERVED_CLOSID,
> +						 RESCTRL_RESERVED_RMID);

Why did you choose to fix this in the architecture code? To me it seems that, whilst this is an MPAM
specific bug, the policy of a CPU coming back online in the default group is a cross-architectural
concern that should be managed from resctrl. How about calling
resctrl_arch_set_cpu_default_closid_rmid() from resctrl_online_cpu() and dropping the arch specific
handling in x86?

Thanks,

Ben

> +
>  	resctrl_online_cpu(cpu);
>  
>  	return 0;


