Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332C3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d5VWU95+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aT6vushM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=47gcWjQmb5dxqT0mpmK8rhCjndJr37eP2VPcea5kcGg=; b=d5VWU95+AhtgfYBjjxfJ0q4K9T
	2H1oMWtQdIozMnIyE+FLPFert78JcMiFMUzNZfLwUgJ8ZMXgc1KFKqJyC4nn9Tu6O9ifyV1f3DJmf
	uNjbgKT5S7Dt/SRNBAPryeIYIPAjROmKX8co2TQlBQv6ihgbLUrzaMvGthwN7EUgJvwI7mvpVJT0p
	nsd6aggRAeUctP1N5SVgYxDlqD9X4JmhEe7R1ltQ5HyCGatimgMsjtaFASAiWVkMf5N05UdGujkWx
	43/x5QzodJ9rqEgxmycwqdB71CLl9bnLaaf9xOJn37szfcD1SKU+6WG+0jUlusopPlHFCyCdSMxy9
	PZQoy1Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir6V-00000005Qaz-2OMd;
	Wed, 30 Dec 2026 10:40:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir6U-00000005Qak-3a4C;
	Wed, 30 Dec 2026 10:40:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8500041444;
	Wed, 30 Dec 2026 10:40:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DA931F000D9;
	Wed, 30 Dec 2026 10:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627222;
	bh=47gcWjQmb5dxqT0mpmK8rhCjndJr37eP2VPcea5kcGg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aT6vushM6WAp+0d7eYqxEXuRHZgXpozEvBiuXJTFlqz4syaBP2A9rEDYLJvaZM5Je
	 d+uwS0tF/w+XMgpGwtu7d14eB7PGzQ14/ylOGNJAQ4cWBAtIp/BvU8mcU3qgCBYofO
	 0AOQRyt5oDm8Hur24fC2N+R9BdgSsvA1XfmktQXNJZJUtu7UYHomBEamQCz6Ijzkxg
	 pq2LCSDPyUHaIyNfBCIos2bIDXdRmW38cuzZ6vtJy6vLhMyoT+N5yJFeRQqFRHYycv
	 m/y8rWbiMMPovepAJaGb3DYUR/4kdI90Ug7Jjj5x1gzks13lwRHO+dVuOFzV21AY7E
	 wYtQ6xrzu6OVg==
Date: Wed, 30 Dec 2026 11:40:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
Cc: devicetree@vger.kernel.org, Jiebing Chen <jiebing.chen@amlogic.com>, 
	Stephen Boyd <sboyd@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jian Hu <jian.hu@amlogic.com>, linux-arm-kernel@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Chuan Liu <chuan.liu@amlogic.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-clk@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: meson: Add S7 audio clock
 controller
Message-ID: <20261230-wandering-proud-scorpion-be5a79@quoll>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
 <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 29 Dec 2026 12:44:04 +0100, Carlo Caione wrote:
> The S7 audio clock controller derives from the S4 one, but it has no
> PDM, eARC RX or audio top clock selection, so it can't use the S4
> compatible.
> 
> Add a compatible for it. Like on S4, the controller sits in a power
> domain and provides resets.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>  Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





