Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1CA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kyiMBdig;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z8Ht4Rvj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dYS0NBTdG3v8kM1eDOaRfLVwtJJySUCnOKE1ia/YmSw=; b=kyiMBdigAQIKr0
	lT4SNqdWLsJo+sZCApc6bkwFyBqT+sVhkHeeQs+X2Qs5ntsi9RpWEmNtlCRaT1RYEA3DbhanNMFwU
	oiOBpx6KrwJuNvlY4xa0VDO0W7WOhmuVPsDP6+8b3sOVyzRspKjmhrnBeQbeUUz6b1eZgOP1wKT3x
	InhyhOgWgGpuRSPnIjTSAXs3jKTBH/pV78Sz0E7YnUfKKedXyEjEo/1gZFGcpXtedx4G/voOkXVVe
	zGw5tYQBZ/VD2mZKB3J0PzMhHOswptXkLo0/10yHFJIizGd99rjrmw/64SglJW9ft+tyXaYFqO03b
	uSxTIlbeAVIxS5S9RAXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasFy-00000008kAA-3Usd;
	Tue, 08 Dec 2026 10:17:10 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasFo-00000008k70-116w
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:17:09 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D23E9C08C93;
	Tue,  8 Dec 2026 10:17:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4513660259;
	Tue,  8 Dec 2026 10:16:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3F01A11EA0BDD;
	Tue, 08 Dec 2026 11:16:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725016; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dYS0NBTdG3v8kM1eDOaRfLVwtJJySUCnOKE1ia/YmSw=;
	b=z8Ht4RvjLfT6LaV9CgzKlGjNfJAlNz5kjeanoFiDsGJjYQ/azU4IrXSRRV9ffq/ZhAn2tI
	WgjmQvkaTNF1E7JJfII2ym+9Fq0YxhTzDm/+TBxMWJjhKobhZgt+lxB6BEwJzsPAq/z37c
	2DG75YJSahEAaOM6oDPYASuuKAXthQGgd1FZqbEWtw7njC7iOREDF3oriiYSsFcT8h+fZK
	giMfKytfARhPO4w1J275PInNxXrhiTuVcCEK4JNAwyKU7tNVk5UBzA7+sdwjufdOF2beah
	76fDFwJFY6176tjCWH+v33ZMw0Tw8IEa6bxGFbMmPcYFVq0iwEV82AV40QYeYg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Kees Cook <kees+treewide@kernel.org>,  Hui-Ping
 Chen <hpchen0nvt@gmail.com>,  linux-mtd@lists.infradead.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 10/10] mtd: rawnand: nuvoton: Store subpage buffer per
 NAND chip
In-Reply-To: <20261207133948.3527519-11-lee@kernel.org> (Lee Jones's message
	of "Mon, 7 Dec 2026 13:39:03 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-11-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:16:51 +0100
Message-ID: <87a4mg84bw.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021704_610964_BB767C82 
X-CRM114-Status: GOOD (  11.15  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

On 07/12/2026 at 13:39:03 GMT, Lee Jones <lee@kernel.org> wrote:

> ma35_nand_hwecc_init() allocates a page buffer sized for each chip's
> mtd->writesize and stores it in the single controller-wide nand->buffer
> pointer.  When multiple chips with different page sizes are attached,
> the later allocation overwrites nand->buffer, causing subpage writes on
> a larger-page chip to overflow the smaller buffer.
>
> Move the buffer pointer from struct ma35_nand_info to struct
> ma35_nand_chip so each attached chip owns its own writesize buffer.
>
> Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvot=
on MA35 SoC")
> Closes: https://sashiko.dev/#/bug/linux-b893bc37-348b-47ad-9a7e-400a372c6=
968
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

May I suggest keeping a single driver buffer (because only one can be
used at a time) and reallocating it during ->attach() if the chip
geometry is bigger? This would save a few kiB of RAM.

Thanks,
Miqu=C3=A8l

