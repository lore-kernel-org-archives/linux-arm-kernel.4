Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C637D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dau+coDh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Al0b2qud
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2opnhJzBw278prkIaZa/qG7h1Umh782WmhwGHvKL+Yw=; b=Dau+coDhJf1eaPZs64X/Riyi+q
	PsW7IwVBpuMhOcsYs1VUmvyZSRGP4L/4676Ebg0kaPyRf1DvE/orx/ruC976XPzXDHMZJYMB0Ey0L
	M+P/9Tm9ajvkTxmKld1FKPcwEurM4G1bTKEayDcDuB1ZKrpw0Ihr2janOoSvMu/7nj6CGjSddJT67
	LAoB3+lrOaWhzNw1mYO/fqXyNgvmdJVJaqqcIrBX+XrsyLzS+XWfmzRoZ8c9jKoaEboy3DiaaBHCH
	mnP1RzxWpDbuXevsAeFrF37pzYOsZbFswD/J2YKTO9iQexu+jaLVe1EYaYD8IPQs7YO05dKEEchax
	tgwKAvXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewki-0000000542F-2cHD;
	Sat, 19 Dec 2026 15:53:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewkh-00000005422-2U6d
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:53:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B54C26189E;
	Sat, 19 Dec 2026 15:53:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F5D1F000DB;
	Sat, 19 Dec 2026 15:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695622;
	bh=2opnhJzBw278prkIaZa/qG7h1Umh782WmhwGHvKL+Yw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Al0b2qudlMf5GwBor6+7XZYB7u8l4iQ83D2BsqKiwiGtw+O/fM9DSFX5VthGTb8/b
	 pV0w2nVctoSDCd05hamfhWpj7joenYFYjMtytQtlxsqrjg5B6eclfoVDJuDbocJnCT
	 7v7H4j41Vsix+qZoXJaBo1f1s1WpENL9NwKHyQsggm0VEgK8AaoHQ3qJGM24GzgwiC
	 8Ju8qF5diQugIqJBs2Uk+G+EwDZ5DYoFefTGoc4PA+zlfZBFekaG87aaYwdCn+7v73
	 QLAHpsfTccQpWwktuYJ70O1SuAuxtSkLhT3gw7KBB5OYaOXe3y+x9hi49Fkoc+DdhH
	 jP8LcBoUyReLQ==
Date: Sat, 19 Dec 2026 16:53:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Christian Marangi <ansuelsmth@gmail.com>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Conor Dooley <conor+dt@kernel.org>, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v15 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
Message-ID: <20261219-vivid-evasive-meerkat-f78f7a@quoll>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
 <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>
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


On Thu, 17 Dec 2026 11:58:41 -0700, James Hilliard wrote:
> Allwinner D1 uses the same receive trigger encoding across its six UARTs,
> but their FIFO capacities differ: UART0 has 64-byte transmit and receive
> FIFOs, while UART1 through UART5 have 256-byte FIFOs.
> 
> Each UART reports its FIFO depth in the FIFO Clock Control register,
> as on A523. The D1 and T113-S3 register maps omit the A523 RS485
> control and address match registers at 0xc0 and 0xc4, so sharing the
> FIFO depth field does not imply compatibility with A523.
> 
> Add a compatible for the D1 integration, also used by D1s, T113 and
> R528, with snps,dw-apb-uart as a fallback.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





