Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A617606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GtRzO5Jd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmCQygIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2B1YGAc05Gkg4In0hlBRfJlYwFYTuyB7eQ8p6RzlzHs=; b=GtRzO5JdnOHtNPQsoY2L2Pgeyb
	XgpYVU/94EqRqgc7YTNRekfSUas1l6tiKXLeKtkmK5Gqyv9JiRZMIbcKGmEkDTr3H/JPcLE5Ko/F0
	XvL0bHWfDJ+p8/t3FR2T0CkzzIpUsVnACy8r6q+fdmI9+JPRMfm86z1i8zWrFd2G92hBdLBYR7T0y
	L9wLpDQv4BG1pnTGM7KPkpEtD2ZpkskApKu+1wGqkMrFaN48BWytDyJYlLI7LWI52muBXLTnO7tIn
	geXwSkMidMvNKUEYTTTc4PV3BCKyXrHmctR8vSr4ugPEvbuFqIt5+vNaU6CXGsA9LqofBVt66u414
	5K+khp7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLWn-0000000DHni-0Ysa;
	Wed, 23 Dec 2026 12:33:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLWm-0000000DHnO-04Gb;
	Wed, 23 Dec 2026 12:33:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3393361F49;
	Wed, 23 Dec 2026 12:33:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8C41F000DA;
	Wed, 23 Dec 2026 12:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029185;
	bh=2B1YGAc05Gkg4In0hlBRfJlYwFYTuyB7eQ8p6RzlzHs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lmCQygItMPbiv/nZticO962vMKpsvKR2tEpWNkdw1ofE7PHwLUS7F9Cvibdnd7tut
	 6ObvtS+eDHZ53f8tMSIBdkMLp6CcjCiDV5OZUrPXkt6QYERr9oJC9R+D+tePrIjZ7y
	 NnApSqifXKdeAMcAsj7m6kAYDthZFP18tJuTyu8kqkaY436RO+uO57bF3S+JfFh9Ba
	 BGc5AZkIztzieKwMTtMin/oLMhZmzaZ2Vds5uAorXeC2cNaXp+5ojO/A7di9UtRuh+
	 tgYh56TKH0IAZjhNvaxmZxMzl1fBZmkV93sEwvSzFu+pIZWn/v3g2JpASVnex1wZ8W
	 GHUShLai5dhlA==
Date: Wed, 23 Dec 2026 18:02:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, 
	chunfeng.yun@mediatek.com, vkoul@kernel.org, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, jie.qiu@mediatek.com, junzhi.zhao@mediatek.com, 
	neil.armstrong@linaro.org, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH v2] phy: mediatek: hdmi: Fix potential stale PLL provider
 on unbind
Message-ID: <ayu_QHX37fvT1UW9@debian>
References: <20261126130622.4073620-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261126130622.4073620-1-202300460064@mail.sdu.edu.cn>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 09:06:22PM +0800, Tian Xuechen wrote:
> The HDMI PHY registers its PLL with devres but leaves the OF clock
> provider registered on unbind. Publish the PLL hardware through a
> managed provider so it is withdrawn before the PLL is unregistered.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

