Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAFE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jygcemj2;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AIuQIWyq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x2SAjeDsi+0EgfGBNZo6SLEbzxKfpa8nzrIjB9gmmOk=; b=jygcemj2yI4CKQ
	sPnxMetE6SJx8mkUWSKqx2bg8BclJCtyM3dKEDKObwCR9uyoTMLus8XNcvrJEx/fDNy2IHF2lPrjp
	eHIjVpcRMVnJV/3cMHcqvB13DKTpJVb70c7cK/1CmDMwSKo8u6bX5VuBS3J9lI7Erc6po4azSpYlq
	bBO2fQTYbqre+znQb06HYI40LJfmkkZaV0n913UP6VkIt4YtkvECSd6WjpkP8FMAbjwpb+EzbsX5x
	ea+esc1wz4rcfqiRybLRe6Us/SxYPCN3tPRNo7Ys4cHlY+9atlm3CipA2gjfwRvKR2HZd7CGlUvwF
	JaZ162oG6MSBwGZTE8Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn9s-0000000DZ29-3CIa;
	Wed, 16 Dec 2026 11:26:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn9h-0000000DYwy-1wRH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:26:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 86066143D;
	Wed, 16 Dec 2026 03:26:39 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.93.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E8A13F86F;
	Wed, 16 Dec 2026 03:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797420402; bh=2EQlvekuvB0mko4KWlAenERBMipPckRH/kWFbGWDPCc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AIuQIWyqJwxDxShaprJ0P4WWnl/4R0Q0V9kkCSnXRvyjPiQcR6DI2ClkTS0/JBS++
	 4aDxyMufuymzz+t6zpF/VCk7Ptx6X3eRzmZuR/HgGBm31ftO3yxFxDgjDIS/KZqJvD
	 oQ2cBr4ZrdmOSq/FG+hw0kZZLW4yl0X58n+tBgOA=
Message-ID: <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
Date: Wed, 16 Dec 2026 11:26:32 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: Yin Li <yin.li@oss.qualcomm.com>, James Morse <james.morse@arm.com>,
 Rob Herring <robh@kernel.org>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
 Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, "ping.li" <leeonion.muyu@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>, Drew Fustini
 <fustini@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
 trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
 ganapatrao.kulkarni@oss.qualcomm.com,
 Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
 Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
 devicetree@vger.kernel.org
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
 <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_032645_789368_E47CF723 
