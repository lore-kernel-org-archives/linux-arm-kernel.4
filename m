Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E1A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 19:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rJTp1dx+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/w/liPw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8JeYj/3/mzEgjD/s9ou2V9UQy/zkxYZdSpSdUA9nREk=; b=rJTp1dx+RRpHhFlYzfR5hEtLks
	gjBmAuJTd3Phtn1enjTxJhqLMxhy2U+zU96jDWYb64LIwGaJ68iebEXNHkndL9iiSx8vuhSGEtn4D
	j1V2b9kDPpdlLhbdzTkGk2AH/9BpiryxGXT2xjgXIYaI1LE8DLku17kkxLDljdFe80DEinH/yP5+p
	+Z/VHhGXOLKsPhqChXhQCCFS5hKlWW10KxPGp3AB8kmVyPOPgg7xd+gXpLz6Z1pjed13L0EmP4NwX
	j1fVsoO9IbpOOMzomat4inWpvVKZ/B6+xsdv/tAu/8I/eevE+k83Uemg9l8tHhW6GBjDhfD+ynIIv
	yvM+oz6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMsk-00000006kmi-46Eb;
	Sun, 20 Dec 2026 19:47:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMsj-00000006kmc-22b9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 19:47:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98E8960CBC;
	Sun, 20 Dec 2026 19:47:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A1C1F000DA;
	Sun, 20 Dec 2026 19:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796064;
	bh=8JeYj/3/mzEgjD/s9ou2V9UQy/zkxYZdSpSdUA9nREk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g/w/liPwqO5y1Tu/KHd5h+3SahxfVFzl06OoKlmkuSE8VlvcNLbXMciyRlyy+zdl6
	 KfNHdjBvEoeoTIjueRimwy/ih7H9iDnRdBEKV/lFdybc2G5I5EPrkDQ6VSOrIj05Il
	 wGPBkDcuAkudlIfnHddUjjvLGQT3vl7r/GWbsuCk5iH2GVRdn/h6SbXJ0OvV4d6CdY
	 cGmRVjgtH7y7yM/iyNPmJsLENJEM8wC4FpRE7RDaMcyAZRGlIAYFXlUI8Y1e7RRB92
	 oLM8x11P7MwBf4e+sTzDnlqb384CKfmCBqHHt8AoDaLIUSecZL1CjkfjImkGm1WrKz
	 nwpBMf9PCaoWA==
Date: Sun, 20 Dec 2026 11:47:42 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>, Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/7] crypto: mxs-dcp - Keep the state of a hash in the
 request
Message-ID: <20261220194742.GA6798@quark>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-7-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220190011.313877-7-tomaspaukrt@email.cz>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 08:00:04PM +0100, Tomas Paukrt wrote:
> The state of a hash is kept in the hardware and in the context of the
> transform, and partial blocks are collected in a bounce buffer that is
> shared by all requests. The hashes of concurrent requests are therefore
> mixed up, which gives wrong digests as soon as two requests are hashed
> at the same time. Moreover, update() takes a mutex even in atomic
> context

This sounds quite critical!  How were these bugs not noticed before, and
why doesn't this commit have Fixes and 'Cc stable'?  And why isn't this
driver already marked BROKEN?

- Eric

