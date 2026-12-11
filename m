Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA45606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JX/euhD9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HM16jpq+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DOGF2eYehh6hs1xk8izck/zaC+XoN0e35IhxF7goquQ=; b=JX/euhD9UVCcHa
	olnRDDCf6UGfJ9YSMQEcP1Ki8PKGvJxuY1SbhfTPx1DCPYs+WvuAQ/hQAeqwHd5FRHdpTF3M+Vuvk
	ao+I8xa+5kB07rJ7dib/KyXibjsnd0edgTxCqRC5OLFgALmvz6mGRTfQdr1tzeZSH2ROK1P0XJ/cT
	Baip7L1G5RdxZ1s9k8f/clErx2L9zjaXSRhdIr7NDt1nvufKcgoArLYqIBnjG3SB7nWF3tvTJQr/w
	FJ5XEuX9woo1TmjHVKqbqxJeH5aPVf86OkVW+lDKfE3BO3C4i+kBQmRPuZ+b444rnQE2pdJnQntUT
	ggsjDl8Db+bs4SdIvZag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwN9-0000000074q-0CH9;
	Fri, 11 Dec 2026 08:52:59 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwN6-00000000749-02TC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:52:57 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B184B1476;
	Fri, 11 Dec 2026 00:52:49 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7EF533F86F;
	Fri, 11 Dec 2026 00:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796979172; bh=jEh1k3ibZpT5zMjQO+qRLv38DKZNpkLf7a6933EZFeo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=HM16jpq+4lOei3HrQjQTg0aJmZ2hqYmejt771yR7Mf45uL5nqm9kH/t3sgg+GpvbC
	 jLYGorhWRd5NzWQrUoIvnLA/F5Xi/oM/ujUhHzUie5LYTotSM5ACyAQK2eyIpGu40K
	 Q+6iyv1PWzJ+A17iaCL9j8a3r6en30f+K231heY4=
Message-ID: <f55b0b42-24c3-4013-80ea-370b3e2cf56d@arm.com>
Date: Fri, 11 Dec 2026 08:52:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear
 device table size
To: Thomas Gleixner <tglx@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
 Timothy Hayes <timothy.hayes@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jonathan Cameron <jic23@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Fuad Tabba <fuad.tabba@linux.dev>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
 <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com> <87h5gmi27n.ffs@fw13>
 <axpqy3Exk62o2Utf@red-moon> <875wx1hysf.ffs@fw13>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <875wx1hysf.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_005256_441156_626E2CA9 
X-CRM114-Status: GOOD (  14.27  )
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

Hi Thomas,

On 10/12/2026 16:43, Thomas Gleixner wrote:
> On Thu, Dec 10 2026 at 10:03, Lorenzo Pieralisi wrote:
>> On Wed, Dec 09, 2026 at 10:17:00PM +0100, Thomas Gleixner wrote:
>>> device_id_cap is a compile time constant and this simplifies the
>>> condition and makes the code actually comprehensible.
>>>
>>> Let me think about how to deal with stable tags and merge conflicts....
>>
>> If that simplifies things we can drop this patch and send it when 7.4 lands,
>> we will deal with stable backport failures then owing to 0af298e62e5c (that
>> went in at 7.4-rc2 AFAICS).
> 
> Right. So I figured it out.
> 
> I merged it into irq/drivers, resolved the patch conflict and used the
> simplified version. Please verify that I got that right.

Thanks for figuring it out, and sorry for the mess. I've taken a look 
and the patches in irq/drivers look good, and I've just tested them 
without issues.

> 
> Merging that branch with Linus is not creating a conflict as git figures
> out that it only has to change that kcalloc() update.
> 
> Thanks,
> 
>          tglx

Thanks,
Sascha

