Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D8D606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 06:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1UJpDxnY;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hDeiVxv1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dkT5NtPmtNVE+5WZgo86ioIuL8/8hO/cJDx8L+2ZAu0=; b=1UJpDxnYRkKMxFofhFFXdtMuSg
	fBQnifq1m96IDsH5cMeSAhhQyZ2KNVKS3wjjdCMtiEe7oEM8Ra0fNHDW8xJnq3JXf74XycpErTv2a
	qAOXJC0F0xZmri4vsKTcZFpdTc0I3Yr+4DNz1X+O+ZzwUi7Ne5n1lPwmyWwlRyZG0ZrlSaGKeM8B4
	HEiRPb0OaReCuTWq5iSaVWPiyzp4Qy3MA46U9Oxs7dvWXFXPlb6j2fMPyy0iZozSuX5A4/19Bi/Hn
	QBewnRi03tcNnBiPslGvRv4UH4q0v/8AeTxq3TPHHeU+EDMzSmUvX7QyGYP/eoCLfWClJzp4D0w83
	Ev7+XS6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHpC-00000006qqY-3SKQ;
	Tue, 01 Dec 2026 06:58:50 +0000
Received: from smtp5-g21.free.fr ([212.27.42.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHp6-00000006qoI-0LoA
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 06:58:50 +0000
Received: from L30177.local (unknown [IPv6:2a01:e0a:ac2:22b0:cc6:2dfb:42cd:8026])
	(Authenticated sender: vjardin@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 74EBA5FFBA;
	Tue,  1 Dec 2026 07:58:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796108318;
	bh=5GwoTCJnxV/KF/JmzXaP0F7aFwvCJMcJDp24ZD5pURU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hDeiVxv13HMpUG/7WNlkGuDNQ8TpFmeqNkdoQdHweyqOnY5X0erVkwT5e5Vf0SGq1
	 rugKm2ElQL+ZOt/oVzof67xQbiH8h0mqKrsJ3lQXvm8Url8UtIP7mIAagOxOSPRG+3
	 HYYlM2kCv0W2w9N5wCwWmUykLescLqbBAOWSv7T61a6MzgeutX00hFheftoqokzSih
	 pdoUiOs9YIHoK+fiCg0zZrLivHTU9S3SE00D+6y/OWIZ03mXHW39UQIdzjUAH90SOC
	 D+myxyCTrZsPLI8JaP9E+AzER3BeqjY2pVNoCtREHURBm8UfkulDTwleAWvOgrl/ez
	 erdcIw1PYDQKA==
Date: Tue, 1 Dec 2026 07:58:16 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Linus Walleij <linusw@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v8 1/6] dt-bindings: pinctrl: add the NXP LX2160A RCW pad
 mux
Message-ID: <aw5wCHLjc9fFKQjq@L30177.local>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_225844_545564_36CDED24 
X-CRM114-Status: UNSURE (   6.57  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob, Krzysztof, Conor,

> Once the review is complete, can I merge all patches except the DTSI
> patch through the pin control tree, i.e. does it have the right ACKs?

A gentle ping on this binding: I understand that Linus Walleij is
ready to take 1/6 to 4/6 into the pinctrl tree once
1/6 has a DT review/ack from one of you, please ?

  https://lore.kernel.org/all/CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com/

Thank you,
  Vincent

