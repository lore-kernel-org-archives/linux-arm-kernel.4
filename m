Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28E8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MWIaFn0i;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/aFK1nv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y6Wh/8pWpXE2telZGUjYShcusWa9b6Qnk9XbfRp6e7I=; b=MWIaFn0i7Ru4Yl+pvGkq+jpGFK
	0y4eHuKy9MWux3DckVQrIAOaDFsFbx0nuInIQWnq51ozS47/ejv0SgCAvAQJOFbpWDXsVnhkKsnEE
	CJ9dg0EE5Rq2BF5EqGSFVRgJDUqjDBsIqgnz3uFLXF9E4PwlLP8JyJTDYUD/+gE3m5JPnvWfaXAUw
	eWh+IC0r1o0eRZ0fpIHRNk8Oq5exblSeFIu+0pYUJCnSI6/VWVazS+K8wqmGYVSMntmWHIJ/uHcFP
	MIS7uVCeWgACR3enzz4hcpfCeep81Eg7Cm5LNdt1amRZBGCX41j1RtGuGzlzX2cpYbU7V6INzhHVb
	EZvqZFKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxy0-0000000AU1K-46pp;
	Tue, 22 Dec 2026 11:23:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxxx-0000000AU0Y-0b0j;
	Tue, 22 Dec 2026 11:23:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99F4F418F3;
	Tue, 22 Dec 2026 11:23:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD861F000D9;
	Tue, 22 Dec 2026 11:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938616;
	bh=y6Wh/8pWpXE2telZGUjYShcusWa9b6Qnk9XbfRp6e7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i/aFK1nvdZyMYNYeAGrt8dUo9AESy3gqefZEytrOt5ti9OymUgfMuiD/6IyyB6ET1
	 qkMGGzjCBfgUE5hfEnM6eS2pSfI0RQdiacbXzrlECgSI2AtSmAorwT7o8pT/PB0pBt
	 z3OCaWGk6vgScHEJ7uXvcqJ7A2IbrcgJ7VXj1cwSbwu4MEM1iO/55GYfr3nYFMQPTt
	 9S1VLakqcjJ2BC8PCCqSlHWJTLWgiRdXiqiIXCig+egHjqXcZcxskivI7WYYjizew5
	 TK/FeBwuyyyzEGipNjiWIVNf6XRkCEaoDK/g88CQJMrXXvxIsdyWhcOBMYY2SJrL6c
	 1LMzeym4D2uYw==
Date: Tue, 22 Dec 2026 12:23:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Heiner Kallweit <hkallweit1@gmail.com>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dt-bindings: interrupt-controller:
 amlogic,meson-gpio-intc: Add SC2
Message-ID: <20261222-lobster-of-glorious-drama-528bfb@quoll>
References: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
 <20261222-sc2-irqchip-v2-1-7e272c4024ac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sc2-irqchip-v2-1-7e272c4024ac@gmail.com>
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

On Tue, Dec 22, 2026 at 09:07:38AM +0000, Mayank Raut wrote:
> Add a compatible for the GPIO interrupt controller of the Amlogic SC2
> (S905X4) SoC. It is S4-like with 87 GPIO lines.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>  .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml           | 1 +
>  1 file changed, 1 insertion(+)
> 

Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830


Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


