Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFDE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dHgmVjgV;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=araehcIO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:CC:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L2t8AapWvULS7WTFqitt/B676LgMbfjN8XNVNduxto8=; b=dHgmVjgVANJL3z
	BpAKD2+117+f078ToTn0F2+dazOc8P6YEPxyg9RWMYkAG00wMNabDbYNOzWZ216PgGViB7/68GCr5
	fCKmu30fUGWZRTbUqnaVhS0uILE6izdshnlea6GMSZv0/y0MABnkGtXwA0n13F0KgS0XXEfKTibnn
	D5ZnfjrAo9A2KC2ZgijpAVgLGJY6IFqbB81K7mK1020ORpxZQka4L49Cb0dGLo3JnjNK/NYQ+s4qb
	FBh1RjmggIZmPiAbQXPdpIjAJEVKcH/XL9X4AjpPWyrgD3bcaE40nWEqOGPaKnbcRYWKlAKftU8eH
	HKZlwxhI22KW2OsPohcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeASJ-0000000GhXA-1Y3k;
	Thu, 17 Dec 2026 12:19:31 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeASD-0000000GhVj-37xi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:19:29 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=L2t8AapWvULS7WTFqitt/B676LgMbfjN8XNVNduxto8=;
	b=araehcIO3L3n/E7Njuq4D+Swetpr1KXxTvm7Yn0ispyiNaE7aWZBrJLoBrYdO4Tzm+gBqEEfw
	6EFMYhID0J+nj84UA8XmYEqp+gmFkAIwW+qkrafbkdLmcQ00eM6x0AcZ0EjpeIwHK+um8+UblE4
	zYrJh+sM9meIzfSwsKwO3Ko=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jqqY836DGzRhR3;
	Thu, 17 Dec 2026 20:17:32 +0800 (CST)
Received: from kwepemo100012.china.huawei.com (unknown [7.202.195.139])
	by mail.maildlp.com (Postfix) with ESMTPS id 2F2244057D;
	Thu, 17 Dec 2026 20:19:06 +0800 (CST)
Received: from [10.67.120.222] (10.67.120.222) by
 kwepemo100012.china.huawei.com (7.202.195.139) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 20:19:05 +0800
Message-ID: <1428aa66-76bc-460e-8766-7fda1cd4a5b6@huawei.com>
Date: Thu, 17 Dec 2026 20:19:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: Use fsleep() for the NRDY wait
To: Ben Horgan <ben.horgan@arm.com>, Jinjie Ruan <ruanjinjie@huawei.com>,
	<james.morse@arm.com>, <reinette.chatre@intel.com>, <fenghuay@nvidia.com>,
	<jic23@kernel.org>, <tan.shaopeng@jp.fujitsu.com>, <catalin.marinas@arm.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261217091236.1288224-1-ruanjinjie@huawei.com>
 <36a24fea-d68a-40c1-9156-212f81e9eae5@arm.com>
From: wuyifan <wuyifan50@huawei.com>
CC: Yifan Wu <wuyifan50@huawei.com>
In-Reply-To: <36a24fea-d68a-40c1-9156-212f81e9eae5@arm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo100012.china.huawei.com (7.202.195.139)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_041926_839951_2BF898E0 
X-CRM114-Status: GOOD (  17.02  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

On 12/17/2026 7:30 PM, Ben Horgan wrote:
> Hi Jinjie,
>
> On 17/12/2026 09:12, Jinjie Ruan wrote:
>> From: Yifan Wu <wuyifan50@huawei.com>
>>
>> mpam_msmon_read() waits out the interval an MSC needs before a
>> not-ready counter can be read again. The interval is converted with
>> usecs_to_jiffies() and slept with schedule_timeout_uninterruptible().
>> usecs_to_jiffies() rounds a sub-jiffie interval up to one jiffie, so
>> an interval of tens of microseconds results in a wait of at least
>> one jiffie, 4ms with HZ=250.
>
> I see, that's not ideal.
>
>> A control group's mondata file is served by reading the monitor
>> counters of every monitor group below it, and each read that reports
> I don't think there is any need to go into resctrl details here. Each monitor read uses a separate delay because we are
> allowing for monitors to be reused.
Yes, for sure. This is to emphasize that the above issue
is particularly pronounced in the control groups of multiple
monitoring groups, especially after the introduction of additional
monitoring groups by narrow partid. For details, see
https://lore.kernel.org/all/20261214125548.532139-1-ruanjinjie@huawei.com/
>> 'not ready' pays this jiffie-granular wait as part of the same
>> userspace read. The file read takes tens to hundreds of times longer
>> than the interval the MSC needs.
> Have you measured this?
For example, in the control group of one hundred monitoring groups, the
cumulative delay is one hundred times the delay of a single monitoring
group. The error caused by low-precision delay becomes unacceptable.
>> fsleep() sleeps for at least the requested interval with hrtimer
>> granularity,
> This is only true for intermediate length sleeps. For short sleeps fsleep() uses a busy wait and for longer sleeps the
> same jiffies based method is used.
>
> The body of the commit message should message that fsleep() will be used for the NRDY as in general the commit message
> body should stand alone without needing to refer to the subject line.
Thanks for your feedback. The commit message will be fixed.
> The patch itself looks good.
>
> Thanks,
>
> Ben
>
> and is uninterruptible on every path.

Best Regards

Yifan


