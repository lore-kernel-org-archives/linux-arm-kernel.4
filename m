Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71894606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 05:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ajxm4BZH;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=fpbeDzM4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Mime-Version:In-Reply-To:References:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N4gFQ8OP8Kqz+SN+1O7qKzjzUY40wdywyq7+H6uBoaM=; b=Ajxm4BZHdqsWsP
	ZOBD/Iz8dIpnc0cUfPiNYyKonlibargQtj4g0iLPY6eaqxNpgRihFNL7flfU1Rnfo0K3hr9uIvoLk
	k+OX4/+tA/xp2YXC/NCk1XrzRy6tn0gsHQwFNIdqk8ViBVcKBz6JueR5UcYxH+crGZbNCwlS82NtC
	faR5NlQmrq3p4rDmFzE/bIMiWVggBL+0IVdwJVSvY30iouwuAeNoEHtnS2X2J46XIDwH8OThcg41l
	45qslRJ36OYo4WZdNMw2fhJog9wS97DFw8f+Rax+ClrA4M5T7ZsKvjZG/liwlYD82uhDaFSnyALPV
	H8uePP8f+dW1GT2BRhIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWAn-00000007DoZ-0y0z;
	Mon, 21 Dec 2026 05:43:01 +0000
Received: from mxc-1-990.seznam.cz ([2a02:598:128:8a00::1000:990])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWAf-00000007Dnu-0iFi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 05:42:56 +0000
Received: from email.seznam.cz
	by smtpc-mxc-76cf4df758-qtvbn
	(smtpc-mxc-76cf4df758-qtvbn [2a02:598:128:8a00::1000:990])
	id 3775f187c981432d37fb7f9f;
	Mon, 21 Dec 2026 06:42:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797831737; bh=N4gFQ8OP8Kqz+SN+1O7qKzjzUY40wdywyq7+H6uBoaM=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=fpbeDzM4GRVsvu/0SvmA4qrjvwu16etAVlK9hr1VjtI4q05X+eTOAocRoucmXwdmy
	 oibs3nd6bHF0xaWJl4Ggx5DEuDScxGY+QcxmdqnnlU9qsBYqPd7mQ2aBYg7vbnIhA8
	 BlSXhEXEQuNo8hZd0+MbyQlwJpDFgIJvwS6A1Ve6QiOerL1w/hqCA7yXMAUha4Fd+A
	 lreS7e/jxSqBK9QkS4u5ESk9GwmRTNJo6TlVARaFeAH/N+PkEy1W3TrvE5EZxni4gB
	 UvzMjEv9Yc0SBRiMVlskzNl7E4kB41elZmosVvQiE/d+xXnZBzIOav172KQ9jtpWpq
	 xlsRjl1g0QVZw==
Received: from unknown ([82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.46) with HTTP;
	Mon, 21 Dec 2026 06:42:02 +0100 (CET)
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
Date: Mon, 21 Dec 2026 06:42:01 +0100 (CET)
Message-Id: <1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
	<20261220190011.313877-7-tomaspaukrt@email.cz>
	<20261220194742.GA6798@quark>
In-Reply-To: <20261220194742.GA6798@quark>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (szn-mime-2.2.28)
X-Mailer: szn-email-ebox-5.1.46
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_214254_143737_4BFEA32A 
X-CRM114-Status: UNSURE (   8.98  )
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

> This sounds quite critical!  How were these bugs not noticed before, and=

> why doesn't this commit have Fixes and 'Cc stable'?  And why isn't this=

> driver already marked BROKEN?

It needs a fairly specific situation to show up. You only get wrong digest=
s when two or more hashes run at the same time and they are done step by s=
tep with init/update/final. The driver keeps the state between the steps i=
n the hardware and in the tfm, so the hashes overwrite each other. A one-s=
hot digest() is fine, and so is a single init/update/final sequence runnin=
g alone, which is why the self-tests don't catch it. I only noticed it bec=
ause I wrote a test module that runs several hashes in parallel and checks=
 the results against the library.

Honestly, I don't think many people use the hashes from this driver. It's =
slower than software for small requests and for IPsec too. On my i.MX6ULL =
board I get about 24 Mbit/s with cbc-aes-dcp against 30 Mbit/s with cbc-ae=
s-neonbs when sending, and 25 against 46 Mbit/s when receiving. That's wha=
t I'm trying to improve with this series.

There is no Fixes or Cc stable because I don't see how it could be backpor=
ted. The patch rewrites the whole hash path and it needs the earlier patch=
es from the series.

As for BROKEN, the AES part works fine, and paes with the hardware-bound k=
eys is used by the trusted keys, so there are people who need the driver.=


Tomas

