Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3451606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wElaTUUR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vC6rORyV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cu96x0CE8lv3TaUGxYFkjlxII289UvXC9U7C9/pgHl4=; b=wElaTUUR3HON4eHbSuiXl2J2by
	DhukdlDhQcspIjzecgJRiuRnD0/+1sFE1ApWR+A4zyLQAGUzk82HIEwjsoCM8Q8TB4UaD7D7D4IWH
	RlMb8ADTzlo8smCugXLl/3/MrdGqHvr7tFnbsB1SDPWmtWXs5YMkYLXlrPVUqSjqoF4OAS+bfUs9T
	Tf7j/fx3YGi1+lzv8ULB49BKzXoDgQDFdLPkgwpcDBDUcVAh4DStzQOOFcQmcc3ATWqtZd8rYEA2n
	4pQwnSkJ+UFYblr4dzc8BsJDPTXYk4X7kBXs0b/+77mByy60Uwpzqw7ZLkdQwSH3fI5EFR0Mlx/ZK
	X1w97xgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4ah-00000005Khj-1B4p;
	Mon, 30 Nov 2026 16:50:59 +0000
Received: from mail-oi1-x22b.google.com ([2607:f8b0:4864:20::22b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4af-00000005Kgv-2SFc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:50:59 +0000
Received: by mail-oi1-x22b.google.com with SMTP id 5614622812f47-4f14642adb4so6537914b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:50:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057456; cv=none;
        d=google.com; s=arc-20260327;
        b=On86hhsZ9b95gpJouj2MuPAU4jlbJo+WbYhQMdrgXscd2IG2aS2s8nJBOF6KbFPMhg
         jofJ2+TuCNDum+RBmn1gWD1oKNZTTYAWQ+lzuYb5Pgoi4mWdg4BsvEkms40bPkilp8Or
         wGbwAVAtduIhlXwEeQBzcx7sXeX0TqJcuzPaT+VOg9Vb55DOdJv3gLHLmAScjWN5PMle
         WS9SkUXEcBViKZmZ8UJakfVSuuULI+iqT8HKeYuTlUWXCMIhyNjYPSpJXR+b5cgqzqQn
         kqLp+iF6ffPmYVv2Kn2LQfvBuzL2xF9dqiX3uDyEe6DUw9I3sSACLx3l9fsdsN0b08P+
         eGeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Cu96x0CE8lv3TaUGxYFkjlxII289UvXC9U7C9/pgHl4=;
        fh=O92Zb0POrYjqG2ZZqrX2UqaeGkXZY+f/8FYY9LYv7YU=;
        b=ABf7rx/o5hqMNziTY9zKZ+fSMpwgv/o3IjoX1N8NOzPFQhHuWWZSt/5PETa0edahPB
         VLR1a1wMERAsU+/Qrlrn74fkaEwqnMlsPlTfR7WgQj8emC6ndhcZmrLOqGkjRu0myJui
         WHHjbd4FlljoEBjSCtRAPs0f8cyEU4/dwsXJ4YUeGjUa513w+6w+USuphKMBIzcsrui5
         ZsEAI+Np+FcHu9e5qDmhRvwmh6pPD8XdQtGMaqj/EHC8T0PaFN8oeZ6rcgf6C//qRLpH
         ENkRfmFsKeXFfAUs53r9p9l9KOD9bWjnACUu9iBDh6lqwWpndMMAHMRWqdqxko51G24h
         gFrw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057456; x=1796662256; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cu96x0CE8lv3TaUGxYFkjlxII289UvXC9U7C9/pgHl4=;
        b=vC6rORyVwxfLETA6FC1sIS4k4dDhAlmpDiI6nepotASmKKUbid6jgB3X/wWXd1unXF
         7wSB2CAlzWkN/OpWd8/6S7vLGEh3RKsFntA9ujo4hgLjdSjC5UlPcsBisqO+Fq3rFe8R
         HMBKP+RKnDVnZVo2G/fiJNysFghrtYlIiTsk/jjVV6/rjJ/8xWYTniqKT6pNoprcqDXX
         zyFhmn8tB0iwL+5+jCnvCOvzLGMu4WJ1bJoG6l2puUKqWLA///ARJrM7S/bucXqRpEkd
         I4Cm+4DneLLeq6hZ1ytrf46ACGBKJj7x0S94NwA/S48CtMIZcSkvvyQG7xxbZEK9Vxun
         /sBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057456; x=1796662256;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cu96x0CE8lv3TaUGxYFkjlxII289UvXC9U7C9/pgHl4=;
        b=K2r7GFxWf9NhSSTkE/p7VSuLQNLrzdrIVT+zL537pH8oRhuFlHpm+gVhrv3NOabJ0H
         W6tpHduXjF2Vh8LV9gqbBlaV9RvRkFGxRXcad+DSwnJ0iLlhSMkWQia+hBsTOb5rUu7V
         ppPxRwyXRqgcl1tJ5FooLOVeLsOBlMV5FGbQZfSRuGFz8zrLUaHZZVGiMNDH/Sec8rNx
         uYVclJLuS4bDEhPvS3VNYI2wtjklYl+vlc188Qsc12u8iC4A7VhYvEwtSrlQ3R6HwsgP
         Upb0FvZVMPNBwgwalS2/vQmZniteKk+nfRFWw4pfgMkTjbNMiucVLdRPWkW6Y4iYzwVm
         pt7Q==
X-Forwarded-Encrypted: i=1; AL+hErEzBUwVRopvwbgfrj88KIEsGav1jrWewVAY145av6H1OLINxjULnagx60LgoM4x1FmqRIX5XzXxjfQtCWwvdIk9@lists.infradead.org
X-Gm-Message-State: APuU4Z95UzhC05U4TJlGtc9RLzuwLx210rd+t5aBcNvIXWlLOHh0SSQJ
	wA2Cie8xHH6l/OED81KgVyd76SDXOY8nADVMLZ9vXcMEV9ot3Bx9WIPRP+Tfby/KNemaKt9ESvV
	uO7+94aIoKVmsfkGWu5g3OB1XILo64nI=
X-Gm-Gg: AZFdTZdpKS6c3rvVuJXmAfFr7a/Kc4YYrTr+yHZZiZYSGKeL6bZs50p5YuEtU33LsSx
	QRf6iz4nn4M5Onx1pqqOCWMoPQdMjqZAp0tdnW+sQGJubDLBplQjRt5WlZQJ3+IIhsD0eUIfqJc
	4RkFQcDDPzVpR+vUttTMcRwz/8y7yuldMm6hs3KokL8B+rt+ncq06LuSUagvUnh1+r3gplH87bI
	2zjBKlNAl5ZwCgMqYFZZJli55FaOUDM9Xyhu02F6puX1kd3oRfoZVTdWzxlYDsgyFE/Zl6Oq86+
	gM0brm6wQFr+ikxYMP3i71UzljMEz1o3kZSfPgFlIdp7TBucuQ4v0V2/LJowLyh8S6QZEtuqfk3
	trlyPgAJI2iNyBA+n+f6pvL38l6LYr+drdawnIa+WNt3j/b+5og4dWwiuAQ==
X-Received: by 2002:a05:6808:1985:b0:4f4:d914:8603 with SMTP id
 5614622812f47-57a0a4053bdmr38063074b6e.15.1796057456471; Mon, 30 Nov 2026
 08:50:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
From: Vikrant Yadav <vikrantyadav4802@gmail.com>
Date: Mon, 30 Nov 2026 22:20:43 +0530
X-Gm-Features: Aa3M54pb_lZ2zh2IZ9WbfV5uCy-ppu5yh-9L4uKzbFGou2duoWXMthMl7CniDRg
Message-ID: <CAHjiWj+eE_WQoiex2RNe650Q6VQ-ppMAop0eBH3fG=j82js0Gw@mail.gmail.com>
Subject: Re: [PATCH] spi: airoha-snfi: strip plane select bit from dirmap offs
To: lorenzo@kernel.org, ray.liu@airoha.com
Cc: broonie@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-spi@vger.kernel.org, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_085057_635277_62DD57DC 
X-CRM114-Status: GOOD (  25.99  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 21:57, Vikrant Yadav <vikrantyadav4802@gmail.com> wrote:
>
> When a SPI NAND chip sets SPINAND_HAS_READ_PLANE_SELECT_BIT or
> SPINAND_HAS_PROG_PLANE_SELECT_BIT (e.g. Macronix MX35LF2GE4AB), the
> SPI NAND core ORs the plane into the column address it passes to the
> dirmap callbacks as offs:
>
>     offs = (plane << fls(page_size)) | column
>
> For a 2048-byte page, plane 1 sets bit 12, so offs is 0x1000 for a
> data or data+OOB access and 0x1800 for an OOB-only read.
>
> airoha_snand_dirmap_read() and airoha_snand_dirmap_write() use offs as
> a plain byte offset into txrx_buf (SPI_NAND_CACHE_SIZE, 4352 bytes) and
> to size the transfer. With the plane bit left in, on plane 1:
>
>  - bytes = round_up(offs + len, 64) is inflated (6208 instead of 2112
>    for an OOB-only read), so the NFI is programmed with an oversized
>    transfer length.
>  - read: memcpy(buf, txrx_buf + offs, len) copies from past the end of
>    txrx_buf.
>  - write: memset()/memcpy() on txrx_buf + offs write past the end of
>    txrx_buf, corrupting memory.
>
> The plane is already selected through desc->info.offset (set at dirmap
> creation as plane << fls(page_size)), which the driver writes to the
> hardware address registers (REG_SPI_NFI_RD_CTL3 for read,
> REG_SPI_NFI_PG_CTL2 for write). Only the use of offs as a buffer index
> and length is wrong.
>
> Clear the plane bit from offs at the start of both functions:
>
>     offs &= ~desc->info.offset;
>
> info.offset contains only the plane bit, so the column is unchanged.
> This is a no-op for plane 0 and for chips without the plane select
> flags, and works whether the chip sets the read flag, the program flag
> or both.
>
> Fixes: 902c0ea18a97 ("spi: airoha: avoid reading flash page settings from SNFI registers during driver startup")
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
> ---
>  drivers/spi/spi-airoha-snfi.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/spi/spi-airoha-snfi.c b/drivers/spi/spi-airoha-snfi.c
> index 95bfde7c8e7f..2217df3c3677 100644
> --- a/drivers/spi/spi-airoha-snfi.c
> +++ b/drivers/spi/spi-airoha-snfi.c
> @@ -565,6 +565,9 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
>
>         as_ctrl = spi_controller_get_devdata(spi->controller);
>
> +       /* offs may carry the plane select bit, keep only the column */
> +       offs &= ~desc->info.offset;
> +
>         /* minimum oob size is 64 */
>         bytes = round_up(offs + len, 64);
>
> @@ -758,6 +761,9 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
>
>         as_ctrl = spi_controller_get_devdata(spi->controller);
>
> +       /* offs may carry the plane select bit, keep only the column */
> +       offs &= ~desc->info.offset;
> +
>         /* minimum oob size is 64 */
>         bytes = round_up(offs + len, 64);
>
> --
> 2.34.1
>

Adding Mikhail to Cc. I missed him in the first mail. He wrote the
earlier plane fix in this driver.

Thanks,
Vikrant

