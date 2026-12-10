Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6211E606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sOpwot3z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTqo7HIG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1oBo6lGf1iIETLLWrDL/Iitu3n2qH0ogfmeJrQ4N8Zo=; b=sOpwot3zvOjaZ3
	WQgGaxJTUvRyNm8W7iL97g4/bD3C7JcgImDCvLSUWbArxP4TdWBGUZVf+x7dzJbNhFnGaReXgvXAO
	4sC+Fwzz5WEH5HHoQYAdnXYuyeWtXGcBO5oJy7fsKzRWIh8QiNJeKcn00PT/nmTR7F35R9pOAwNry
	wwYINxwygUkcGRcmvmGzr3YeXyBwgJhPWtfHz8M6riFb4ByPKBJ/hehZiOg3w7Tlc/WtboGGQg0nH
	2yrqb9XUlWLE7bJa5MEm2s5NFQ7nR2hnMq5C8p31h8AuJ56MaoXYTLnLHztDzGPANFDSR6Y8bkNmc
	9mglXjMUpKe8V2vTw7/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xber8-0000000FQqt-02RE;
	Thu, 10 Dec 2026 14:10:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xber7-0000000FQqc-07go
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:10:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C188446CD
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6123D1F00A07
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911844;
	bh=1oBo6lGf1iIETLLWrDL/Iitu3n2qH0ogfmeJrQ4N8Zo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mTqo7HIGBt/YjA0NzDxGVk50XAYQ7Rmw5reDnq6zY4h8XYqmxvNIRC/plwNTUl+cr
	 ofouyi729mPVCGmetPQwziZEtUEApIWTwc4z9DvN70xI0Q/XVNcQ81b6c9Fnc7LkhS
	 9wI0ArfowLJgVx0sbf332rb8j4R49Ny3k7/O9fx4ArkPblN7blvfm5u+KVthQXBMib
	 NFKUPeKBIrFh6e/dWxlBozeJzheOoF7bGk01tuzl4y9/zUol2lqQgQ6m6lKPT5J9v1
	 I4neMRDdqu4lIXa0y8KvdMpDX7AYkqUaC1gzh5ZBLtE5akSg43E+1wTQ1aCknCeSY+
	 KPwQwnrMyTJJg==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2550838e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:10:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErESgl3ANDbtWu1s5lOvRw/u6SbXDkud/bUAfy4gbKfPZEqP/c8c7nHX6botFl6wH7r8UO9Zq+ZFK9Rw7VPjxGIi@lists.infradead.org
X-Gm-Message-State: AB4q+uG5J+pD7aeip9Y8zo67p0TttNcAXwtP030Njn2tKBPPu/V31sxi
	s8IpfCCIyudzcr10ebmifW7pbgCxSeg08SG4NJtxUXurV0eo5k3yM8tW1wOIOEmtuhOyrJ1nMhv
	lG8pChEWsVYLAhcDOf3wGRZxJOH3HyRI=
X-Received: by 2002:a05:6512:1103:b0:5c3:4a63:c4ac with SMTP id
 2adb3069b0e04-5c3b4bc6759mr1624976e87.21.1796911843163; Thu, 10 Dec 2026
 06:10:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-mt8196-pcie-pinctrl-v1-0-3ad964dca8a3@collabora.com> <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
In-Reply-To: <20261203-mt8196-pcie-pinctrl-v1-2-3ad964dca8a3@collabora.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:10:30 +0100
X-Gmail-Original-Message-ID: <CAD++jLkQvBTeJW3RyJK1KhOMm7VriV3pg4LHqsh9Ptef+E6arg@mail.gmail.com>
X-Gm-Features: Aa3M54oX9x7krPdnMSDLI_cZQDZM879mEYw1Ix6l6EiptOp4S-weesZgfFOiIOo
Message-ID: <CAD++jLkQvBTeJW3RyJK1KhOMm7VriV3pg4LHqsh9Ptef+E6arg@mail.gmail.com>
Subject: Re: [PATCH 2/2] pinctrl: mediatek: mt8196: support PCIe functions for
 pins 169-171
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 2:05=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:

> GPIOs 169 to 171 can also be used for PCI-Express using function 6.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>

This patch 2/2 applied to the pinctrl tree.

Yours,
Linus Walleij

