Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA64606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t5nTorl0;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IlRHRjTP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CRYku+3orofNz+LSfhDiUo9Hymqx97bLGNuayLYFF5o=; b=t5nTorl0vwlh3w
	sB3/b5aNBFvfoi6w2Pia/CwIAaxoYYp217Bc0Mqez2txiFG70vjtLJb+gZMnmwBzzEDSjvTSSBH87
	rbZzJF9Pu7wPnex1lQZr2MAxmuOYwPyDLcdl3XbL5duXLz294A0sZVdL+F48q0/hpWV/tZQK/P8dD
	7TnrXjGGaG/yr3MwIdkKyOxKauyOpejj20GRoKngtutB+O0MhypaaDk4dY7dCPsNjoU5AzV0PuIVz
	Uevrd3jQ6aBcp6SMzmjJS4xPO8/E/RkaoYXVve8vh2hmji5ZUFcdPxUdxF3sFRaF68vaaxJNT97F4
	7QRpHrewkt+J6A4Q/0lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjaT-0000000BUmv-4Bgr;
	Wed, 02 Dec 2026 12:37:30 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjaR-0000000BUlx-24L8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:37:29 +0000
Received: from [192.168.1.10] (unknown [52.172.102.222])
	by linux.microsoft.com (Postfix) with ESMTPSA id 0C52B20B7166;
	Wed,  2 Dec 2026 04:37:21 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0C52B20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796215044;
	bh=CRYku+3orofNz+LSfhDiUo9Hymqx97bLGNuayLYFF5o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IlRHRjTPrCGsTLjQiKLUNVqOyheDwubFgZEZLBlGYK55wl/HAh+53lcxgpCBcleen
	 T5NNa/nSJimRIuVHq6CaSuWl2ojUDfLP93nAub5xWwMbVzMWxWVYaBsjV545EamaD+
	 60QgHbtHrCHORpTUuka0HnIDNFD3sX0Jm/2LiJEU=
Message-ID: <487d56d5-c127-44d9-8cd2-025e4d03224e@linux.microsoft.com>
Date: Wed, 2 Dec 2026 18:07:20 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] soc: xilinx: Fix event manager CPU hotplug state
 cleanup
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
 saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
 tgopinath@linux.microsoft.com, tejas.patel@xilinx.com,
 rajan.vaja@xilinx.com, abhyuday.godhasara@xilinx.com,
 gregkh@linuxfoundation.org
References: <20261130094513.2454356-1-ptsm@linux.microsoft.com>
 <20261130094513.2454356-3-ptsm@linux.microsoft.com>
 <aw_3jX3VFxe4PzsY@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <aw_3jX3VFxe4PzsY@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_043727_570973_DB2D42D0 
X-CRM114-Status: GOOD (  11.11  )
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



On 02-12-2026 16:18, Srivatsa S. Bhat wrote:
> On Mon, Nov 30, 2026 at 01:45:13AM -0800, Prasanna Kumar T S M wrote:
>> On driver removal, the event manager removes the CPUHP_AP_ONLINE_DYN
>> CPU hotplug state instead of its actual state. This can leave the event
>> manager callbacks dangling. Use the actual CPU hotplug state during
>> driver removal.
>>
>> Hotplug registration failures are also ignored, allowing probe to
>> succeed without the callbacks needed to enable event interrupts on
>> CPUs brought online later.
>>
>> This is found by code inspection.
>>
> 
> Same minor nit in the changelog for this line as for patch 1/2, but the patch
> looks good to me otherwise.

There was a ask to share the repro steps and the failure signature in 
v1. It is very difficult to reproduce in my setup so I have shared this 
info for clarity.

> 
>> Fixes: c7fdb2404f66 ("drivers: soc: xilinx: add xilinx event management driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>> Reviewed-by: Jay Buddhabhatti <jay.buddhabhatti@amd.com>
> 
> Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> 
> Regards,
> Srivatsa


