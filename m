Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F578606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uc/nQfpv;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=W6WzKs9v;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=W6WzKs9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4k9jRhjnMcDCzBEyq5e703mYZ5i83KETz6Hu0CilkrU=; b=Uc/nQfpv2MC779
	8Tod8HjH7fHSg7UPnNJAuHgqwqznsBaEtiNULZOTaKBOdRGK27CZBiOMjqoqFCaXoVg9sDr6aVNEu
	3d3T6gWtufphbI+nHD6e6IWz4vRyYC4Tkq3lqIVmC4+vBeZyxh7qfW/Hjupvf+bXxmG/KDG51So63
	vb2HT5VKbs1X100H0WTyjv1EkMc2FqNdPzidwhPrPHbk5rCXP/ZH4qPIUGnWXWy7LIwDy9H80RJIP
	Sr1quz0i1LVnf1fEpQqECzHAyrZ0gP1v7IdQJxnij9SlpReHa4Gc+M/pFOZqsi21OVofm0rm2nlGi
	0AWw1ttvNybI0XJNc0JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT1i-00000004lcG-4A98;
	Mon, 07 Dec 2026 07:20:46 +0000
Received: from mleia.com ([178.79.152.223] helo=mail.mleia.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT1d-00000004lbZ-2jBu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:20:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796628039; bh=yIfJH0FysmLotGE+lRiV9IXmDxIu5/iloOYll/77z2w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=W6WzKs9vMunXWdqWb+HC32VEWwmjjX0u6i9cZg0437RIpU+hRoR5rny1abKAGsOom
	 iMS0FpsPPOTCF0P2Mc8IoyjpDKdwgBCm7c8XNN5xm7q/iKUj7Vp47oPH3VJkeqXV0t
	 K3Jc1C3/NVWB+L7Nwi6QKZ6RnRjbOpxpn+syMbRqlc5gp4/XCAAluGiASTdxISZB2a
	 xL0MrcPXJkQyE6GAFlJw32IITGeQc/6Gk8NvZVnzLF5MahuTigm6qWEFLDOGygzCUz
	 PFvtSEb2IHiI5glP/+T681f4omIoo5lhVuk+3vTv9L7jnDu6Wd90tjL/2QerWFcvNu
	 uZ9ObQ6iwXS9A==
Received: from mail.mleia.com (localhost [127.0.0.1])
	by mail.mleia.com (Postfix) with ESMTP id CC09541726E;
	Mon,  7 Dec 2026 07:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796628039; bh=yIfJH0FysmLotGE+lRiV9IXmDxIu5/iloOYll/77z2w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=W6WzKs9vMunXWdqWb+HC32VEWwmjjX0u6i9cZg0437RIpU+hRoR5rny1abKAGsOom
	 iMS0FpsPPOTCF0P2Mc8IoyjpDKdwgBCm7c8XNN5xm7q/iKUj7Vp47oPH3VJkeqXV0t
	 K3Jc1C3/NVWB+L7Nwi6QKZ6RnRjbOpxpn+syMbRqlc5gp4/XCAAluGiASTdxISZB2a
	 xL0MrcPXJkQyE6GAFlJw32IITGeQc/6Gk8NvZVnzLF5MahuTigm6qWEFLDOGygzCUz
	 PFvtSEb2IHiI5glP/+T681f4omIoo5lhVuk+3vTv9L7jnDu6Wd90tjL/2QerWFcvNu
	 uZ9ObQ6iwXS9A==
Message-ID: <e842369a-4a9e-4586-bb17-2f00a0f96742@mleia.com>
Date: Mon, 7 Dec 2026 09:20:37 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] i2c: replace GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, linux-i2c@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Cc: Gregory CLEMENT <gregory.clement@bootlin.com>,
 Andi Shyti <andi.shyti@kernel.org>, Robert Richter <rric@kernel.org>,
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, George Cherian <gcherian@marvell.com>,
 Peter Rosin <peda@lysator.liu.se>
References: <20261207032157.15535-1-enelsonmoore@gmail.com>
From: Vladimir Zapolskiy <vz@mleia.com>
In-Reply-To: <20261207032157.15535-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.8.0 (BSD) ) MR-49551924 
X-CRM114-CacheID: sfid-20261207_072039_854107_DD048081 
X-CRM114-Status: UNSURE (   6.21  )
X-CRM114-Notice: Please train this message. 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_072039_854107_DD048081 
X-CRM114-Status: UNSURE (   8.46  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 05:21, Ethan Nelson-Moore wrote:
> Many files in drivers/i2c contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to fix a few formatting issues
> noticed while reviewing these changes.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   drivers/i2c/busses/i2c-mv64xxx.c         | 7 +++----
>   drivers/i2c/busses/i2c-octeon-core.c     | 5 +----
>   drivers/i2c/busses/i2c-octeon-platdrv.c  | 5 +----
>   drivers/i2c/busses/i2c-pnx.c             | 6 ++----

Acked-by: Vladimir Zapolskiy <vz@mleia.com> # NXP PNX

>   drivers/i2c/busses/i2c-sun6i-p2wi.c      | 7 ++-----
>   drivers/i2c/busses/i2c-thunderx-pcidrv.c | 5 +----
>   drivers/i2c/busses/i2c-xlp9xx.c          | 5 +----
>   drivers/i2c/i2c-mux.c                    | 5 +----
>   drivers/i2c/muxes/i2c-mux-pca9541.c      | 5 +----
>   9 files changed, 13 insertions(+), 37 deletions(-)
> 

-- 
Best wishes,
Vladimir

