Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8B3606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oZSfF/2s;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PrZZ2m+t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RD4gDkO1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VZ/4nidLGgqaJ+YulqY9RExCzfw8sBANewLdtbx7rso=; b=oZSfF/2sOvwhAt
	W1dQFNTNxjnF/iS5bOwBcJRXhzlyuqjz+XGRiKVXS0oZgv+3pTDY8RS9MmhF3kU98GBre7cVNs00/
	F4DZz3gCLySsL2rdJ6hermmpJXBGewMt7CsJrQuMOGkKyWTS4IpZQuTNfMiPzpIlQssTYJ9cmrHmE
	x7uLeN6bR5qcwlqtxavJbRx67mYkoi83j/MFvxTPbOlksZmTsiy4xqfv+E1pvBI8FlZNMvSC+LRd7
	ouPSfvi2XjE66UTTV9Qab17XnshLjKkbaBSeACFmD1XjCywn81jV4ngz68aIT/BbE84HhAVzxHy+H
	JW+qdn0sus9eOXJUrGOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLR6-0000000Cq5V-2VVt;
	Wed, 09 Dec 2026 17:26:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLR3-0000000Cq4i-05tC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:26:35 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FokWG3665739
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 17:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VZ/4nidLGgqaJ+YulqY9RExCzfw8sBANewLdtbx7rso=; b=PrZZ2m+tqb3o3l/4
	AC3y6TikYR0mVhflEBBg3a+7QwK9SL/G7fSgOeYL+dtP43OkCgKIHYhWA3R3mbtp
	k0oogWR7GzJaVxUiHOzA9/YVJM7LzsIZV83/kc//PZcDf63JsGX2IzSrmLnpcR/v
	1rEi4ur7O/dyishNuRC//S/nGRgjFv+p6wkoD+ZIEPd+Q6Ppdduenv0wY1/NoWqv
	cwXCbMzV+9HIEQHCibzcatU1+STxnBRJ6/UU6XmP3a6kmelAiE5lN/7G+EkD/U7w
	If8WU+QNzGF9D1RY2vdYlKfPHtmvb1xyY2YsfEK1+gP1N9Uw+SW3m60jP2NGqme7
	HEl+BQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abyn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 17:26:31 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f9631cso17334455ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796837190; x=1797441990; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZ/4nidLGgqaJ+YulqY9RExCzfw8sBANewLdtbx7rso=;
        b=RD4gDkO1/146a7hdeNDsYXHLEuGZ01fIobgEjO1LyqzdHQKvpK0/L57ewxRzAgS1Jz
         AZ138q2XuKWRzXkebxjTih5ged/TT3kUIjl1LQbg2BNpZ2zon0sjICGcqicCYiIZ7i+f
         Ovb5FqNqD3SPkVh7lG8vYAxRo5swfwyEWyx0tbQ31/PaitMSidx4z3HvO3wC8Et1lEqp
         xuWVAsL5EHi5a9QfSZLuhEwJnP415tLFNE22dkAPeMKr8r0rawVCvtKpULnp/ZbrFsvU
         tz4Vxz6MMzshjGPKpyywvX8Y5OgiqoXtHetoKwtzbAEf0ea2RLBmkv0byywsGErVrx59
         P+og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837190; x=1797441990;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZ/4nidLGgqaJ+YulqY9RExCzfw8sBANewLdtbx7rso=;
        b=rXKPD58w5gfJ+fTbGtI8Pz6oxmDxQTs+Q8IPEyNQs42pSX/+TsJpiJ8dhxwaeZS1ij
         JYimllN+KohbYC1+1DcgacSex58N6XQwQ3rrFfL7ysQ9i2y9/8DLje3J/5LaPvExXVCS
         QQWyxUY2mWsbYKP6MWHhElHIK3wcZTKQ7xczeBMEewIdq9KfgFKOj78iCUw7ubAykVdY
         eg/PeHSIfYAxVgwDAql5XY3H+Bb/UDWoD6TyH5QQZQYdzHBdI4ofjEeR2sNUlE8pR2z/
         fmPUejvCDchnat06+0GrBO4kK+ov+VjZs3pMj64nO7BwUYoSU17Qlh3Hm+piyQZhU2ob
         nVUg==
