Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31721606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cPXusNqi;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=McSNyC54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bNGj7xTuA8AQZ/0T2WhkU12ffx+gc2pC/ngaWeJdRiY=; b=cPXusNqiFH0n3e
	rgT8eUUy2qdu+a9VQfQn3LQyru22HmMGMVBMxJrprtY+011yLoU9iogDdEVZz/wVbtMwHf9bv2Uo4
	wJKVg10ss1aRauY4vLe3kjm/gn8h+PYLOWyQl2fDI9Q/Fg110SR7y6yHKVC+CzdL9YbO123thhNeD
	w3fVAw+pOxGwt/ZsJ+0H2y52Ii7mIOb+J3VoWuj2q81ufrJkNc8llKOiyC2svnRqa4oqw8TjSg98Q
	Oc8islHwXQjgqifaxbVSGopxSSINd1YFs/TSZYorXgd+ZCYaKcwidiKBgTt6WbNtHjtfhuIhBZE2G
	J6uLzYJ+b4RrNfsD0/qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cj-0000000GYhf-3Udq;
	Thu, 17 Dec 2026 11:26:13 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cg-0000000GYdg-04KN;
	Thu, 17 Dec 2026 11:26:12 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4C3141A1AF6;
	Thu, 17 Dec 2026 11:26:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 17C59604ED;
	Thu, 17 Dec 2026 11:26:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 206B4103C0B34;
	Thu, 17 Dec 2026 12:26:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506767; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bNGj7xTuA8AQZ/0T2WhkU12ffx+gc2pC/ngaWeJdRiY=;
	b=McSNyC548SK79LUfbMrITZNg6uZsfCeMu38VntJFx8OjyVanCRxsko1lNupecm0P+89avy
	ZInvbSzSqqlDQRIc34v6y/aOaUU5+i4+4Wk71zSxAC/2mXOqZiycbzjOjlXeDso+ajw7MX
	Zv4YHLDkTLPyUtnummJGzEvIbebyMrPVK65NdnYm0k+gvSA6dETCSmjfkiEF2U20K3ILSa
	HuTZZk31plJ0lx/mwlvKjVBafO9GgNYuvY8dnu4aTxhIJH4EqwXPNCjCoaF97jP7Z7RPFC
	k6MwqFz2+3vTM21vzS2Nje9eHhwBiTDSIjB49ZHSOITSynqUeonkL6BFTFd8Mw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Heiko Stuebner <heiko@sntech.de>, 
 Kees Cook <kees+treewide@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Aleksandr Dovydenkov <asd@altlinux.org>
Cc: Yifeng Zhao <yifeng.zhao@rock-chips.com>, linux-kernel@vger.kernel.org, 
 lvc-project@linuxtesting.org
In-Reply-To: <20261215154119.1005865-1-asd@altlinux.org>
References: <20261215154119.1005865-1-asd@altlinux.org>
Subject: Re: [PATCH] mtd: rawnand: rockchip: write nfc->page_buf in raw
 page write
Message-Id: <179750676400.120437.12114658045948411086.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032610_414344_7790D567 
X-CRM114-Status: GOOD (  10.93  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 18:41:19 +0300, Aleksandr Dovydenkov wrote:
> In rk_nfc_write_page_raw(), the driver prepares the page in the
> controller layout: data, system data and ECC bytes for each step in
> nfc->page_buf, but then passes the original 'buf' to rk_nfc_write_buf()
> instead of nfc->page_buf.
> 
> This leads to:
> 1. The page being written to the flash in a wrong layout, so a raw
>    write followed by a raw read does not round-trip.
> 2. An out-of-bounds read: 'buf' is only guaranteed to hold
>    mtd->writesize bytes, while rk_nfc_write_buf() sends
>    mtd->writesize + mtd->oobsize bytes. This may happen when the NAND
>    core passes the caller's buffer directly.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: rockchip: write nfc->page_buf in raw page write
      commit: 4b821264ff86af778e8b23304e18989640dfa7c5

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl


