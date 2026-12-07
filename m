Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39A2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A4A1DUH5;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Y1ghi4Ak
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t4MRifFGQuL8O/gKmQ4IbPni/K15oMhZ63Mwm2Lll5w=; b=A4A1DUH59/tU9U+1CbzMWsW403
	RKDfpbjAX+ejDTqjt5iSYgt2eWGqKTR5weXLwHyIKlsSgXMy6czRfd9bWIpt+JJ9MFPWZ0d3Yvxyx
	DtfiAuB4Aps/o7Z2ZpdtgqLm6rApSA1vziAdT/+isf7MCgH9prx28XIR0MRmvsW76waxP+FB9swYX
	CFv6NmXVwhFEM3GrIQDGapGUaTJCcNJ3gWcseftES9k2WbylwLFbrx0kvUCpg7929KRqoK8odMcNu
	CVwTZNs4sl+vsdhDb9akzRbHMRHIdAtUFdWF+3pG+X3lwp1bDbz/PjECj7fUj5xm3KN4wEX4WJOCs
	/+5BFxGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa0X-000000063N6-2hMI;
	Mon, 07 Dec 2026 14:48:01 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa0U-000000063Lw-45jZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:48:00 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so2035423f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 06:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654877; x=1797259677; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4MRifFGQuL8O/gKmQ4IbPni/K15oMhZ63Mwm2Lll5w=;
        b=Y1ghi4AkdzL+UnKmrJZES7c5RjBwDvPSA+uKWJhBrnbd4DIS+cbvdY7Kauw0aIxMoC
         V7GBXAR7m5+ZUOaVVHpp8XYEMWFIKJ0IlfumgErdaaWt3wf5MVEB+ZU2IYYMXf8KWUBC
         iD/9CYj42bQYEFoo7l2Ab3UKpeaY0nhKx/nhulLzOF57dwgqZs8pLATyHD+4dM8iS9Ck
         5O0/1i+31AruS9PV7pmYbHtj8MzOnYTMsgwDstPd4IKs9ug7W3oAjJ1NGF9UPOA+DIz4
         jtvsU0jW3UqlzMOYJHOvjr+5J5IwGlk1lkUtGG1ZZWHfCiGLnmbyX5caqHMhM06BCTgy
         tiog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654877; x=1797259677;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t4MRifFGQuL8O/gKmQ4IbPni/K15oMhZ63Mwm2Lll5w=;
        b=i8njGa7OEEACsxb6Qr4BflW/5LiAEx/YT+RABFgrkWYUVlh0SINN1OVeaj1OWEVHd3
         TzTsScK+bqC3AiTqzsYqsotZLAgW5Z7U76ZjYEnA5ks7Lf/CshtAuQU4MUZKPnBTxHR9
         evkiZEmcGUQFhkibTn19Rub2xpGH7GfvdutJiW5xcC+lFoz+TBTMzMzQcRnXeOom5aFe
         6Fw6vWyHSxSkmCpVLUP5d4Ubpc9IeSvGPc9qpEbUFXMxlRiYK199HEQiE/IhPXm77B5p
         9/a2/b7HwIpFE3iKpssBHpnI/yyo5PRboNevWLIrRSjRQntK7PgPBent+KMw/OTKYCYa
         Ha4w==
X-Forwarded-Encrypted: i=1; AL+hErGKrXFr1Fb2dfSoS+ZFV6sg7937oxHPiHkYC2LH7Oo+k9T3JeCfLkTtx+PF+Dfzwjvz6idYGhbafUxqs6RL8MIJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHce41rjIAnLJ8avUjamYlJh4FvrF+PzHulKrUZ6akLkI5CR3ve
	o0i6gQIZ+KAD1MQKoVo5wbd7EAIwSwXWQkWdJQH9gmbh0FYlbZUjnr7RbQu57bA1x2U=
