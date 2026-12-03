Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359CF606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nwM8TcDN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nre2fqmc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X5fFDNYDZgqn+Ql7Dwntr1wewXYHHfBaFse00rl+kSU=; b=nwM8TcDNw6xT/W
	x4rHaOZBNE+653RkBoP/eraVu6ASLjpONnUvbA523ugiUtXCYtmWabs6UE2LfbhE3r2/Op3zzXyk1
	PpEKXlRJI4W5qI/4I8AE3Uv5GUGg8s+I1ePns+OE2tB+A4vztAhLTb50JXt/voxYdT7RQhJLBtY1P
	TXQvef2MLPZhTqP8dZ1NjMla2Ypgfu6K1o8h+XGChVWBOAlZjKFTebNuhSPdqzcorOHHv5d5zPDUM
	q6TX5qaO02gxaFxkzcDHvGU5Ljs0PnVUNaGDsVi1hIAO1//5HolhVr3sFXSnpvYAlN/AsUs8nqfOW
	nbilWKvg9qgHB75BKHBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ72A-0000000Elp8-0xW2;
	Thu, 03 Dec 2026 13:39:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ728-0000000Elo7-0eRn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:39:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 16FC8400E6;
	Thu,  3 Dec 2026 13:39:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428601F0089C;
	Thu,  3 Dec 2026 13:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305175;
	bh=X5fFDNYDZgqn+Ql7Dwntr1wewXYHHfBaFse00rl+kSU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Nre2fqmciaIULFeyhStycQvmsQmUWlouLsrwttERjnuu5MK1m8HlcYNOqWWoXHs2m
	 G0ujatAxVyD/Pu1ukVduai24VfInB7MihG2RL5pJVQy1sTaP9wO1WOuPaU/R/T2Jr+
	 JyYmZnv3JF+3LLidV8cXEKXghYKK4bTkTZ0f4QK6Z33oKezCjd7LtncKB6gXkneSOT
	 j0nepYgbIdsS2YIi6PT8BEK7FDIrvZaFs7Gc4dPO5xhrTw3B+RxuDVAS8SCDQMswvL
	 TgoBgBl2T63VBywM/oaOuV2PIIRRqr7xT+t063opo+DzYHbNUdYz20Y0ZM5+dF3ymK
	 JMnu/NGxCbYQw==
From: Chen-Yu Tsai <wens@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, 
 Herman verschooten <Herman@octarion.eu>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120153723.85232-1-Herman@octarion.eu>
References: <20261120153723.85232-1-Herman@octarion.eu>
Subject: Re: [PATCH] clk: sunxi-ng: sun6i-a31: Fix LCD CH0 and IEP clock
 mux widths
Message-Id: <179630517303.293011.10759747922343182085.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:39:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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

On Fri, 20 Nov 2026 16:37:23 +0100, Herman verschooten wrote:
> The source select fields of the LCD0/LCD1 CH0 clocks and the IEP DRC0,
> DRC1, DEU0 and DEU1 clocks are 3 bits wide (bits 26:24), like those of
> the BE, FE and MP clocks, but they are described as 2 bits wide. The LCD
> CH0 clocks have 5 possible parents and the IEP clocks 6 (the same
> de_parents as BE/FE/MP), so pll-mipi, pll9 and pll10 can never be
> selected. Worse, if the bootloader left bit 26 set, Linux keeps it when
> it reparents these clocks, and the register ends up selecting a
> different or reserved source.
> 
> [...]

Applied to sunxi/clk-for-7.5 in sunxi, thanks!

[1/1] clk: sunxi-ng: sun6i-a31: Fix LCD CH0 and IEP clock mux widths
      https://git.kernel.org/sunxi/linux/c/9c0935a57706

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


