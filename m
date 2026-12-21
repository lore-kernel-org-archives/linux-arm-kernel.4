Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E185606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E559eeON;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fsvGwk3M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iYxkI6mSPJ8KelQLg6PCRHsmvFhiITV2euHLMrXakfw=; b=E559eeONbeKMXs
	Drjhgc27cK8DRWOwlbnCRaTEAsJjwPJYFSy3C8E3FFItgkJZwA6FzQeKzl+tOpLI6BA7+4lRGaniz
	2niuIsSCasC6qxYllPqqKUPlTqyeUEHYDj4TOq+IcXcidvs3wE6k7SKtVQXEn7SawtrkQNcC1ex5+
	TO8slS1nvWkGaXu3FbnEDLLxKqyOVOwIEZ7D0JxFoEXqpIYIzIz8pHEfRofE0AhFg7QqUbIz74FHn
	v4pw02Wkb5CNRiklI9ejhnsOmalAngtmUuKN9zDdUJUGLAEuPt2qjwW/BOXfucO0CJAESE6+rO4y8
	B84dIDA0rSIy5UlvIF2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaEa-00000007gcW-3MBu;
	Mon, 21 Dec 2026 10:03:12 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaEY-00000007gbW-1d7e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 10:03:11 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 278101477;
	Mon, 21 Dec 2026 02:03:04 -0800 (PST)
Received: from [10.57.34.110] (unknown [10.57.34.110])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E91BE3F85F;
	Mon, 21 Dec 2026 02:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797847386; bh=BHVTm6+7QWbA8IxFTD9TpeXd5mNQ/IQxMKxF8su9IV8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fsvGwk3MvcWxKkne6ixwfpPHfveIz3PqDVIN0S1snuc8XZTVDAPDPVGXMWpTIo8NN
	 nx7xWsOIEaEcphfYIrdcHcJ+NMAK5g271MPSZmn3T2cdMZ0tyN+ktT0DUQLk0Kxf+g
	 wFbEbzAkZ0AyvcJtAQ0tELfjisZVa+LCWpxWdQLk=
Message-ID: <73a62a6c-624a-4cac-bad7-2ffc3188798a@arm.com>
Date: Mon, 21 Dec 2026 10:03:03 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] firmware: arm_rmm: Delay RMM activation
Content-Language: en-GB
To: Catalin Marinas <catalin.marinas@arm.com>,
 Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, kvmarm@lists.linux.dev,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Will Deacon <will@kernel.org>, Gavin Shan <gshan@redhat.com>,
 linux-arm-kernel@lists.infradead.org, linux-coco@lists.linux.dev,
 Steven Price <steven.price@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Sudeep Holla <sudeep.holla@arm.com>, Mark Rutland <mark.rutland@arm.com>
References: <20261203190500.429721-1-suzuki.poulose@arm.com>
 <20261203190500.429721-2-suzuki.poulose@arm.com>
 <sashiko-outbox-248492@kernel.org>
 <b58dd64c-58fa-47e8-b9f5-649b806e890c@arm.com> <ayV4DSrCOVzC3G-n@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <ayV4DSrCOVzC3G-n@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_020310_512173_76EF42C0 
X-CRM114-Status: GOOD (  24.95  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Catlain

On 18/12/2026 18:14, Catalin Marinas wrote:
> (replying to sashiko is annoying because it drops linux-arm-kernel and
> other recipients, then my filters move this into different mailboxes; we
> might as well get sashiko subscribed to linux-arm-kernel since these
> messages are cross-posted to other lists anyway)

Sorry, I missed adding the whole list back while replying.
Yes, it is really annoying when the Cc list gets dropped
and it is not natural, but I will get used to adding the
CC list back.

> 
> On Thu, Dec 03, 2026 at 10:51:14PM +0000, Suzuki K Poulose wrote:
>> On 03/12/2026 19:23, sashiko-bot@kernel.org wrote:
>>>> +/*
>>>> + * rmm_activate - Activate the RMM if it is usable.
>>>> + *
>>>> + * Returns 0 on success. i.e., when the RMM has been activated (or is already
>>>> + * ACTIVE).
>>>> + */
>>>> +int rmm_activate(void)
>>>> +{
>>>> +	int ret;
>>>> +
>>>> +	guard(mutex)(&rmm_mutex);
>>>> +
>>>> +	if (!READ_ONCE(rmm_ready_for_activation))
>>>> +		return -ENXIO;
>>>> +	if (READ_ONCE(arm64_rmi_is_available))
>>>> +		return 0;
>>>> +	if (READ_ONCE(arm64_rmm_active))
>>>> +		return -ENXIO;
>>>> +	ret = rmm_do_activate();
>>>> +	if (ret)
>>>> +		rmm_ready_for_activation = false;
>>>> +	return ret;
>>>> +}
>>>> +EXPORT_SYMBOL_GPL(rmm_activate);
>>>
>>> [Severity: High]
>>> Can rmm_activate() bypass the kexec and kdump guard when an image is
>>> preloaded before RMM activation?
>>
>>   We expect the users, KVM to activate at boot. On arm64,
>> KVM is always builtin. The PCI TSM IDE driver, not sure if that can
>> be built as a module and can be used without KVM. Anyways, I can
>> make this safe by using something like a refcount on RMM activation
>> "blockers"
> 
> Could we instead block kexec and hibernation based on kvm-arm.mode=rmm,
> similar to what we do for pKVM via cpus_are_stuck_in_kernel()? We can
> combine it with the boot-time probe so that we don't block kexec on a
> host without an RMM and save it to a ro-after-init flag. kexec,
> hibernation and rmm_activate() would all check this flag. It is fixed
> before user space starts. Interestingly, TDX goes the other way, it
> requires "nohibernate" on the command line before activating it.

That would work too, the only issue is that the kvm-arm.mode patches
are comin later with the CCA patches, unless Oliver & Marc are happy
to pull it in as separate patch. I could send something in the next
cycle.

> 
> For PCI TSM IDE, I guess we could refuse it without the kvm mode. When
> actually needed without kvm-arm.mode=rmm, we can make sure proper
> tear-down of delegated pages and RMM deactivation is possible. At that
> point we can also reduce the restrictions on kexec.

Ack

> 
> My proposal was deferred activation thinking it's the easiest but the
> actual problem to address was blocking kexec and hibernate simply
> because the firmware advertises the RMM even if no-one was using it.
> 

Agreed

Suzuki


