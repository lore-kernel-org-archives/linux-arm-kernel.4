Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481B3606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c1CZGsWF;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CJeBtLZK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pSs9AjqN7jP+RG/2D2s8sfE64bURdsZp/Yz1Yc/FWzA=; b=c1CZGsWFdzNYkf
	axYnB4ych7zPpJJnASfWXma3JLsV3Udkjy2ygMb/82jOYHIV/l3Y5q13Orv3DhzGw6aB1Ox2gZxG2
	wVfigzldYgpFohmXZHAtqGuVM9FG5EIgfI8j9oJsJWRGeu8/kZ/xOe3BwPRHg0YyLVnQ2lP+oOBwN
	P6kEH97sAskvYnASTohmdRdjGnOB/2kwC9lcO32g4wGeGVIR92TXezKRvG5kaREaK7ff/IR3n6AgE
	iz47NZDH8DPdBWal84HUQePed6OPNG8J3S8Sr3F05Vm5GiJsuxlw0Cw27OeuqjZxJT4tEeq6Z090j
	vSLkbrHk9F6HpwROOiMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYysk-0000000DY6B-080a;
	Thu, 03 Dec 2026 04:57:22 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYysf-0000000DY44-09gS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 04:57:21 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=pSs9AjqN7jP+RG/2D2s8sfE64bURdsZp/Yz1Yc/FWzA=;
	b=CJeBtLZKT/jh7jJmdgTNJgMsYwHtHFfet+PE/emFqOFDfheZjLYJCsZ9ckrQ5vLxRjqBIud3J
	rk20moiSiU0Xj8FtPPy18yGVm6um8GmUSB1B8ZBV1Q2kzNaYFTX+BSP8l2Y1QojkBOiuynQfTcR
	KHHSJL1wy4m7c4DHsGrgy2M=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jg2Q56rM1z1T4Fl;
	Thu,  3 Dec 2026 12:55:57 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id D8AC84056E;
	Thu,  3 Dec 2026 12:56:58 +0800 (CST)
Received: from [10.67.120.103] (10.67.120.103) by
 kwepemr100010.china.huawei.com (7.202.195.125) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Thu, 3 Dec 2026 12:56:57 +0800
Message-ID: <0a0952f9-30b3-4799-b3fc-fb871a7f40d8@huawei.com>
Date: Thu, 3 Dec 2026 12:56:57 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 13/15] KVM: arm64: Add HDBSS buffer size ioctl for
 dirty-bitmap mode
To: Leonardo Bras <leo.bras@arm.com>
CC: <maz@kernel.org>, <oupton@kernel.org>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <corbet@lwn.net>, <pbonzini@redhat.com>,
	<yuzenghui@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian11@h-partners.com>, <liuyonglong@huawei.com>,
	<tangchengchang@huawei.com>, <yezhenyu2@huawei.com>, <yubihong@huawei.com>,
	<linuxarm@huawei.com>, <joey.gouly@arm.com>, <kvmarm@lists.linux.dev>,
	<kvm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <fuad.tabba@linux.dev>, <mark.rutland@arm.com>,
	<seanjc@google.com>, <rdunlap@infradead.org>, <linux-doc@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <skhan@linuxfoundation.org>
References: <20260929103655.85107-1-zhengtian10@huawei.com>
 <20260929103655.85107-14-zhengtian10@huawei.com> <auioRICO9Frhk-zT@LeoBrasDK>
 <5a096cca-713a-4449-83dc-c763dc06c085@huawei.com>
 <au30PSHX_UBIIx_Y@LeoBrasDK>
