Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D29A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ISwsXkCs;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dUPXOqvM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NF97B7d4geniLtc5p4Z/eD3qnl7hUAH/Xb5kOMIAfnA=; b=ISwsXkCsF3gKcn
	XocnOmGlj+QaDUtDour+9STuOGUqDL5Y70KIN3w/2u79Y1NKWuXabwj1f9py5QVhCWgOUSFtTcZdw
	9nP9VjY8GB/CnS7iJOYTNIhAgmWMqNFJQNjZoZvUIgfv/DGi2gHb+fV3/2ggEeXfxN3LdNjgPJG/H
	TrI+KWjBCK+V9J9y5tWChT7xDMEbZumCHVILoN15BrHazXuvjFRhgao6DbmTzs5PhRK79GHNtZd5z
	8vM4y8Co4KcMG2TijADvt1uR7e7GSYDBKsvCD7pAQr3MicIdbfhpiQLXQjxAcLEORtd5bZdwzJX2k
	MdPfdQ6WvWN3hek25Yxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9gz-0000000Ga0Z-1TEv;
	Thu, 17 Dec 2026 11:30:37 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9gw-0000000GZzV-3k2h
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:30:36 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 234311476;
	Thu, 17 Dec 2026 03:30:29 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.171])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 533E13F86F;
	Thu, 17 Dec 2026 03:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507031; bh=V67UgwYadDDNOjunvNqOgMN/i2OLbC/lbI8Ll34AeYo=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=dUPXOqvM7B/naQYGEJ+qbxcX8DYUaKEClWN/J6RSOjh0W7l/Gp4xncr3kLvnD3b64
	 FLdMMJXEIm2m6xgShE8PlcfuB4Vl1DTfwXU7LcTyxVJoX5+3/Lmgww3CqPH8ZGbsGX
	 CyFZCH9YD/Og5ZIYu64q3yrKT/iCOEspTFAB++HY=
Message-ID: <36a24fea-d68a-40c1-9156-212f81e9eae5@arm.com>
Date: Thu, 17 Dec 2026 11:30:28 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH] arm_mpam: Use fsleep() for the NRDY wait
To: Jinjie Ruan <ruanjinjie@huawei.com>, james.morse@arm.com,
 reinette.chatre@intel.com, fenghuay@nvidia.com, jic23@kernel.org,
 tan.shaopeng@jp.fujitsu.com, catalin.marinas@arm.com,
 linux-arm-kernel@lists.infradead.org
References: <20261217091236.1288224-1-ruanjinjie@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261217091236.1288224-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033035_016072_E0C991D9 
X-CRM114-Status: GOOD (  21.28  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

On 17/12/2026 09:12, Jinjie Ruan wrote:
> From: Yifan Wu <wuyifan50@huawei.com>
> 
> mpam_msmon_read() waits out the interval an MSC needs before a
> not-ready counter can be read again. The interval is converted with
> usecs_to_jiffies() and slept with schedule_timeout_uninterruptible().
> usecs_to_jiffies() rounds a sub-jiffie interval up to one jiffie, so
> an interval of tens of microseconds results in a wait of at least
> one jiffie, 4ms with HZ=250.


I see, that's not ideal.

> 
> A control group's mondata file is served by reading the monitor
> counters of every monitor group below it, and each read that reports

I don't think there is any need to go into resctrl details here. Each monitor read uses a separate delay because we are
allowing for monitors to be reused.

> 'not ready' pays this jiffie-granular wait as part of the same
> userspace read. The file read takes tens to hundreds of times longer
> than the interval the MSC needs.

Have you measured this?

> 
> fsleep() sleeps for at least the requested interval with hrtimer
> granularity, 

This is only true for intermediate length sleeps. For short sleeps fsleep() uses a busy wait and for longer sleeps the
same jiffies based method is used.

The body of the commit message should message that fsleep() will be used for the NRDY as in general the commit message
body should stand alone without needing to refer to the subject line.

The patch itself looks good.

Thanks,

Ben

and is uninterruptible on every path.
> 
> Fixes: 823e7c3712c5 ("arm_mpam: Add mpam_msmon_read() to read monitor value")
> Signed-off-by: Yifan Wu <wuyifan50@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  drivers/resctrl/mpam_devices.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 27abf60f4d67..bd72c84fc622 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -11,6 +11,7 @@
>  #include <linux/cacheinfo.h>
>  #include <linux/cpu.h>
>  #include <linux/cpumask.h>
> +#include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/errname.h>
>  #include <linux/errno.h>
> @@ -1662,7 +1663,6 @@ int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
>  {
>  	int err;
>  	struct mon_read arg;
> -	u64 wait_jiffies = 0;
>  	struct mpam_class *class = comp->class;
>  	struct mpam_props *cprops = &class->props;
>  
> @@ -1686,10 +1686,7 @@ int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
>  
>  	err = _msmon_read(comp, &arg);
>  	if (err == -EBUSY && class->nrdy_usec)
> -		wait_jiffies = usecs_to_jiffies(class->nrdy_usec);
> -
> -	while (wait_jiffies)
> -		wait_jiffies = schedule_timeout_uninterruptible(wait_jiffies);
> +		fsleep(class->nrdy_usec);
>  
>  	if (err == -EBUSY) {
>  		arg = (struct mon_read) {


