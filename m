Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92536606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oMfkx62e;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RcnWXLie
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qLvfDp6HRJi0elw0WuJojFXOzBGkAv06ZmZX+COzM18=; b=oMfkx62eWCfxJy
	ri8twgJHGh7oH2UijsZMFOxTavR8/IgaBZ0R3nAAGjd6TbK3DkVIU3fQsytpi+zp2G/A/PageE0SM
	jLJIBtgWB8ya6/HmBq01oYE76Cc5RYKYK79XchZ2wCMK/HPxqfKlOUrU3o5mAUNchTasGR1goRfQl
	3qfz01rFFOB1uREXn1F8f8ARBvusZ2VzB3eF8D31shdbS2Am/DcTle7dN8fDDFpa3jjUeq/87FBfw
	jBAdjuC/qhO/5mgTBj/qxyUp3rkz41Jp6p5kKG06iOEYty9YTudxwsWFmlMPDAjEuAtzbvgfBcnYX
	w7bwB5MZ/v9VXGuSzqIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDBV-0000000HBJ5-3E1Y;
	Thu, 17 Dec 2026 15:14:26 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDBT-0000000HBI4-0Jpg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:14:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5CA2D1A1AF9;
	Thu, 17 Dec 2026 15:14:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 280CF604ED;
	Thu, 17 Dec 2026 15:14:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A242103C1F35;
	Thu, 17 Dec 2026 16:14:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520452; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qLvfDp6HRJi0elw0WuJojFXOzBGkAv06ZmZX+COzM18=;
	b=RcnWXLieKM9GKmlD6y/z7hB/89bNe20la7hmHZalYxNn2PySpwubbI+eK6AOLMPr3FqbdJ
	mDFia2yX26uyZZPmkNNuz3EzDioOkeOaQVZ14CZ4ANuEj6PH/wM3kcVIpp5gLmVpf+Zi//
	aonm3i2xXEdPMyt0wrlZ9oBaXv/dv7tOcXwICpiXeUgmZTEskUGTqjDGv9aUnRVh93pYCR
	tWynDE3X+ryGkYSE9XLxCTG4mq+dW98E26V5gvFyoa898rAGoFraeOYsvXzaT0rmS3pXsn
	Zj6rTdkDJjlAyp/0gG0z7n8pvxIYXx/so8muse2/uGVFBKKVr1011Y89LD89SA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Cc: Frank Li <Frank.li@oss.nxp.com>,  Abel Vesa <abelvesa@kernel.org>,  Peng
 Fan <peng.fan@nxp.com>,  Stephen Boyd <sboyd@kernel.org>,  Brian Masney
 <bmasney+clk@redhat.com>,  Jerome Brunet <jbrunet+clk@baylibre.com>,
  Frank Li <Frank.Li@nxp.com>,  Sascha Hauer <s.hauer@pengutronix.de>,
  Pengutronix Kernel Team <kernel@pengutronix.de>,  Fabio Estevam
 <festevam@gmail.com>,  stable@vger.kernel.org,  linux-clk@vger.kernel.org,
  imx@lists.linux.dev,  linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/3] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
In-Reply-To: <ayPvw2ko3P6E4Ud5@vm> (Laurentiu Palcu's message of "Thu, 17 Dec
	2026 16:46:40 +0200")
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
	<20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
	<ayLeYpNjaq0Qu3Zy@SMW015318> <ayPvw2ko3P6E4Ud5@vm>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 16:14:06 +0100
Message-ID: <87a4m4djnl.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_071419_255816_EC15D189 
X-CRM114-Status: UNSURE (   6.25  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Laurentiu,

> But, provided Miguel's reply on v1 2/2, it appears the deadlock issue
> will be fixed in the clock core.

Indeed, but not yet. I don't foresee this being fixed in the next weeks,
it's gonna take months. So up to you & the clock maintainers to continue
down this path.

Cheers,
Miqu=C3=A8l

