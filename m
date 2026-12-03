Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552B1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YAEAaJoo;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Qb4xEHcd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gl6HJKjQe6gESqQ84NQBsgCBcSly1V3HLJk5zcn+LUQ=; b=YAEAaJooGcHKyH
	T7glb6cFUntLEouiNETACerDhuSNcr3u7ejWzFTa/HoNrUdSAp8Rx3y/hRCHn5CiZ7ytThOaqvf/D
	QFPWxZwt7p594QpYYhHyfoe6TMIM8Rf6AO3wXFqPbk9tt0zEpVdOBhfbMZ0mAemRf8qCsnD03fRn3
	XXAa0hQJhjgLGjIUQfJ/ida+C5hrdZYboxLWI1DuP7jBQyXbQlD/SDhunQ3InxvqUizpEqMAEKQEa
	UIWVY3Vmff7mOdK1dLAlQa6Kq3FWYlMvQpcBKeRyAJflE1dEc0KnDswgto7t04t/QMx5oBT7rqe6P
	QXaK+IacdZabnt63zHHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7CT-0000000EoXN-3ALR;
	Thu, 03 Dec 2026 13:50:17 +0000
Received: from mout.web.de ([212.227.15.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7CN-0000000EoVI-2bUO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:50:16 +0000
DKIM2-Signature: i=1; m=1; t=1796305808;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:o3MbzzQ5f0EVVHKIfSfRrGUdGnEc
   PLLQlx809JDe94uNKWeQse219kxlDVieJnlBzzRaE2kcv6MGQ6LwiktmAp71MZh2q0T4PNH3pBL
   lD3lBYrlKmIr8VboSthI3/0RQgM+WTMVUqwRn+tZhtUmd4t+TuaKIqhGQhGA/X6fOjA+SHpvQx0
   /2pUbPm8zxHfOPGr9W/al2SeKM2idSqupU3eLRduPRrSTU0MAxeM5s0RCy2JQ4Ik2Ey8Vkcu3h0
   e8o6mDC5tVOcLgmzGOp13rx6gOHpYqjbvjaDGhwKa/AE1BUymuwE5h+UsJOiOIonHVJvPeFfeCW
   B2RSYWQ4kFXzwg==;
Message-Instance: m=1;
 h=sha256:
   T/wXisgqEhwyPLHGwwaln+nWe3KKLpBfaf0DELUdfGs=:
   jqPJ11tv6QLSKF7RhTwcUdg35YrHYkET6mDfx8wsUpY=,
  sha512:
   i/WnN0FIMafgx9/Gru5AG13BpsQtuLeTDF6bWN433VKa7JtW0p92wJQmbW7uiv+gz+aWzq1AUDN28/+FdntZGA==:
   QGsqQu2JNXgA280kalHbtYPl5GrD1zUhD8/M0o7/80oEA0RIdYJ5Yyd8QFW3sLWNk/YIqaEfXIm59dzMcyvf1w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796305732; x=1796910532; i=markus.elfring@web.de;
	bh=gl6HJKjQe6gESqQ84NQBsgCBcSly1V3HLJk5zcn+LUQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Qb4xEHcdBDtnyU8J0CQV+4xSP24P/bqmdWJgfc3lonbImM+ixfjQqcpXiRO6TBDm
	 P21q3xLmREvk1eQ05s6Q+6+E37XnnQVx5A0gBUW/UQSOFh/zdCh+ITT9IGsBt2fhN
	 +gwHWWm/15u+YNecAUdjyIjUCrnrgK7moDO7VFlfKRu7bTdD2pDs3i0WtnGUDBQky
	 JEkrWuhbBhUFKElTDeDrYA2YYDojy9HH2TmHX/v52WN4SEq76DF0+JASAxzJ+9pCT
	 xkU0dhQ2d0tX+nhLBmHUNOWLHD9ppwNi3o3Phju3iH8mIk5XMkz/Et7fYBddAVSjc
	 W88+Jb8XCWeBco8weQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MLifk-1xqe1s0vxI-00V9QW; Thu, 03
 Dec 2026 14:48:52 +0100
Message-ID: <7b41c702-eae1-493e-ba76-4ca6e3017b7b@web.de>
Date: Thu, 3 Dec 2026 14:48:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 linux-sound@vger.kernel.org, linux-tegra@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 patches@opensource.cirrus.com, kernel@pengutronix.de, imx@lists.linux.dev,
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
 Jaroslav Kysela <perex@perex.cz>, Jonathan Hunter <jonathanh@nvidia.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Sameer Pujar <spujar@nvidia.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Shawn Guo <shawnguo@kernel.org>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Takashi Iwai <tiwai@suse.com>, Thierry Reding <thierry.reding@kernel.org>
Cc: vulab@iscas.ac.cn, LKML <linux-kernel@vger.kernel.org>
References: <20261201-s2p-asoc-misc-v1-4-eda774714731@mbzuai.ac.ae>
Subject: Re: [PATCH 4/6] ASoC: mxs-saif: Use devm helpers to register mclk
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261201-s2p-asoc-misc-v1-4-eda774714731@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:l0Zr7ELq6Bxz49AtBoKx5wDZ/q4IPm3FoGRcDrjkF+LmQ1LFYaa
 LNsXZyVkV5hTSCHOYO/Rmi3TNkBVkBY55bdBRxLm/oRnPCrFmJT2rNYnsNRPWsQsFKsvXfg
 D3Kb1BHo9hcxA1aDOzHA3nXzwxfGmuRnIFgagUsanMBFcmbW7qALay/HoyGOe2FHS3gH8j3
 ZlwNDUvOP7fn5SLnEaUvw==
UI-OutboundReport: notjunk:1;M01:P0:b0V2TND8QrM=;hJ7zDO3TAkq8/0caTUO53DqCO2U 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 bkwDFKyyyxgJT7uPpSOrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_055011_947099_E0CD92AC 
X-CRM114-Status: UNSURE (   7.66  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> Fixes: 7c9e6150f2e7 ("ASoC: mxs: register saif mclk to clock framework")
> ---
> This also covers the error path fixed by Wentao Liang's patch; only one
> of the two is needed:
> https://lore.kernel.org/all/20261104024048.1508618-1-vulab@iscas.ac.cn/
>=20
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
>  sound/soc/mxs/mxs-saif.c | 21 ++++++++++-----------
=E2=80=A6

Please reconsider the placement of tags once more.

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n399
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n786

Regards,
Markus

