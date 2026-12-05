Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B16606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 20:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=azYNmR4x;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ltAxC5rf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yt3cPa/UGXe5LX9TJ6cQ+k1Nq6Al4syPMpUKsi7/eqg=; b=azYNmR4xwdSim+RU9njmjeaopT
	Llj7bEtEOPJV0O55PDs3nfZBA6REyLu5YniSXrTc5tlREshxjVE6lKaHhYsC4PHWwhh70O3k4z6Ha
	kLr0Uglq/D+NnbWwL+gjcLy6kOyAweu1Uf4BUxmN3xvaE9VUycqbbP2KefIvdS3d//GFRv02OX+tn
	NcAguc404q2CKS2xw4KS6Pb2aLIWzI+F7IhpIfqhMWBWB7C2gPXD7YOBU4chJIZe7ruofcDIRdPny
	Nfn/mdFP56bAvlo6TSJo9IthPcLkYW/KP1xzmw/zUKlh+id1JxEKiizMxkhZxXWT4K6X4gpldv9IE
	d96C3edw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZwb9-00000002sXW-23YN;
	Sat, 05 Dec 2026 20:43:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZwb7-00000002sXP-1vVQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 20:43:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1ECD4361A;
	Sat,  5 Dec 2026 20:43:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395291F00936;
	Sat,  5 Dec 2026 20:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796503388;
	bh=yt3cPa/UGXe5LX9TJ6cQ+k1Nq6Al4syPMpUKsi7/eqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ltAxC5rfrmZTWF5K/7E1xRxbUBo0tn543fg+jUEvdS59FUIeIFxByzs/Ws9SUPiE2
	 +McViEhbSO78uUaQt7bKSYZjmJwLD1nvZa/Z5/oRxdx8uf3w81eqG5MLpwR2yavci5
	 OE8j/Z+VO8hRCc+inohdwSiQY+5hh8RupTVr5j04=
Date: Sat, 5 Dec 2026 21:21:55 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in
 serial drivers
Message-ID: <2026120538-morbidly-rocket-6fc9@gregkh>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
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
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:35:32PM -0800, Praneeth Balasubramanian wrote:
> These 4 patches fix bugs that an LLM-based audit found. The audit checks
> code against the rules stated in kernel comments, such as "the caller
> must hold this lock" or "drop the reference when done". Each changelog
> explains the rule and the path that breaks it.

Your tool needs a lot of work, please be more careful.  I'm dropping all
of these...


