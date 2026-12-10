Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9375606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w0QOIKue;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOa4L7H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ojr5eOEDDoPdhdAqRj+MymgdgxsbV6dQAt+PusuAEjM=; b=w0QOIKuePtCVqV
	RFbjwn9C2mTieBNG4B0d4JK9ozyJK1X12sszUtB0m4RACv4g9A4NkG48Cx50D91ipLUgx5pGGjyHP
	P0uYxtMuGS2UA4Hmyy7Mr+ZGcVo4iqDAP8eyNRnVH0AmHzDvAghV83W15rF76sraFEXMRmLjDiWSG
	Y+ro+/Ny4k3FT3u9MI/HpVh6UDkmd3osGOS3/DlLfaSC/l2hxQqe3njRygfqusCJ8SQw2RKTHD7MQ
	Xj20Tqwefs7l+7HhXwTpEJ69Dl3xFbmRSSNNXNK95AwxwEtQb2HGxpKv19i4mhFPY0lB9vRorFOqY
	YUSHOLAJLfvmKt28PaZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbddN-0000000F76u-30WN;
	Thu, 10 Dec 2026 12:52:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbddM-0000000F76b-2Sl6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:52:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CD28661F5A
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:52:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822481F00A22
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907146;
	bh=Ojr5eOEDDoPdhdAqRj+MymgdgxsbV6dQAt+PusuAEjM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VbOa4L7Hxh/ebMqUxqZlo79hqSGiucfCTocOL7znCYt3SqEUH8PMe5YjMNUZ/aMfO
	 ug59v/zfC87ZuL3Mjm9EJ+bYRami7qEq8KanBghAX0mMkOPLSsQi7lXNT/sFUcZson
	 pJ6w/4rNac75J5wnBjyFdCqZhGxVHQ70Lu9M0GTZo4byF3iS80bG7DQcRaTv9OMI8k
	 beJwrOdX6PATJdvcc6IwBRustJN+C4zDEmE+z7t76g//PXNAGkiuAVZwcMvazWh2Wh
	 2HDqL/OKtRNrK4GQYs3M7SDI7OVGDcizvYbvjU82E0C4opPI/I0wWxyLBOoc6RQVPr
	 aeDYotvlb5v8w==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so6949881fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:52:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEe+hsiRkeyz7r5tCGjU/zvSWtAWoYjH5aOVoDHa8kr9ZDsJFWDbP4wB7KEbwRVbNonGhp+Y5OIMRw1WxOa1qr5@lists.infradead.org
X-Gm-Message-State: AB4q+uFzwvqasZav+C/AofFNQofrfYldNFUsIEZyPpC0ZpB42rVE1TZl
	5m3rqJtSR0StK81jGwnXd/hfM4frQxW0wpvnH7QaK8EO9PgEIIhpUBEtcEM2lvLHt1JmOj9E1Np
	59zuV9BTqDVdH+7DMUh3M5kfQb3Wi4C0=
X-Received: by 2002:a05:6512:128b:b0:5c1:ae60:9b12 with SMTP id
 2adb3069b0e04-5c3b4c1a6e0mr1547179e87.60.1796907145332; Thu, 10 Dec 2026
 04:52:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-5-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-5-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:52:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLkrXpjaL74bkG+JhnY29O7=Gy=BhmhLXsms_O4z3M62Mw@mail.gmail.com>
X-Gm-Features: Aa3M54rxu477uVeVoyalwh2ihgvOQFPlEcsY_PmAT1gv3ZfBpT0L99vD-IDykDU
Message-ID: <CAD++jLkrXpjaL74bkG+JhnY29O7=Gy=BhmhLXsms_O4z3M62Mw@mail.gmail.com>
Subject: Re: [PATCH v4 04/13] pinctrl: berlin: add optional pinconf support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jisheng,

thanks for your patch!

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> Add pin configuration support for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
(...)

Look into Sashiko's comments on this patch especially the
 [Medium] ones. They look relevant.

Yours,
Linus Walleij

