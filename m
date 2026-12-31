Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9B0606A699
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 07:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cx8DExlZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIDPSRiD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/L6ZPDpnRHCPDlwjLHjUO7yX1R0s/FMv2OSdffLZMHU=; b=cx8DExlZPSVhdgbVdGfDT5vdRU
	Dscdi9KvEzdFB/gewOAHk41O//vKBOCpdJYAYbKD13efycofyvusd9rhcHDCww52/JRga0Db6Ih9W
	2jWbMhGXOABp0CCQ5dgl8cjV/P8d+wrE4SAT3b7O91+NnSqvRd8VoCmtD6gHsn5lY70ZZAwc4HxaR
	qRWpvw8QqlYpRUuA459lHDGX5IEUJOXDbUprwrgqY/9OWmPkPOJSd1IZdrvNaS9R1NE6zRsA/9K2d
	xZx/dZ6DR5AwHULd4NvbdBvouHz0nraycA1luwCWrjGIYVHEbS9phXwu06/Lz+IsIPs84GDTdd8wI
	JZjyJ3jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAvI-000000071Wj-3AhE;
	Thu, 31 Dec 2026 07:50:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAvH-000000071WU-2299;
	Thu, 31 Dec 2026 07:50:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7440605F5;
	Thu, 31 Dec 2026 07:50:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F06A1F000DA;
	Thu, 31 Dec 2026 07:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703406;
	bh=/L6ZPDpnRHCPDlwjLHjUO7yX1R0s/FMv2OSdffLZMHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oIDPSRiDL73MCjTqhdi0pzLmqT1qpkcbyw2Z/SdbvNmUZE/VQfrcAz1v0z8e04UrQ
	 jr5MiZipJ7SaDtwH4fWHCRytH3Ux+htzbvrTNpmlB4C0pPW4C+P0m43Tb+EnWOf2nN
	 VCkM2ITTP/mS1ENuPZiws5NIQtXqUOqTnXMGqhd9B52BqlRGR+KnJGOpfRUpGtnaHV
	 La2LjXK6X11HkxD7LOpaVUjlOPnPt56+dcj7xvgn9ONnqmKxCRoBCBIRP1KOVDzNu4
	 5/T5sJExwIe1Crliu4ovoVnNuKPABCmpF9M+nBRsRu08m0MKBruZq9AHxsW41ioCZI
	 9PH/Ki+DwLSOg==
Date: Thu, 31 Dec 2026 08:50:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Lunn <andrew@lunn.ch>, 
	Conor Dooley <conor+dt@kernel.org>, Haojian Zhuang <haojian.zhuang@gmail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, linux-clk@vger.kernel.org, 
	Michael Turquette <mturquette@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Brian Masney <bmasney+clk@redhat.com>, linux-amlogic@lists.infradead.org, Arnd Bergmann <arnd@arndb.de>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	Rob Herring <rob.herring@calxeda.com>, Stephen Boyd <sboyd@kernel.org>, devicetree@vger.kernel.org, 
	Kevin Hilman <khilman@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
	Rob Herring <robh@kernel.org>, James Hogan <jhogan@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Michael Turquette <mturquette@baylibre.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v5 05/16] dt-bindings: clock: amlogic: Add PLL
 pre-divider clock IDs
Message-ID: <20261231-elated-taupe-impala-941c36@quoll>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-5-d2400c9284d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230-meson_refactor_n-v5-5-d2400c9284d9@amlogic.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 30 Dec 2026 20:15:44 +0800, Jian Hu wrote:
> Add clock IDs for the PLL pre-divider clocks. These IDs are
> required for the subsequent conversion of the PLL pre-divider
> into a standalone divider clock following the PLL framework refactoring.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  include/dt-bindings/clock/amlogic,a1-pll-clkc.h | 2 ++
>  include/dt-bindings/clock/amlogic,c3-pll-clkc.h | 3 +++
>  include/dt-bindings/clock/amlogic,s4-pll-clkc.h | 4 ++++
>  include/dt-bindings/clock/amlogic,s7-pll-clkc.h | 1 +
>  include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 6 ++++++
>  include/dt-bindings/clock/axg-clkc.h            | 5 +++++
>  include/dt-bindings/clock/g12a-clkc.h           | 8 ++++++++
>  include/dt-bindings/clock/gxbb-clkc.h           | 4 ++++
>  include/dt-bindings/clock/meson8-ddr-clkc.h     | 1 +
>  include/dt-bindings/clock/meson8b-clkc.h        | 4 ++++
>  10 files changed, 38 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





