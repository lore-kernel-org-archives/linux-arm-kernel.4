Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD4B606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 13:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SS4v23In;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N2r0hqek
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yp3oFhRUuMxI2TkHAu8XtOBWK9ONvm2y2We1Rk5QTw0=; b=SS4v23InkMd3Yp
	tJK7Veff5zXKVGdeo5uwxTezbygrDAGfKcg1RWzUJErXrsFGBeXi+HEU4nTn8HuJ2jgmSswaYfhfn
	x4MVz+Uqeut1Goksf/0fM0OpvZJnxVsU/8/QLpvCJ4Vv+Ei8pGJBWj9lEu/3IvFAww3wWoOqwzWkQ
	7IZu7Flge0JmkylllW3U5e+beuTdtIKU+lsLmRFrjDwd0LwVifABONLLw8Ng5v9Evenaf4It3jC9K
	jaiM/VsmIk6fK4hV8el8aiFBqtjIhuIBNMcafT3gwv7AOAhqo0ve59Lcmw9etSKGU/SWsZTjLFKa2
	Bk7GoPjhu986QlHiIBgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGE4-000000008AH-3fXq;
	Thu, 31 Dec 2026 13:29:52 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGE1-0000000089s-3qT9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 13:29:51 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E814B497;
	Thu, 31 Dec 2026 05:29:43 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.83.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 827F43F85F;
	Thu, 31 Dec 2026 05:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798723786; bh=Get2deloRMsCh7yS+K6oPir4kaG0Gk29/c3mQUGZZBU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N2r0hqekCesTSVs06QE90Jj2RW7sthR2t2jolA7KBrecFK+Ifxx7/2M/Ll6IhELUx
	 mRpG/Htrujtqw0XpSPeCZqtYORHPdrCnXYj0NXHrMoYBiI3VznhqVsVmpDg2AqmJkr
	 wI9EkxuUtDSECudb5+2MaZOKVjFgpIBh9TMZKGe0=
Message-ID: <7226259e-058e-4db0-b7ac-b00c679f4d06@arm.com>
Date: Thu, 31 Dec 2026 13:29:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe
 failure and disable
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: james.morse@arm.com, reinette.chatre@intel.com, fenghuay@nvidia.com,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, corbet@lwn.net, ruanjinjie@huawei.com,
 driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
 <azVjdRdFjqLpoUVm@ashevche-desk.local>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <azVjdRdFjqLpoUVm@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_052950_111687_20BE9599 
X-CRM114-Status: GOOD (  15.44  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy,

On 30/12/2026 20:03, Andy Shevchenko wrote:
> On Wed, Dec 30, 2026 at 08:59:17PM +0800, Guangshuo Li wrote:
>> __setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
>> the per-CPU allocation both when probe fails after
>> mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
>> runtime while the platform driver remains bound.
>>
>> As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
>> patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
>> freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().
> 
> Can somebody explain why do we need this revert? Wouldn't be better to follow
> the used pattern and add respective cleanup calls?

You mean just keep the alloc_per_cpu() and add the required free_percpu()? Certainly doable but I don't know whether it
is better.
> 
> Using devm_*() and cleaning it explicitly should be well justified. Is the
> driver already using other devm_*() calls?

devm_kzalloc() is used in at probe in do_mpam_msc_drv_probe() to allocate the struct mpam_msc. This allocation last for
the whole usable lifetime of the driver. The complication is that the driver can become unusable until reboot as the
result of an MPAM error (e.g. an MPAM error interrupt or a communication failure with the MPAM firmware). As this isn't
a probe failure or detach the cleanup on MPAM error needs to be explicit. On MPAM error, mpam_disable() is scheduled the
msc are added to a garbage list in mpam_msc_destroy() and then free'd with devm_free() in free_garbage(). The garbage
handling avoids multiple waits for the srcu grace period. (The synchronize_srcu() in mpam_msc_destroy() is a mistake and
I will remove it shortly.) This error handling strategy is more complicated then I'd like so if you have any suggestions
on how to do it better they would be very welcome. Perhaps I could look into calling platform_unregister_driver() on
MPAM error.

Anyhow, for the moment do you think it is best to stick with alloc_per_cpu() or it is worth reinstating devm_free_per_cpu()?

> 

Thanks,

Ben

