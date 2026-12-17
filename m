Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0B6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lSVkuSwn;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xkdE/wP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=how/q0nHjWAlwOPm5hD7zu59YDXVYX0d6ZNVKbf+ELc=; b=lSVkuSwnQ7288t
	x/C45EFbAMH07zncKM3yK9saS28sbh5K9QO40vwaa4PbZO8GqIaOU0RTuH/LeSdmaMAhQdpXuh7cx
	2jl6LGZCCdCh6qeIkhEEaX62rdgYSQRujPYt4jqo0cZCiu0MTFELvwF3PYEuVDxjEcq6IAPgqO0/2
	JsZKNmlpDXszTA3tQlE0+WeMMEtxUWEaduUZY8ew59YvYve/1HN6gBUoVxN4D/gzitlVOThMVev5C
	g7jQQZZ2cb1gioatpHgNUBI55nPrWLIdndZ27Vo5lplysXoT7f1214rx4sT9kYDjbbKT1QHbsJKaV
	f+MV4JlE9jFUZipI1YGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9dB-0000000GZ27-2hp3;
	Thu, 17 Dec 2026 11:26:41 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9ck-0000000GYhG-2ZQh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:26:28 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1C2001A1AF6;
	Thu, 17 Dec 2026 11:26:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC4A9604ED;
	Thu, 17 Dec 2026 11:26:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 72840103C1F09;
	Thu, 17 Dec 2026 12:26:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506771; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=how/q0nHjWAlwOPm5hD7zu59YDXVYX0d6ZNVKbf+ELc=;
	b=xkdE/wP/mvNTavlQOlS1PKKGUtfqoo6SIN0gRNfsi25avo7lMPgCG8jDkGZSUIPPJPeG8M
	SP+LkyqiElUDsygiKxEcQklo6qSJlcYCUWUriszR9kiWqCAN9vye4qbsdiH6ISHsJmQ1zE
	7lHRI6q+Sr3S4RUW7L4dfwjIdCHN1Rbrxo9t+o+vodyH7+Sni7jC5BopGiclbo3kK6G27m
	7NCbzGX/sa/pf9d6ToiDo/FuwdVItsZF53UicygIlloecLkpp+Rd9KrMG6YzGH71LYRpog
	eSRITmISJKBIPPVOtMvkNSBrl8H2PwNMwmffF1vsnI5iDOS57mw076ti2vOauw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
Subject: Re: [PATCH v5 0/5] mtd: rawnand: cadence/nuvoton: Misc fixes
Message-Id: <179750676730.120437.1951807613057850477.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032626_439847_474361A9 
X-CRM114-Status: UNSURE (   6.84  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 10:58:25 +0100, Miquel Raynal wrote:
> Small series fixing a report dating from September on the Cadence
> controller.
> 
> 

Applied to nand/next, thanks!

[1/5] mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
      commit: 968644bc0520f724aab50d5b4a2acd394b7bf96e
[2/5] mtd: rawnand: cadence: Only copy the delivered OOB bytes
      commit: 7cdb978f3428be125f7c4e741a639c552979fa28
[3/5] mtd: rawnand: cadence: Size the bounce buffer correctly
      commit: 8c9e6137b84870fcc29a7f702a68d7385ec5c5b8
[4/5] mtd: rawnand: cadence: Scan all chips before registering them
      commit: 2a30ff479d028e26037459efcde28b236b662d6f
[5/5] mtd: rawnand: nuvoton: Scan all chips before registering them
      commit: bb971b043c8107ec2c31b1881616195ec520a01c

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl


