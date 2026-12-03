Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261F0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DjbaOXh8;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nOkt1UCS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject
	:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u4rGscN/FD/7Y1lQBwXNORFOe2gGL88pRdp1Gw8+XV8=; b=DjbaOXh8jMrfx+EedblkJw1bhA
	SC0fEewaFwJWUJgLWWmVGC9GUhwi7TQBpqJnUN5CLVSOFNyLFom52+Evj0rtwrkEw19RlcbWpwKVm
	IGmUsgKmp3rfCsai//za37rr8bNRL1oORPpDEmrKhf6Z+UB93bqCaUpwSQ74KRZHLOq+hi68WJD76
	m4BFmj3BaEjEE1MlChz9gxe+VpMK6kqYjeGezJLpuFE2QZBBjlOfbi7G4KX4XnaDElHxo9WEVvN8a
	C3EPBlCtZU6ShO6UnjeQcb3HPtPgHknbDIbCD7bEuxpIF0bjlou17LS8MmjgtVu0peyi9KSaNCsl5
	OF2GerYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2rG-0000000DxAH-3YH4;
	Thu, 03 Dec 2026 09:12:06 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2rB-0000000Dx9H-2cyT;
	Thu, 03 Dec 2026 09:12:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=u4rGscN/FD/7Y1lQBwXNORFOe2gGL88pRdp1Gw8+XV8=;
	b=nOkt1UCSKsEUfXYYb+tSilIRsA8Z7ZhifNcNxuHawOY97pR6uICUtGWxsJoP2v
	/ZTxY3GaAzFX7evHHRR7CCX9rTaHCBmfLoEcP9wGL4tNbTqZUs4HY7OtuBM6Et1b
	O4dKQ4zcvTvKOAHY2MxsUVmQCo5ytdGy+yFp2YhI9h35Y=
