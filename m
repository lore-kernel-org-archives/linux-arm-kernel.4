Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7A5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sultaSt3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxnKk5yv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DsUXcDsSy3cp1igH3vSD2pL2xcP9J6eLVaM1lQ2nzYk=; b=sultaSt3xU2hyMZlbLCGLUKEYB
	k7G1O57OkqkTwI0xBfIfeedy4k8Er7CcGsE+jAEaMCHCYlhH1UdAx0x06AjIEeCVQ1scwzXSqkiRp
	GXC55jgGITsNjRx0+c/jfkUxtqO2NFqDhk3Ue71dE2slWlqhd6qSxwYKiEuEDdfJg8VqatlXtdaQY
	f0PUen+xTU1reBci92KMEp/mx62G+NiUNI89Zb2Hce973QmrtiTNoNoJQ1SPiGgD+OiwM8/m6tOJc
	7Nfq+FMsPRYEYrKD62AgZaFb/JGGoAgOLeqPuH+MD88ZpsTtNAobmpwFmP8bZ56Sz4mvOTTgh52Z4
	aagdM6rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7CR-0000000EoWN-2jim;
	Thu, 03 Dec 2026 13:50:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7CP-0000000EoW6-3Jwn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:50:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4233B61375
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 13:50:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F018E1F0089C
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 13:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305813;
	bh=DsUXcDsSy3cp1igH3vSD2pL2xcP9J6eLVaM1lQ2nzYk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=AxnKk5yvb+LXRhtJ61LwVHH2549lVPw69YpRdvP+0N7XsbGluShvQbLIgm9c8hY9o
	 B22jZ7GNQJMPIwa+jTyxhSMwEgpUp6CkR4loJK7dmqv26TG+zdE4rHwDxCN9/gvMQr
	 YQrevTa+xOs6sgOHerCjEAe+Fq2RTH7V7wR4h39uVd5e3BJFo7oft+A+KQvfexVGGp
	 2GPsPqH8CgLXuUynR1fl3wJ6NIL89xlz1wxGouYthmMnSu7TaHKx4OSpv2E3wfu7ro
	 N2QbvRYL7H/U7c3DwS+pSGduAPohM0IVGGelp4OsqOoaVc5w2cI2cGOhC0ofBdsO0k
	 r8kH5V214/aOg==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso31370421fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 05:50:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHmVeNWYbGTKv3hDhZhkKJuhtz1G4JeCPJtc/3HSSY83FxT4eWasDJxf6LXGC0BtTAtGHKcwOQBrRNFjSigzFj@lists.infradead.org
X-Gm-Message-State: APuU4Z8aIhOtxEBxgQZBetgy1JHzYmLcYxorxuZ0WBa3Z7F6LxZpxx1M
	pp713Kp9O7wdzlNJ2bmm7CJj+2d/gxC0bN6cGvmvhFF9WjFtRq7F7PKrgV6plwsLQ7a06ZvohIs
	RATbSYc8q8Khno/8fnEa7B8wxbS8Z6DU=
X-Received: by 2002:a05:651c:991:b0:3ae:25c8:dc80 with SMTP id
 38308e7fff4ca-3ae7f9e0d68mr131543791fa.14.1796305811427; Thu, 03 Dec 2026
 05:50:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
In-Reply-To: <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 3 Dec 2026 22:49:59 +0900
X-Gmail-Original-Message-ID: <CAGb2v66811iCcVvaZHQQohBj7O4djyeZUkwH4DTwYC34GoB0Dw@mail.gmail.com>
X-Gm-Features: Aa3M54oPOpeb7RtINRoUbH2xoGlDrHJgob7WfEMziYOa02wEpy2VLMiX4c96U1g
Message-ID: <CAGb2v66811iCcVvaZHQQohBj7O4djyeZUkwH4DTwYC34GoB0Dw@mail.gmail.com>
Subject: Re: [PATCH 08/10] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Philipp Zabel <p.zabel@pengutronix.de>, Samuel Holland <samuel@sholland.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:28=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>
> Call synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>

