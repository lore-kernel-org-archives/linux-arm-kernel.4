Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1DC606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j9Nb9EYQ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dZQ0SUVv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SKqG2gx7bDO2K4WqDAzZZzyzjDTRcdQ6i+pJFJIhYc8=; b=j9Nb9EYQqydEQa
	mGGr7xqiByslAeBq2Jngvg8l6gjOlQwlPPVDgCC1WFoN9zpz5Xsk1FDILArZBtNbzdhVDKQe5AsWu
	VzhWsHG8FpXdacjSsRvNaerPCINolaCN6Jp3P3IAirZD1cBlmmxSY63r/r9bYGibzTFh4h8Vxs5t6
	ApViXICq7jYAl6O8/rPuEospbssgjzRiFq1qnljPvgF2VYW9ZwJmtTHQD4QB0SJGTqk48uX9KDJYq
	yDMoMKkDAtEU00L04ZapbSgtuQBZd62zZbNZ5ifGYSUXdkXRDbG4n+3+qQcBpDkkqFWS9zZERetYp
	upP3A98opEeLQYQe+kJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6BE-00000005dtp-3I9z;
	Mon, 30 Nov 2026 18:32:48 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69l-00000005cu2-3iNz;
	Mon, 30 Nov 2026 18:31:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063475;
	bh=Nc55gS3kQiHh3antpg9TDeD8fsSRObLWZVgclM7vUZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dZQ0SUVvZ6K+k9PasBgikuUA1qK5uPXOB1VTyO7esNih+3X4aAGoKwYQjt2I16HMx
	 Ss1qhQnl9d3JaiIHVJPlTMIHwfYWQfTX6W0F3VuDZf7CkTNHb96EevjeCIYMqHS90O
	 P5pP7/IuoZZu63clkb1lnRtulJUX0zRgp/agjg9/Clyyr2B+/GRZbybtdWUSkCWFFs
	 3cypIuBY2AHMtYsMmIbA+/eynICOn/80oheJj8QP8aXrRjY4U/YJyBYesWFuLPnisI
	 tR4pt7JhQwDwsnxGVOumBSUGIozeoveDHryC1cHbx0xOrZ9pwjqIYHBhoqY1lY8SHO
	 rI9/RnqGOcKIg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CCF4117E005B;
	Mon, 30 Nov 2026 19:31:13 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sergei Khomenkov <shomenkow@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: verisilicon: postproc: fix the G1 input height extension
Date: Mon, 30 Nov 2026 13:29:48 -0500
Message-ID: <179606297690.348956.9161459718412800374.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104-b4-hantro-pp-v1-1-1d75e9b225f8@gmail.com>
References: <20261104-b4-hantro-pp-v1-1-1d75e9b225f8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103118_173523_45351018 
X-CRM114-Status: GOOD (  11.19  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 04 Nov 2026 14:27:00 +0300, Sergei Khomenkov wrote:
> The G1 post-processor takes its input size in macroblocks: the low
> bits in swreg72, the high bits in swreg92 (bits 28:26 for bits 11:9
> of the width, bits 31:29 for bits 10:8 of the height). This is the
> VDPU1 layout in Rockchip's MPP library, whose JPEG decoder writes the
> height extension as ((height / 16) & 0x700) >> 8.
> 
> hantro_postproc_g1_enable() computes the width extension that way but
> writes the height extension as MB_HEIGHT(height >> 8), shifting lines
> instead of macroblocks. Every input of 256 to 4080 lines gets an
> extension of 1 instead of 0, so the post-processor is told it has 256
> more macroblock rows than it has: 286 instead of 30 for 480 lines,
> 301 instead of 45 for 720 and 324 instead of 68 for 1080. Inputs
> below 256 lines are not affected.
> 
> [...]

Applied, thanks!

[1/1] media: verisilicon: postproc: fix the G1 input height extension
      commit: 0fa3ee80b5e1081daf96ce5734d673ae03cd1e60

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

