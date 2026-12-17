Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01780606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XTT+yELV;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EUM6HwJN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qz1UhejbNGXdDiTovxzdNH1OmcX/VfSPtO3qeVBk3H0=; b=XTT+yELVsXI8XZ
	UnKqI2dyX2rlIX59rSxJBLy1ApPXhPk1GPfBSmjPYRkh50pkXFiO8tXHIsm8eeNbEzvuM0ND1eQuS
	F23AtJOLgNJ33z3V3zygEP66DjNmHLSiOQs+mg92IkqObwsgLfskY6hup6FSrJ21KUuPLiq/BdLQ6
	JyI2yoPt6BZuHTGu4Aj8SFNeAdg1q7eeDLVk2h/USPuYVALfEgmht+cZpfobO61wgiZAXXnga86rQ
	3Fta1okwp4SCchII/T0UPsAJiJ5fS4glLsv5yMgkGFZ8k7nIdgznZOBnhaY6UpGXrMz7+dcTt5+FM
	5F0Le9mofI3/yj0SGJ5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA7T-0000000Gf1w-0I4m;
	Thu, 17 Dec 2026 11:57:59 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA7P-0000000Gf16-0hzX;
	Thu, 17 Dec 2026 11:57:57 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DB3441476;
	Thu, 17 Dec 2026 03:57:50 -0800 (PST)
Received: from [10.41.4.145] (e142021.arm.com [10.41.4.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1AB803F86F;
	Thu, 17 Dec 2026 03:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797508673; bh=ak4nLFjnDbESbKdAUOsxd99oYxYPgxdlihCmCqVOsSc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=EUM6HwJN/4Q9xYAvShAQP/APEPIMT36bsn7VxCBqRCZnAI4rMeaT4denwzM8Ycjof
	 KnQBlVet2X8fA+twRLINKbkUgQTB6IJXG8oU8rjr+UnlMFlcl+Ud1IiyvVoECTPdMz
	 Q7sgcgHKNFHItE/opxqEKEpNqa3nlep6rRMq3Z8M=
Message-ID: <228b6779-9262-4b73-9864-d887da78fd0e@arm.com>
Date: Thu, 17 Dec 2026 12:57:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
To: Artem Martus <artemmartus2012@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren
 <wahrenst@gmx.net>, Gregor Herburger <gregor.herburger@linutronix.de>,
 =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Peter Waller <Peter.Waller@arm.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
 <20261214102017.132957-1-artemmartus2012@gmail.com>
 <20261214104358.138226-1-artemmartus2012@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261214104358.138226-1-artemmartus2012@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_035755_768948_07117C71 
X-CRM114-Status: GOOD (  20.70  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/14/26 11:43, Artem Martus wrote:
> Hi Peter,
> 
> On Mon, 14 Dec 2026 12:20:17 +0200, I wrote:
>> - The stock firmware (bootloader 2025/11/27) didn't start the kernel
>>    with my CM5 dtb until I set os_check=0 in config.txt. I haven't
>>    checked whether the 5B and 500 dtbs are affected too.
> 
> It looks like the check wants "brcm,bcm2712" in the root compatible.

It's not only the stock firmware, mainline U-Boot also looks for that 
specific SoC compatible string, to select the memmap (between 
RPi{2,3,4,5}. And it breaks with that commit (when the kernel DT gets 
imported into U-Boot) as Peter Waller reported.

> With os_check enabled, my CM5 dtb boots once "brcm,bcm2712" is added
> after "brcm,bcm2712-d0", and nothing else in the dtb changed. Without
> it the board doesn't come up and needs a power cycle. The vendor DT on
> this CM5 (D0) has "brcm,bcm2712" as its only SoC compatible.
> 
> The D0 5B and 500 dtbs in this series also end in "brcm,bcm2712-d0"
> alone, so I expect the stock firmware to refuse them in the same way,
> but I don't have those boards to check.
> 
> The binding doesn't allow "brcm,bcm2712" after "brcm,bcm2712-d0" at
> the moment. In next-20261211 the only kernel code that matches
> "brcm,bcm2712" but not "brcm,bcm2712-d0" is the broken EL2 virtual
> timer workaround in arm_arch_timer.c. My CM5 doesn't reach it with or
> without the extra string, because bcm2712.dtsi doesn't describe the
> EL2 virtual timer interrupt.
> 
> Dave, Phil: is the firmware meant to require "brcm,bcm2712" on D0
> boards? If so, should the mainline D0 dts files list it as a fallback,
> or is os_check=0 the intended setting for them?

I don't know what os_check is about, but changing the fallback 
compatible sounds like an ABI break to me. Apparently it worked with the 
old string before, so why do we need a new one? Who, apart from the 
bootloaders, looks at that string anyway? And do they need to behave 
differently on that generic level?
Aren't any differences between C and D steppings already covered by the 
DT nodes and properties being different? After all this is what DT is 
about, and not just machine ID in disguise.

So can we either drop the -d0 suffix, or at least use that *in addition* 
to the existing "brcm,bcm2712"?

Cheers,
Andre

> Best regards,
> Artem


