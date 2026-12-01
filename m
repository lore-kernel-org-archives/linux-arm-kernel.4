Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D35606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=caLCVc5Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIuZbIIM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jsYbQcoW6ijtjpp5rN+L1BvIaRVm/nVmawxEKsONqYg=; b=caLCVc5QnT9tRy
	S1jqbKYlH9NJp6sSfTgclrKZgRoojnYajyr1/uxExPBdnDkhEcEWNDI4Jsj4+xBFN9ZlDsTsJ4Ekg
	H2Pi5c75cZIVoBlmP0U0p+rNigdaU7PVjqN97OZtfxyHecGAeG4wyVvvVDZYg3Q5BCacaFdMdshGM
	H5cTBJiK/M1DGaTYhljS+EcRpMCV49Vs7J8pTR+JLwYn1KMYL93BCTiqJxFeTvoUWHacVpcH72Mab
	etOYKrnsdWEtS+idUImcPZhgmwRLj/aa/curWXlNSn52PUOsUIlMI2/hJTP8cgkEunA9fRdAPPukv
	C9TogwCnN6yc0qUeAYtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDIK-00000006Htj-1g0j;
	Tue, 01 Dec 2026 02:08:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDII-00000006HtY-22Ui
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 02:08:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A593161CFF;
	Tue,  1 Dec 2026 02:08:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334041F000C1;
	Tue,  1 Dec 2026 02:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796090913;
	bh=jsYbQcoW6ijtjpp5rN+L1BvIaRVm/nVmawxEKsONqYg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YIuZbIIMOdAwfA976Ye7+r4PsfJq5yEQQQDDdU7ohYxNRtgq0DXv2sXM53X8AC8om
	 Ackgj/Ot2yc+xPjGNJSV5h+mjGoCt+/UAcHnbKTXNkP3zpfEwDYyH/myaTUCm0ORDr
	 mBWIJndKSAqN6ix5k2R/POPUPSU95sFzYc6gcJwIquAXPbMLG2f+2oNW4jwMQWp4QU
	 CGdsMSNC86DeJeIaIRw8eziWaAM4y3yy0iZyJI64pcnwckxUJQShaAyHW0v3NZs8oO
	 Ms5hnZ9puw9AT715fztd5/VAnp1JIUowg/iI5420kQWKxsXXIwGCa6ZaxWlUMmDY1U
	 KlMpIdWY9mZSg==
Message-ID: <0ccb3aa4-b5d0-4f3e-b661-baa41367ef95@kernel.org>
Date: Mon, 30 Nov 2026 20:08:30 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] arm64: dts: socfpga: agilex5: add support for
 Terasic DE25-Nano
Content-Language: en-US
To: alex.cramt@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Mahesh Rao <mahesh.rao@altera.com>,
 Mohamad Asyraaf Azhar <mohamad.asyraaf.azhar@altera.com>,
 James Clark <jjc@jclark.com>, Conor Dooley <conor.dooley@microchip.com>
References: <20261126-de25-nano-v2-0-02e43ba72681@gmail.com>
From: Dinh Nguyen <dinguyen@kernel.org>
In-Reply-To: <20261126-de25-nano-v2-0-02e43ba72681@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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



On 11/26/26 03:47, Alexandra Østermark via B4 Relay wrote:
> The Terasic DE25-Nano is an Agilex 5 SoC FPGA board. This adds its
> binding and device tree, plus the service layer interrupt that the
> Agilex 5 dtsi is missing (Stratix 10 and Agilex 7 already have it).
> 
> Altera's vendor tree (altera-fpga/linux-socfpga) carries a DE25-Nano
> device tree too; this one is written against upstream's dtsi, so it uses
> the SD6HC sdmmc node, and it only enables what has been tested on the
> board.
> 
> Tested on the board on v7.4-rc3 carrying the same device tree (its
> decompiled DTB matches this series' build on next-20261117 apart from
> nodes added to the dtsi since): boot from the microSD slot, gigabit
> Ethernet, USB, the HPS LED, I2C1 with the onboard accelerometer, and FPGA
> configuration through the stratix10-soc FPGA manager. dt_binding_check, dtbs_check and
> dt-check-style --mode=strict are clean.
> 
> ---
> Changes in v2:
> - dts: the HPS LED is active high; v1 copied the vendor trees' active low,
>    which inverted it (James Clark)
> - dts: enable I2C1, which reaches the onboard LIS2DW12 accelerometer on
>    the HPS's own pins (James Clark)
> - Collected Conor's Acked-by on the binding
> - Link to v1: https://patch.msgid.link/20261118-de25-nano-v1-0-473d16131f7a@gmail.com
> 
> ---
> Alexandra Østermark (3):
>        arm64: dts: socfpga: agilex5: add the service layer interrupt
>        dt-bindings: arm: altera: add Terasic DE25-Nano
>        arm64: dts: socfpga: agilex5: add support for Terasic DE25-Nano
> 
>   Documentation/devicetree/bindings/arm/altera.yaml  |  1 +
>   arch/arm64/boot/dts/altera/Makefile                |  1 +
>   arch/arm64/boot/dts/altera/socfpga_agilex5.dtsi    |  2 +
>   .../boot/dts/altera/socfpga_agilex5_de25_nano.dts  | 95 ++++++++++++++++++++++
>   4 files changed, 99 insertions(+)
Applied!

Thanks,
Dinh

