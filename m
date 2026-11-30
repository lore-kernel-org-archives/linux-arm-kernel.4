Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956A6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DGSOlELF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYldS25g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jDXGfXqsA1mbbUNJSlaFtZJvR+IRTOfu/SkhXPOlCj4=; b=DGSOlELFK5GvIl
	lVy9POU3liPx+uVRprdriDVCpRAWQvFsNPVj9x5DyoAOof1mdeqstVAiyGl7D7XRAY0Zlv5UoCI/Q
	o+mLm3GdAE9F8W/nPx4nrame6OPt9W3unPyCQC9KDtmRAH/nml3fiAnm7RbAmVd1331yzkT2w9OMV
	Z/SWLBId7H8/TS1sU5450U+IgANNFJUpGvrXbkSwMJSayImE8HDW2ibMQLMemFD8f6lSC4D2xJZcK
	ASX8ZhhdJOrpKq2smG9pnbk/O9aVur1WMkRJgbjz/7Spb/U9In5Z1/GaxjqdFVe8C4zU+XZuCAdUc
	VuepszINZXCHnfI7jEzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5T6-00000005W33-2HGy;
	Mon, 30 Nov 2026 17:47:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5T5-00000005W2T-1C32
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:47:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF8B54446D;
	Mon, 30 Nov 2026 17:47:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BECA11F00896;
	Mon, 30 Nov 2026 17:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060830;
	bh=jDXGfXqsA1mbbUNJSlaFtZJvR+IRTOfu/SkhXPOlCj4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=HYldS25g7oS1az2SKuDZrqTIpNAn8t6sOOhj97strlG8d/5MLjVKFEnU2JPgc35WE
	 FUjfxlLZUaAeQfWnqFrfFSWUpFHP/cPVWHUcyZbbSpH6r5rAKUwo2fWFlrI/Cp0lPM
	 Pg1jU93dTzRT+7O7buU6m0hIh6O+OGYmo1Jn6pnRzRoBWOOH1OA9g6pBfv9tsT0Yuk
	 84k9itVvkVdEGgmo5h951AgMQmdE+BJfofLFq6Qd/9TtaaQgBYbPxbh0N1hkb5XHwb
	 agfhXzRYCDYN1guKSAvstUkH5A5ry9SzkwBXmjYrA+VN5AcLFgXaOLGvPbajL/U24E
	 3RrQMNOHN1NsQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: visconti: Fix potential use-after-free of
 provider data
From: Brian Masney <masneyb@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 nobuhiro.iwamatsu.x90@mail.toshiba, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-f81b700d6c-u18-0@mail.sdu.edu.cn>
References: <20261128-f81b700d6c-u18-0@mail.sdu.edu.cn>
Date: Mon, 30 Nov 2026 12:47:03 -0500
Message-Id: <179606082389.299249.15098794273623309345.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1246; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=QupjVShDCL1bnvLSd4NMuw3PO7DLUcBmnZTyBeDBPIU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5t81I+ehTmsRx6Nn1YwWTv7fMOeFdXHpmZdrDz9PZG
 NvKhJkzOkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjIwnuMDKum/jITmjzr64yO
 pZ+X77FXnnJgU+mKK266dqwKbAGzK2UY/hlODOu5FlV82Vd5Un9gl37U6QU3k6+aFG+y0o7cHfP
 FghcA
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

> Unbinding the clock driver frees its managed onecell data without
> removing the OF clock provider. A subsequent clock lookup can access
> that freed data.
> 
> Use managed provider registration to remove it before freeing the data.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: b4cbe606dc36 ("clk: visconti: Add support common clock driver and reset driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/visconti/clkc-tmpv770x.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/visconti/clkc-tmpv770x.c b/drivers/clk/visconti/clkc-tmpv770x.c
> index 1e2e8d6437fe..df5196f11219 100644
> --- a/drivers/clk/visconti/clkc-tmpv770x.c
> +++ b/drivers/clk/visconti/clkc-tmpv770x.c
> @@ -347,7 +347,8 @@ static int visconti_clk_probe(struct platform_device *pdev)
>  		return ret;
>  	}
>  
> -	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, &ctx->clk_data);
> +	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
> +					 &ctx->clk_data);

The fix is correct however the & doesn't line up with the dev parameter
above.

Brian

-- 
Brian Masney <masneyb@kernel.org>

