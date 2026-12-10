Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC2E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EI97Q1XE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+IW4lle
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J4zMoEdqVUZsrQ4eL1cMRppWNhBh+oRaiMZmu/cDIGk=; b=EI97Q1XEJx/31H
	F8x1ecAYVCAHzWC1NAN0BRx3xb6f9tCEgKcsBe1YwG/RrgqYRj35Scuyk6krF8FQDq11dY4i1snfY
	mxo9s833lmisVber1yQvevuTxp2mtV8QD//f/P3CopishOKH84P5CMAde3MHBi9B34Bbne60U2DY7
	+LgKHBtgujPZvVpLPYpjnCjGRrITReMQgG5v8tP2TlFZ1udV/oRk9mdUAWAeJWmaXYsFUd716sVT4
	3HPf4E+9IcDnl3SSivnJVBqJE3Gt2/MzSnzTaHXmZrp9gJK7/w//C5mgBFRzHh8yOfJGBDylr6oIJ
	IMRhTmrzsoepB0q7cHJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdz1-0000000FDAo-2gJu;
	Thu, 10 Dec 2026 13:14:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdyz-0000000FDAe-2Fz9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:14:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 35FCF42A65
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:14:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19BDE1F00A10
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908489;
	bh=J4zMoEdqVUZsrQ4eL1cMRppWNhBh+oRaiMZmu/cDIGk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=N+IW4lledLKCLIQyX0VfvzvyUM4abH5+3H0eJ9w1GPnkXgjrd9gIikWrZGeNldAu1
	 HgZutqIIVyvGlikQdkRktEI4r0KBUq8SVI8sVMWecnHZ3F3BRk/VVTSFvhWFhul/Vg
	 5rUE0VSCD+kiaWait8I4ckfYyaBassuuDqdXdbwjYhlGmDE6ifugi4sO8uDQ0Cnfof
	 EyClz2mNhiJzFrl1SulDz5o+XYX4PBAt80U4k6ES1c2ydbzYe8OqcTOJrrPv2xQO/d
	 isQ06DEWKiJkLkJLYMvHKdR+MKFQl1JUhfC3eqXG+uFJssjaK4tcXqn45vuLBQcXst
	 4xz5IYHXVJcuw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1608725e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:14:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHoQ4DXjwwvG0KqPXMT9cwdnwXEirjdd7GE2+mvuMENRIRMqyGYP9+6oH2ws6JlJCkes9xMTiyMJqaAVnwX5mA@lists.infradead.org
X-Gm-Message-State: AB4q+uHhr1KnUDLqalbc6vtTXAQvipwMqODIpnENmsOkPRJLG/K06vej
	1VOLq7zJ5jve7R2I0oJBrTVdtkXlLpFozmDykqBK1fgj6M7hPlF/zk2R6cT2xZHyoHVZzcXvcC1
	PGSKRa7AXu08eZj8/BPR6zraF2Vv8O6Y=
X-Received: by 2002:a05:6512:3d8e:b0:5c3:b41f:8d6b with SMTP id
 2adb3069b0e04-5c3b4946e29mr1453052e87.0.1796908487921; Thu, 10 Dec 2026
 05:14:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:14:35 +0100
X-Gmail-Original-Message-ID: <CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com>
X-Gm-Features: Aa3M54oNkQ4iePmEaKd0YeRolBwaSm7ya2t01hK-mnuUT9sBCqEeQ5PPFYBPKTg
Message-ID: <CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com>
Subject: Re: [PATCH v8 0/6] lx2160a: change the pad muxes through the RCW override
To: vjardin@free.fr
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>, 
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shawn Guo <shawnguo@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Ioana Ciornei <ioana.ciornei@nxp.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 12:00=E2=80=AFPM Vincent Jardin via B4 Relay
<devnull+vjardin.free.fr@kernel.org> wrote:

> Vincent Jardin (6):
>       dt-bindings: pinctrl: add the NXP LX2160A RCW pad mux
>       dt-bindings: soc: fsl: layerscape-dcfg: add the LX2160A pad-mux chi=
ld
>       soc: fsl: guts: add the RCW override of the pad muxes
>       pinctrl: freescale: add the Layerscape RCW pad-mux driver

These 4 patches applied to the pinctrl tree for v7.5.

Yours,
Linus Walleij

