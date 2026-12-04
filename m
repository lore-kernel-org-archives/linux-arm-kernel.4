Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D82D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0BY1rzO/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MMNGmMkQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject
	:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2KE7zYtICsj5Y/Si26qErggD/f51UPYvTn0GJ3Z8wqw=; b=0BY1rzO/yVwCJivF2p4bIvwfGP
	vENRQP1wStEcF+hTwv3m6CUdh5VXzdbfNtt1tUytENXQGWLmb3RigixAPCbf8ZTW4axUuVuIyY3jT
	27li5FcHL/oothGnJFoE8+wIESQ330zPPjzNVApVVH65tw10SOa11M027S2aqjTBHxEyEKDQIiP9P
	YetIMWOCgT9N79um4l8/J8LcPiy3WswbHGIZwA1pGLm0hs0aN6GA8DcxloOLuZmTUGkOZQ0yy4NQj
	5pjAuGFdbS04nz1ZkRtECj0mwJm3Re8RYO55hsSUPvtbOnDGb6v5zL3aU+kZei6250pAkL47cBhhn
	gZdVFRJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXmX-000000019NK-0hyj;
	Fri, 04 Dec 2026 18:13:17 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXmT-000000019Lr-2sbH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:13:15 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8382D14BF;
	Fri,  4 Dec 2026 10:13:09 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2B70C3F632;
	Fri,  4 Dec 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796407992; bh=5ntRiQsFazFw0t70GOEpAquIdovRpUv8DKVVhBRxhcE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MMNGmMkQa01cpkI7HyI6+yMjLg+f5Q0DHDTnmpBcmqvGPlUziEm0NaB5RUw/lMXJr
	 wmC8XiPmOZperTjDRuUej87PfS6Ys8OLhz2POBnCRvdo41vIw6ghMSS2ybNU2GRX3L
	 qjvvEfqfAbYe+8nPhaN3GLgPJxYLOBT7I6D18tWA=
Message-ID: <8bc04b31-e100-4d0b-8913-6ca6c4da88a1@arm.com>
Date: Fri, 4 Dec 2026 19:13:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] firmware: smccc: lfa: Fix deterministic v5 issues
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
 <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_101314_417701_694D945B 
X-CRM114-Status: GOOD (  14.50  )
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
Cc: mark.rutland@arm.com, salman.nabi@arm.com, lpieralisi@kernel.org, linux-kernel@vger.kernel.org, sudeep.holla@kernel.org, nirmoyd@nvidia.com, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

many thanks for taking care and sending this out!

I was waiting for a Sashiko review, which oddly enough took a few days, 
and was now working my way through the comments, reworking some parts on 
the way.

On 12/3/26 02:38, Jiangtian Feng wrote:
> Hi Andre,
> 
> This small series addresses four deterministic issues in the public v5
> LFA series. The first three correspond to review comments from
> Vedashree and Nirmoy; the DT IRQ lifetime issue was found during a
> follow-up review of the rollback path.
> 
> Please consider folding these into the next LFA revision if useful.

Thanks, I will have a more thorough look next week, but on the first 
glance this looks good. Some parts I have addressed myself here already. 
I also reworked the component update path, I think this should address 
some race conditions.

I will try to send out a new version next week, with hopefully all the 
problems solved - famous last words ;-)

Cheers,
Andre

> The changes are limited to PRIME completion handling, nested CPU
> hotplug locking, probe/notification rollback, and DT IRQ mapping
> lifetime. Larger inventory transaction, lifetime and BUSY handling
> questions are intentionally left out.
> 
> Only build and static validation have been completed. Real EL3
> firmware, notification and activation testing has not been run.
> 
> Thanks,
> Jiangtian
> 
> Jiangtian Feng (4):
>    firmware: smccc: lfa: Stop PRIME retry after completion
>    firmware: smccc: lfa: Drop nested CPU hotplug read lock
>    firmware: smccc: lfa: Fix probe and notification rollback
>    firmware: smccc: lfa: Close DT IRQ mapping lifetime
> 
>   drivers/firmware/smccc/lfa_fw.c | 64 ++++++++++++++++++++++-----------
>   1 file changed, 43 insertions(+), 21 deletions(-)
> 


