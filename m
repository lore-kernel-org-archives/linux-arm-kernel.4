Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF806606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 00:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qjtp4wBN;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2KdwbsEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FG8fL7ZiD5h/dlfN0eM0YzsDvr9gWw3jApkgVmeu8aQ=; b=qjtp4wBNdWPe1Pgnd5K/Sqz559
	ZHYWgpknZVBAsP9e3aOp2moKzyIUxTIcVLMOeC5ukbVKWgkHBgqGphoLp0EYKyqnpkhP5LGA6I2bh
	eNSEuCx7dSaPgaKRxqfA03WaOIdUZFKNFDh41SQF/Ji9s0EiETDuNB/YuDcnZejio0ROxxHDdyXiW
	xsG7c5JxnrEC2IgwTOFq/+J/MWBuiz3/LtFiRSaXzMEilhg3Fd0pXEX5fLSGnruH4F6j8iEYAQhOu
	cuOnAeK9yIVKyhpU2hfplEzg9aidHd1RMfQhBnCrzNUjU3nlhOpsPjWMm0d5eNhjh1W12NzWWks90
	Az2yL95w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLBG-00000003Ckg-2zCH;
	Tue, 29 Dec 2026 00:35:10 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLBA-00000003Cjd-24P5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 00:35:05 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4B598C12D6C;
	Tue, 29 Dec 2026 00:35:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D4367608A6;
	Tue, 29 Dec 2026 00:35:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D27111550051;
	Tue, 29 Dec 2026 01:34:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504502; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=FG8fL7ZiD5h/dlfN0eM0YzsDvr9gWw3jApkgVmeu8aQ=;
	b=2KdwbsEVuR4SC4e5SQzwh3B6VIgoVpdqGJEv3T2Qk0y3xm7kzbbBYigWU4dDvzqdPE2q30
	ziKHhqcMxIbfMOVB0tqBVZDZ6Oz/LrbZZbZ6DNa5+3Q2ZufwASJ40MxqUNXEWFHihmazOI
	skpIZmknAE/4zPcksfakGc6rJuJTKkvsCz7ubbxSq0cb1a434OhP1JAdptXhFYXwFHrj2U
	BgAl6Mj8/TebsYRF9hwP1yaPUQxE2mWuXyCh720wMMBCzADB1ZecmtQgqYann6ziUpbeHE
	z+N6XhOCfwBu0pTZbddq1PrGpqNjDA8tR+cydIdN4NWc54HW145KMU588R+FaA==
Date: Tue, 29 Dec 2026 01:34:59 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-rtc@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: mxc_v2: fix clk enable-count underflow warning in
 remove()
Message-ID: <179850444193.2685085.290342511370898065.b4-ty@b4>
References: <20260914132505.2356970-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260914132505.2356970-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_163504_684318_CF732797 
X-CRM114-Status: UNSURE (   8.60  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Sep 2026 20:25:05 +0700, Cong Nguyen wrote:
> After probe, pdata->clk is left prepared but disabled -- every RTC
> callback enables/disables it transiently around register access.
> mxc_rtc_remove() calls clk_disable_unprepare(), which disables it
> again and hits clk_core_disable()'s "already disabled" WARN().
> 
> Use plain clk_unprepare() instead, matching the probe-failure paths
> which already do this correctly.
> 
> [...]

Applied, thanks!

[1/1] rtc: mxc_v2: fix clk enable-count underflow warning in remove()
      https://git.kernel.org/abelloni/c/17d76ce69b70

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

