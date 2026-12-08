Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716C8606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RYcjT97R;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kcc2W0w1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2AbgA+DTgFCAF+Kiw8mCduFDEBLNVRQeROZKO+/H0aA=; b=RYcjT97Rd8toWd
	7ghsiTPb3R2t2LlMjd6kqSRPTibsy/CMb7DY/3lZrEbKq+YHkkqyUNXGozf0sQeVkJvoveSLhpQJK
	HgGxHbz7QVdi0kp1sbJBX0Py4rIb0z6afw5xZkP4t4QLXwC0cfjVHCyrCQBvsgGex46EH4SQzJSXp
	CLfe55H9Xisepz93p8Xfg6806u5QnQuCfSJ7koUeSpE4iQJgh+bRtLwbJDYffeO3Qf07ds2rWIZDu
	ZN3oVWeQEGp3G/AZOUEfzbawqoY1KetzIPLccunU31Ro2qQm1h/d/Z9ZgxUjjb+3kmJZNd5PE49+S
	cBOAds+sf965OT4cIeIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayJQ-00000009gfR-2qn9;
	Tue, 08 Dec 2026 16:45:08 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayJ5-00000009gb7-0FAZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:44:53 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 22FC81477;
	Tue,  8 Dec 2026 08:44:43 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6F8E43F86F;
	Tue,  8 Dec 2026 08:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748285; bh=X2c/V8s0mQg/pf5GYHIHrArwNFwrck6WmRygbNrM7RM=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=kcc2W0w1oiiIDmE2tweZb/LyqjFO2ZtuqZltqlbUhmBHMYwb6VuPOcOU87+VigwTf
	 RZNVXJgp7tiD8aFzAotrGzSgTXgXtWDe/GaX41nIDz/NUrNzfIkCiZLaFLGWeH6As6
	 eQPwntG4DkqRXDRCp9WweFbwIJzVaoSgm9fe5HVQ=
Message-ID: <a71ebb6b-a784-4ccc-9638-d4b9ae41ad73@arm.com>
Date: Tue, 8 Dec 2026 16:44:42 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 RESEND 0/3] arm_mpam: resctrl: Fix several CDP bugs
To: Jinjie Ruan <ruanjinjie@huawei.com>, james.morse@arm.com,
 reinette.chatre@intel.com, fenghuay@nvidia.com, jic23@kernel.org,
 tan.shaopeng@jp.fujitsu.com, zengheng4@huawei.com, gshan@redhat.com,
 linux-arm-kernel@lists.infradead.org
References: <20261208081506.3995558-1-ruanjinjie@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261208081506.3995558-1-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_084447_220964_B3201418 
X-CRM114-Status: GOOD (  11.71  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

On 08/12/2026 08:15, Jinjie Ruan wrote:
> Fix several mpam CDP bugs found by testing and AI review.
> 
> Changes in v5 resend:
> - Remove Cc stable for cdp only patch. (Ben)
> - v5: https://lore.kernel.org/all/20261118113532.638039-1-ruanjinjie@huawei.com/
> 
> Changes in v5:
> - Add Reviewed-by.
> - Rmove alloc_capable check when switch cdp.
> - Remove the unnecessary stable version.
> - Simplfify the commit message.
> - v4: https://lore.kernel.org/all/?q=arm_mpam%3A+resctrl%3A+Fix+several+CDP+bugs
> 
> Changes in v4:
> - Only enable CDP on a resource that supports it (Ben)
> - Limit num_rmids to the CLOSIDs in use with a simplified fix (Ben)
> - v3: https://lore.kernel.org/all/20261106081923.2333070-1-ruanjinjie@huawei.com/
> 
> Jinjie Ruan (3):
>   arm_mpam: resctrl: Leave CDP off when there are too few PARTIDs
>   arm_mpam: resctrl: Only enable CDP on a resource that supports it
>   arm_mpam: resctrl: Limit num_rmids to the CLOSIDs in use
> 
>  drivers/resctrl/mpam_resctrl.c | 39 ++++++++++++++++++++--------------
>  1 file changed, 23 insertions(+), 16 deletions(-)
> 

I've passed this series on to the arm64 maintainers and asked them to pick it up. [1]
Two of the commit messages are reworded for clarity but the patches remain the same.

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben

