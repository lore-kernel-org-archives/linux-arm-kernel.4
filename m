Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28F7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RPSHXN4y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEfThlpY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=; b=RPSHXN4yGx2334
	C9aIaugodn/RnEKBPb868M7htbAtMyai7vm3AuyGAB6gtE/vL/0soaTUt5d/Xx/nevjAEiSbS9B4F
	zo9VRgyusLRvpRBRh6w0WulW6R1yUyHc7YnStUxKJMHvbPgl/6MLypSQeE4Xv61fhZcKF2yypvarM
	LPDx8TFl71QuHFfpCQyoczIKOlOGFLocJziZbcpJMoqmPwlQknc9eKbB19Szb/6oRb+AGmAKhKvlC
	zUv69c87lUr/d0ui8ZDGkg3AOCllWZadxEGhrmpTnXvILbblv9vIANeBlpJFCIiccD3p0XDpXkRG/
	rtEJxoxQfOOkw31RDrZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNzr-00000008GuS-1xIw;
	Tue, 01 Dec 2026 13:34:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNzq-00000008Gtx-01ra
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:34:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 639364357B
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 13:34:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7E6D1F0092A
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 13:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132052;
	bh=+DbCLtEoW+A7j3M21hwTqXypN4NJMF/mh+QGwipJK6g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lEfThlpYD6hz/QKIoTqQTzyxF1r0mfqN+i8PqlETvRfq7Y3Aw0GD+f8FY6Cn/0GJ0
	 ulBsXuhlMOwoJhywSN309b0Kg+vdpoRHQFDj54k/n57RBEO0EMpURS7RLozZuUh9mA
	 72Qur7sEGEKqhrkAReO7SVlskf3pn6RC8ghMIg5QwJ7TZqasjNL9pmlmgFwjJ6iIbA
	 NerxuAeAdybAyRirLzlZhswIAuYJ3RlM1ghXvNclN/Q3Qk8g1sjPgX0/TWetiiQ6zM
	 JQrD8L2MZzQWYUxCPL0egLPPAE1X68PiAsz8ZwaN7XbsTBCE6CVCofmPemgD8htcJ7
	 N8WKAb6xt483w==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso8012967e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:34:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKDY314jWCxyqFQkwB+K21yLnrLZL3ebQvJJy/EoX9S7ijantt0LQzIDZan7ZqrPc9jjRAxAVwlUOb97mlzC9J@lists.infradead.org
X-Gm-Message-State: APuU4Z9LrDzp8Da/bMPs9l1L0YrTDhlgIhTox8khTvWJAPlrSgiWrAwd
	bm5UbP9EQAil9wi4tFnMUg1L6eR+JUmQ6ORK5io5/Z2ffes1A59soLgG6ZzJwuxzkUpDBfjJOwa
	nWqijTqN6/qYOQv2sOEr/SEVbaItx2DM=
X-Received: by 2002:a05:6512:1042:b0:5c1:4bd4:9913 with SMTP id
 2adb3069b0e04-5c1bc662a16mr12949274e87.5.1796132051618; Tue, 01 Dec 2026
 05:34:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-cs7542-syscon-v4-0-3337bb0d3b48@gmail.com> <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
In-Reply-To: <20261125-cs7542-syscon-v4-5-3337bb0d3b48@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:33:59 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
X-Gm-Features: Aa3M54qSNaO0Tw65i8fEKiKC3wlWZmwtBldDWPHBeQJ_3bdPtdGK94FCzVxeIhY
Message-ID: <CAD++jL=Eb2dVZHJSSZmmzFnA1wZN5j2pC28AjgAff9gVmMJ=9A@mail.gmail.com>
Subject: Re: [PATCH v4 5/6] pinctrl: Add Cortina Systems CS7542 pin multiplexer
To: filipp.dunsky@gmail.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fil,

On Wed, Nov 25, 2026 at 11:34=E2=80=AFAM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> Use the global syscon regmap for the five GPIO mux registers. Each
> bit selects GPIO when set and a peripheral signal when clear. Support
> GPIO on all 160 lines and the six UART pins exercised by the OpenWrt
> port. Do not guess mux settings for the other peripherals.
>
> Use masked regmap updates so independent pins and users of the shared
> block retain their settings. No register changes are made merely by
> probing; only a selected state or a GPIO request changes a pin.
> Register and initialize the controller before enabling its own hogs.
>
> AI assistance: Codex prepared this change from the existing OpenWrt port
> and GPL vendor sources.
>
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>

This looks good. I'm just waiting for DT bindings review
before queuing the two pinctrl patches.

If nothing happens for a week or two, poke me about
it and I might apply it as-is.

Yours,
Linus Walleij

