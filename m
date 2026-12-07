Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA685606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y4HD3Mft;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYPWVJgU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jD7dsJwO0AYeWEFb7Y1zU7tkr65pgP6am0GDEF3ujYE=; b=y4HD3MftwIIsFH8JFYS/LDW6Iw
	hhKsZcRL/7ApJwQH5tN/wdcqx/szhZKvPyrLIuLVG9iYU3dvL+ASKwAb840doacrIyHNQvHf6v1/k
	hQa+cwTgGTBs9QHEJ0a+YDjP1o/SvSaMA4mG1ktmSVByj3B/HI0rgjzshymSUtZpX4KsaHreKA4sJ
	qscXm6AABlxJzak5Z3ZQwdd7B+gLXHuVnWHlQNZZz5p5pn9w3Dka26UMoZCWiDmzraGLnfomSORpl
	nyAD4tmst+EmV0p/aK629x7ki1ZqK0Lvo3sL3ouMzmVUwroBxBOkKV1ItCzrZXzPbFl30zCY/61cQ
	UxhyWkSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaAt-000000066HK-0Ku4;
	Mon, 07 Dec 2026 14:58:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaAr-000000066H1-0sMK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:58:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA55D44E47;
	Mon,  7 Dec 2026 14:58:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A091F00A15;
	Mon,  7 Dec 2026 14:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655520;
	bh=jD7dsJwO0AYeWEFb7Y1zU7tkr65pgP6am0GDEF3ujYE=;
	h=From:To:Cc:Subject:Date;
	b=EYPWVJgUjrmeFOubzGXOY4UxU8RUH0lXBP9uyasxup9pTduqDaw0tWjjLDseDtzQv
	 X7Tdrl2atadCBd5TDikt4JSpeEY5QQ1JjCQyfLRxk/vKjy06eVnqUy8t7Y6uGQ8dgb
	 p0UwegKNB1AfToTnicSX8x4H+F9F8SFoMgwrfFabD8iiuC6BZBByJEmc6lzNzVsTGr
	 XNACxUH9MTaoDDNw7XJFpyFGroKFeXZmhz2e75m5PPfDjquVhqWm/GwA5oOQaVsgrw
	 AntZ0GvyHgK+JuWYybjow5yIspv5fau4jv2IddaOZ8mPkGzz0aabhuxFpayG/iv7Tp
	 b+U1gMwEXvvcA==
From: Geert Uytterhoeven <geert@kernel.org>
To: soc@lists.linux.dev,
	soc <soc@kernel.org>
Cc: Magnus Damm <magnus.damm@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [GIT PULL 0/2] Renesas SoC updates for v7.5 (take two)
Date: Mon,  7 Dec 2026 15:58:30 +0100
Message-ID: <cover.1796654055.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Geert Uytterhoeven <geert+renesas@glider.be>

	Hi SoC folks,

This is my second pull request for the inclusion of Renesas SoC updates
for v7.5.

It consists of two parts:

  [GIT PULL 1/2] Renesas driver updates for v7.5

    - Instantiate the power sequencer auxiliary device on RZ/V2H and RZ/V2N,
    - Miscellaneous fixes and improvements.

  [GIT PULL 2/2] Renesas DTS updates for v7.5 (take two)

    - Prepare gPTP support for the R-Car V4H SoC,
    - Add Input Video Control (IVC) and Arm Mali-C55 Image Signal
      Processor (ISP) support for the RZ/V2H SoC and the RZ/V2H EVK and
      Kakip boards,
    - Add thermal (TSU), USB2.0, SD, eMMC, SDHI, and ADV7535 DSI-to-HDMI
      and ITE6263 LVDS-to-HDMI overlay support for the RZ/G3L SoC and its
      SMARC development board,
    - Add ADC support for the RZ/V2H and RZ/N2H SoCs and their EVK boards,
    - Add GPIO support for the R-Car X5H SoC,
    - Miscellaneous fixes and improvements.

Note that the second PR includes DT binding definition updates for the
R-Car X5H SoC, which are shared by the clock subsystem and DT source
files.

Thanks for pulling!

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds

