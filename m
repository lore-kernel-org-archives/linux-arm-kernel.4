Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D32606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oIuBY3uU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkDDhQZ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ANONGIZz34v6i67VdC1JlTahMSsxIuswI+CNYjCG5cQ=; b=oIuBY3uUEpmNjNF977uUqAz6Y2
	L16jI8AKsrfYg6fKx1Fovn/7mH48bnG9u6h8+bdA1hEx33WQ3pL7LbFodg3EXdhR+F1geiIIVXNfw
	0hWwBF4oBxhONn0NfoBtihY/gDWnAFMI9Sn9KZexzv/x4NIv6za0MhnRGQ2QfMaAhH14fGRQM8pDl
	39V2Lc3Ct28H3fG9YU+GRiPgF6QfFO++tiuf3JodSotuptAfTXs8rRMO8BobEie+llTJMgvIxbIHG
	JDiwauhY56nNg0RVqPANyVkDwSmxKAYHLD03QgUHqGt4BERvRv8//JnCQn5giyquGrqWCO1Cm1aV2
	Qr7dT6VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA6O-0000000FLgc-0l7H;
	Thu, 03 Dec 2026 16:56:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZA6J-0000000FLg4-3XBZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 16:56:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D550160604;
	Thu,  3 Dec 2026 16:56:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53F8A1F0089A;
	Thu,  3 Dec 2026 16:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316966;
	bh=ANONGIZz34v6i67VdC1JlTahMSsxIuswI+CNYjCG5cQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WkDDhQZ2jZi5zovu6tuWIKw2IPR3LCNoYJrGF8U0bc30o7RRQBjb2OImjtoq8Dvgw
	 S+6tQG7Nwknn0Dk2bQA1OWvla6orjkxMQgLAsoDK4jPHksBI7lwz/DPijF6TH6hAtg
	 RoUjvKqmBFJnWo8J1xNPzLNlVYTd6Gq5UgZUfGBSZUkfAkME75kg3r0WCG9FHYkKxg
	 38/SgUrmHGBUGeeI0gK+6FyI8LYzCSa581r81ZKBQ6nVuFP22W0EIpUs/y0574Ox1A
	 dzLTiQkzzkAN0C3n54zvIQ1VyW1lbekqThNQn5a/yHnUpNlMnczB/YU0WFme7CZPYW
	 3NGPcxCfleXxg==
Date: Thu, 3 Dec 2026 10:56:04 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-clk@vger.kernel.org,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v6 1/6] dt-bindings: pinctrl: Add Cortina Systems CS7542
 pin mux
Message-ID: <179631696413.3478625.16030668256917630224.robh@kernel.org>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-1-553dc4c01460@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-cs7542-syscon-v6-1-553dc4c01460@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 15:00:50 +0300, Fil Dunsky wrote:
> Describe the GPIO and UART mux functions of the pin controller inside
> the CS7542 global register block. The parent binding provides the
> complete example.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/pinctrl/cortina,cs7542-pinctrl.yaml   | 61 ++++++++++++++++++++++
>  1 file changed, 61 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


