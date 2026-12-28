Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EF8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 09:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4YQDj7hH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMITQLnI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xEB7SW2XiKuad+nEtdIvUPZsUQd+YQ1emt6CrFpXA9s=; b=4YQDj7hHQ/sFWN33lTzUX4TuKG
	o8oVqjpTUMLggrmf/qF3HDY9i5i3TSgQgvQeRZQYbyWgRPhS8SdSK1Gt77aAksvC0vZZZgZgZ7K+Q
	Nw9JwsfBQZlzolLlimIrFcEaBrAgFFocFrys6Ro0cGQTcS2oX9zviytQs55jDnJPCEyVgVZZly30e
	P+xLiqSuDwcn0VsQ5uFVLMmc8+ckq8JZmdzGAoYxdTjJGNQsiCpaHXaQAQiAo5mXnNSCAuTOKvKRd
	bPpjV7CBSpittkOzgX3rex3t3sDL/4Ufni4IbsFIO3pUTmTQLdxYYH+AHSKZZMq1BPJHNghsGpQnM
	vUrxI3Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7P9-00000001se5-3PeL;
	Mon, 28 Dec 2026 09:52:36 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7P5-00000001sdU-3xIq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 09:52:34 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-8685a472b9bso596052a34.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 01:52:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798451551; cv=none;
        d=google.com; s=arc-20260327;
        b=oe06HQ0LBAEaCsXLdjlUqyYXvzQL53aktJkGRCnNrB7jSC7PJdnseea/1v8mjJtA21
         Ah5zfq/8oaxBaZGvyd5W5HuXiMyNGhuaQbbsuDddC+jJi6o3fjszuG7jIjf2WUlNOVP7
         6YEbzL468jjwOb6vRc0qTtPr2QELBMV/sxziYxRYUZ+r6JiEMUDhb0qblcQicA++xqBd
         sNcYIBNx+QlU8h9Z65SM8ltgl2cCy8KIOOP9b2kK0Qtwa/2b77ednooKAXxQerNeAuVd
         RYCUoY/lcpVGmnYGfRrs7jD+EErvsAAx12kbETU8cHQzVBv4Xw+vDel4DBCOTcqdF0gQ
         nrYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xEB7SW2XiKuad+nEtdIvUPZsUQd+YQ1emt6CrFpXA9s=;
        fh=DDDA0tv4xpMx7xVy2MCHL87P8bzA3X7oVvdIs8EvVdU=;
        b=lJD1oNxHngS0yoVNxd36FdXfvST1Vsimnj+qqtysv57fdWMy7C4yjfHxXDYDozLt0j
         GGIaoNG6aSHGrD1dfkxzI+0mv2qTGuHenfGRfkUB6AbP+EvyQ9vTdAiWypRYbIso/nMu
         7T91SzcjI0LFtz+8APLFxZliwBzJ14kgan5v1n1o6uWxqHxQgqfxaVezoppBcxN04/0h
         TO2GfnIxUa4M9hw1+dNGDD4cp0Yf0dMipxryAMKw07DsjVs8DHGl26AxkzHgiRbaqX6S
         uL5hRrQRVik3cRBFTLYh+6dsKW33N2CM9g/eOC0MrWCOI4vjB4agukDNGkbCPKf87Uk4
         Muww==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798451551; x=1799056351; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEB7SW2XiKuad+nEtdIvUPZsUQd+YQ1emt6CrFpXA9s=;
        b=jMITQLnI+VDa9elXswQoSWVPfuviUVug6j+Jo/+8/tRcj/55dFFP0cg9jptroWldzA
         aaThDikgjciLyfZMMpclIpUBvP/G9dESam9Xnqri4oRHaXwl3JACq4zly8Lyp0PZWXgP
         cVRwrL/Bb5Csu1z/1HCj2gpaKLTdfPH1t1MSON3D2LBX2RV6BH56LZE4xC1vUIktjiSp
         s+A1nR/LhpKvnyt1U4lx5RBGjEdTeZDFB9KqQtH58nV/cW46K6B7KAYyq6xmcydfXkfD
         UHQQghCTZBS1KvRHmAXg5HNWReOjuy1TLf4s+SSWXjTRi+M2HnzprfqnHCG00oa8FiPT
         oBdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451551; x=1799056351;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xEB7SW2XiKuad+nEtdIvUPZsUQd+YQ1emt6CrFpXA9s=;
        b=isgoQlA6/VFnW9ZAgdZIvlU/mjwu/hUSKLLmhDkejhzIVZbLBJgQOZzuZey9lpzwbx
         OmylxxaI7+enXxz4SaYEaIW+UDYgY+3sc+Bc+sDs4lblf0U4bhFLyTk98uWxu+2UR30m
         W6IFnEbEE4grkBljlYnf6/3XJwmOXL0IBS+I0rLoogNW9PLyZ4fTRpJVgM4PpUWKV98W
         XeixqcBw0+1F+31xqNFh/6XsbEa5tSojfqW1Sx42WGiVT3FRuAB43PIbbYVFlkt83wm4
         sgF6UQnhmWTGDaqUgOnArRNfCryucpVcds83FxYC4uuzlcuwfUB9E65+dbgB63lecogg
         elAg==
