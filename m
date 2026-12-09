Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48FE606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hg+jBBPW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0Q4k/9P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oGqJDr9MyPfWjJt3iNwM+fprNMw9q9ikiG9aciCZhzk=; b=Hg+jBBPWGPIajIVPOHr9seM0St
	WT6DI09ZadVXbFIhczxbT/mAbPAtQrFK4NQb3rny8LcrULlrq8TggUxoQLJrMA/Dpu80EQ8CMaUyB
	E6O13Vp0Ijc6FX9I1jRtpS8etkQsUa2nEjCAFgB8bbxkiMDdMPXnrhqS918vz5hUrwc/car7EIx8Y
	U42lJAeSWvdvHGtDj66fw8Dyz3/oVDLaoQnUxYUBWuSF7SF/7dkaV/BXpoSlfK1K7lhEJh9AIFFCA
	GVdp18F8t8H7EbFh2HCS6qE+GYcqEvGOfWJg1imj/hhw5e3fYIa/9jJ4XDtPJd3KfuiFGGdpiwlTx
	r7ON7x+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOfQ-0000000DI2l-2tMH;
	Wed, 09 Dec 2026 20:53:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOfO-0000000DI2K-2gu9;
	Wed, 09 Dec 2026 20:53:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C63060CC9;
	Wed,  9 Dec 2026 20:53:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7A21F00936;
	Wed,  9 Dec 2026 20:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849613;
	bh=oGqJDr9MyPfWjJt3iNwM+fprNMw9q9ikiG9aciCZhzk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M0Q4k/9Pdtl67jjfkIXcFmEG5ucidDpruGg+UzFwLTqU/0T0GJb/EOIzdsvHcMQeH
	 ZH8rI4IsRCl9jFq1xmcDBr3/jVMr7+yHH6GVHoA37qCLceTbhTqwGx0keynaawf1GK
	 vjZvaQtmiR0qMhkxzcn7Nj9nEWGzJBDaLF1ld/MWuOwW93nBPiJ5CmLPBhAP0PT/RX
	 6vh2fBjlSvZdsKSHIgr77sqsBzQAcynn4al2Ev12a5a7/jPic5S5/5zNYe+lqJ4G9l
	 Y1TA+8H07LA+iQvNxhLjzp5sNpXXQ3u0zxdGeJa9GnVUUU4VaVvzw71oHyYOYNrWoT
	 PtxuI2UN+3gBA==
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9 support
From: netdev-bot+sashiko@kernel.org
To: zelong.dong@amlogic.com
Cc: neil.armstrong@linaro.org, khilman@baylibre.com, robh@kernel.org,
 martin.blumenstingl@googlemail.com, jbrunet@baylibre.com, mkl@pengutronix.de,
 mailhol@kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 09 Dec 2026 20:53:32 +0000
Message-ID: <179684961255.3144.12169718382793411362@kernel.org>
In-Reply-To: <20261208064513.857997-2-zelong.dong@amlogic.com>
References: <20261208064513.857997-2-zelong.dong@amlogic.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] For amlogic,a9-flexcan the binding requires three clocks named
  "core", "ipg" and "per", but describes none of them.
- [Low] Concern (judged a false positive): the binding adds the
  standalone compatible "amlogic,a9-flexcan" and, for it only, requires…

--

dt-bindings: net: can: flexcan: add amlogic a9 support

This commit adds the amlogic,a9-flexcan compatible to the flexcan binding.
That compatible allows a second reg region for the Amlogic top-level
registers and a third "core" clock. A new allOf if/then/else block limits
reg, clocks and clock-names per compatible, and a new A9 example is added.

> diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> index f81d56f7c12a5..7149d6d1b2b6a 100644
> --- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> +++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml

[ ... ]

> @@ -152,6 +154,39 @@ required:
>
>  allOf:
>    - $ref: can-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: amlogic,a9-flexcan

[Severity: Low]
At this commit, flexcan_of_match[] in drivers/net/can/flexcan/flexcan-core.c
has no entry for amlogic,a9-flexcan. Also, flexcan_probe() only gets the
"ipg" and "per" clocks and only maps reg[0]. Would a DT node written against
this binding probe at this point in the series?

The later patch "can: flexcan: add support for Amlogic A9 SoC" seems to
close this gap:

- it adds the amlogic,a9-flexcan entry to flexcan_of_match[]
- it gets the core clock with devm_clk_get(&pdev->dev, "core")
- it maps reg[1] with devm_platform_ioremap_resource(pdev, 1)

So the binding and the driver agree by the end of the series, and this is
probably fine as it stands. I'm only noting the ordering.

> +    then:
> +      properties:
> +        reg:
> +          items:
> +            - description: FlexCAN controller registers
> +            - description:
> +                Amlogic top-level registers (version, timestamp, DMA and
> +                glitch filter control)
> +        clocks:
> +          minItems: 3
> +        clock-names:
> +          items:
> +            - const: core
> +            - const: ipg
> +            - const: per

[Severity: Medium]
The A9 branch requires three clocks named core, ipg and per, but none of
them has a description. What does the new core clock drive? And which input
feeds the CAN protocol engine for each fsl,clk-source value?

The driver takes the bit timing reference only from the per clock:

drivers/net/can/flexcan/flexcan-core.c:flexcan_probe() {
    ...
    clock_freq = clk_get_rate(clk_per);
    ...
}

The A9 node added later in the series by "arm64: dts: amlogic: a9: add CAN
controller" maps them like this:

    clocks = <&clkc_periphs CLKID_SYS_CAN0>,
             <&clkc_periphs CLKID_CAN0_PE>,
             <&clkc_periphs CLKID_CAN0_FILTER>;
    clock-names = "core", "ipg", "per";
    assigned-clock-rates = <80000000> , <80000000>;

That node also uses fsl,clk-source = 0, the same value as the example in
this binding.

In that node, the clock named as the PE clock is bound to ipg. The driver
then computes bit timing from the filter clock, which is bound to per. The
bitrates only come out right because both clocks are set to 80 MHz.

Suppose a board DT sets different rates for these two clocks, or maps the
A9 clocks differently from this undocumented layout. Wouldn't flexcan then
compute the prescalers from the wrong frequency and program a wrong bitrate?

I couldn't confirm from the tree which input CLKSRC=0 selects on A9. Could
the binding describe each clock, so the mapping to the hardware is clear?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208064513.857997-1-zelong.dong%40amlogic.com

