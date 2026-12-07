Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2A6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fjTFS4aY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbiidBKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tQYPh3R7L04fkYkw02LIhPLDDU2vwX2u5ivXgGyzFt4=; b=fjTFS4aYXfgjqy
	CEvfQgkONeTXlV9ZF03J2ap5w6NEQp1fLTe1KnLlkIVzZPGfSDWatC3JYxjGYNl6WWs8nh1o9d1tX
	D0Uh+RP1L0XE5/K7hMWFJP6caVDs4UoOJEynkaGHba1e4WdU1cq0mpQAKjlaYcMYSm0ETYwc/AxDG
	1xI7RnnTw8R91ZGF/mkKkR+w+zONHT/2voM0AVBWqAV0JoYg2SQ68YGzmaW3rttleqMddSwtWsi4Y
	u63EvKu5TGgmRCZTytVggZNU8/VWdb45MzX8dcov04Cx7bxDTwoo/kuh2yPoEk5GncCCj2KRCtEXd
	KXNDkI/ijYu22jUuyTmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xact9-00000006mJP-27cq;
	Mon, 07 Dec 2026 17:52:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xact4-00000006mGp-2lhX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:52:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0749461301;
	Mon,  7 Dec 2026 17:52:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954E31F00A04;
	Mon,  7 Dec 2026 17:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665949;
	bh=tQYPh3R7L04fkYkw02LIhPLDDU2vwX2u5ivXgGyzFt4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EbiidBKyyLTF9blrHHzqJHBCH8tsnFMfxk+8Nab7Tlgcr4S0DYyHAuejPX9JGtRtn
	 KVNpOABkaPPYScg/k55IOuRdgbWR4ScOIcZpAscBthXgvhWsfteFzpp+XngVIUzjzX
	 W84VETbVT0F3Hxf6y6tK4eOj8gtNkZ7Rc/Z81+3eOKquNALfQPYyZufzRnF7wE3YJO
	 FoRTvfwr6nDx5SEXMS87zJeRcbz/f9/JLfQxE5ezTP5L4uH8HdZLme26GZPY425Ut8
	 WWPad4FCH1aWFtI2cC/Lt9pI+LKJM3EeYOiODoEGisZCpmBOqdLPB6idxkpQKkLpFf
	 PxuLBua8aGxOA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Martin Kelly <mkelly@xevo.com>, Jelle van der Waa <jelle@vdwaa.nl>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev
In-Reply-To: <20261203-arm-dts-nanopi-neo-air-wifi-lpo-v1-1-e768313a9e9e@oss.qualcomm.com>
References: <20261203-arm-dts-nanopi-neo-air-wifi-lpo-v1-1-e768313a9e9e@oss.qualcomm.com>
Subject: Re: [PATCH] ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to
 WiFi pwrseq
Message-Id: <179666594736.1978496.1400534021570582400.b4-ty@kernel.org>
Date: Tue, 08 Dec 2026 01:52:27 +0800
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 23:25:26 +0200, Abel Vesa wrote:
> The AP6212 module on the NanoPi NEO Air needs the 32.768 kHz LPO clock,
> which comes from the RTC clock fanout (CLK_OSC32K_FANOUT). That clock is
> currently only referenced by the Bluetooth node on UART3, so nothing
> enables it when brcmfmac probes the SDIO function. The WiFi probe then
> fails with:
> 
>   brcmfmac: brcmf_sdio_htclk: HT Avail timeout (1000000): clkctl 0x50
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] ARM: dts: allwinner: nanopi-neo-air: Add LPO clock to WiFi pwrseq
      https://git.kernel.org/sunxi/linux/c/dddf186b8e8b

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


