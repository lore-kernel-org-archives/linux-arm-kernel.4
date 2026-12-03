Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573DE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cUVBfwkJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmq8MnCl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QTqIe0vOKWiYu3cd8HNTcXvHyrBdYCVhlmRkfB5e5vc=; b=cUVBfwkJKl+cy+mwQDcWKhmd2l
	KWag8cRD+0RSACtV2LZUTFkwG6DGXokAwa1brchG0yNpJN0HvXNWOw8f3N3fnynh9cIXO/ANjEE+m
	cpHHl0RcUaSEn2olKSsNQSdGvK6aBxR0DygNOrBzvpU02hfzJSySVvmiLd1mD9U+L55v2rWGog3V3
	y+jKxroHJq4BkGi+FEm4E5BiexsGznouooWTiCNum2msX9PfudqI5SLu4RCed99zpGv0Wi6IwTtOs
	CzvPlXEONQAOjkKo6edOkpgg1Mmg73tIP6mL9hU6f8jG8tXzMrXGUS2rWol8mhWjZs6k6UljC/hzv
	7dmaymkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ87Q-0000000Ezpy-1h2a;
	Thu, 03 Dec 2026 14:49:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ87P-0000000Ezpq-0GLj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:49:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7E02743510;
	Thu,  3 Dec 2026 14:49:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF3E1F00893;
	Thu,  3 Dec 2026 14:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309343;
	bh=QTqIe0vOKWiYu3cd8HNTcXvHyrBdYCVhlmRkfB5e5vc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lmq8MnClczoPxf5Gin8nn3ZqiMMsmhoEUr3s2BOm1pRuaY/ngfDuQ6TYLdfe0cJh3
	 A3ikerUcsqXrkTNNNI6FvGZyh59OwnS2hHBjVphZb5EBmA/El33MlqsvrdpWhNHE+b
	 p4TJwWRvFT54VqEJoyMl3wjYl3EGN3JpvuyCxSXP2EkCGM329F0XoA6NEHMenzAU1o
	 2RzS+dMkzKCrgLSmNlySIyTLoKzyLMHpKv8smIU/O6wlB5uWnasnDVQ2BEk1lZD51/
	 1+6EzKadkF6CmYVrniV1WhXSO4haR1E5t1JOWwHbBK4GqMlAphFopnuI0EELX+wPf0
	 xV0YgHb7cww8Q==
Date: Thu, 3 Dec 2026 14:48:57 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: srinivas.neeli@amd.com, radhey.shyam.pandey@amd.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH net-next v2] net: xilinx: axienet: Derive RX frame length
 from residue in dmaengine path
Message-ID: <20261203144857.GA154626@horms.kernel.org>
References: <20261123164251.48234-1-srinivas.neeli@amd.com>
 <179553877690.3135.3125454257939180385@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179553877690.3135.3125454257939180385@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 04:46:16PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message says the residue-based length is "correct
>   across all designs, including multi-descriptor frames".
> - [Medium] The commit message says that summing the residue over the
>   chain gives the correct length for multi-descriptor frames.
> - [Low] This patch fixes a real, user-visible RX failure in the dmaengine
>   path of axienet_dma_rx_cb()…

These do look like legitimate concerns.
Please take a look.

-- 
pw-bot: changes-requested

