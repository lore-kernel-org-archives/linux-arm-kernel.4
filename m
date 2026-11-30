Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF6E606A6B7
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1yjyFy70;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=hw1AEpuP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7KhJEYJQWh+Blt/zORXBzFBA3/u6ldAgvffxPYdJx9I=; b=1yjyFy70vp2XXD
	zaqECmT9RB8eu3vaJEAA+T/uJ8maiwaXRk5p81w+IAR5uEQJevdg51FU6NTDKCP/ONYULKDe7kU1W
	6HtBH9XpX+D4PSO45LOl2S2RjuIwQVnnas75PgsNiDILgIu8LUhJX4Os4GvvIhOfRY70zBV/gNCNx
	LNQOgrCM7jSt9JsUzPMvSRCqkx1iD4hLvarUhKdcZKn2tlJ1Mxga/NN3B08VjN//Kx+rilJRpCDY9
	AsEK6PAtL6tUTwMGDxjb6w90ETsD8pnR944UhbTgpH4vQcEoPCin/YQJ4VQNy6SPqzO38GBAMH+JJ
	OgVyN0J9672sEDBiDWiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY68q-00000005cH6-1Hlw;
	Mon, 30 Nov 2026 18:30:20 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY68n-00000005cFb-05gi;
	Mon, 30 Nov 2026 18:30:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063414;
	bh=95LKLnFpsjyodJ/4SWKGKC2UGYvg9mbmoqM8Er7qhm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hw1AEpuPC+Gh8794UYMcmGNc2HD9r63a6DAfQn4OAPgJ4WiJMG9uoqX4d2iHF1L6H
	 tRtFclmaDnAeVqBCPW1u511IfaOxW3JVuGjGp12g9V8zZXM9JhYeV0fKW5TWXHaAbp
	 KU9V107DjYUOPLCfpu7YmGxKdSE+E3hRDUUX/A7hIf2aFFcLIP369O/nnTgVu0BzOY
	 rf//QIfgLjIUKh+kfbb3VkOKJlYlMciHYiyAhgJYjN9sDF+yLC91f9pdDz1NIoOz96
	 SjEqz3lOcbRihke3o43EHVNsAsh8ordIxTRrQveQZlnqF4FMKKw9E1cexGDtIWxjbp
	 nFmZ09stIL5rw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3AC1F17E0648;
	Mon, 30 Nov 2026 19:30:12 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Adam Ford <aford173@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: verisilicon: Limit the i.MX8MM G1 decoder to 1920 pixel wide pictures
Date: Mon, 30 Nov 2026 13:29:23 -0500
Message-ID: <179606297692.348956.2683847817212449638.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261119-hantro-imx8mm-vp8-v1-1-835dd9b5382c@gmail.com>
References: <20261119-hantro-imx8mm-vp8-v1-1-835dd9b5382c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103017_229814_30ED3108 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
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


On Thu, 19 Nov 2026 10:07:58 +0000, Arun Iyengar wrote:
> The i.MX8MM G1 uses the i.MX8MQ format table, which allows H.264, VP8
> and NV12 up to 3840x2160. The i.MX 8M Mini data sheet rates the decoder
> at 1080p60, and NXP's hantro_v4l2 driver offers a decoder of that size
> 1920 pixels wide and up to 4096 high.
> 
> Give it its own table with these formats limited to 1920 pixels wide.
> Heights are kept so that portrait pictures such as 1080x1920 are still
> accepted, as in NXP's driver.
> 
> [...]

Applied, thanks!

[1/1] media: verisilicon: Limit the i.MX8MM G1 decoder to 1920 pixel wide pictures
      commit: 99a9689763b372522ff39a5284c64995ea92408a

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

