Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A354606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BNDQ8VNm;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t2OUMo+e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P4jI3Xy23iMXjCEhDpTL4Jy375AEZDmiyDhCPnSa91s=; b=BNDQ8VNmBY0Lds
	azY3MPs6P6+DXD8c/3RsBzi4jUj+L4iBGyfJVDIYcoToiwcOYW7WJo5ePG4Y84muU0Mv4iWZ7UZX7
	wen6u9EB/oWbUvAp8MZxTY+bwVGggHzH/N4f8tKZM2YXcUz2wFFmi9K418eVZyT1Xm1xyXEt5K0E/
	svi0A1cyWV39Atf3LpyIEHtkiQ/l3OHff3vHlt8xFHdaHqC5H0h5t8xiqICW+/7Ih7DxXCpUvTYrq
	M0F0YHey+0A2/GXmNXDHFhDGQVEMppe0L/c7bBnMXHhiBkZnAwWt0YIWt+SG76akg7FibSwp4JO+R
	QtPayGHXBuQC+PX4UAgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiC3-0000000GABj-0v8I;
	Thu, 10 Dec 2026 17:44:35 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiC0-0000000GAB9-1sTF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:44:33 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6B57D1476;
	Thu, 10 Dec 2026 09:44:28 -0800 (PST)
Received: from [192.168.178.23] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5126F3F7B4;
	Thu, 10 Dec 2026 09:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796924671; bh=SEx1Qk+imoR3VP/ycXWYEC6s34U7J2MQdvQeEwgSwi8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=t2OUMo+eBfhWco9ziJ6ydfFvifbONE78s+tJak3tsX8WWJxn70nhmgzpOd/bsW2ET
	 O6qZ1kEhe1kRbxfEv1w5/z4V4MFWnkvn8uabcPGnf03KqDNz2G+gA6SylrF6r/c8mz
	 IQx8/PlWMTXQfP977qvfmom0CANc9ncL7Jftl6Vo=
Message-ID: <0c985be7-ea65-41de-9d74-0f3bddbfc6da@arm.com>
Date: Thu, 10 Dec 2026 18:44:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] pinctrl: sunxi: number the IRQ banks from the
 first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: Alastair D'Silva <alastair@d-silva.org>, Norman Herms
 <dockseed@proton.me>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
References: <20261210152926.355111-1-pmazzini@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_094432_664931_19CA0B04 
X-CRM114-Status: GOOD (  19.39  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pablo,

On 12/10/26 16:29, Pablo Mazzini wrote:
> The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> PortA. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
> 
> Number the IRQ banks from the first one that has IRQs, map them to the
> hardware with irq_bank_map on the A523 and A733, and drop the PA
> interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> PD, PF and PG) then needs no made-up interrupt.
> 
> v5:
> - rebased on the pinctrl for-next branch (Andre), keeping the V861

Argh, I just see that I mistyped this: I mean pinctrl/fixes, since this 
should still go into v7.4. Sorry for that!

Can you please rebase this on top of the current pinctrl/fixes branch 
instead, and then repost, as [PATCH RESEND v5])?
So that patch 1/3 applies cleanly for LinusW?

Many thanks and sorry for the mess!

Cheers,
Andre

>    irq_reg_base in 1/3 and its minItems: 1 in 2/3
> - 1/3: add Fixes tags and Andre's tags
> 
> v4:
> - rebased on the pinctrl fixes branch, where the A733 no longer sets
>    irq_read_needs_mux
> - 1/3: only start counting the IRQ banks at -1, comment the A523 and
>    A733 maps, and explain both in the commit message (Andre)
> - 2/3, 3/3: add Fixes tags, reword 3/3 (Andre)
> - add the review and test tags
> 
> v3 RESEND:
> - rebased on v7.4-rc1, no changes
> - add Rob's ack on 2/3
> 
> v3:
> - apply irq_bank_map to the A733 register layout too (Sashiko)
> 
> v2:
> - give the A523 and A733 an irq_bank_map, and drop the PA interrupt
>    from the binding and the A523 DT
> 
> Pablo Mazzini (3):
>    pinctrl: sunxi: dt: number the IRQ banks from the first one that has
>      IRQs
>    dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
>    arm64: dts: allwinner: a523: drop the PA GPIO interrupt
> 
>   .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
>   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi            | 3 +--
>   drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c               | 6 +++++-
>   drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c               | 6 +++++-
>   drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c                  | 4 ++--
>   drivers/pinctrl/sunxi/pinctrl-sunxi.h                     | 6 ++++--
>   6 files changed, 21 insertions(+), 12 deletions(-)
> 
> 
> base-commit: 1f6b42ff9a6d50b4fdc385a5b0ad2c7581b50fa4