X-CRM114-Status: GOOD (  30.91  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yin,

On 16/12/2026 10:17, Yin Li wrote:
> 
> 
> On 12/16/2026 5:52 PM, Ben Horgan wrote:
>> Hi Yin,
>>
>> On 16/12/2026 01:45, Yin Li wrote:
>>>
>>>
>>> On 12/15/2026 6:57 PM, Ben Horgan wrote:
>>>> Hi Yin,
>>>>
>>>> On 14/12/2026 14:55, Yin Li wrote:
>>>>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>>>>
>>>>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>>>>> cannot be probed yet.
>>>>>
>>>>> Add support to discover memory-controller MSCs from the device tree:
>>>>> derive the component id from the NUMA node and create a 'memory' class
>>>>> RIS, and treat a memory parent as accessible from all CPUs.
>>>>>
>>>>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>>>>> [ morse: split out of a bigger patch, added affinity piece ]
>>>>> Signed-off-by: James Morse <james.morse@arm.com>
>>>>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>>>>     for component_id and compare against ~0U; drop the arm,mpam-memory
>>>>>     handling (a phandle to an external memory node), unsupported by
>>>>>     arm,mpam-msc.yaml ]
>>>>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>>>>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>>>>> ---
>>>>>    drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>>>>    1 file changed, 29 insertions(+), 15 deletions(-)
>>>>>
>>>>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>>>>> index bc8d45a3a392..51cb7e691e1a 100644
>>>>> --- a/drivers/resctrl/mpam_devices.c
>>>>> +++ b/drivers/resctrl/mpam_devices.c
>>>>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>>>>                      u8 ris_idx)
>>>>>    {
>>>>>        int err = 0;
>>>>> -    u32 level = 0;
>>>>> -    u32 cache_id;
>>>>> +    u32 class_id = 0;
>>>>> +    u32 component_id = 0;
>>>>>        struct device *dev = &msc->pdev->dev;
>>>>> +    enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>>>>        struct device_node *cache __free(device_node) = NULL;
>>>>>        struct device_node *parent __free(device_node) = of_get_parent(np);
>>>>>          if (of_device_is_compatible(parent, "cache")) {
>>>>>            cache = of_node_get(parent);
>>>>> +        type = MPAM_CLASS_CACHE;
>>>>> +    } else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>>>>> +        type = MPAM_CLASS_MEMORY;
>>>>>        } else {
>>>>> -        /* For now, only caches are supported */
>>>>> -        cache = NULL;
>>>>> -        return err;
>>>>> -    }
>>>>> -
>>>>> -    err = of_property_read_u32(cache, "cache-level", &level);
>>>>> -    if (err) {
>>>>> -        dev_err_once(dev, "Failed to read cache-level\n");
>>>>> +        /*
>>>>> +         * For now, only caches and memory controllers are
>>>>> +         * supported.
>>>>> +         */
>>>>>            return err;
>>>>>        }
>>>>>    -    cache_id = cache_of_calculate_id(cache);
>>>>> -    if (cache_id == ~0U) {
>>>>> -        dev_err_once(dev, "Failed to calculate cache-id\n");
>>>>> -        return -ENOENT;
>>>>> +    /* Determine the class and component ids, based on type. */
>>>>> +    if (type == MPAM_CLASS_CACHE) {
>>>>> +        err = of_property_read_u32(cache, "cache-level", &class_id);
>>>>> +        if (err) {
>>>>> +            dev_err_once(dev, "Failed to read cache-level\n");
>>>>> +            return err;
>>>>> +        }
>>>>> +        component_id = cache_of_calculate_id(cache);
>>>>> +        if (component_id == ~0U) {
>>>>> +            dev_err_once(dev, "Failed to calculate cache-id\n");
>>>>> +            return -ENOENT;
>>>>> +        }
>>>>> +    } else if (type == MPAM_CLASS_MEMORY) {
>>>>> +        err = of_node_to_nid(np);
>>>>> +        component_id = (err == NUMA_NO_NODE) ? 0 : err;
>>>>> +        class_id = MPAM_CLASS_ID_DEFAULT;
>>>>>        }
>>>>>    -    return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>>>>> +    return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>>>>    }
>>>>>      static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>>>>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>>>>        } else {
>>>>>            if (of_device_is_compatible(parent, "cache"))
>>>>>                get_cpumask_from_cache(parent, &msc->accessibility);
>>>>> +        else if (of_device_is_compatible(parent, "memory"))
>>>>> +            cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>>>
>>>> How does this work? I thought you were allowing the memory MSC to be at root level.
>>>>
>>>
>>> Hi Ben,
>>>
>>> Yes, this series supports memory-controller MSCs only as direct children of the DT root, as shown in the binding
>>> example. The existing root-level path in update_msc_accessibility() handles them, so they never reach this branch.
>>
>> What's the benefit of having a special case for MSC at memory controller under root rather than having them always under
>> memory? Do you have a DT system with an MSC at the memory controller. I think we need a dts to justify this addition to
>> the binding.
>>
> 
> Hi Ben, Ping
> 
> Ping posted the DTS excerpt below in the v4 discussion. On his SoC,
> the MSC sits on the DDR egress path and has its own MMIO window. It
> isn't a sub-block of the memory controller, so the DTS places it
> directly under the root rather than under a /memory node:
> 
>     ddr_msc: msc@2238000 {
>         compatible = "<vendor>,<soc>-ddr-qos",
>                  "arm,mpam-memory-controller-msc",
>                  "arm,mpam-msc";
>         reg = <0x0 0x02238000 0x0 0x1000>;
>         arm,not-ready-us = <10>;
>     };
> 
> https://lore.kernel.org/all/20261105055347.947416-1-leeonion.muyu@gmail.com/
> 
> Ping tested on this hardware and confirmed that the MSC probes from
> DT and that bandwidth allocation and mbm_total_bytes monitoring work
> through resctrl.
> https://lore.kernel.org/all/20261111130457.4143667-1-leeonion.muyu@gmail.com/
> 
> If you'd like a board DTS patch as well, I'll check with Ping whether
> he can post one.

It would be good if there is one. I expect it's still at the experimenting on fpgas stage though. I am not going to
impose any extra prerequisites for new DT bindings over what is imposed by the DT maintainers but I was under the
impression that fpga wouldn't count as a real user. Please let me know if I've interpreted the situation correctly or not.

Thanks,

Ben

> 
> Thanks,
> Yin
> 
> 
>> Thanks,
>>
>> Ben
>>
>>>
>>> I missed the "memory" parent check. I'll drop it in v7.
>>>
>>> Thanks,
>>> Yin
>>>
>>>> Thanks,
>>>>
>>>> Ben
>>>>
>>>>>            else
>>>>>                dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>>>>        }
>>>>>
>>>>
>>>
>>
> 


