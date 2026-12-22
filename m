Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA1D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PKAhPCYW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhVnMiGy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2lwF6rRgZsYaFVPSZnHXcGx66TkUAfhWNpnyBRbzZ+0=; b=PKAhPCYWsmqepS
	XjlnpIMl7oMf7M61MdSzShF4E8dEKIrxaB9DBLAi+CXPi3Cd+1C29/bYb34bdAx59E7WRkqHIbaK0
	cxSoJG/gkHrkxaHcGmXBzhtThkftM6o/aX44zY7Kj4B7tffC7STQNTZLAe0WF4ZZ+DJgrT4tbYLG9
	6f+iZ0SBIsw9dw0oBX/VXA5pGnd1GDYzv9l/MUZ4RNfrf5UL+TQttjfrbUuCbzi1dcVB7VVbNRTkE
	ZndDQiStywCvXmBxvi2osiW9v71YUjbutBu3TXox9wXzZ4SXLJgXSIQPCHkJvd5TDRD9pWPjCZk5+
	s+Z/XW69IhC0qs1WMf7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy1Z-0000000AUrt-3RV4;
	Tue, 22 Dec 2026 11:27:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfy1Z-0000000AUrg-0hc1;
	Tue, 22 Dec 2026 11:27:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5BC3543DF8;
	Tue, 22 Dec 2026 11:27:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD7B1F000D9;
	Tue, 22 Dec 2026 11:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938840;
	bh=2lwF6rRgZsYaFVPSZnHXcGx66TkUAfhWNpnyBRbzZ+0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=EhVnMiGy6PefyAz0dVlsY/TvVCe1uxKiINlfbueXx8GWKobFw2AypWJA25+yfbYAr
	 7SSDwqeZsxLqqs3+v3C2UFO914ibbjOO0SsETLv92EJsVuXWiUcSByjODmkdFMYnNL
	 Ni138rMVuPZXZFBcHCiZOLh9oV9gIZZ6nqTxEzt8pw+78dXUp3AztnEdqhrj1jksUQ
	 y8MKkspqJX/5EalzASaKj03KUyV4bJwUANHchHQcvHkgFOcuRgv3gcgu2EMtuh6ZMX
	 x9ciGlMP+Bwl2VUPfhOj0wxJL8IyX6WzqRNAa3e2RWeJGeCwdveeQWPgLQPkjvNohM
	 sRL0zZgJrgNSw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: [PATCH v2 0/2] pinctrl: meson: Add Amlogic SC2 pin controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
References: <20261220-sc2-pinctrl-v1-0-f736299d0cbe@gmail.com>
 <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
Date: Tue, 22 Dec 2026 12:27:16 +0100
Message-Id: <179793883682.90035.9773990901917716001.b4-reply@b4>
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-22 09:08 +0000, Mayank Raut wrote:
> Add the 87-pin SC2 peripheral controller using the AXG pinmux
> driver. The tables are adapted from Amlogic's 5.4 kernel, with
> the bank D interrupt range and group names corrected.
> 
> The SC2 device tree will need the GPIO IDs in patch 1. Please
> make the binding patch available on an immutable branch if needed.
> 
> The GPIO header and the driver tables are adapted from Amlogic's
> dual-licensed Linux 5.4 sources [1][2], keeping their copyright notices.
> 
> Testing: Booted the combined SC2 series on next-20261217 on a Jio
> JMSC200A. Unused clock and power domain shutdown were disabled.
> The board booted from eMMC and SDIO enumerated at SDR104. GPIOA_14
> and GPIOA_15 were unclaimed; I did not measure drive strength.
> 
> [1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/include/dt-bindings/gpio/meson-sc2-gpio.h
> [2] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/pinctrl/meson/pinctrl-meson-sc2.c
> 
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> review, builds, hardware tests and drafting the submission.
> 
> ---
> Changes in v2:

Slow down. I drop all your remaining paches without reading.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

