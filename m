Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5352606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 22:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NY7lOgP3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oz3XAfHy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject
	:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nZxV9oQV95dW7D/LreioGeGARL7DBS+DpG9lvScmvic=; b=NY7lOgP3OazS4BY7Naw4BlNkI6
	gMtNJ04ibvQWU+jeI3TsRnijJobVtKcJ5mR9ZR3rkK1Maj0hZy/JbHAabqVfiyA//Iq0yu8tsgVne
	5Nhyd68LgnkOpaGZ1M+N8nA9qjL6qhxlpDNtMl5nReT7n6UmELjZcns3R46sY4DvH8V5x2Fs3zz9B
	rSZVmjVREECqHBGNJ0vjKfUEPr8xwa0DkgaJWVLlfEpXCPinqE0wyD/7fTn7Spx0J+GvjFPGiJQEo
	wKCu0toDiwqEbYzya51LvRxVF/V6PL+NCU3swvSLU5W224OFis7BIwgAqoa2AAHfWVqc40DspiB84
	BeNhzCEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegWj-00000003jZB-0tj1;
	Fri, 18 Dec 2026 22:34:13 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegWg-00000003jXe-1QpZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 22:34:12 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DE66A150C;
	Fri, 18 Dec 2026 14:34:03 -0800 (PST)
Received: from [10.20.1.47] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6110B3F628;
	Fri, 18 Dec 2026 14:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797633246; bh=zDzR/wfrTImzBiuUU/LE4XI0jbXvfXXsfyW3uQw0bjs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=oz3XAfHyT32FZ/v7ok9cmPHm7A4S15Dy9X3TeYQkPUM6A+oxXQrriJ/5REESks9JJ
	 343vELh7zS3zpdlArWfLaePFV6bCNIgn2F6aXZZH373Hb7U6owE6l8ouCy9+05H/Sn
	 xK/ndhmoW1I+oQo3n238r8tkFvLcoG44BWkuI1jU=
Message-ID: <041cb774-0677-4738-91e3-78c6ccc8ab66@arm.com>
Date: Fri, 18 Dec 2026 23:34:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/8] firmware: smccc: Add support for Live Firmware
 Activation (LFA)
To: Mark Rutland <mark.rutland@arm.com>
References: <20260918141112.2115555-1-andre.przywara@arm.com>
 <20260918141112.2115555-3-andre.przywara@arm.com>
 <aq1XmaBemuGybxp2@J2N7QTR9R3> <0c2c5cec-3e16-49a4-b304-ddd75de4cb19@arm.com>
 <as5EvNM9IUkGe6Lk@J2N7QTR9R3.cambridge.arm.com>
 <cf0ccb1c-42fd-409e-ba77-3837d5c905d4@arm.com>
 <atJpPoYAsUECh7p0@J2N7QTR9R3.cambridge.arm.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <atJpPoYAsUECh7p0@J2N7QTR9R3.cambridge.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_143410_668033_8F1AAB5C 
X-CRM114-Status: GOOD (  46.88  )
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
Cc: Conor Dooley <conor+dt@kernel.org>, Trilok Soni <trilokkumar.soni@oss.qualcomm.com>, Salman Nabi <salman.nabi@arm.com>, Rob Herring <robh@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, linux-kernel@vger.kernel.org, Varun Wadekar <vwadekar@nvidia.com>, Sudeep Holla <sudeep.holla@kernel.org>, devicetree@vger.kernel.org, vsethi@nvidia.com, Nirmoy Das <nirmoyd@nvidia.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

sorry, just saw that I never answered to that mail ...

