Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C5C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YuhCskoR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUrTig0z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/nFMaI6055OvbilcUMTu9gGTYLeOhDhwDbrmimiF7mc=; b=YuhCskoR1FfBQK
	T2Cwe7AobNQLdMRXO6tftoa1MzxkySG6gnSgC7axuUQB9QKjx2en1cHIyY8Z22aT2OFV2jz9zJ4DF
	hszdgW6uFrX4oFpXUXkhwnal7G4pgNJYytCQi/0dMAQk+pPzAmE21M5o3ynane+ZPehVfbxzKf2/f
	6NhVWjd69JpJTWFiAsbuVZCaV7creIHTdk+JD4ub0zrHTfZTMD2IzjRnbiTICp/0CFGDh2el/tjdz
	ZnjNvfVsi3GN/oOEDK1mSKXFOZ3bcBtM0sXwg0tnBDyvubAp1FK/Npai7zZ2O6LHYEhjtVjuzMvfp
	9QaJJBE3RJkoOxTm7gaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbi61-0000000G9WH-1CHY;
	Thu, 10 Dec 2026 17:38:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbi5z-0000000G9Vz-2lx7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:38:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B79C407BA;
	Thu, 10 Dec 2026 17:38:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF1D1F00A1A;
	Thu, 10 Dec 2026 17:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924298;
	bh=/nFMaI6055OvbilcUMTu9gGTYLeOhDhwDbrmimiF7mc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RUrTig0zJ26LLal3wnj6lndj+qNkQiURXdZ6y/tetxHxdlZZIoirChFxAZpyfozWn
	 NLYNOyKtBeoZp4hHeWphEveEcHDBPRk6h8j2IN+bQla7j2cFHML89FW2Ws1vVLGpNh
	 mW4B9DF+u1HgPwTNjEnXUuD/0FyBM1+HMqp5fjIi2y2uxNwEbGw5uiZJJNe944sLuR
	 ADun82APSWbmxXYh8DlMzvJ6n/aFxJs9+g/YTo2Nn3WX6Ve0GXydbFPJF+77qPMXDn
	 fbXFor2WvWtGA538sgNnP/NUPebnMKm+7KPRDD3UmZgTIl6Y+IypT5LnoaEGq/aZ4h
	 1XEIZJKIow22A==
From: Chen-Yu Tsai <wens@kernel.org>
To: Jernej Skrabec <jernej@kernel.org>, 
 Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Cristian Filipescu <filipescu.cristian@gmail.com>, 
 =?utf-8?q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
 =?utf-8?q?Cl=C3=A9ment_P=C3=A9ron?= <peron.clem@gmail.com>, 
 Jagan Teki <jagan@edgeble.ai>
In-Reply-To: <20261204171319.745792-1-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
Subject: Re: [PATCH 0/9] arm64: dts: allwinner: h6: orangepi: Common dtsi
 cleanups
Message-Id: <179692429672.3450518.13921084509974728217.b4-ty@kernel.org>
Date: Fri, 11 Dec 2026 01:38:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 01:12:50 +0800, Chen-Yu Tsai wrote:
> This series is a set of cleanups for the Allwinner H6 Orange Pi boards
> (One Plus, Lite 2, 3, and 3 LTS) to reuse the common
> sun50i-h6-orangepi.dtsi file as much as possible and fix discrepancies
> and board differences found when checking all four schematics.
> 
> Specifically, the series:
> - Converts sun50i-h6-orangepi-3.dts to include sun50i-h6-orangepi.dtsi
>   instead of duplicating most of it.
> - Moves board-specific AXP805 regulators out of the common .dtsi
>   (CLDO2/CLDO3 to Lite 2; ALDO3 to Orange Pi 3 and 3 LTS) and drops the
>   leftover One Plus model/compatible from the .dtsi.
> - Fixes pio vcc-pg-supply in the common .dtsi from ALDO1 (3.3 V) to
>   BLDO3 (1.8 V) to match the One Plus, Lite 2, and 3 LTS schematics.
> - Moves common hardware properties into the .dtsi: HDMI hvcc-supply
>   (BLDO2), per-LED pinctrl selecting the weakest 10 mA drive strength
>   (all four boards wire both LEDs to ground without series resistors),
>   and cpu-supply on cpu1-cpu3.
> - Drops unused usb0_id_det-gpios (all four boards force USB0 to host
>   mode and Port C lacks IRQ support, causing unnecessary polling),
>   leaving an inline comment documenting the pins.
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/9] arm64: dts: allwinner: h6: orangepi-3: Use common sun50i-h6-orangepi.dtsi
      https://git.kernel.org/sunxi/linux/c/0bca64c54f5d
[2/9] arm64: dts: allwinner: h6: orangepi: Move CLDO2/CLDO3 to Lite 2
      https://git.kernel.org/sunxi/linux/c/ac0b7f75f1eb
[3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dtsi
      https://git.kernel.org/sunxi/linux/c/66d9ebe24b2d
[4/9] arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to common dtsi
      https://git.kernel.org/sunxi/linux/c/448e61bf216d
[5/9] arm64: dts: allwinner: h6: orangepi: Move LED pinctrl to common dtsi
      https://git.kernel.org/sunxi/linux/c/6d4173091b35
[6/9] arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU cores
      https://git.kernel.org/sunxi/linux/c/c753d75177e6
[7/9] arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
      https://git.kernel.org/sunxi/linux/c/c2b868e6f3c3
[8/9] arm64: dts: allwinner: h6: orangepi: Drop board model and compatible from dtsi
      https://git.kernel.org/sunxi/linux/c/be721d2776e8
[9/9] arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LTS
      https://git.kernel.org/sunxi/linux/c/36f8ec4c77f6

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


