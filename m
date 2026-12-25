Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043A6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 12:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L2LDV9Gg;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=d0BuBwuU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Mime-Version:In-Reply-To:References:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=44AVK5uaj2Lagxtz/vG8xA7EKV/05mmaEJ1KJCI8llY=; b=L2LDV9GghWgoww
	8JOnaTroRlXS154TkJ2egNHkGWBOQGib/eChYKaT4PG1/6HgcqqZTXea7xDEcpSXw6EOzmWO9x9OS
	cipTh4jlgdTlKdxdbNFky49nRo845/XgFWYneDyJmFZOFIWRWY37jsMNFH0jyQIdAYAfxOUxhJ65T
	rw3zRVUOGUf4apLZ0H1onH+qjWMDius9/dclnEMq8ZN1cIDmFirz/y17/OknSWB2oIjIa4MotsqHQ
	//QkpKOoftaV0g343IIZYdGIgprB2eGzI1Yy929qFZYW/P4NTeVqECOlHT6lmhdGPTNvM71ACvk8v
	mt9kMmxgMf+nG6UcWnAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4TI-0000000GMnC-0Ahc;
	Fri, 25 Dec 2026 12:32:32 +0000
Received: from mxc-3-597.seznam.cz ([2a02:598:96:8a00::1200:597])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4TE-0000000GMly-27Pj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 12:32:30 +0000
Received: from email.seznam.cz
	by smtpc-mxc-6cd498db94-s8jmp
	(smtpc-mxc-6cd498db94-s8jmp [2a02:598:96:8a00::1200:597])
	id 4e51b29ab0a500304edf3c82;
	Fri, 25 Dec 2026 13:31:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798201907; bh=44AVK5uaj2Lagxtz/vG8xA7EKV/05mmaEJ1KJCI8llY=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=d0BuBwuUkifUYse3nx0wNaQEeRVA/LwLcXZ/+QCGsjZuDN3Mdt5ln4egpVl1KK5CV
	 3PdGo5TuYtdwC4DG+EhJ3zZylDf3sS+dh/WGU0Hjegfl8z/7dm+cqp796v7DkfAMvE
	 K9NzKEmSsAaEK8W1zNvnortLTZfak37K1w3uID1jeRh6gFLOgg57OpHfI74dSnjNrC
	 j9OAzaFa+kapQUXaU78ilT4b1H1LnRQ4huYMdT79Itd5uqI7pP0PDsNofWGGO+8h9C
	 YYPpbMNpOCjCwFYGlihmvtU93QcwIfNuBYLJIjWoM8FZk7N4hP2AmL1+j7EZWnbVWT
	 l4BpYWS41MFJQ==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.48) with HTTP;
	Fri, 25 Dec 2026 13:31:31 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Frank Li" <Frank.Li@nxp.com>,
	"Sascha Hauer" <s.hauer@pengutronix.de>,
	"Pengutronix Kernel Team" <kernel@pengutronix.de>,
	"Fabio Estevam" <festevam@gmail.com>,
	"Radu Solea" <radu.solea@nxp.com>,
	"Franck LENORMAND" <franck.lenormand@nxp.com>,
	"Leonard Crestez" <cdleonard@gmail.com>,
	"Marek Vasut" <marex@denx.de>,
	<linux-crypto@vger.kernel.org>,
	<imx@lists.linux.dev>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: =?utf-8?q?Re=3A_=5BPATCH_v2_6/7=5D_crypto=3A_mxs-dcp_-_Keep_the_s?=
	=?utf-8?q?tate_of_a_hash_in_the_request?=
Date: Fri, 25 Dec 2026 13:31:30 +0100 (CET)
Message-Id: <}j.Zswl.10M0COO36{J.1hBc8Y@seznam.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
	<20261220190011.313877-7-tomaspaukrt@email.cz>
	<20261220194742.GA6798@quark>
	<1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>
	<20261222211847.GC1103432@google.com>
In-Reply-To: <20261222211847.GC1103432@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (szn-mime-2.2.28)
X-Mailer: szn-email-ebox-5.1.48
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_043229_258722_B5DD4B5B 
X-CRM114-Status: UNSURE (   8.08  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric,

You are right, and I was wrong about digest(). I had only tested it from=

one thread. When a thread and a timer in softirq context both call
digest() on the same tfm, about 1 % of the digests on my i.MX6ULL board
are wrong, and all of the calls return 0. The mutex in atomic context
and the broken export() / import() are real as well.

So the first patch of v3 will remove the current hashes, with Cc stable.=


I would still like to add them back with a new implementation, as the
last patch of the series, so it can be left out if it is not wanted. It
keeps the state of a hash in the request, has no mutex, and
export() / import() work. The same test gives no wrong digests with it.

It can also speed up IPsec, although it is not used there by default.
With AES and HMAC in hardware, my board receives about 70 Mbit/s. With
only AES in hardware it is 53, and with everything in software 47. When
sending, the gain is smaller.

Tomas