On 10/16/26 20:13, Mark Rutland wrote:
> On Fri, Oct 16, 2026 at 06:42:52PM +0100, Andre Przywara wrote:
>> On 10/13/26 16:48, Mark Rutland wrote:
>>> On Mon, Sep 21, 2026 at 05:25:25PM +0200, Andre Przywara wrote:
>>>> On 9/18/26 17:24, Mark Rutland wrote:
>>>>> On Fri, Sep 18, 2026 at 04:11:05PM +0200, Andre Przywara wrote:
>>>>>> From: Salman Nabi <salman.nabi@arm.com>
>>>>>>
>>>>>> The Arm Live Firmware Activation (LFA) is a specification [1] to describe
>>>>>> activating firmware components without a reboot. Those components
>>>>>> (like TF-A's BL31, EDK-II, TF-RMM, secure paylods) would be updated the
>>>>>> usual way: via fwupd, FF-A or other secure storage methods, or via some
>>>>>> IMPDEF Out-Of-Bound method. The user can then activate this new firmware,
>>>>>> at system runtime, without requiring a reboot.
>>>>>> The specification covers the SMCCC interface to list and query available
>>>>>> components and eventually trigger the activation.
>>>>>
>>>>> It'd be helpful to have a few basic concepts covered here or in the
>>>>> code. For example, I have no idea what a "rendezvous" is, and it's not
>>>>> at all obvious from the code.
>>>>
>>>> OK, I can give a brief summary of the concepts, but I guess doing this a top
>>>> comment in the source file is more useful than here in the commit message?
>>>
>>>   From my PoV, even placing that in the cover letter would be fine. The
>>> key thing is just to get enough context to be able to review this
>>> without having to ingest the entire LFA spec.
>>>
>>> In particular with "rendezvous", I have no idea why the admin should
>>> have any choice at all, and without some context I can't tell if there's
>>> some sensible use-case I'm missing.
>>
>> The admin should indeed not have a say, and if the firmware component
>> requires rendezvous, it will always be used.
>> But for firmware that claims to not need any rendezvous, we default to using
>> it anyway, because it's the safest way to guarantee continuity for the
>> kernel. We don't know which firmware services might be affected, and if they
>> respond with something like -EAGAIN or just block for a longer period during
>> the activation. The kernel seems to rely on the firmware services (TRNG,
>> SoC-ID, SCMI, ...) replying, once they have been initialised, so them
>> suddenly returning an (even transient) error will probably confuse the
>> drivers.
>> So the safe way to do this is to send all cores into the firmware
>> regardless, there they cannot do any harm.
>>
>> Now as users asked for it on the list, if the admin knows exactly that this
>> firmware component does not provide any services to the kernel (say some fan
>> controller), they can override this policy and allow a single CPU to trigger
>> the activation. This was meant as a compromise to keep the kernel side sane,
>> but still allow less disruptive updates. The idea would be that some user
>> space component sets this attribute at boot time, if it matches some UUID
>> that is known to be safe.
> 
> I don't think it's a good idea to leave this up to the admin. The admin
> has no idea what the kernel will depend upon (especially as this can
> change over time), and if they get it wrong, everything is broken.
> 
> If LFA permits arbitrary firmware components to enter a transiently
> broken state, then the LFA design sounds broken.

 From the firmware side "CPU rendezvous optional" has two angles:
- The firmware does not care about (re-)initialising on every core. This 
is not true for SMP aware firmwares like RMM or BL31, but some "fan 
controller firmware" surely doesn't care, it doesn't even touch the APs.
- The firmware might not provide any direct services to the non-secure 
host OS at all (a BMC, for instance), so a temporary unavailability 
doesn't matter.

This is the spec's point of view, so I wouldn't call this broken per se: 
there are legit cases where a given firmware really doesn't need a CPU 
rendezvous.

There is of course the case where the firmware provides services, via 
SMCCC or the likes of SCMI, which means it either delays any replies, or 
it responds with something like -EBUSY, or even -EOPNOTSUP.
As we don't know that for sure, and I don't think the kernel's SMCCC 
users can cope with temporary unavailability, the first version of this 
patch always forced CPU rendezvous, regardless of what each component 
reported in this regard.

In off-list feedback engineers from a partner reported that CPU 
rendezvous on high-core-count machines takes too long, and the firmware 
they want to live-activate is in the BMC category. So they really wanted 
to skip CPU rendezvous, and after all the spec offers this possibility. 
That's why I introduced the default-on "force_cpu_rendezvous" knob, to 
be turned off on a per-case base.
Out of the box this would give the safe behaviour, but allows 
optimisation when really needed. The firmware's UUID should be enough to 
identify those cases.
This is meant either for embedded systems or tightly controlled 
machines, for instance at a cloud provider.

> You said someone asked for this on the list; can you shre a link?

I looked everywhere, but this came very early, between the RFC and v1, 
and was off list, I think even in a video call, not by email at all.

Maybe people reading this and having an interest in that use case can 
come forward here, and argue for their case?

> [...]
> 
>>>>>> +static const char *get_image_name(const struct fw_image *image)
>>>>>> +{
>>>>>> +	if (image->image_name && image->image_name[0] != '\0')
>>>>>> +		return image->image_name;
>>>>>> +
>>>>>> +	return kobject_name(&image->kobj);
>>>>>> +}
>>>>>
>>>>> As before, please just use the UUID.
>>>>>
>>>>> I *assume* that we cannot have more than one image for a given
>>>>> component, and hence we cannot have two entries for the same UUID? Is
>>>>> that mandated by the LFA spec?
>>>>
>>>> The LFA spec speaks about "firmware components" as its area of interest, by
>>>> design all the real firmware *image* related parts, for instance how the
>>>> firmware update image lands on the system, is left implementation defined.
>>>> So yes, each firmware component, identified by its UUID, appears only once
>>>> in the system, by design.
>>>
>>> Ok; does the spec *clearly* mandate that?
>>
>> Well, there is only one logical bit (somewhat confusingly named "activation
>> pending") to say whether an update image has been provided for a specific
>> component or not. If someone pushes another image, it would replace the
>> already "pending" one (depending on firmware policy).
> 
> My concern here was more that each UUID appears only once. Where I said
> "image" above, please read that as "component".
> 
> Does the spec clearly mandate that each component UUID shows up at most
> once?

I cannot find an implicit requirement for that, but the word "unique" in 
UUID, and the fact that the other properties do not provide any way to 
clearly identify a component otherwise makes this a given for me.
I can try to get this clarified, and ideally a sentence to that effect 
added, but cannot say how quickly this would happen.

Cheers,
Andre

> I know it's "obvious", but people WILL get this sort of thing wrong
> unless it's in black-and-white in the spec.



