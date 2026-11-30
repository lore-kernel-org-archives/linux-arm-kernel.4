Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283A7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzVPYqQl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4PAa/MK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4UOcZpkIrbsEZeEF6n4giL74i+KCTe/GgTo7PWMq74A=; b=WzVPYqQlgrD1GP
	iJqeoe1XuLkSTG10N87bG1GDW6XQBDk1GWfj3DajFn46VKNnBHhHEzTEuVG812QFyrz/sfYbuLz6r
	rR7Uki2t/5ixIO/fiGZ3pV2tQaWJZNGc/OHONcLMnbEg4CZLlRFlcuC0jocxI3eccjOa4+L87yhWz
	rqwKeYNtyGG25fv09m0Ez90imXMWkKAoGLGdctwuPCSc22p+rLxBmL4QdZl0aRaZwm9PuXkN1S5Rl
	R6yKD7wOse0r1DLh8jTgQwnivQ3YerZAkmwJApKX7lXjMyZPfqvR+mmgj2tLuiMz5jQbAT2AV6qQu
	sOW0G9YTXOda3lccv7Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5A5-00000005SYl-0fqX;
	Mon, 30 Nov 2026 17:27:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5A2-00000005SXI-1QkE;
	Mon, 30 Nov 2026 17:27:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 150784131B;
	Mon, 30 Nov 2026 17:27:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2FC1F000C1;
	Mon, 30 Nov 2026 17:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059650;
	bh=4UOcZpkIrbsEZeEF6n4giL74i+KCTe/GgTo7PWMq74A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=c4PAa/MKmb/zVIecyjiONU2BAkyE51o1bFOF4+mpzO4uN3zF2uMT0GqRruHGtn4SZ
	 n2FmcTWKcHwaDLoLXfVKc3wbD6iom/rqN2808rPDquQZsh37kzNRkdI4G2wAtvBx1Z
	 X67DLVehXVf0IgacLRuP3MS8C45eIwf5WJxNXLNiGpjT4ceShv4Ol5rmSoF8vNRpXz
	 X6iBcUWnMiG5dxyoZ/eOA92jTa8Q8jGSZ7UytbZ1/XJ0Cu4mX778piDVoAtoAvHOxy
	 JwCkLpI8BeRmG5ABdge9hEdv0wAUvmhlm/Kag+xjt8HNMUo8Tufmu4UoRo/zz9wiBT
	 04Yq9lYRTdWUA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] clk: bcm2835: aux: Fix potential use-after-free on
 unbind
From: Brian Masney <masneyb@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 florian.fainelli@broadcom.com, rjui@broadcom.com, sbranden@broadcom.com, 
 mturquette@baylibre.com, eric@anholt.net, swarren@wwwdotorg.org, 
 bcm-kernel-feedback-list@broadcom.com, linux-clk@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-f81b700d6c-u05-1@mail.sdu.edu.cn>
References: <20261128-f81b700d6c-u05-0@mail.sdu.edu.cn>
 <20261128-f81b700d6c-u05-1@mail.sdu.edu.cn>
Date: Mon, 30 Nov 2026 12:27:24 -0500
Message-Id: <179605964441.299249.16951058560089097644.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1286; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=hkUUwAqX1ntROxYdOTIcpNQyDH0ti/SH1Ac2vyNyPRI=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5N/7VO97hMXnLJceC+6HZ/O9tZPJm1t0XnbWzc6O4w
 uxNSv4CHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExk8nNGhomKx81vZ/e3XRB7
 r3Na6cnSRbZZPEcTb7B4p1feuqWwRJ6RobXbYze70uSPfRUuR9k5O0z37F/XP/mO7PZc5iVnbpo
 4cgMA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guangshuo,

> The OF clock provider remains registered when the driver is unbound,
> although its onecell data is released by devres. A later clock lookup
> can access that freed data.
> 
> Manage the provider so it is removed before its data is released.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 5e63dcc74b30 ("clk: bcm2835: Add a driver for the auxiliary peripheral clock gates.")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/bcm/clk-bcm2835-aux.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/clk/bcm/clk-bcm2835-aux.c b/drivers/clk/bcm/clk-bcm2835-aux.c
> index 0fafa5cba442..8cba5cbff1d2 100644
> --- a/drivers/clk/bcm/clk-bcm2835-aux.c
> +++ b/drivers/clk/bcm/clk-bcm2835-aux.c
> @@ -48,8 +48,7 @@ static int bcm2835_aux_clk_probe(struct platform_device *pdev)
>  	onecell->hws[BCM2835_AUX_CLOCK_SPI2] =
>  		clk_hw_register_gate(dev, "aux_spi2", parent, 0, gate, 2, 0, NULL);

This just happens to be another spot that's not freed. Either, convert
this (plus the other callers) to use the devm_ variant, or set
'suppress_bind_attrs = true' since this is a builtin_platform_driver.

Brian

-- 
Brian Masney <masneyb@kernel.org>

