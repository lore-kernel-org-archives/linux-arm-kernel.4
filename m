Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D821606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pm1pn+Pn;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJaJKO8+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CXum57UwW5HdLnhz+oUDtmO+Xwz/zDN3iK8WX+Qdt+Y=; b=pm1pn+Pn7XE/6G
	CymGQuNOMRjRnZ8SrruV9rNqLFYGOu5cP71pxYFADSjTS+kOF4kGTTbh5LICNRJG9lUj5LPtEZf5n
	s1EVEGnw1KTsqwVx9V+tzsHxHbUx1ckjThju6mEeevEZiOSwxDNIaVEodwIiRAB2oUfWL26m4f39N
	TM1cCMa2AEg+37BMygUQU8TM8tV6dOXB6l0AzREDc6ZzCQgkIX/5Xw+ad01FmaZZiYI0yGVjpFT+D
	VLlPDepdX5zOgYGxUNma/VJ2TEgLiQgalgXVE+ZDxB6S+QcHMwkejMUKbXMMm+2Nb3+Vm3rPdd8uh
	TeqRXURES5G72aN2oEYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIFb-0000000CCwU-1JUi;
	Wed, 09 Dec 2026 14:02:31 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIFZ-0000000CCw9-2hyj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:02:30 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9C1F1C08C9F;
	Wed,  9 Dec 2026 14:02:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 85945601DE;
	Wed,  9 Dec 2026 14:02:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 987BD11ED18BB;
	Wed, 09 Dec 2026 15:02:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824946; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CXum57UwW5HdLnhz+oUDtmO+Xwz/zDN3iK8WX+Qdt+Y=;
	b=JJaJKO8+2l3X3zQLSCQ6VMKpNf4WaYwWmv1gj2JG4sSDa6Pmv/OO7C38GQUeE51q1eTFpP
	2WfNz+pFaxcpH9fkDAU6xvOrmFErcB6RrvefnOtAymvpyT4eH/Fk5OJyLgu4DHacHBSfe9
	r2wIp7cE/rQ6He+lSuY64ixSAkJIKZ17RbeA6nA9tCcKKUTcJhwUKEjc371dPbzM9djXrd
	L0odEXphNclu0dCyaDR3qJkY6H3lf9nnrDcStj55ZqCvD0d96R1Ofmdfmh94QEGPT8Kts4
	iiq9HHzV/ZwfHD6DOe0tFZpGVwdSEZuWGdH9aYx19sMhFv7iHv36UQRsBrVbXw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>,  Mark Brown <broonie@kernel.org>,
  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,  Steam Lin
 <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] spi: ma35d1-qspi: Fix continuous reads
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
	(Miquel Raynal's message of "Wed, 18 Nov 2026 14:54:54 +0100")
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 15:02:24 +0100
Message-ID: <87ik123633.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_060229_845714_09390574 
X-CRM114-Status: UNSURE (   6.63  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 18/11/2026 at 14:54:54 +01, Miquel Raynal <miquel.raynal@bootlin.com> wr=
ote:

> The controller is arbitrarily limiting the size of the SPI
> accesses. Patch 1 drops that limitation, which makes it suitable for
> flash continuous reads.

Jacky, Shan-Chun, would you mind having a look at this series? There is
nothing big here, but at this time, any user of this controller with a
continuous read capable chip will get corrupted data on reads greater
than a few kiB.

Thanks,
Miqu=C3=A8l

