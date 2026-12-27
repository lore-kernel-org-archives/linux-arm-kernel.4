Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2477606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 14:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vm9iftUC;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xM3M0Aip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9fYqv1wSbuI3eg+1kZ077YCBVl3qX75s1EQKAr2pjA0=; b=Vm9iftUCqdngDagwAaaUrQy8eg
	pXM8/onuOtpYqWQrh1luHUw0wtjn2MDqbcMOUegoH/06AzfFMUjNzkd9WERHP/Qfjk3FYqc2wCxC1
	5gyO/fm4j3kdbeEFAxiRt/Ky3A7/8tiz8E/WKpbZyKfVI1Lw75ERTIM8DXfg3H/nNI6usHOCoALll
	uI0lJfsKrJ87pd9UZWS81b+HoRy/8UaIc/sW5yljnuAslpX2WuOIFu4dMYsvWnkCADFvaAUZ4M3+D
	Ii9jkhR4ukzpmEaubbOHZQDMqyNrZEEtgwGIrDnWzBnn4oFznIl0l/bn62clkkywAPlroxsmAeMg2
	GSAfHQiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhp55-00000000l15-09of;
	Sun, 27 Dec 2026 14:18:39 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhp51-00000000l0Y-2xBn;
	Sun, 27 Dec 2026 14:18:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=9fYqv1wSbuI3eg+1kZ077YCBVl3qX75s1EQKAr2pjA0=; b=xM3M0AipqkniCpeB6LS77yLJt2
	IuLpC5ObMCUk8h7PUTuAKdc1hcnc/axMIHNMOHFICopkpwNKgCLfKFMUNm3mwdWhweYYLhEaTf0BA
	WwO7caKoIx/1rmKLClUKEJdRxmP4Ky6OQjDfUFAfLXwQMDqnmR/qyShVDT8W5t4KA7N/Fwq5aNg5L
	pjQuizgfh+3JVbD9QwNCWuOH9KA6E5ifjcfAd7K/MfkIx0JGbtH85+4vck9jgmMyGfXuumUoXM2MO
	FjLHdF7wkEui2NXAeImtkug6BJ2TfXlYAkLHnV5+6xQ1oylhQaJPhr/S5bt4zp6wM5LXQE6H9tpxN
	X2DsyNnQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Mark Brown <broonie@kernel.org>, linux-rockchip@lists.infradead.org,
 phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Sugar Zhang <sugar.zhang@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 cassiogabrielcontato@gmail.com, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bui duc phuc <phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only
 mode on sync failure
Date: Sun, 27 Dec 2026 15:18:17 +0100
Message-ID: <F9tUe_UBTYuvqZyeu4I4tA@sntech.de>
In-Reply-To: <20261223125105.4862-2-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
 <20261223125105.4862-2-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_061835_742465_CF651485 
X-CRM114-Status: UNSURE (   8.13  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mittwoch, 23. Dezember 2026, 13:51:03 Mitteleurop=C3=A4ische Normalzeit =
schrieb phucduc.bui@gmail.com:
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> If regcache_sync() fails during runtime resume, the driver disables mclk
> and returns an error. However, regmap cache-only mode is not re-enabled.
>=20
> Re-enable cache-only mode in the error path so subsequent register
> accesses use the cache instead of accessing hardware while mclk are
> disabled.
>=20
> Fixes: f0447f6cbb20 ("ASoC: rockchip: i2s: restore register during runtim=
e_suspend/resume cycle")
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>




