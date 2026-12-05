Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09419606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AUVqykgG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCwRy0pO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jsW7y+9JwcT6M5XqvD58yQ4asjyW1t6jeGT65l7oK88=; b=AUVqykgGGtEI+l
	uoNz721eF1+G/wOiSBnxZ9+35U8mqyybq7YC9D9GJMbJt7MEa4CEb7YZKbTcpf6NHfqtOAKqHHFpE
	KfYXloere2uJ3LUaTSAGpvPG/42STiu8OlwhALPqV5Qagr6M3PoHOagHSCcJAY8V7TVxNRNC7QDDt
	kiunfCfev6rQIeWT7wT6cZDw4r7g8hO+aI8/MVzxx8BA52h2R7NKrnK3RFhuwAOiLa3nUccMVj2Dg
	5MrVXRd0/ExRoUr942AGvYOepaskO9HYTEn4pClppZVnOHwuQ5iHBfXfCjKxS0ZoP0GceRt3JHY+w
	/Z68x0kKFF2PSRNHRvKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZy12-00000002w9f-2OW2;
	Sat, 05 Dec 2026 22:14:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZy10-00000002w9W-44Xj
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 22:13:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6EA7543937
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:13:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53E6F1F00A11
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508838;
	bh=jsW7y+9JwcT6M5XqvD58yQ4asjyW1t6jeGT65l7oK88=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bCwRy0pOfUlDewblHuka0XzpyJNWXEACDMutB1zr+ZAK7yDvpVLEQ+S6+5fUD1SPX
	 4n53SUJPUIgwbhrNbipA7fsRpuSzZnvvgSsL2rCvMM90ATiZyBEELipFe1j5gN8BBY
	 h8qH221s4B2q4K8UEuMw8SP81nQqkQIFJjXfFEMjoI8PA6XbdBXacP244nhKm8TnUY
	 3jnaCH18dAwp6wnLqNt4muklNQOF4MNASuBxfTiulNqGo/xQ1YDpXPLRyiayHm24jp
	 XORgOalNGKGvdvf+1HvlX0JiObGjH+wpyXh/VHIDOOFA4MHR5nooG4udDoHNjIrxmv
	 NYrX896GCr4Mw==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so18577841fa.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 14:13:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHd0E+cmxzgMLO2XEB8iEbGrnIjFfrfrbLdrZnCMyHrDIlh+HSF1lS+k1bGM8X5D318slCVJI8uxQXn9GsykmPJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHwMn0dB4x/LnpTw+9Z18CTp/Vwpn4+YEO199v8+LtxeTLeNjaR
	01CFnOrU3LXsCA8yJdEvQNtLy+Dr2lWMPitJP9q0rp7uAeENTPn8QuTSCPac1c10L2Nkz4iHn/2
	LcCZ/1jXReoxgElDvDnroPHlH0gwIVuA=
X-Received: by 2002:a05:651c:3135:b0:3af:fe52:1b84 with SMTP id
 38308e7fff4ca-3b004430e44mr16510751fa.14.1796508837154; Sat, 05 Dec 2026
 14:13:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126104954.441427-1-alastair@d-silva.org>
In-Reply-To: <20261126104954.441427-1-alastair@d-silva.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:13:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLmViw2Sxan+7YRg0=mc=xs7bk_VqKffOn1B5RfC9mmZNA@mail.gmail.com>
X-Gm-Features: Aa3M54pdzIUYT7nXMOMESifCbIWacFir_zBqh4vqwLMpSjsJQF4rNHnACjW0_m0
Message-ID: <CAD++jLmViw2Sxan+7YRg0=mc=xs7bk_VqKffOn1B5RfC9mmZNA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Drop unused parameter from sunxi_grp_config_reg()
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-gpio@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 11:49=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:

> sunxi_grp_config_reg() takes a pctl parameter that is never used.
> Drop it to match the original signature.
>
> Fixes: 8b367fc08be4 ("pinctrl: sunxi: refactor IRQ register accessors")
> Assisted-by: LLM
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Patch applied as nonurgent fix, dropped LLM tag.

Yours,
Linus Walleij