X-Gm-Gg: AZFdTZfhZA7JLB4EwosQ64/ApC1eG2OSlbUuBKqgOkQQxnBENbtVP51LA+Hl9HOSatM
	XZg6lmH9LnMz67TmQdWr1qnBGiieC5ewgDsv9ZUtNI/o7WcYXETogfLuKbllqXCFtArS1wl5GY0
	2XVcQTqQ5xykyINveWippkfONodXpm0WDC3g9kFDhy1Q6U1lUuujHEglrsBJ/Y2An+qIZU+jTVk
	zGEi+zgMJMnTKC1LJy/XnPxPlF/V68O+yg4OEwddP8+lZ2w8ANgN5VcZ9RENPRxYdcsiTuukNNU
	tneJFJf73Gk3nEhl0d8leE+8a5X4Ekpe3OYKSaJqqdeznzojBFPGdnm5geCkpY90cRUNYDzsUaX
	V5h0hkYPDw8vvS1VJlexWeU8++XfwI3Qf8kZ0m08bFv82G1XUxgMxm/15BXmwLRfDfyKHVnWuuf
	/ZzeM3qIqdLBDUbtwcVgrP+aBI1zdL6kV3kf6PoL9BRrQ5KJBUVcG/lWe+LVuwuBClrKfaP6P51
	VMiJofxTjIObcb1JmiZCrhhP8vTa+pOkCqgGvQkkH41aVQ1VfEwwP1rWKGlpRHiMhLdJVU9ezaR
	VL7pEGixUTeVAx4Rz0EiN5WlUhg=
X-Received: by 2002:a05:6000:4310:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4d1e8611ec9mr22200217f8f.16.1796654876988;
        Mon, 07 Dec 2026 06:47:56 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a604csm19671490f8f.4.2026.12.07.06.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:47:56 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 15:51:59 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: cleverline1mc@gmail.com, Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Kanak Shilledar <kanakshilledar111@protonmail.com>,
	Florian Fanelli <f.fainelli@gmail.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Miroslav Ondra <ondra@faster.cz>,
	=?utf-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
Message-ID: <axbID6J0CGYS3urz@apocalypse>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
 <bb3deda6-372b-47d5-a43e-da3fc71bcdb4@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bb3deda6-372b-47d5-a43e-da3fc71bcdb4@gmx.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_064759_067359_80218B1B 
X-CRM114-Status: GOOD (  30.00  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kryštof, Stefan,

On 20:43 Sun 29 Nov     , Stefan Wahren wrote:
> Am 27.11.26 um 16:21 schrieb Kryštof Černý via B4 Relay:
> > From: Kryštof Černý <cleverline1mc@gmail.com>
> > 
> > On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
> > where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 specific
> > to bcm2835-common.dtsi") moved them together with the DMA controller.
> > Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> > then added the BCM2711 DMA controller without any of its users, so on
> > BCM2711 spi0 falls back to PIO and logs an error:
> > 
> >    spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration found - not using dma mode
> > 
> > The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
> > /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
> > can address. Add the same dmas as on BCM2835/6/7.
> Andrea della Porta is working on 40 bit DMA support [1], so I doubt this
> paragraph is correct from hardware perspective.

I think this is correct, we have two buses on BCM2711. SPI is on the legacy
bus (/soc) where you can only use legacy DMA. Other high speed peripherals
are on AXI4 bus (/scb) and can therefore uses DMA40.
Since this patch is only concerned with the SPI, everything is fine.

> > On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 Mbit/s
> > with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
> > 
> > Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
> I don't think this is a bugfix.
> 
> Full DMA support wasn't intended by this commit:
> "This adds minimal support for the new Raspberry Pi 4 without the fancy
> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]

Agreed, fixes tag shoudl be dropped, this patch is just addressing a performance
bottleneck, not a functional one.

> 
> In general I think this change okay, even there is no 40 bit DMA support in
> Mainline yet.

Correct, this patch has nothing to do with DMA40, so:

Acked-by: Andrea della Porta <andrea.porta@suse.com>

Thanks,
Andrea


> 
> Thanks
> 
> [1] - https://lore.kernel.org/linux-arm-kernel/20261127122236.4976-1-andrea.porta@suse.com/
> [2] - https://lore.kernel.org/linux-arm-kernel/1570375708-26965-9-git-send-email-wahrenst@gmx.net/
> 
> > Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> > ---
> >   arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
> >   1 file changed, 2 insertions(+)
> > 
> > diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> > index 5e3b4bb39396..8ebf52b20c66 100644
> > --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> > +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
> > @@ -1154,6 +1154,8 @@ &sdhost {
> >   &spi {
> >   	interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
> > +	dmas = <&dma 6>, <&dma 7>;
> > +	dma-names = "tx", "rx";
> >   };
> >   &spi1 {
> > 
> 

