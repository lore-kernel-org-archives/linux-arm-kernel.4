Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CEC606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PT1Ra02+;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U9Mf4O6q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GKkiLyj3gbtL3j8vCX0AkILTyVsV0+TecQ867UZplAI=; b=PT1Ra02+R1fksq
	MNVdWNq1H73yQoYyYI9WoB7OZCaGg22YB3P/8wol+CmwJy2aHVjI9h0qFW1W06lWlwLS6BCqJr2LK
	2V2Cw/KlT49t7JoMXR+eBik54rm8ZZyjxVDWYqHM950p7+GvXOMGuS7fQwLvxcV4geXEr92YO4S1+
	ZGo8u4nog90cyP1q6gwPo1CNT51hEeMD/AoelwVIbNzcNnf/lrLj1Ot8+TyHNjiSBt9EvRTIAT9sa
	Y0e+ZyMukiMh5pjDTzV13m8hv81He2q3iR1zJOVpeKFPgQK3pfITKnuqXjKQdf2sNNnvcb2iVLKkv
	322hNDHzM6/tW4OXiJog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbigr-0000000GH95-0Y5C;
	Thu, 10 Dec 2026 18:16:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbign-0000000GH7X-41yQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:16:23 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 31F801476;
	Thu, 10 Dec 2026 10:16:18 -0800 (PST)
Received: from [10.57.54.4] (unknown [10.57.54.4])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 45CD33F632;
	Thu, 10 Dec 2026 10:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796926580; bh=pRcBWqfBNVU1xJ1gL0u3P3rWcNLWi7iUYEF6BUX9wHg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=U9Mf4O6qWae2U64CEpd8hOF74mvp/tNJF8wMxkErAm6Qkto934RZNgrQclT7CVonY
	 wEWZTN6GIRqDoljO1kevL9BYenKUe1leZpBgQpPT0z/0r1Crtm5drGeKZbt24Ffrxq
	 lrZejJ4vUmr9h0tCEI/9fwCsqAaUW4Kkl6nZ+t1A=
Message-ID: <160e7ab9-7139-47f0-b9df-fe231e3f93e9@arm.com>
Date: Thu, 10 Dec 2026 18:16:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator
 driver
To: Arnd Bergmann <arnd@arndb.de>, Sven Schnelle <svens@linux.ibm.com>,
 Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Hendrik Brueckner <brueckner@linux.ibm.com>,
 Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-4-svens@linux.ibm.com>
 <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
 <53949b15-1a97-4612-8d6a-c2084c736733@app.fastmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <53949b15-1a97-4612-8d6a-c2084c736733@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_101622_793591_2BD7823B 
X-CRM114-Status: GOOD (  19.13  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 5:40 pm, Arnd Bergmann wrote:
> On Thu, Dec 10, 2026, at 17:12, Robin Murphy wrote:
>> On 2026-12-10 2:42 pm, Sven Schnelle wrote:
>>
>> As far as the rest of the driver goes, the lack of any kind of
>> synchronisation is rather disconcerting. What prevents TTBR0_EL1 going
>> out-of-context while the accelerator is... accelerating? Certainly not
>> SVA, that's for sure.
> 
> The st64bv0 instruction in this case is safe because it is executed
> synchronously and there are no background memory accesses once the
> instruction is completed.

OK, then it would be nice if the patch made that clear. For all I know 
the payload of the ST64 might just be some source and destination buffer 
addresses and the return value signifies "you are number 37 in the 
queue, I'll have your result in 5 minutes."

It would not have been my first guess that you can offload enough useful 
work behind a single atomic memory operation without blocking 
asynchronous exceptions for an uncomfortably long time, but oh well, 
interesting!

> It is SVA in the sense that there is actual hardware using the
> process page table to access its memory transparently, but it is
> different from PCI SVA in the way it gets there, in particular
> not using ATS or SMMU.

I meant that if there _were_ anything asynchronous, the SVA framework 
would not help with managing it, since it is rather than point that the 
PASID context exists independently of CPU thread scheduling.

But now that you've said it, yes, I do firmly think that this is not 
"SVA", just like SPE and TRBE are not SVA either. There is no IOMMU, 
it's a CPU component using the CPU MMU to do CPU things; in this case 
apparently a clever trick to effectively implement custom data 
processing instructions without impinging on the ISA or system register 
space ;)

Thanks,
Robin.