X-Forwarded-Encrypted: i=1; AL+hErFvhHuL0HCSqDpKzu/PBbjLblTSAZCvAKmHk71QxLszAG0FjEcum47xyRW05RepE8CTF+xrd9g6w/yYkMM82eXQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHMQR2oy6pj/TtM6RhatwC8+Deqq1kdS4UYEs+q9YXOluE9q2lD
	MblKga9NJ2E6KyI4tPlkEl6FxhuL83G0tRX9ZzMvZAKiOlBycPoWR8jolJgoZgh1HiWU2b/dsHp
	5t5bW/4E6tGzeYjoK1663EZ8tWUUrP17Xa8lAIPCj41O2/ZAp2esCKZdeP/OmAuhGgze9eYBuco
	EiAQ==
X-Gm-Gg: AZFdTZfQixboYIt284VKSufhyVJ6XjhcBFw/TQFuPpW+ZilgDyZuAT6BQh71U6z79mO
	xF5jqJ0jcHJNwMDHr1j9jZUGxQQYrA8jUzbhuuAWt/2v2ON/BAIbpUcv1Tk76b9MV4UoPgD2Oqd
	5mofnVikZB/4ldTpqS8rEt/zhTacfRnDhBVZhJC25X0KrIXvFyZQSHCirqqflG5kk0FvzLqBj+/
	NdRRuRiSwbKAaT5W1+UzHq4hZUrCM9JbFnIHfQrNT3in1IcQaMxhRI90xT3l8dyASISJU+g8IH8
	h9BxRM4FGOAmsQjkoXZTt2LslCjAmsZKwi9oPNbQ9Kz0xQFj+W5Vv2s/BP6/H7AxyrAOGa96/cZ
	OaCZ1mVUOcXsoNTBL8l8dgfGTQxcpCCr3GtD4oHM0Yqq1aAykm3AbpkXTPUa6O2LeEqqosbKnvV
	N4AQ==
X-Received: by 2002:a17:903:24c:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f42c43602fmr36528205ad.37.1796837190051;
        Wed, 09 Dec 2026 09:26:30 -0800 (PST)
X-Received: by 2002:a17:903:24c:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f42c43602fmr36528025ad.37.1796837189621;
        Wed, 09 Dec 2026 09:26:29 -0800 (PST)
Received: from [192.168.0.4] ([183.83.138.158])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de24fsm21056125ad.51.2026.12.09.09.26.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:26:29 -0800 (PST)
Message-ID: <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 22:56:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
 <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b198f47 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=wmAobgfnpG+IN+BnlS451Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=4VoMbCqYQFeeGk6kBl4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: PQOPE6jxSlCuKfHcGLn8104P4jQT513o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfXxB1FMznDu6d/
 Xbd/L5UwTlP+gPdYxAExt1vebIZ4O3Qyei4sPPZ0W7qAouWJnBPyOXBZVDng9VEVMKMs5aMdVWQ
 npGphPDUO8F4cyWQqxYgrP4zCqmjbKRtQYqaj1O9pmL4LIj7kDGEft1NrIaV9hFx6frIHyez5BF
 CgdZG6nn3m3UYAdOv6oXp8eTIyByfKqL/bFudHQjFlF/aOUBQdei/dSiylyiRgd3hiYiWGTqxJe
 bF5UK7+Gwckk8J6XAbR0fHScMqhv0l4TUxAODoLF06tVnOkGsaSBCI55i2imoegS33/zod5GEvH
 vf6FYRLWj+N3uwFeN38rMNs8a1X7LaR9b4T9wdgpJE3Dwy0NvC+ns2irNsYDex2HlfZUOmySDWk
 OyUOzng2dqoeFGri58ivO3mZCiXFODnTGPg45APiyJc+5cN7P3SgUzj6OzfrgW/F9CSIyjSXPD/
 1MYnvqpZV3zeZz2G8iA==
