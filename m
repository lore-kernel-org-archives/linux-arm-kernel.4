Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CAA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N26iKKCe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGEiRYAd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A8d9ro2mXRhHwOFPDxv96EI4bNCWVhEUX1q2fyU1EcE=; b=N26iKKCe6huHFjLvZpwGUJsLFQ
	jze2lJt3rJImRqbKkqDlFz8SFR6aopEow7O1Omf9SGyfMlkbCEQOcYnWpUkarpOGE2saRR9Xwwgoq
	H+d/abL2m916cwsB7OOVIwbBIfDJrAZT81QqkE5PpMWq4J0E5KoJ8fcDL7TY/qilE9SNFv5638J/U
	/ke+Eb6h+vl0D0+ebWaLE5i5ZP9ky5ys6tHSYOEINZmCkvL/tYd6wavWYhqsj7hVz0pV2rLGUd5Kz
	pZPEijv+4nvC6fylrCwySXyofNgXT3HqQuJciwmmxbkGFxLgNYqvcyQ+F7dF8iIsxqeZhthSIiVh9
	oKzhrpsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfbf-0000000EqFo-0njV;
	Thu, 24 Dec 2026 09:59:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfbe-0000000EqFQ-0kRp;
	Thu, 24 Dec 2026 09:59:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5843D612A7;
	Thu, 24 Dec 2026 09:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0D61F000D9;
	Thu, 24 Dec 2026 09:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106369;
	bh=A8d9ro2mXRhHwOFPDxv96EI4bNCWVhEUX1q2fyU1EcE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EGEiRYAdfH5AGr3VysF984Euq8iT0kxoILnnkCZmD8X398YbGGkQ/5y6+nosrLEmP
	 nW78BPTZeqpD6jb5qvY7PGh1bleGSWFrb9CYo18DQu1v3q2AHAeKwTF9O07Rf8yFf1
	 zMmNkOSkRjXEJJ+kGU6Gxjkp6hGSGLiOOmP9f/LDJ17katUbrOqwnIKvVtFIQlJbhE
	 3hkDM4ZJEkqj8XbIFfmDr/BV+oYFwFeb5PtDS6aTgP2zjf+UKcXCogqLZcTmZrgjqE
	 ecIKUhLSxIMjjrUifJjMm6fFrylpJFqaKaNRKsC8j5oiKxaplyZ6ca9z8dB4j2MaBH
	 17MyydbIUXgGw==
Date: Thu, 24 Dec 2026 10:59:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	conor+dt@kernel.org, andrew@lunn.ch, krzk+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-rockchip@lists.infradead.org, robh@kernel.org, heiko@sntech.de, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261224-fancy-koala-of-business-becb1e@quoll>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
 <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <010001a2a64f4437-0375b3a5-9d5a-4c78-87b9-9848ca503c0e-000000@email.amazonses.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 24 Dec 2026 04:29:02 +0000, Arthur Saylor wrote:
> Register nlnet for the community-developed XiGuaPi boards. The
> project's original firmware used NLnet as the vendor name in its
> build system in April 2023, before the V3 was introduced.
>=20
> The letters NL may be the pinyin initials of "=E5=8A=AA=E5=8A=9B" (Nu Li)=
, part
> of the organizer's online handle. This derivation is unconfirmed.
> Keep the prefix used by downstream firmware to identify the V3.
>=20
> Link: https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6=
d29aabd02922
> Link: https://www.right.com.cn/forum/thread-8302811-1-1.html
> Link: https://github.com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3=
af2d66606044c3ed8401639
> Signed-off-by: Arthur Saylor <me@asailor.org>
> ---
> Changes in v4:
> - Clarify which project uses NLnet and document the name's history
>   as requested by Conor Dooley.
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