X-Forwarded-Encrypted: i=1; AL+hErEYdqp39+Iv/4wKv4y9G2jDZMBeefV+R+b/vbuQfp53KH07nKkBSkxdldCIN717x+XBI/9+6baApLiUIS3wq0hc@lists.infradead.org
X-Gm-Message-State: AB4q+uGY+Ugwj+m+n705yIVwFGEb+bBb9Y3sWEReuVSAERl1CBTH0ef7
	1LnRwJighAXXEyViujs0Dd4iN1/Enb3if7pSw7o+BejD1gV2KbrPLHMpDnC7W3HqHVFW15L7Rtc
	4BDd+bKPIIh4D3hoLVZBzcIegs/6eFxs=
X-Gm-Gg: AZFdTZcZLOv7U5agN9qrxgFqUt3iQl+qvM+eYuEv5AdJlEQWZzdfrQol+cFfcqcTpIx
	9e07I7rkQgQuQIdzJ0u4CNjVvqsdgIZQDw6lwbdpqSPuUnBp0OZAcVWmA35GvTIao+xHfc3H7LD
	V9zgrA43TvTj96EPQnLbulR9lztdH7xjn8csutgASj3JlhixLgj0KSSE0AEkaS1XWhPH0EeiXSW
	h6Bkg0t/KQ+bTH2AX6qHOpaK6K2tXEbnPXq7W6Fj/TykPpdcbpXpjcLnQSA1kwiUKiO8l0PsZ/C
	OhCRghZAmHy8eBkZIZRyv4s+OSBlZgynYnSZTGm0XIG4cdeOSDCRUkQoASsBRP1PsiXGfNeIeYC
	RMXxM1UEVeQCkYbgmUHSeanaLq4Co1Y3F311xnZCMbkMzfMaIsL5FcDy+RQ==
X-Received: by 2002:a05:6808:c211:b0:594:17d:e9b3 with SMTP id
 5614622812f47-594017e254emr1969319b6e.5.1798451550684; Mon, 28 Dec 2026
 01:52:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130162743.12168-1-vikrantyadav4802@gmail.com> <179805939926.962067.7228703610746560116.b4-review@b4>
In-Reply-To: <179805939926.962067.7228703610746560116.b4-review@b4>
From: Vikrant Yadav <vikrantyadav4802@gmail.com>
Date: Mon, 28 Dec 2026 15:22:18 +0530
X-Gm-Features: Aa3M54qIINM9YNQsklkBlmxQa6XMnCEX5jgX1yZE8JNt2saruVKi8hgUtaW3Oy8
Message-ID: <CAHjiWjLBHqNgUCX+OihW63SZvSY+UmfrEPYsirn7D3wGie6NRw@mail.gmail.com>
Subject: Re: [PATCH] spi: airoha-snfi: strip plane select bit from dirmap offs
To: Mark Brown <broonie@kernel.org>
Cc: lorenzo@kernel.org, ray.liu@airoha.com, mikhail.kshevet@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-spi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_015231_983186_5B9A85D9 
X-CRM114-Status: GOOD (  11.10  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 at 02:26, Mark Brown <broonie@kernel.org> wrote:
>
> > +     /* offs may carry the plane select bit, keep only the column */
> > +     offs &= ~desc->info.offset;
>
> Does this work with SPINAND_HAS_READ_PLANE_SELECT_BIT?
> REG_SPI_NFI_RD_CTL3 still gets written with just plain offset.
>
> [...]
> Similarly with SPINAND_HAS_PROG_PLANE_SELECT_BIT.

Yes. The plane bit reaches the controller through desc->info.offset,
not through offs. spinand_create_dirmap() sets

    info.offset = plane << fls(nand->memorg.pagesize);

for every plane's descriptors, whether or not the chip has
SPINAND_HAS_{READ,PROG}_PLANE_SELECT_BIT, and this driver already
writes that value to RD_CTL3/PG_CTL2.

The driver never sends offs to the hardware, it only uses it as an
index/length into txrx_buf. The flags just make the core OR the same
plane bit into offs as well, and that duplicate is what overflows the
buffer. The patch removes only that bit, so what the controller is
programmed with is unchanged.

