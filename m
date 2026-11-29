Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0BD606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eDftClba;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqYnhoOF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6kGltWNivrGdyKwKqUng45L2HKi42o+1vSg/GI+xRjc=; b=eDftClbasMZZvP
	Uy7uET94GnnXY+18R45/X1zl0tlFW7tqRMs5aK0JwlQi6LTlvin30waDHhTo0QrhtOSBzIXsoI0SK
	cjEw/T5jfI6oXQfqFqdBErOzpneVgNeq5mEWyjn73ULOOungnWlH5Hul+G1DpreXCkiv3YYDdKgnw
	i8jwLyMfalRCMi5t+pNrvcaOCywlT3ZxxBIIXiDLCp3ktHoWeprkz3S5jIr73bbBj4QudqNA7/OOn
	O6Ia8Ce+R9MX0ZhJYgk2xHlVSzUtBQaVvR+0CUcbCpA39dXsOPYEj0cXV7LakPbs3Vju+3Q40B8j3
	PynEVZKnPfCFVzPGvH+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXc9l-00000001piB-3fie;
	Sun, 29 Nov 2026 10:29:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXc9l-00000001pi0-04QK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 10:29:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AECB340B75;
	Sun, 29 Nov 2026 10:29:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 293F51F00896;
	Sun, 29 Nov 2026 10:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948156;
	bh=6kGltWNivrGdyKwKqUng45L2HKi42o+1vSg/GI+xRjc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kqYnhoOFZph5tNNN/apKDTjTTI3q0uec1crTLONwiCOkRccfXfJ2oH4YgqMwMq4CU
	 hMNTRS5Lc/Y6gmDRQe5jUiethXrkA984nbygVd6k+hja2PKXBKkyHx3SW4GMHtPUGc
	 o+rop/HaC1lxxrViAOQ2A7hOEFLc4/Jp5sIdqw65EJjlFa00c1rKmEvb0JMaLoiGHu
	 Y08UZTLD/Ff9X8UaxhAFHFTltCfi+N43F7qTTMQsMAPMq9k3+L3U8LNxQttuZaDTwF
	 YgiN0+Hd1ZUpGGA9OpyuqBbFAzhvjUGbd39EJcP8mB4HDxipT/T36WFc0FJrrEIcVK
	 odmgQc89s/ErQ==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>
Cc: Sam Protsenko <semen.protsenko@linaro.org>, 
 Sam Protsenko <joe.skb7@gmail.com>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>
In-Reply-To: <20261125-exynos850_adc-v2-0-26de1c6f1717@linaro.org>
References: <20261125-exynos850_adc-v2-0-26de1c6f1717@linaro.org>
Subject: Re: (subset) [PATCH v2 0/5] Exynos850 ADC support and soc
 thermistor
Message-Id: <179594815018.59682.5425501804553681124.b4-ty@b4>
Date: Sun, 29 Nov 2026 11:29:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 14:23:32 +0000, Alexey Klimov wrote:
> Exynos850 ADC support and soc thermistor
> 
> Hi all,
> 
> This small series adds support for the ADC block found in the Samsung
> Exynos850 SoC and enables the Murata NTC thermistor on the WinLink E850-96
> development board.
> 
> [...]

Applied, thanks!

[4/5] arm64: dts: exynos850: add ADC node
      https://git.kernel.org/krzk/linux/c/1102ea95e82f4ad17cf914d46f3f7e2bdaee1a68
[5/5] arm64: dts: exynos850-e850-96: add soc thermistor node
      https://git.kernel.org/krzk/linux/c/68c4a393036c37619420d77eb17888f68205e1e6

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>