X-Proofpoint-GUID: PQOPE6jxSlCuKfHcGLn8104P4jQT513o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfX5Sdb2u+W+p5u
 oN6f3kYdmH2WQlKEJhoaBzBLrCGRcaRzkYZfCRdT/XfFieejH15213vpE/Nr2enTF2W5URSrPom
 jbUYe0ZIdCfZfZNhcjaxoGeOBPxwV7U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_092633_199801_9DDF14F5 
X-CRM114-Status: GOOD (  24.93  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08-12-2026 15:35, Sudeep Holla wrote:
> On Tue, Dec 08, 2026 at 09:53:38AM +0000, Sudeep Holla wrote:
>> On Tue, Dec 08, 2026 at 02:02:19AM +0530, Kuldeep Singh wrote:
>>> On 22-04-2026 16:31, Marc Zyngier wrote:
>>>> On Sun, 12 Apr 2026 18:04:36 +0100,
>>>> Sudeep Holla <sudeep.holla@kernel.org> wrote:
>>>>>
>>>>> Hi all,
>>>>>
>>>>> This series wires FF-A notification interrupts up through DT using the
>>>>> standard interrupts property on the arm,ffa node and adds the
>>>>> required GICv3 and binding support for secure-donated non-secure SGIs.
>>>>>
>>>>> This has been long pending after the discussions here[1][2]. I have been
>>>>> waiting for some ACPI story to shape up for almost an year now, but no
>>>>> progress there. So posting this for now to start discussion on the approach
>>>>> taken here instead of waiting for another year to sort out ACPI 😉.
>>>>>
>>>>> It:
>>>>>
>>>>> - documents secure-donated NS SGIs in the GIC DT binding
>>>>> - teaches the GICv3 driver to accept and map those SGIs
>>>>> - adds a DT binding for the arm,ffa firmware node
>>>>> - updates the FF-A driver to use the arm,ffa node interrupt instead of
>>>>>   synthesizing its own GIC mapping
>>>>> - adds an FVP DT node using SGI 8 as the FF-A notification interrupt
>>>>>
>>>>> The FF-A DT lookup expects a single interrupt entry, verifies that it is
>>>>> a per-CPU interrupt via the reported affinity mask, and cross-checks the
>>>>> resolved Linux IRQ hwirq against the interrupt ID returned by
>>>>> FFA_FEATURES.
>>>
>>> I would like to reinitiate this discussion on supporting FFA
>>> notification atleast on the Qualcomm platforms where this feature is
>>> prerequisite for multiple upcoming features like qcomtee doorbell etc.
>>>
>>>>
>>>> I haven't looked at this in any detail, but these are the additional
>>>> issues someone needs to address:
>>>>
>>>> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
>>>>   brave new world, so FFA needs to find new ways to signal interrupts.
>>>
>>> There are atleast few Qualcomm platforms which are implementing GIC v3.
>>>
>>>>
>>>> - FFA doesn't necessarily live in secure world, and could be
>>>>   implemented by a hypervisor. In the context of a single security
>>>>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
>>>>   there is absolutely nothing to donate, and this doesn't work. FFA
>>>>   also needs fixing here.
>>>>
>>>> - All of the above should work with the other firmware description
>>>>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
>>>>   on these machines? If not, it should be made explicit.
>>>>
>>>> Overall, it only indicates that FFA should behave as a device, and
>>>> use interrupts that are valid for a device.
>>> Any recommendation to proceed?
>>> I am willing to pursue this effort further.
>>>
>>
>> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
>> in progress.
>>
> 
> Sorry, my bad I pointed back to the same thread, I assumed it was much older
> thread.
> 

Thanks for following up. As there was no communication on this series so
I thought the thread became abandoned ;)
It's better if you can continue.

For the series, seems Marc argument is to have generic infra to signal
interrupt rather than focusing mainly on Gic v3 based SGI donation.

Instead of SGI donation, a target with a reserved interrupt number(be
SGI or PPI) be read by arm-ffa driver and can do
platform_get_irq_optional + devm_request_irq?

This makes more generic across Gic v5 and Gic v3 both?
Or do you have other plans in mind?

-- 
Regards
Kuldeep


