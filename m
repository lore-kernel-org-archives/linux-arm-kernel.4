Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19923606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bvEvJL/t;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qStIbhXF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dwXkarPhfASMGcFfSHOuqLvy2L+KqebhZAGQ62R1ijU=; b=bvEvJL/t3wopGq
	HVGGpthFbNVTlHR2ekyLtX4l22DBZoFGeVkVci6402R9e0AldR64go3QE3OWfvX1ny5L09vVUx877
	nvnsXMnPwCDVgWAtZsU0A9TpqFIzXbssYL4G1xDMqfSVTRphPzumjdMzSwJ8EQi6OfIdU8ZuO9LFH
	zSRliaF5wQizMNMNHLooaDgS8CvgupiWXo4ronwikKs3vNhreY9b+gK/LqbIDw2zNLk/v//ITexVJ
	uWY836XeI6MfBRC7reMhl5oZZbCsuWQwoOR61+QYljgE2yOXrFQHia/iP64BHBoaHRtrrRx2//O9h
	jZQDc69/JKTVtDz3sAOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Im-0000000ECaw-0Ckz;
	Thu, 03 Dec 2026 10:44:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Ig-0000000ECZt-3jIt
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:44:34 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D22141477;
	Thu,  3 Dec 2026 02:44:26 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 91DE03FA21;
	Thu,  3 Dec 2026 02:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796294669; bh=yXOS00dy6jZ2ce9aNdIF+lJmHV4nZa1dRhhQn8sgFY0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qStIbhXFT3vc7n0e6uDdv88lorhsx02iZJrsUirHIH8KSH9/aiUfIYfN8nNzbjdVt
	 Obc5CLcR2VELdjY176Y/2BFOU840pZzQPr6Br4AtXzyhoecctLthA3drwBoqnEvihC
	 +oXOAIaX7bYMwLkK8JP8gBsUnU6m8SmvnszJqH2M=
Message-ID: <6dfbd47d-d676-46d9-bebf-c71d71dd4afe@arm.com>
Date: Thu, 3 Dec 2026 11:44:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7
 support
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>,
 Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>,
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
 Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>,
 Lukas Schmid <lukas.schmid@netcube.li>,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 Norman Herms <dockseed@proton.me>, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_024433_350575_93C10E46 
X-CRM114-Status: GOOD (  16.35  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enzo,

On 11/26/26 21:35, Enzo Adriano wrote:
> Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
> A7S and A7Z support. V6 adds the tested A7A and A7Z board descriptions
> and their shared pin and binding updates. The A7S ELDO1 voltage range
> remains open pending Chen-Yu's answer on LPDDR5 VDD2L.

Can you please send out a v7 with all the fixes that you have so far? We 
need something up-to-date on the list now, since the deadline for the 
next merge window is within the next days.

Many thanks!
Andre

> Base: sunxi/for-next (abcb290978fbfddb56fc77171918dd8b8ef3e81b).
> V5: https://lore.kernel.org/r/20261121-a733-cubie-a7s-dt-v5-0@gmail.com
> 
> Schema check: arm/sunxi.yaml and all three DTBs with arm64 defconfig
> and W=2 CHECK_DTBS=y. The three schema prerequisites, in apply order:
> 
>    AXP318W PMIC v8, 3/5
>    https://lore.kernel.org/r/20260910-axp318-regulator-v8-3-e906a61a7f3d@baylibre.com
>    Pinctrl IRQ-bank RESEND v3, 2/3
>    https://lore.kernel.org/r/20261124215048.42074-3-pmazzini@gmail.com
>    A733 UART binding v2, 3/4
>    https://lore.kernel.org/r/09f3a181436e6f19317224e583c2fdaa787797d7.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
> 
> The A733 CCU support is in the base. The remaining runtime dependencies
> are the full PMIC, IRQ-bank and UART series, firmware clocks for warm
> reboot with vendor firmware, and automatic pinctrl voltage detection:
> 
>    https://lore.kernel.org/r/20260910-axp318-regulator-v8-0-e906a61a7f3d@baylibre.com
>    https://lore.kernel.org/r/20261124215048.42074-1-pmazzini@gmail.com
>    https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
>    https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
>    https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com
> 
> The card-detect EINT-mux fix is in pinctrl fixes as a256b8c8083e.
> It is outside the stated sunxi base.
> https://lore.kernel.org/r/20261110130157.112155-1-vinicius.eduardo.pedrosa@gmail.com
> 
> Boot: the v6 DTBs have yet to run on hardware.
> 
> - A7S v5 booted with vendor firmware and the runtime dependencies.
>    Console, PMIC readback, MMC enumeration, LED and EEPROM probe,
>    and warm reboot worked. A follow-up with the EINT-mux fix read
>    a matching 16 MiB MMC prefix at 50 MHz and 3.3 V. An earlier read
>    from a different offset returned an unexplained digest mismatch.
> - Norman tested A7S v5 with his own firmware and a 2 MiB RAM
>    reservation. He verified PMIC readback, PMU counting and overflow
>    on all CPUs, MMC reads and write/readback, EEPROM reads, visible
>    LEDs, warm reboot and power-off.
>    https://lore.kernel.org/r/CqGMQaDysL6l016qtEM8oOEnYUMKACgmwLUbb0wruVAzPcwiqrz00WCOhTrhkVEaZt1YB3xfucXdEc-ZFi-sCPgn69RNqtW0v4Gn_HjQZXs=@proton.me
> - Vinicius tested A7Z v1.11 with a local 16 MiB RAM reservation
>    and a subset of the dependencies. Eight CPUs, PMU counting
>    and overflow, PMIC probe, MMC readback and the LED worked. He
>    tested card hotplug on the preceding DTS with the EINT-mux fix.
>    https://lore.kernel.org/r/20261125131435.33190-1-vinicius.eduardo.pedrosa@gmail.com
> - Andre tested A7A with pinctrl and PMIC patches. MMC and its
>    card-detect IRQ, LEDs and EEPROM reads worked. The external RTC
>    probed and reported an invalid calendar format.
>    https://lore.kernel.org/r/20261126172253.1097838-1-andre.przywara@arm.com
> 
> Still untested: physical rail voltages and CPU/cache topology, EL2
> interrupts, ITS/MSI, stimulated PMIC/NMI interrupts, suspend, 1.8 V
> SD signalling, A7S card hotplug, EEPROM writes and write protection,
> A7Z v1.10 pull-up behaviour and A7Z v2.00.
> 
> Andre Przywara (1):
>    arm64: dts: allwinner: add Radxa Cubie A7A board
> 
> Enzo Adriano (3):
>    dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
>    arm64: dts: allwinner: add A733 SoC description
>    arm64: dts: allwinner: add Radxa Cubie A7S board
> 
> Vinicius Pedrosa (1):
>    arm64: dts: allwinner: add Radxa Cubie A7Z board
> 
>   .../devicetree/bindings/arm/sunxi.yaml        |  15 +
>   arch/arm64/boot/dts/allwinner/Makefile        |   3 +
>   .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 385 ++++++++++
>   .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 333 +++++++++
>   .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 349 +++++++++
>   .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 671 ++++++++++++++++++
>   6 files changed, 1756 insertions(+)
>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> 
> 
> base-commit: abcb290978fbfddb56fc77171918dd8b8ef3e81b


