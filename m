Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEB3606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TxPrrajU;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=iYH7aHkW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K5a1lsTbhsBcYUrlutcs91D21zXEqW5ZpmtxTcR+NEg=; b=TxPrrajUO9sInigVOS+hiOC0c8
	dUBpk8NDOIR+rOhQ4jT1cZ7JrLvHJMncztBPrb5tyO0UKaiKGQ2vTbvfqRsOIPWE6Boj4OF4GQcEH
	gHxxhFuu1o5phtkCk/AIhYoSOK88sFRFw/FOV/D/XhIJNrSgT0xE1JldF+YWP2I7PZSnY/rVzV0Ts
	9YHiX5ySgXt/jovuoBnkJFNeYRkv09AatHIuM4BV6s0orMdjXpTShyqtR8MlX9F/pBlJuD9CTjFkH
	9lFY0tYNqpuVPmk8FMS+Mq37peUDeoVF1tRDBt0ATPLC86kaOQgsPQTdUjQAJmO8S2s+Xx9/+psxr
	lYX8Uotg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIoS-0000000CIy7-0Zvp;
	Wed, 09 Dec 2026 14:38:32 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIoP-0000000CIx6-3Ncj;
	Wed, 09 Dec 2026 14:38:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=K5a1lsTbhsBcYUrlutcs91D21zXEqW5ZpmtxTcR+NEg=; b=iYH7aHkWpySgblw99ARmDez1HI
	y5CZ104jGC6SzTNMEW9qfGmNzkAghYzvD3Po/DVqbwypleJ6W+FoQHQiVCP/nn3G6lhBov4SBvYrx
	VdpmdXWfOSlL7Sxzsd9F0ttvjgrHKzkAgxl2uQQ8IiTmegjs7vF1j49bIFnQ9QVC35uuwmRa6DAmT
	SnzHo5kCeRaUd5mKRygcmcaFXe1eGionLZnSTZTo4Ke0q4WpUn5fz+YVcCS8VoenzAJlxpiPXzGhV
	x7O75e53+e18I+yhuqv35Ex3GDFndApRpVAKFbrHNgV3XMx55NMkpcujyzhSotIANp5Tt2fVXFN2j
	TfZMq83A==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Sugar Zhang <sugar.zhang@rock-chips.com>, Takashi Iwai <tiwai@suse.com>,
 Markus Elfring <Markus.Elfring@web.de>
Cc: sashiko-reviews@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
 kernel-janitors@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>,
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>,
 Michal Simek <michal.simek@amd.com>
Subject: Re: [PATCH v3] ASoC: rockchip: pdm: Use devm_clk_get_enabled() in
 rockchip_pdm_probe()
Date: Wed, 09 Dec 2026 15:38:23 +0100
Message-ID: <ub90ZbzySlSSnoEV56hZsQ@sntech.de>
In-Reply-To: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
References: <920dbb55-2d41-4e12-b5a5-da3bef89020e@web.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_063829_839951_7CCB7A8F 
X-CRM114-Status: UNSURE (   9.18  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mittwoch, 9. Dezember 2026, 12:23:30 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Markus Elfring:
> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Wed, 9 Dec 2026 12:10:31 +0100
>=20
> Use a devm_clk_get_enabled() call once more instead of keeping duplicate
> source code.
>=20
> Delete a clk_disable_unprepare() call on an error handling path
> and in the implementation of the function =E2=80=9Crockchip_pdm_remove=E2=
=80=9D.
>=20
> The source code was transformed by using the Coccinelle software.
>=20
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>



