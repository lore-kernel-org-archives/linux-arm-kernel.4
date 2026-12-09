Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC5C606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MqMwElWj;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZzdK++SO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9wGohv5DzXoNztaKXbo1JGV1bGutJ5zKOOFtchUw/BA=; b=MqMwElWj/pSC3R
	YfySx4qmSQhW/MFYTTAXj9ets1fwg3jsUFJx/FozJkowVVaYjPX1H0aCIl01WQpr9YW9HUl1IP4x1
	mR8CM1EEl5MTfxI00ll5JuQKYi1eqxGs3E2ZAjvbJZySdEoaFze1rgqAq3zDX2fVVHeg37YpFQDBD
	taDbCQHG7ILhLNpl6hqkgdXkRajpEOOH+rgk3ZnvHI//O1TvUjIMhih41cMKBdYJC1Li8fLaZklNZ
	AcZ/WSYRyszTRYv6RkqhQHIsWm3Nrd3NnukYhznc8oW5gKD2JLrnAP6Zz5wh2UdtDluEpp06ZOmcY
	nG4zBYF4k9tMuMs1aJQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKY7-0000000CdE9-0JGL;
	Wed, 09 Dec 2026 16:29:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKY3-0000000CdDb-4BCm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:29:45 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8327E143D;
	Wed,  9 Dec 2026 08:29:40 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AF8153F871;
	Wed,  9 Dec 2026 08:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796833783; bh=OiJ11N4fBBSndgYck0WeMlAersvqGcggo8Cj2wRAsws=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZzdK++SO/OadpUXl6H3LKtjwNWL5Q0o11vS1AfNb8dfXO4UK0grUlukmeHzDkxkjJ
	 w8ETF6mE3C4Mohif89Vpe24FEam7lnur+ung03pyJP7gJ9IpqFrb14d36AZ6zsUyf1
	 DvXuE1VM7ZZ8zA0YOobO7yOZ4WoQLVwJVUgQ5KTg=
Message-ID: <3e813698-e720-4961-a53e-078182a793d0@arm.com>
Date: Wed, 9 Dec 2026 16:29:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/13] irqchip/gic-v5: Fix misc IRS and ITS host driver
 issues
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
 Timothy Hayes <timothy.hayes@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jonathan Cameron <jic23@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Fuad Tabba <fuad.tabba@linux.dev>, Sashiko AI <sashiko-bot@kernel.org>
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
 <877bhkjkh6.ffs@fw13> <axl6sflO_1AuzuOM@red-moon>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <axl6sflO_1AuzuOM@red-moon>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_082944_546623_C40C82AE 
X-CRM114-Status: GOOD (  17.22  )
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

On 09/12/2026 15:58, Lorenzo Pieralisi wrote:
> On Tue, Dec 08, 2026 at 08:32:37AM +0100, Thomas Gleixner wrote:
>> On Wed, Nov 25 2026 at 14:40, Sascha Bischoff wrote:
>>> This series fixes issues in the GICv5 host IRS and ITS drivers.
>>>
>>> The ITS invalidation serialisation fix addresses Sashiko's report of a
>>> race between event and device invalidation commands [1]. The other
>>> patches fix IRS allocation and routing, ITS table selection and cache
>>> maintenance, ACPI coherency handling, and resource cleanup. The IRS
>>> synchronisation change prepares for upcoming KVM callers.
>>>
>>> Since v2, Fuad reported missing cache maintenance and L1 invalidation
>>> when allocating an L2 device table, as well as unsafe table cleanup
>>> after a hardware timeout [2]. This revision includes his L2
>>> device-table cache-clean patch and fixes for L1 invalidation and the
>>> host ITS timeout paths. The L2 IST timeout patch is deferred at
>>> Lorenzo's request while he reworks the approach.

Hi Thomas, Lorenzo,

>>
>> I wanted to pick this pile up, but stumbled over the following:
>>
>>      1) All but patch 3 have a Fixes tag
>>
>>      2) Patches 4,5,6,8,9,12,13 have a cc:stable. The others not..
>>
>> That's confusing at best and I have no idea what's the plan here.

Yeah, sorry for that. I'll repost these shortly with what Lorenzo 
suggests below.

I'll put the current Patch #3 at the end as it addresses an upcoming 
issue, and leave off the Cc:stable and Fixes trailers.

> 
> Sorry Thomas. I think that all fixes should go to stable and the non-fix
> either moved to the end of the series or be resent as a standalone patch
> so that it can be queued separately - whatever is best for you.
> 
> The series needs to be resent anyway since a tiny change spotted by Fuad
> is required on patch 9.
> 
> Thanks,
> Lorenzo

Thanks,
Sascha


