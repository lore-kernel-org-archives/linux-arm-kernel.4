Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01105606A6B6
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TF7pJh0O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJvf1oQ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5cYWNKNSQNxXKhcI1KyS5+wCj5dxUbgKi3rAWnKBpU0=; b=TF7pJh0Ohf9UV+E3sFbH9Imakt
	zpYlcAp5NsK0jYK3hyqTN4n5vJo47HdV+hmM+pGoYr3c3RD3EAfkEJX3HMh5M3zw/WrFdA2+5WcH5
	tzXLy2qp7JKCAntiLXc/ll+lEbcb1z0Tz+8HUAJfbmewYyQIOqFqcme2yTgRiHuC/0j5NcYUoLY91
	0jqjH4oxjN++Oob0NPJ6hFnsUYjeRwnhF6JI+9MjWeKBQ79rWYj1M1MCoYT9WnOuDABrPVlMgenwK
	oA+bp9HIeIZtR9GHUxjC+G+ZaNrZUQs/dQNOmlrHVHTjgdPZiZeHo9mhPil3urQ9jLxWkKLDapYQv
	dv3Ql7Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgyz-0000000FxFk-2Kyd;
	Thu, 10 Dec 2026 16:27:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgyy-0000000FxFT-1Ktx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:27:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DBCFB453BF
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:26:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4251F00A14
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 16:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920019;
	bh=5cYWNKNSQNxXKhcI1KyS5+wCj5dxUbgKi3rAWnKBpU0=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=SJvf1oQ/su7PpVPuzeXBHEml8jmocLt8qbMsMHikWth8BuNoJFr5hPWeL5NZ9E1RC
	 ehRhWoGrvnvLijKEWL/+3SgN+IIf0JQ589ajPPM6QmidnougEPqqZIi5P7DJ+6E/N0
	 DOBa0iCVrqHNEkSGIQnCnYiYXi7ELYRZIZ4l24T8U/mp1IbGSRq8efKD8VHET87+Gl
	 /nssbUlQoeTdtFPBwn54XoEy274tgcshbirmjeeAItpMBEYQV4LsPtPUs5c7oYF2d5
	 ywPXg+ifQ4NVqtcKiP2esOCSjimnKK95rWZVTRd9859O5hTxCN+wNygAY8FvnS/6eZ
	 YCBaPpMzWuELA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a2d841d2so885037e87.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:26:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKDGzboOU/ia7p/9094bYTwkIUwmjB2jhICf8//DU704SYHbCe6iUbhQoThEz9ERAC9fj+hCJf4IY6ZzWXaNWl@lists.infradead.org
X-Gm-Message-State: AB4q+uGf9PYRE2Zt0bq1/Z2uSrvyQy3/gZK24lJTvdXuXSJiuPYbnSkp
	c6j85XUZobMjr/zODtsCUgMJMaIWcUJmqjGflofSGTEmJuzRGldP+aqT9PU6QuE275cKMm4NPyE
	xlgFsn3eMbLXdxo3hK0e/liCpqnYGpzI=
X-Received: by 2002:a05:6512:2214:b0:5bf:bd7e:197a with SMTP id
 2adb3069b0e04-5c3b4b31c10mr1598654e87.16.1796920017999; Thu, 10 Dec 2026
 08:26:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208145335.2357050-1-wens@kernel.org> <20261208145335.2357050-2-wens@kernel.org>
 <20261210132159.54702494@pumpkin>
In-Reply-To: <20261210132159.54702494@pumpkin>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 11 Dec 2026 00:26:44 +0800
X-Gmail-Original-Message-ID: <CAGb2v67dAkr-psYU69mkh-tsWLf+ANRxU1PL+7kOPabKzr1jRg@mail.gmail.com>
X-Gm-Features: Aa3M54p3IgxY5y3caHd9tca7GeRAZtRkMMs3pN2LYjvwmEluwhd4aVFIqasgMTA
Message-ID: <CAGb2v67dAkr-psYU69mkh-tsWLf+ANRxU1PL+7kOPabKzr1jRg@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
To: David Laight <david.laight.linux@gmail.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>, 
	James Hilliard <james.hilliard1@gmail.com>, 
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 9:22=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Tue,  8 Dec 2026 22:53:33 +0800
> Chen-Yu Tsai <wens@kernel.org> wrote:
>
> > Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> > 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> > sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> > 64-, or 128-bit buses); otherwise hardware behavior is undefined.
> >
> ...
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index 17cc0dc7e79d..947eac0170aa 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -535,7 +535,7 @@ struct dma_features {
> >  #define BUF_SIZE_16KiB 16368
> >  #define BUF_SIZE_8KiB 8188
> >  #define BUF_SIZE_4KiB 4096
> > -#define BUF_SIZE_2KiB 2048
> > +#define BUF_SIZE_2KiB 2032
>
> Is BUF_SIZE_8KiB valid ?

See the next patch?

> Should BUF_SIZE_4KiB be changed as well?

4KiB isn't limited by any hardware restrictions. It's just a step between
2K and 8K. So it can stay at 4096.

> Maybe define as (16384 - 16) (etc).
> I expect most people who will even vaguely understand to code
> know the small powers of 2 off by heart - so no point obfuscating them.

I suppose the next thing people will ask is "why -16".

> I'm also not sure the iB suffix makes sense either.
> The buffers aren't that precise size.

I imagine they were originally named because that's basically the limit
of the buffer size field in the descriptors. But then over the years
people figured out that there are additional limits to the size that
need to be accounted for, which is what got us here.

Essentially it has become the actual size limit of the buffer at this
particular power-of-2 step.


If you want to discuss the style of the macros, I would like to leave it
out of this patch series, perhaps as a follow-on. This one does actually
fix things.


ChenYu

