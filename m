Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FED0606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 20:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=23iRZYU9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=erXW8EpjdXVcWjqrCa2C53dYt+ixogaD7eMIqNzPmTk=; b=23iRZYU9IkWTGQ
	zYNfkX/zWKBU0Jpj0XQVwNeu4meQ6oeFDzzutOkNYU8r8ZqPM/0CFa6vSD/TTqQrh6BDtwQbajVPV
	d4jkRg6bgz9Ysfy5NVcVsiNHGiPDzPY4dGdI6g6xPPipnyOyN7TnXQyXMeFzliQhwmS3WbSkkLucr
	pD94j0Yy+inrbROwDlZarpfYMymYxBkaTJIDXvbPnGJ9tjd2DSvyWA6D4mHWM7w9myOKFjqr9QTvx
	cNkMgVjYBATbBRMII+oMBi65JcR+M4HSZ/WESQ4OnIgqDX0jlClnbYtI4ynpysarV5YvCXL+JwINy
	PBEAcBz+c3cfasWczLjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZwDI-00000002r3R-1CD9;
	Sat, 05 Dec 2026 20:18:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZwDH-00000002r3K-0YL2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 20:18:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6CE1145451;
	Sat,  5 Dec 2026 20:18:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384FB1F00A10;
	Sat,  5 Dec 2026 20:18:30 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id AAC2D182060; Sat, 05 Dec 2026 21:18:28 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: lkp@intel.com, linux-pm@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Sebastian Reichel <sre@kernel.org>, Markus Elfring <Markus.Elfring@web.de>
Cc: sashiko-reviews@lists.linux.dev, llvm@lists.linux.dev, 
 oe-kbuild-all@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
 kernel-janitors@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>, 
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
In-Reply-To: <ac17f1db-e8db-41d7-922b-6cb32c7096ec@web.de>
References: <ac17f1db-e8db-41d7-922b-6cb32c7096ec@web.de>
Subject: Re: [PATCH v2] power: reset: at91: Use devm_clk_get_enabled() in
 three probe functions
Message-Id: <179650190868.266375.5596099422710117334.b4-ty@b4>
Date: Sat, 05 Dec 2026 21:18:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 11:36:12 +0100, Markus Elfring wrote:
> * Reuse existing functionality from devm_clk_get_enabled() instead of
>   keeping duplicate source code.
> 
> * Delete a clk_disable_unprepare() call on error handling paths
>   and in the implementation of three remove functions.
> 
> * Omit the label “clk_disable”.
> 
> [...]

Applied, thanks!

[1/1] power: reset: at91: Use devm_clk_get_enabled() in three probe functions
      commit: 5b631acaccd3de1a9250f9bef44d3ae92161b4e1

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>


