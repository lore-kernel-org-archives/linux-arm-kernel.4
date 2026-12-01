Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A12606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PIGrCN//;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf9Qmsn9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8gBclBiM0huaVIia5OJqcYvLIy3LuJDP43jmxsYFmtE=; b=PIGrCN//76Cy3y
	FE4JwqW2WY59Wfm/D/X1G/tIm1HXXolXd+VCwvzu4jfESvHGzAifwP/3p83SDRe3tJ86iUpgLBAIR
	15MnfYbTq5CLzkNtec+FZLGp93OUZQ1zdu6EYuCeo+7cdqQ5PVAKbvBQWERwgdVvN5o9lLu7CZYD5
	RKukITXlPMKarU3Uwz2xWL1KHvBktUEQfOqrbwzDFm8WYve//LbPy6B4yhzf7F3lvAq0ieXPM8Wix
	iJ86pCJmF5w1BMOLEukCJ+M0TqQfSfr68ZYpnMCLflLGkWdhrDlJzTwlG3vqsGMRAl4EWK8v6wWzU
	oU+PCNuGimWYtHPs8t5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLIb-00000007RBf-26pD;
	Tue, 01 Dec 2026 10:41:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLIa-00000007RAm-1YF2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:41:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A88A760CB1
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 10:41:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513031F00932
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 10:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121683;
	bh=8gBclBiM0huaVIia5OJqcYvLIy3LuJDP43jmxsYFmtE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jf9Qmsn9JKS6j1vJEXeHYp901EMJuAr4kurqdih8ngG8yXxTVhlG4UNl2c6OMImC2
	 ETXfTlFAFdL+38qP5T2VNcfsoj8tX1N2TNgk/Uf+CzSLoooYVpHLyMgq41+2pdILz2
	 JMPGFluZ0MkmUdl8iDgfibWsY9+s8YDbB8MZc6lAtBpzXIQ3L0fWz911NIBlT0VLUw
	 wo84qtc3jeM5r8INeLj+3AB6fI4tpSSj+BaYCzy1mgXdEu2sfAl0FebSWb74CX/38U
	 SrnyRM+E2D5aawmi9AUYX20sLm/Yia0U/AjzNrfT9zv2tVd1WxeJGrNnnxWP4ENq2i
	 mR2OyCmBuziew==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1063301e87.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 02:41:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEsY5e4KfX0cxxcGjQsDXih14GKFw5+QGLiDmkEjcKinLOYMhE9/dc+rUwXPGl+RYQoxMyeT5XZdA0Sb8UOD8Q1@lists.infradead.org
X-Gm-Message-State: APuU4Z8U9S4RFcGl6/RNdztGLdivCsp2jxzWwhVGfE7N5Ch15x69FqVp
	6Cjm/dGv2IbEF9cd19TtrP+KNsVsAjCD+rhqHnsFd2Rl5ypJBFka4z1r0Oi8SLsf6ZoN/WXqUVC
	7k+nwLs/WCfl0sP4xB0SqQxZz/xGNdDw=
X-Received: by 2002:a05:6512:33cb:b0:5bf:d60a:5c60 with SMTP id
 2adb3069b0e04-5c1bc872b01mr12121265e87.55.1796121682059; Tue, 01 Dec 2026
 02:41:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120173530.3924083-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261120173530.3924083-1-liguangshuo@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:41:09 +0100
X-Gmail-Original-Message-ID: <CAD++jL=u_s5pKhK1doYS_0KAnoTYRNXm7PqTgk2aEeZPC5J8yA@mail.gmail.com>
X-Gm-Features: Aa3M54o6lrvMLoVA3TsiKgIMiz5w1M7of1lbisH9z8NMVT7m5i51oLgNs8KseIU
Message-ID: <CAD++jL=u_s5pKhK1doYS_0KAnoTYRNXm7PqTgk2aEeZPC5J8yA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: at91: Fix potential use-after-free on manual unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Ludovic Desroches <ludovic.desroches@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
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

On Fri, Nov 20, 2026 at 6:35=E2=80=AFPM Guangshuo Li
<liguangshuo@mail.sdu.edu.cn> wrote:

> The built-in GPIO and pinctrl drivers share GPIO ranges and global bank
> pointers but provide no teardown for those relationships. Manually
> unbinding a GPIO bank frees its private data while pinctrl still holds
> its embedded range, which is accessed during pinctrl cleanup.
>
> Suppress the bind attributes for these non-removable SoC controllers
> so userspace cannot trigger this unsupported teardown.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 6732ae5cb47c ("ARM: at91: add pinctrl support")
> Cc: stable@vger.kernel.org

No way. It's not that serious. I'm dropping this tag.

> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Patch applied as Nicolas confirms no sane person would
unbind this driver and that is what is being suppressed.

Yours,
Linus Walleij

