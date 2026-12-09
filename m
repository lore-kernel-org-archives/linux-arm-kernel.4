Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D782A606B506
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vyI+FVUP;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IeXRcZe/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KCiibxwiDSzuDPEm58zS/ClrQa4upze3JIWcSKJ3ZAQ=; b=vyI+FVUPS1rLdaPncAGlwbYSjw
	wg4lWdTR6y/QpeC1MSCky0LhJ4zU4PbYWVQVNZOclEeuJr/udrPv+FCyv3HKlwCtXvpyHlFxdH7Qm
	0pTuQsAh9vokLChUOFEKKs5ekxzbchi48dAfhjQkmsIAVz4i70GOsi3VWg4rnoMsBJdDgqaz5dBYl
	UwTxmYWdXdDC1yX1pH9WhLh5oNaJbnmub/b10zIJ8u23W4iX+Xm6h6r5MaxUx3dLQLq+W4D//bfl7
	u/g7YJhPX6IkskphOyWc3cDcWT2gomo36RAH2EM2ScTkZjY9OF1NiDmtVVHq5H2w28mrSr771H7JW
	aeLDf2iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKm9-0000000ChaW-2WiO;
	Wed, 09 Dec 2026 16:44:17 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKm3-0000000ChXi-0Uai
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:44:16 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B19672016E8;
	Wed, 09 Dec 2026 17:44:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834644;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KCiibxwiDSzuDPEm58zS/ClrQa4upze3JIWcSKJ3ZAQ=;
	b=IeXRcZe/pmRVpYak3t6zmNwNBjgA6nT5GaHVtyimxO+N10NnXjyHXTuVql5LW/Gd/TVyZi
	lhoAIu7+BfqpTwdQL3yH0K7vZmxa65mrKfh3QEleQkdGohtoFRQgmdYGDdfLUcipYZDKRs
	tc5f2P1QAWA1yw1eISuckSZQjC44wrXz+j+OdKi2sBMNz3PZfNH3ZH/JtCLTcdD+y17oHh
	sUAQHsRV4ls6yVhcEsLodihG/Cqo6j57TaZagelq5jPzIGgBM4ax14GWSNqkAYEjMzgxrm
	ptSXIMBz0+W9LKzE36sBKKQPGGFZKyHpe3VjySuoIwl/hmN92pqe0eXl48UhKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834644;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KCiibxwiDSzuDPEm58zS/ClrQa4upze3JIWcSKJ3ZAQ=;
	b=K/lkKnDMkpnhj4DOuIY4nmAvUOVjRX1HIV1S3P3tJP9CVnbKInwl7MefaBWUl3OKcuicux
	gdgU0c3kHZRJsNydWCAMLkOxWWn0wIDKWR4ZSl5rvyD6O7lh7HrhtM6d8uAvSZSpYdtrmS
	zbBYD6zzTojaG1ajOuWywdFGtHgDArIML10QYsNvcZkPuJfBa5nyOjlqRtw/lCwqBX82uT
	92tle8IfrXmijahI1Xo0bsq1r888uSVBSkk9jmU1ZHeFSJ6v8Pgw4iZtiFBDXOCjdd0pl7
	vmB5PAi7MWtz57ODeKYRWmsKxu2EwwGILfThtVWpuPXQ3jFlVBDXcehdraCBjw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796834644; a=rsa-sha256;
	cv=none;
	b=XjLFhX3S648Bc79/c8jV1q3Ah3XILXjt9cw+tTuVRqDVwsy9ZqFlBqXh2aLEuhX1mQvYaB
	UukEyLrbq3kuzfJyITvz6yCdk6tbI25rhyioJIxkOWng5cC/NtiyPvC5fw76JgojuiRbM0
	9J74Xwu06INhsi8Xg1ECjyXEAIN0A3qZnLlLVxND9nKlKFf80bs0lPo4yRJ/KFSwHaEsFS
	yd87ognH9+V076SoWpYg6A+IApg1vJsA+g1JNUqRZI/k2dkagKUUysqTNnnkHJaVgeVkCg
	OHyT+44QFhJzJxy/LBcW3mhSfnOaRUzdRmdNf/s/a4aqPBtgjDWcsBzo7GJa6g==
Message-ID: <850158539cd1e821eba4dd093516aa632138f94b.camel@pengutronix.de>
Subject: Re: [PATCH] reset: imx8mp-audiomix: select REGMAP_MMIO
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Frank.Li@nxp.com, s.hauer@pengutronix.de, kernel@pengutronix.de, 
	festevam@gmail.com, linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Date: Wed, 09 Dec 2026 17:44:02 +0100
In-Reply-To: <20261130131906.82444-1-hppiscas@163.com>
References: <20261130131906.82444-1-hppiscas@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_084411_383157_B0B54D80 
X-CRM114-Status: UNSURE (   7.59  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mo, 2026-11-30 at 21:19 +0800, Pengpeng Hou wrote:
> reset-imx8mp-audiomix.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but RESET_IMX8MP_AUDIOMIX does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> [...]

Applied to reset/next, thanks!

[1/1] reset: imx8mp-audiomix: select REGMAP_MMIO
      https://git.kernel.org/pub/scm/linux/kernel/git/pza/linux.git/commit/=
?id=3Db2098946f4c3

regards
Philipp