Message-ID: <31e7f688-fa8d-4aad-b7ed-d03a06758ac1@163.com>
Date: Thu, 3 Dec 2026 17:11:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] PCI: dw-rockchip: Enable async probe by default
To: Robin Murphy <robin.murphy@arm.com>, Danilo Krummrich <dakr@kernel.org>
References: <20260226101032.1042-1-linux.amoon@gmail.com>
 <177260693908.10259.13055467642416391434.b4-ty@kernel.org>
 <87bc37ee-234c-4568-b72e-955c130a6838@arm.com>
 <f7tfshf7riljjibuqge4ubfjmludubpyh3ppdf6lasurzdzbtj@sw4xxagfhnn3>
 <5d88fb5b-e771-4ea6-8d2c-c5cfd21e5860@arm.com>
 <qwanhqrpztzkudik5fmberhabnzaly7v53677dohqzj5nq4wi2@6ndpiubyxcbi>
 <DGZXF3LPSRK6.2QYN63QTKUQAX@kernel.org>
 <cp5uktfqdf6zs53qsye57ior2ikmssgevxxdtevkzpisaif22h@7mrxspkuibow>
 <DH09EDBW3X6T.2996UB1CFCAW2@kernel.org>
 <55c28218-1638-4b90-a9cd-a177fb5abcb6@arm.com>
 <DH0TM60TVX5D.20W4O1X696ALA@kernel.org>
 <6cfe4bda-036f-4bb9-8a08-ed75f61cae24@arm.com>
 <DH1QCLS89ADR.3H0XABP0GEFQT@kernel.org>
 <4f9fdfc9-f2ad-49b1-a6b9-ae64aaa47cfd@arm.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <4f9fdfc9-f2ad-49b1-a6b9-ae64aaa47cfd@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgDHjJgwMhFrDOB1Jg--.21591S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKrWkGw43KF1fZFW7WrW7urg_yoWxGFWxpF
	W5JayYvFZ8JrWxZr17tF4SvFyFyw4xAr45Wrn5JryUZas0yFnavrWxtay5uFyDur18Ga4j
	vr1jga43uFyjyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UZ0eLUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7BK3W2sRMjLG8gAA3c
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_011203_284355_03C86A68 
X-CRM114-Status: GOOD (  31.52  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiko Stuebner <heiko@sntech.de>, "Rafael J. Wysocki" <rafael@kernel.org>, linux-pci@vger.kernel.org, Lorenzo Pieralisi <lpieralisi@kernel.org>, Niklas Cassel <cassel@kernel.org>, Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, linux-rockchip@lists.infradead.org, Shawn Lin <shawn.lin@rock-chips.com>, driver-core@lists.linux.dev, Manivannan Sadhasivam <mani@kernel.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>, Grimmauld <grimmauld@grimmauld.de>, Bjorn Helgaas <bhelgaas@google.com>, linux-arm-kernel@lists.infradead.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, dmitry.torokhov@gmail.com, linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 3/14/26 01:36, Robin Murphy wrote:
> On 2026-03-13 2:39 pm, Danilo Krummrich wrote:
>> On Fri Mar 13, 2026 at 2:15 PM CET, Robin Murphy wrote:
>>> On 2026-03-12 12:59 pm, Danilo Krummrich wrote:
>>>> On Thu Mar 12, 2026 at 1:48 PM CET, Robin Murphy wrote:
>>>>> On 2026-03-11 9:09 pm, Danilo Krummrich wrote:
>>>>>>    From a driver-core perspective I think we're rather limited on 
>>>>>> what we can do;
>>>>>> we are already in async context at this point and can't magically 
>>>>>> go back to
>>>>>> initcall context.
>>>>>>
>>>>>> So, the only thing I can think of is to kick off work on a 
>>>>>> workqueue, which in
>>>>>> the end would be the same as the deferred probe handling.
>>>>>
>>>>> Hmm, in fact, isn't the deferred probe mechanism itself actually quite
>>>>> appropriate?
>>>>
>>>> Yes, I've also mentioned this in [1], including the fact that it 
>>>> technically
>>>> even complies with the guarantees given by PROBE_FORCE_SYNCHRONOUS. 
>>>> I.e. the
>>>> documentation says:
>>>>
>>>>     Use this to annotate drivers that need their probe routines to run
>>>>     synchronously with driver and device registration (with the 
>>>> exception of
>>>>     -EPROBE_DEFER handling - re-probing always ends up being done
>>>>     asynchronously).
>>>>
>>>> However, I'm still not sure how I feel about this, since I consider 
>>>> this to be
>>>> more like a workaround that just moves things to a "more approprite" 
>>>> async
>>>> context.
>>>
>>> I guess the underlying problem there is that there are at least 3
>>> different significant aspects to what "synchronous" can mean:
>>>
>>> - literally in the context or device/driver registration as documented.
>>> Off-hand I'm not really sure what useful property may be *specific* to
>>> those conditions that a driver might rely on, other than for
>>> super-special cases like platform_driver_probe().
>>
>> I'm not worried about this one, as it is already special by not being 
>> compatible
>> with deferred probe. I.e. the caller already has to promise that the
>> corresponding probe() call will never return -EPROBE_DEFER.
>>
>> This is a much more error prone requirement than just "don't call this 
>> from
>> async" already.
>>
>>> - serialised, i.e. probes of multiple devices won't happen concurrently
>>> on multiple threads. This is probably the one hiding the most driver
>>> bugs, e.g. internal shared/global state without sufficient
>>> synchronisation. I guess this falls out as a side-effect of the first
>>> condition, but AFAICS it *can* also still provided by deferred probe
>>> (given that it's a single work item iterating a list one-by-one)
>>>
>>> - in some regular thread context that isn't liable to have issues
>>> synchronising against other async_func workers (i.e. the request_module
>>> case). Again, deferred can't have a problem here, or it wouldn't have
>>> worked properly in general for the last decade.
>>>
>>> So it's not that we'd be relying on some dubious "deferred is always
>>> synchronous" assumption - AFAICS deferred *can* launch async if the
>>> driver permits it - more just ratifying that deferred is still able to
>>> effectively honour all the useful properties of PROBE_FORCE_SYNCHRONOUS
>>> other than "during registration of the thing".
>>
>> Yes, and as mentioned above, EPROBE_DEFER has always been a valid path 
>> for
>> PROBE_FORCE_SYNCHRONOUS, which is why I brought it up as a a 
>> workaround in the
>> first place.
>>
>> (The reason why I still say "workaround" is because nothing actually 
>> needs to be
>> deferred.)
>>
>> Anyways, as I mentioned...
>>
>>>> On the other hand, eventually we want everything to work with
>>>> PROBE_PREFER_ASYNCHRONOUS, so maybe it's also good enough for the 
>>>> time being.
>>
>> ...plus there are not a lot of PROBE_FORCE_SYNCHRONOUS left anyways.
>>
>> Do you want to send a patch?
> 
> Sure, I just wanted to check that you didn't see anything obviously 
> wrong with my reasoning-by-inspection - if you're sufficiently happy 
> then I'll write this up as a proper commit message and post the patch 
> (likely on Monday now) so we can all nit-pick the details :)
> 


Hi Robin, Danilo, Dmitry,

I have the exact async-probe-vs-phylib case on the Cix Sky1 SoC: the 
PCIe controller (pci-sky1.c) sets PROBE_PREFER_ASYNCHRONOUS, and probing 
a Realtek RTL8126A NIC behind it hits WARN_ON_ONCE(wait && 
current_is_async()) in __request_module(), reached from 
phy_device_create() -> phy_request_driver_module().  So I tested the 
deferred-probe idea from [1].

As posted, it doesn't actually work: the child device is silently 
dropped — never probed and never queued.  driver_deferred_probe_add() 
bails out immediately when dev_can_match() is false, and in this path 
that flag is only set later in __driver_probe_device(), which the early 
return in __device_attach_driver() never reaches.  The device ends up 
neither bound nor on the deferred list.

The one-line fix is to set the flag first:

         if (!async_allowed && current_is_async()) {
                 dev_set_can_match(dev);
                 driver_deferred_probe_add(dev);
                 return 0;
         }

With that, on Sky1 (two RTL8126A NICs) both NICs bind and link up, the
__request_module() WARN is gone, and boot time is unchanged (both NICs 
up at 2.13s / 2.15s, vs 2.22s / 2.44s with the WARN in the baseline).

Dmitry, this respects the principle you raised: a driver's probe type is
its own property, not the parent's — the defer makes the driver core 
honor a synchronous child even when the parent probes asynchronously. 
Deferred reprobing is already the documented exception to 
PROBE_FORCE_SYNCHRONOUS's synchronous-registration guarantee.  The 
separate question of why PCI does initial probing differently from every 
other bus is a deeper issue, but this patch is the general driver-core 
fix for the child-context problem.

Robin, you mentioned [2] writing this up as a proper patch — do you 
still want to send it yourself, or would you like me to post it?  Either 
way I can provide a Tested-by (Sky1 / RTL8126A) and the 
dev_set_can_match() delta.

[1] 
https://lore.kernel.org/driver-core/55c28218-1638-4b90-a9cd-a177fb5abcb6@arm.com/
[2] 
https://lore.kernel.org/driver-core/4f9fdfc9-f2ad-49b1-a6b9-ae64aaa47cfd@arm.com/

Thanks,
Hans






