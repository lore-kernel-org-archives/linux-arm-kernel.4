Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416D7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fkkN4hJP;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YjitHj2G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cgq6ce2S/zpINywdI46mvOxZ/dgmR/Wguh5F/nlezc8=; b=fkkN4hJPC1+UGzMmoGwmS0crAu
	VDUr+knZqCTxygc1Nyn6+w9jKiFJniihtmX6XyQEmAgLkXp8fgU4f/sa5OnbHNG4c46NRbpJzOTWf
	CmjOqa07YYuQqAU/SsY9i6+v0g2tTyJyYua9eIQLG7Eu+CLal7qPIyEQpxZXvlZsJY8QdRzfX3twN
	FK5K9LIu8hljhN3j+ioI+jaAI9+D1CvtD3GoL7bWH+vbT1Yc0XUwr+8gA+EC/xmIUYeLuRm4+SKIP
	RTnyoTKDpKyNK7VeND0WUHyYjjVBb5syQYr2z1L4qbmVzwyqWJWqeCYN5HvIhVyyVghGg9gaU4KLX
	woxq3kvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNc0-00000009rQe-3jVA;
	Tue, 15 Dec 2026 08:10:16 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNbw-00000009rPT-3fly
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:10:15 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D0D07C08C95;
	Tue, 15 Dec 2026 08:10:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3E1E260080;
	Tue, 15 Dec 2026 08:10:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8E2C6103C1A34;
	Tue, 15 Dec 2026 09:10:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797322208; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Cgq6ce2S/zpINywdI46mvOxZ/dgmR/Wguh5F/nlezc8=;
	b=YjitHj2GA3Fzb5LfPFWFos7h98pDuGyLfSb5mhKCtaympJ/aAkBVFYdjXhyBduxArloZlw
	cCl4WOQ5BZeNhsrgzIjGsNI+NdYOTJn7im9o2VMn5h3fcyOE+x7QNfvIyAvVV8xgSAELCY
	l4Qn+VEBW70bh7MimwpU4P83q5VFYpz6CQmwHBfXUPM1LeWifWN53uo6QYNvDpvEdi75Hi
	m4VMxHn51Uhr/YPu49uijj5WX4l5ctcQOT54F13WQXvjiC0yn4Cu+YNJAJiRhYdv99Oeb0
	Y5GscQSxoGxxtUTiNUO3IeU98IDUmhiNmf2C49R5FSuZHEIvUiWBVeMyBe0qgA==
Date: Tue, 15 Dec 2026 09:10:04 +0100
From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH 1/2] pinctrl: armada-xp: fix the soc info lookup in
 suspend/resume
Message-ID: <ayD1NhMuHWO7byYR@windsurf>
References: <20261214230321.327865-1-rosenp@gmail.com>
 <20261214230321.327865-2-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214230321.327865-2-rosenp@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_001013_058935_FCC9FF97 
X-CRM114-Status: GOOD (  14.65  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Mon, Dec 14, 2026 at 03:03:20PM -0800, Rosen Penev wrote:
> armada_xp_pinctrl_suspend() and armada_xp_pinctrl_resume() take the soc
> info from the driver data, but the driver data is the struct
> mvebu_pinctrl that mvebu_pinctrl_probe() sets.  The soc info is the
> platform data that armada_xp_pinctrl_probe() attaches before calling
> mvebu_pinctrl_simple_mmio_probe().
> 
> On 32-bit ARM, soc->nmodes then reads the pctlops pointer of the
> pinctrl_desc embedded in struct mvebu_pinctrl.  With the usual 3G/1G or
> 2G/2G split that pointer is negative as an int, nregs is negative, and
> the loops never run: the MPP registers are neither saved nor restored.
> With a 1G/3G split, nmodes is positive and the loops dereference the
> first bytes of the device name as an MMIO address.

This second paragraph seems very complicated for no reason. Was it
AI-generated?

Isn't the proper explanation more along the lines of:

- The ->driver_data of the struct device is set by
  mvebu_pinctrl_probe() as being a pointer to struct mvebu_pinctrl

- The ->suspend/->resume hooks retrieve the ->driver_data and cast it
  to a struct mvebu_pinctrl_soc_info pointer

Which obviously mixes apples and oranges. The pointer to the struct
mvebu_pinctrl_soc_info is stored inside ->platform_data, not
->driver_data.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com

