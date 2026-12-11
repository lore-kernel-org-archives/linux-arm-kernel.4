Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23533606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 00:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zHsISrFt;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=llx4ToOM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bpQILe9SnKJFZ437Txj3iS2YSz/v745+0NNEFCA7xuA=; b=zHsISrFtJf8N+Dq8M/F8BsqHw1
	jh6JDkBA4T7OZ65iTrUUs0uVcUsafcWa0WbYZRj05PF7L1esB2hyJavWcty/p8yqGAJhyynnm9c0h
	eL4YxPUd99lbBMj2HSOtmyARdn5FX91+12/o+w2GdE5Gh+n7vM590Mr3UQj/XN5gOF0rVlBZtsp99
	dJiuC9gMdrtThtuR+RtzCkKP86vI+DfVaz2v7xNLnt93t57m5O3JTi8SG54UmQJcIC5AaoFXmky/m
	mbjFW+uS6wzJ39s0KuooH62CrJnS0bes6n71m/FB86cOgvcifM2+VNI2m8VTOBMUHUyfYtZAsJfPe
	fS1MK+6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbo9r-0000000Gu8i-3TTv;
	Fri, 11 Dec 2026 00:06:43 +0000
Received: from smtp6-g21.free.fr ([2a01:e0c:1:1599::15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbo9o-0000000Gu8L-2sfa
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 00:06:42 +0000
Received: from L30177.local (unknown [IPv6:2a01:e0a:ac2:22b0:f051:2d02:32e9:bf9a])
	(Authenticated sender: vjardin@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 2B665780316;
	Fri, 11 Dec 2026 01:06:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796947593;
	bh=FF0n7r8Oon+Fd1cmEgypQjSMFsLa7xVggULRc/eb6vc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=llx4ToOMzDJPzx2D/CW7BHrVboKgVhHB3KGogs5qZzyJIG1IclQgWwSePq8s2sXct
	 dUnwF3gZRIgoPKtTJUQKBS27iooGnNPBEhqP9rB7mIdX9EIrKC0Tza2QG8pgxJt+PW
	 4lJQXodgSpfryovBSskjzWoiDEJmOKO9ieTe1hmyXwmVVERohtIllx8x2542sBXER6
	 buPsWRAssDdjDxDJvDP3WcLI2Ju0bm8Kz5TbkLB9LrmYUJCshwMhMe8N75ImO1/MwR
	 Dx/7QXjN2P7ij3549j9U5brOL0gUJR2RgNgPUl1kaDDnMcBsH6xZ1Yaz/AFpJzMZgq
	 RHgzEgOqXdJEA==
Date: Fri, 11 Dec 2026 01:06:14 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v6 3/5] soc: fsl: guts: add the RCW override of the pad
 muxes
Message-ID: <axs-duckfxF24kCO@L30177.local>
References: <20261115-for-upstream-lx2160a-rcw-pinmux-v1-v6-0-fbdce4565a5c@free.fr>
 <20261115-for-upstream-lx2160a-rcw-pinmux-v1-v6-3-fbdce4565a5c@free.fr>
 <avs4l1otw6ACW5P4@SMW015318>
 <avs9fmJqYShOIPMK@l3017729.home>
 <CAD++jLnF07h3Ng5O=xcgKhTEkV9ij2ptzktAfi2Kt45smdEjpw@mail.gmail.com>
 <awebHKtul2FHepc7@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <awebHKtul2FHepc7@SMW015318>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_160640_882711_C9340406 
X-CRM114-Status: UNSURE (   6.70  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On Wed, Nov 25, 2026 at 08:36:12PM -0600, Frank Li wrote:
> Patch 1..4 through pinctrl, after that, I can pickup 5.

Linus Walleij applied patches 1 to 4 to the pinctrl tree for v7.5:
  https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git/log/?h=devel&qt=author&q=Vincent

The two DTS patches are also rebased on imx/dt64 as a v9,
can you pick them up ?
  https://lore.kernel.org/all/20261211-for-upstream-lx2160a-rcw-pinmux-v1-v9-0-9a25ae5b2aa0@free.fr/

Thank you,
  Vincent

