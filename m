Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD575606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zfzvu5oW;
	dkim=pass (2048-bit key) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=VYxq3jkn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aITgGFHb7vqFRIWncBPxlw+PNWmfzQsE8DvJ+GZ0rE8=; b=Zfzvu5oWzO3j0L
	hMb0+rusjNqWzuv7ms7u9qcidflvRZMm168QIDto6d+ov6Bwk/6u0C22mavPNp0JUSnamQna1k6OR
	n4G2EKJQ15Ex3CYb15FHan5ZgfMQF3T2O3SSA52DlW4nO32x/mTvheUs5PDDIWhi2V2+CLs/mFdsq
	J6cuRhHgTgBvJu1ShkxdB/sDaW8Go8XNwDdEtyjZgOYWgdyzXdKJcUrAPcDq7hKCr5m36GzawJ3Yd
	AoUYAY3Qv/hy4njpO2dRqTFSDkixnYjznSs0IJovhojGB3/jir9aYF8/7ZgajDfLtpIyZsDaEvk6m
	PquAkl0edr2h6H2YhJxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlCL-0000000BjS8-1YFw;
	Wed, 02 Dec 2026 14:20:41 +0000
Received: from mout02.posteo.de ([185.67.36.66])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlCI-0000000BjRc-3a5D
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:20:40 +0000
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 939C4240103
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 15:20:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1796221231;
	bh=aITgGFHb7vqFRIWncBPxlw+PNWmfzQsE8DvJ+GZ0rE8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Content-Type:
	 Content-Transfer-Encoding:From;
	b=VYxq3jknRPQ1E1AJmMw980fhJRdibSerBDQG70ags/WixroT+0dQkcbdgoiyMfFEj
	 iWjs3szWxi7vK2my41ylrJCJUxEkVSafr39Ww9cXG9nhg+UoVIA7fC6n58aIkcvQfI
	 jP6U1gesdWfKCNmoaN3sXJZ4nPNn4zSLbdsePr21ARXJQE4HHfuSalV/sH2KcaayBY
	 NSxqDgaa7nEYLx995ypz4Db/kWRJNQPuujtUnFx3RjKwjZdWJ+m6xsmA8eV0uIy44d
	 sdA8uSY3RONa4eqQkG+8Wd8IDHnDpKcdHq8l/hAKkv2k1B+BHgTPEeqGHV6b9NaI0g
	 cce+OXPqAZtpg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jffzx0xFsz6v4F;
	Wed,  2 Dec 2026 15:20:29 +0100 (CET)
Message-ID: <7e0b5ab7-8422-4953-90de-6e70a1f05f70@posteo.net>
Date: Wed, 02 Dec 2026 14:20:30 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v3 00/13] arm64: add Synaptics SL2610 SoCs and RDK boards
To: Jisheng Zhang <jszhang@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261130170352.12853-1-jszhang@kernel.org>
Content-Language: en-US, fr
From: Richard GENOUD <richard.genoud@posteo.net>
In-Reply-To: <20261130170352.12853-1-jszhang@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_062039_195100_904708B4 
X-CRM114-Status: GOOD (  23.67  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jisheng,

Le 30/11/2026 à 18:03, Jisheng Zhang a écrit :
> Add initial support for the Synaptics SL261X SoCs and corresponding
> RDK boards.
> 
> The SL261X SoCs include five pin-to-pin compatible SoCs: SL2611, SL2613,
> SL2615, SL2617, and SL2619.
> 
> Only reset, pinctrl, clk/pll, uart, gpio, i2c, spi, i3c are included in
> this series. The support for Ethernet, USB, SDHCI, CAN, DMAC, XSPI will
> be submitted after this series is merged.
> 
> Since this series may be split once got acks from maintainers. So a
> consolidated MAINTAINERS update will follow once the subsystem series
> have merged, avoiding overlapping changes to the Synaptics entry.
> 
> Hi Linus Walleij, Conor,
> 
> I didn't split the series in this version, because the same syscon node
> exports reset, pinctl and clk, so I want to collect some acks before
> split.
> 
> And query one question: the reset IDs, clk IDs header files are
> needed by both pinctrl/reset drivers and soc dtsi/dts, so I'm not sure
> how to split the series, any suggestion is appreciated.
> 
> Thanks
> 
> since v2:
>   - fix a typo in "GPIO54" offset, 0x887c instead of 0x87c
>   - adopt Philipp suggestions into reset-sl2610.c
>   - put sl2610-syscon.c into mfd/ instead of soc/synapitcs/
>   - dt coding style fixes
>   - Drop bootargs
>   - Split the binding file
>   - move i2c timing properties to board dts
> 
> since v1:
>   - rebase on latest rcN
>   - drop some patches which have been merged
>   - let the "gbl" node export pinctrl/reset/clk devices with
>     MFD_CELL_NAME()
>   - use <linux/platform_device.h> instead of <linux/mod_devicetable.h>
>   - adopt some coding suggestions from Uwe
>   - Use 0 and 1 to select normal and strong pull-up on 10-bit pads
>   - collect Acked-by tag
> 
> 
> Jisheng Zhang (13):
>    arm64: kconfig: let ARCH_BERLIN cover Synaptics arm64 SoCs
>    pinctrl: berlin: use u16 instead of u8 for the offset
>    pinctrl: berlin: enable module build support
>    pinctrl: berlin: add optional pinconf support
>    dt-bindings: soc: synaptics: add SL2610 system controllers
>    soc: synaptics: add SL2610 system controller support
>    reset: add Synaptics SL2610 reset controller support
>    pinctrl: berlin: add Synaptics SL2610 pin controller support
>    clk: berlin: add Synaptics clock controller helpers
>    clk: berlin: add Synaptics SL2610 clocks and PLLs
>    dt-bindings: arm: berlin: add Synaptics SL2610 SoCs and RDK boards
>    arm64: dts: synaptics: add SL2610 family SoCs
>    arm64: dts: synaptics: add SL2610 family RDK boards
> 
>   .../bindings/arm/marvell,berlin.yaml          |  20 +
>   .../synaptics/syna,sl2610-avio-syscon.yaml    |  44 +
>   .../soc/synaptics/syna,sl2610-cpu-syscon.yaml |  58 ++
>   .../soc/synaptics/syna,sl2610-mcu-syscon.yaml |  97 +++
>   .../soc/synaptics/syna,sl2610-soc-syscon.yaml | 104 +++
>   arch/arm64/Kconfig.platforms                  |   4 +-
>   arch/arm64/boot/dts/synaptics/Makefile        |   5 +
>   arch/arm64/boot/dts/synaptics/sl2611-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2611.dtsi     | 476 +++++++++++
>   arch/arm64/boot/dts/synaptics/sl2613-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2613.dtsi     |  12 +
>   arch/arm64/boot/dts/synaptics/sl2615-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2615.dtsi     |  46 ++
>   arch/arm64/boot/dts/synaptics/sl2617-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2617.dtsi     |  46 ++
>   arch/arm64/boot/dts/synaptics/sl2619-rdk.dts  |  16 +
>   arch/arm64/boot/dts/synaptics/sl2619.dtsi     |  44 +
>   .../boot/dts/synaptics/sl261x-rdk-common.dtsi | 137 ++++

I don't see those files in the series.
https://lore.kernel.org/lkml/20261130170352.12853-1-jszhang@kernel.org/
It seems it stops at patch 10/13

Is it just me?