From: Tian Zheng <zhengtian10@huawei.com>
In-Reply-To: <au30PSHX_UBIIx_Y@LeoBrasDK>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemr100010.china.huawei.com (7.202.195.125)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_205718_426757_8B5AC1B9 
X-CRM114-Status: GOOD (  25.09  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/6/2026 11:37 PM, Leonardo Bras wrote:
> On Fri, Nov 06, 2026 at 06:27:27PM +0800, Tian Zheng wrote:
>>
>>
>> On 11/2/2026 11:12 PM, Leonardo Bras wrote:
>>> On Tue, Sep 29, 2026 at 06:36:53PM +0800, Tian Zheng wrote:
>>>> In dirty-bitmap mode, a larger HDBSS buffer lets the guest dirty more
>>>> pages between VM exits, at the cost of memory. The default of one page
>>>> per vCPU is a reasonable starting point, so allow userspace to opt
>>>> into a larger buffer via KVM_CAP_ARM_HDBSS_BUFFER_SIZE.
>>>>
>>>> The size is specified in bytes through KVM_ENABLE_CAP and must be a
>>>> power of two in [PAGE_SIZE, SZ_2M]: the upper bound is the largest
>>>> HDBSSBR_EL2.SZ encoding, and the power-of-two requirement matches the
>>>> buddy allocator. It must be set before any vCPU is created: -EINVAL
>>>> after vCPUs exist, -EBUSY if already set.
>>>>
>>>> The capability is rejected in dirty-ring mode, where the size is
>>>> pinned by kvm_arch_dirty_ring_size_updated().
>>>>
>>>> KVM_CHECK_EXTENSION returns the configured size for a VM, or SZ_2M
>>>> when queried globally with a NULL kvm.
>>>>
>>>> Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
>>>> ---
>>>>    arch/arm64/kvm/arm.c     | 34 ++++++++++++++++++++++++++++++++++
>>>>    include/uapi/linux/kvm.h |  1 +
>>>>    2 files changed, 35 insertions(+)
>>>>
>>>> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
>>>> index 5a7046acb62e..eadbf3a88d31 100644
>>>> --- a/arch/arm64/kvm/arm.c
>>>> +++ b/arch/arm64/kvm/arm.c
>>>> @@ -19,6 +19,7 @@
>>>>    #include <linux/kvm.h>
>>>>    #include <linux/kvm_irqfd.h>
>>>>    #include <linux/irqbypass.h>
>>>> +#include <linux/log2.h>
>>>>    #include <linux/sched/stat.h>
>>>>    #include <linux/psci.h>
>>>>    #include <trace/events/kvm.h>
>>>> @@ -203,6 +204,31 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
>>>>    		r = 0;
>>>>    		set_bit(KVM_ARCH_FLAG_EXIT_SEA, &kvm->arch.flags);
>>>>    		break;
>>>> +	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE: {
>>>> +		u64 size = cap->args[0];
>>>> +
>>>> +		if (!system_supports_hdbss())
>>>> +			break;
>>>> +		if (kvm->dirty_ring_size)
>>>> +			break;
>>>> +		if (size < KVM_ARM_HDBSS_DEFAULT_SIZE ||
>>>> +		    size > KVM_ARM_HDBSS_MAX_SIZE)
>>>> +			break;
>>>> +		if (!is_power_of_2(size))
>>>> +			break;
>>>> +
>>>> +		mutex_lock(&kvm->lock);
>>>> +		if (kvm->created_vcpus) {
>>>> +			r = -EINVAL;
>>>> +		} else if (kvm->arch.hdbss_buffer_size) {
>>>> +			r = -EBUSY;
>>>> +		} else {
>>>> +			kvm->arch.hdbss_buffer_size = size;
>>>> +			r = 0;
>>>> +		}
>>>> +		mutex_unlock(&kvm->lock);
>>>> +		break;
>>>> +	}
>>>>    	default:
>>>>    		break;
>>>>    	}
>>>> @@ -500,6 +526,14 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
>>>>    		else
>>>>    			r = KVM_ARM_EAGER_SPLIT_CHUNK_SIZE_DEFAULT;
>>>>    		break;
>>>> +	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE:
>>>> +		if (!system_supports_hdbss())
>>>> +			r = 0;
>>>> +		else if (kvm)
>>>> +			r = kvm->arch.hdbss_buffer_size ?: KVM_ARM_HDBSS_DEFAULT_SIZE;
>>>
>>> This whole thing of allowing hdbss_buf_size to be set only once makes
>>> everything more complex. Why do we have this limitation again?
>>>

Hi Leo,

I'll drop the -EBUSY gate on hdbss_buffer_size:

```
+		} else if (kvm->arch.hdbss_buffer_size) {
+			r = -EBUSY;
```

On the ioctl design itself, I have two points: one on freeing the 
buffers, one on when the size can change.

**when to free the buffers:**

I will free at vCPU destroy only, which means the buffers live from the
first enable until the vCPU is destroyed.

The alternative is freeing at disable, but the RELOAD request we send
when disabling only guarantees that every vCPU has left the guest; the
flush runs after the request IPI is acknowledged, so freeing right after
the request returns would race an in-flight drain. Moving the drain
ahead of the request-ack point would mean draining with interrupts
disabled, which is milliseconds on a full buffer. So vCPU destroy is the
simplest correct point.

>>> I mean, if we want to restrict size changes after the first hdbss buffer
>>> gets allocated, it makes sense, other than that, I would like to understand
>>> the reason for that.
>>>

Based on the above freeing design, the second point is about when 
userspace is allowed to use this ioctl to configure the size.

We adopt lazy allocation to save memory, which means the buffers are
allocated at the first dirty-logging enable and freed only at vCPU
destroy, so a VM that never migrates never allocates them. Given that,
the remaining question is **when the size can be changed** (there are three
methods):

- Allow changes only before the first vCPU is created. The size is a 
setup parameter: no extra state, no races.

- Allow changes any time before the first HDBSS enable. This needs a 
flag recording that the first enable happened, and the ioctl has to take 
the memslot lock to serialize against a concurrent enable.

- Allow changes any time HDBSS is off, even after an enable. This means 
freeing the old buffers from the ioctl: serialize against concurrent 
enables, drain in-flight exit-path drains, then free and let the next 
enable allocate at the new size.

I think the first two are reasonable. I'd also like to hear your opinion 
on this, and I'd really appreciate a reply whenever you get a chance.

>>> Thanks!
>>> Leo
>>
>> Hi Leo,
>>
>> You're right, I re-examined the whole flow and the "set once"
>> restriction isn't actually needed. I'll remove it.
>>
> 
> Awesome, thanks!
> Leo

Thanks,
Tian

