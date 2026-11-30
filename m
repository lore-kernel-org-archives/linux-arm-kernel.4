Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234EF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dxMvBSsI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLAQwTZy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=; b=dxMvBSsIhZKALV
	DinjU1gi6n9QzjLeEIBDW24wAzkyPKUGI4lImD0Vjxp6qQl8sf8mh7s1yrtiWnfbGzNE/YH/I9rtF
	Bec7PcBA5mapg0G8H9kaZP6pUF/Yz20PodUpN4eYrORHYZUCjc0DnGAw8ApHoCqgyZIHsrzll9EiP
	1zWfZEjfBrW0NYyrNZJzpns7NKflNYxsZ3DERE+QNh6M8VczrrsMWTyd5JbUiBIdjZwrjXEnS355n
	uB8ZLcLL/cT55eXvCxHGAPgzCLWYpjCkYcZIF9Wiiw622EVw8POyzSmipAxqBWwHDx/2JZOPSDc3a
	XIYq4iLfZB1+nPl0T0ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8br-00000005qZ7-1nAg;
	Mon, 30 Nov 2026 21:08:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8bp-00000005qYw-3yeH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:08:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 101CB61F37
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:08:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95051F00919
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072904;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NLAQwTZy91ZaTPBuXwD2fB6qLmoOapO7GJZ/mLD5c4fz4xi8kAgkxLxUJeEjQTbY9
	 607Chl4uFZH1DgmugiYvapJtkW2Uz972ItEy6HTUuSD7ah/Vvh6fY0OgZyE/MELC9t
	 LiCrOLKpTWSEQdT5gxpZszhM2XLGEHYsB5LyHuEw4+RMRpoLp5ObuW5pFs3eLFPGcW
	 dD3T1/oBiffi5nfmNgY+94wzf8KHijgJ8sDk9CRPm6514hWzFpj6U9xZOnAmm4a8X2
	 GXES8yvPt5BjRNiGyAsKFU370+684GsdzlifKkLzQwQ1tmyAulokDn6o+eNuJXANrY
	 Biv1+Ra0y13xQ==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae85add512so94697361fa.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:08:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGE7eQRe4le046Kfo+zpcHyQgzw3FL/kipPHnEBU6s/yJFz1tG1y4UQPyaTOLbGavqwQZKXYIdGHfDnUXEw6ux1@lists.infradead.org
X-Gm-Message-State: APuU4Z+q5MZuIym28YcKG6/nM1DWpCuOTwOKQiGXO3hxu/zivlDOvfG6
	zfOWSGJezKbKf6AOHTMrHkLAiCTcU/r5Y9PVWiTTdss5M5+DAcx2HvSzsmnTJEiFxcMQCUS2zJK
	h/v2qthA/0ckhWY2VagDsTCt8v7N7j3s=
X-Received: by 2002:a05:6512:a8d:b0:5c3:5f67:8971 with SMTP id
 2adb3069b0e04-5c35f678a2emr491492e87.44.1796072903518; Mon, 30 Nov 2026
 13:08:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127140602.2790001-1-lee@kernel.org>
In-Reply-To: <20261127140602.2790001-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:08:07 +0100
X-Gmail-Original-Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
X-Gm-Features: Aa3M54qfiA08o3JNNf6kWjU4m8rK_5zmtgJTscydV7EifdHjeKeSMOG0b-4IiIA
Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
Subject: Re: [PATCH v3 00/12] pinctrl: Fix memory leaks, OOB writes, and
 resource handling bugs
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, =?UTF-8?Q?Andreas_F=C3=A4rber?= <afaerber@suse.com>, 
	Andrew Gaylard <ag@ffroot.co.za>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Avi Fishman <avifishman70@gmail.com>, 
	Benjamin Fair <benjaminfair@google.com>, Dan Carpenter <error27@gmail.com>, 
	Dvorkin Dmitry <dvorkin@tibbo.com>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	James Tai <james.tai@realtek.com>, jordan_hargrave@dell.com, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-realtek-soc@lists.infradead.org, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Nancy Yuen <yuenn@google.com>, 
	openbmc@lists.ozlabs.org, Patrick Venture <venture@google.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Tali Perry <tali.perry1@gmail.com>, 
	Tomer Maimon <tmaimon77@gmail.com>, tomer.maimon@nuvoton.com, 
	Tony Lindgren <tony@atomide.com>, Tzuyi Chang <tychang@realtek.com>, Wells Lu <wellslutw@gmail.com>, 
	Yang Yingliang <yangyingliang@huawei.com>, Yu-Chun Lin <eleanor.lin@realtek.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

no point in holding these back because Greg has said
we must fix these and so we should, so I just applied all except one:

On Fri, Nov 27, 2026 at 3:06=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

>   pinctrl: single: Free pinconf settings array with
>     pinctrl_utils_free_map()

This one has a nontrivial merge conflict and needs rebasing
on my "devel" branch or linux-next
whatever you prefer.

Thanks for your efforts!!

Linus Walleij

