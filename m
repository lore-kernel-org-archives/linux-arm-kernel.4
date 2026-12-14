Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C250B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1FZa2/k9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J63CCt7U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=; b=1FZa2/k98zwJEc
	Cct2wbHE+oZaeFFRB6x/OD9vdrOMvZGeDDxC3f6Hgeam1u/Va+dVPTPXQYFVUZxP+3LYbR2AAZlhB
	D/VgQ5K2sspCPgw+Qp9BBp/PSBswbRoxnnGdzFB7XPEAOamjwfNqUILwZBo0pGTDdcFZ+g4lsr+pe
	Nd4iqwQvuM8pi4svypHCtqrgeR6nplGIBtfrE97ffLzIQoxCJKlr+3XxPgewmTxMNJ64zGOd45e6K
	s8QnLF8+4RLCE7sVBA45zMVLsp7FNeIuCRZAB6aa1dQVHWZRd61Fuzu9TN5sK9U6PIxb3pZ6nFLvP
	MEwIiAFB5uMGsz2QJZLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCcg-00000008q3u-0IEl;
	Mon, 14 Dec 2026 20:26:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCce-00000008q3c-3E2U
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:26:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1ECC8450FE
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 20:26:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2A61F0156C
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 20:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279972;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=J63CCt7UanJUevSppciie9huVK0tUDhAjiE78apfVQTF6NOiMkKWuePZp/tu2q/4L
	 5dGEw3rtzJbxvJhTWLoZEgpmBioDQ+dC9SPamJqNR1PDO8B9ese0EjJpy0i9G8VvD1
	 UlF2VutTGLdc7BwnwWbp4JErML2cFgqX4KrWQiglP35JMM0wUquFbaIXgsNWDh9TWa
	 GTsl6QT6Ju66+dknq689f8W41qsHeds1twKnDHtSyyIDjSZo0RNBX2tbZceWiDPO54
	 aji8lG92SbgPRBmnLQZAhqMg4UswoLYIf1xwD+DHb6VwLncfC9m9r1GmhOhejD1dIF
	 IW29IJ6dbXLHw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so547441fa.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKWWqXKDueLhQIgRNY4RrlLIjL1l5zcAcVEkNW8oqY7XwD9qCl8LTExvAyLDv3LoCWTpxRY7AtaGgSMI7h2tE5@lists.infradead.org
X-Gm-Message-State: AB4q+uH5J4POsMGvKD4owGKsqChP/yPT4N9ZI2X4lbab3qUcLSk+uavG
	p6dr1Iov7V3E3aQBFfrxwIdsIMM5Go/krCwLh9K5ws3Kpb0qQAA9MTB3DjI2Alnlp90rWMQmh+p
	Hyq+j8TAdwH425RnxEJrBGT/yh0WuNDU=
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr2052237e87.4.1797279970722; Mon, 14 Dec 2026
 12:26:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <20261213173918.1574091-1-sashal@kernel.org>
In-Reply-To: <20261213173918.1574091-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:25:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
X-Gm-Features: Aa3M54pL6mtZd5kbhpq1xxwhhSwt5JqGtflS5RvFM_qj55bRC36T-EsFWG5Y_rc
Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Sasha Levin <sashal@kernel.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>, Han Gao <gaohan@iscas.ac.cn>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Norman Herms <dockseed@proton.me>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-next@vger.kernel.org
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 6:39=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:

> 88af039582e5 ("Merge branch 'devel' into for-next") resolves the
> conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
> per-controller IRQ register base") in sunxi_irq_base_reg() like this:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                 IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>
> That adds IRQ_REGS_OFFSET twice, so on everything but the A733 layout
> the IRQ registers end up 0x200 too high. It should be:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                hw_bank * IRQ_MEM_SIZE;

Ooops, fixed it up.

Yours,
Linus Walleij

