Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB30606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 18:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V20f0ONq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1h+imrM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2/pbFvc3AyIJ048bD5zlPO5wDjmeruifgmIMVwhQ25Y=; b=V20f0ONqAAY5Kz
	E3KSnwXoidkkp/Qgb0fFlFPCWTjQLAaGBQrFj497WAvRctJCCblWFIU9LH7l4WAY9Ha+CSoo9CdKW
	wai2uQRRE+jH8OrvSdPc88cJqHczWs7ROaU2nifWCz4m5+pwxQ/seu/X9sdYJ4zzwagL6n8EiweDV
	Si4Zma5APjFHwgYrRumrHw7E+PsJAOc8EqRRsnbIyXXDKsDXRcd6hhUd2zIAGbKXYU7cjjpHEsQJW
	TTKk+jyHv3mX4lK/0ZDzvtbz9xKdwl4Ezh5FOfxsX2wP2tKinIS/gA0MByO7zsNR0iUmtLNZ1BZm4
	d/V9Uh0mapqkGhY+Gwkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLRM-00000006dhJ-1lam;
	Sun, 20 Dec 2026 18:15:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLRK-00000006dhA-2IUh;
	Sun, 20 Dec 2026 18:15:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C22460ED5;
	Sun, 20 Dec 2026 18:15:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9858A1F000D9;
	Sun, 20 Dec 2026 18:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790521;
	bh=2/pbFvc3AyIJ048bD5zlPO5wDjmeruifgmIMVwhQ25Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=I1h+imrMemLkdlqegR/4aXk77qxxbkbtMX3d6BgM4ZMRfnfTAEVn+9GsxMT2T3+ta
	 J8Fbpz7JU0m924Y2+gVWPzRY3mLEKFChhPHPdWOSZhqivBfcwr2q6NE0scvvqa8yPF
	 Hchzn1CfJvuI4CMPV6haw+/HUGwrARPddx8WOjey/7FoZ/MZrQ0H+I8ufXQxDUHrfJ
	 lzRGDPPlSj8PVCGSZASmHQKM1jExZg9sF71mxLIT1d0BFtfhH1E51LZCu1N0m+wjs/
	 sPAZgaACAHSxJRiVAIL5aDzFb4wtDRIzv7nyVmwFTeDq5PK43x9+flyPTSwuprS/pR
	 IdfGItzIxrhXQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/4] phy: samsung-usb2: Add Exynos7420 HSIC PHY and
 FSYS0 clocks
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org, 
 bmasney+clk@redhat.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 vkoul@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, 
 cw00.choi@samsung.com, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, 
 m.szyprowski@samsung.com, devicetree@vger.kernel.org, 
 alim.akhtar@samsung.com, mani@kernel.org, neil.armstrong@linaro.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
Date: Sun, 20 Dec 2026 19:15:17 +0100
Message-Id: <179779051779.8324.9609348771893063534.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-20 14:54 +0000, Jiang Tianyou wrote:
> The internal modem connects to the USB host via HSIC. The first pair
> of patches supplies the FSYS0 clocks. The second pair describes the
> nine PHY inputs and adds the Exynos7420 power sequence.
> 
> Samsung universal7420 lists the bus and bridge clocks on both the
> host and PHY nodes in arch/arm64/boot/dts/exynos7420.dtsi. The PHY
> also programs the EHCI interface during power-up. Keep the clocks
> available throughout this sequence. The Exynos7420 CAL path releases
> host reset before setting up HSIC without a separate reset pulse.
> The legacy Exynos5250 path uses a different sequence.
> 
> Changes in v2
> - Preserve FSYS0_NR_CLK and size the provider from the last ID.
> - Rename the two 60 MHz inputs to free and hsic_phy.
> - Select a separate Exynos7420 object and explain the reset sequence
>   and shared clock requirements. No reset timing or gate changes.
> - Link to v1: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com
> 
> OpenAI Codex (GPT-6) assisted with review, code, commit messages and
> local validation. These revisions have not been tested on hardware.
>

Please do not combine independent patches into one patchset. Patchset
should be organized pre subsystem. If there is going to be v3, please
split clock from phy.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

