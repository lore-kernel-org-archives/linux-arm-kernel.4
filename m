Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0825606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 06:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Wh+o+S9;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=cbnNrqM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Mime-Version:In-Reply-To:References:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xlUedzOyxQIPY/F/txKU5vaUoBUo71nnpnWDYjcefUk=; b=4Wh+o+S9mIN1TO
	QUEiDmhX6nKH/CWEWwX3zCNktQwgShr6oyoSYR7MVPf65nTj8xI1PxF3XEKHwr52Ape9lKHYiB1lV
	oTuoN5x/nvOluQ1RI50gUypNyk7MYtFltCY4liJxLIsPvAsKS4DYSXyXT0RPaZzW6MriIEge9GNKr
	b6fq6aH32u8ewI5toPneLIHHv99PIOOWpf4AyRzEEuiJVFNt2HdWle/5scZojNS9vGvcPfQswWsQj
	1wPNXq8WEztItxJ6grT550Ez/FIPgZuWWsLKLKlq3k07G4d1ATiOcik4TM/6Yb0AJBMsvC3Jwrojc
	+tyHYdnQVu8Twcp5+nfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLsz-00000009iCZ-3dlU;
	Tue, 15 Dec 2026 06:19:41 +0000
Received: from mxc-1-98e.seznam.cz ([2a02:598:128:8a00::1000:98e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLsw-00000009iBl-3Gmo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 06:19:40 +0000
Received: from email.seznam.cz
	by smtpc-mxc-5dccc5fb47-7wzzc
	(smtpc-mxc-5dccc5fb47-7wzzc [2a02:598:128:8a00::1000:98e])
	id 1a3923afe4cd91051ab7adb7;
	Tue, 15 Dec 2026 07:19:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797315568; bh=xlUedzOyxQIPY/F/txKU5vaUoBUo71nnpnWDYjcefUk=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=cbnNrqM3WG+xAEPuMKXUOBVr5+s2AaCqQbKHNx9KY8nXEa/v5z2e9YanPJ4FVmQSJ
	 c204MKDWHLxfKXoPXYoaZnxGe/zPRwvZfJnLOGyMCnIe2bfVQ8cpZD5g96Ccm6J4QE
	 VRbdL8jMWQe4vQw7ENKnAGwR0Ew+8MPclZjyxgs2QiOpCTPmV3rpfbdHmoOpgdKmuW
	 4H6RAcN+tKwMyjGSySvx4cM/LvlODqz2NZFfUgDFiamWIT951ElCwb57CoLC/j2fNR
	 LECkm0V92ZTCPlN35ozGwCtyXVbIxgbI5Gm1wXDD7GqkmcnfXRsTUO+qxDT1+V6qKw
	 s08Cw95bt/42Q==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.42) with HTTP;
	Tue, 15 Dec 2026 07:19:24 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Frank Li" <Frank.li@oss.nxp.com>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Frank Li" <Frank.Li@nxp.com>,
	"Sascha Hauer" <s.hauer@pengutronix.de>,
	"Pengutronix Kernel Team" <kernel@pengutronix.de>,
	"Fabio Estevam" <festevam@gmail.com>,
	"Radu Solea" <radu.solea@nxp.com>,
	"Franck LENORMAND" <franck.lenormand@nxp.com>,
	"Leonard Crestez" <cdleonard@gmail.com>,
	<linux-crypto@vger.kernel.org>,
	<imx@lists.linux.dev>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: =?utf-8?q?Re=3A_=5BPATCH_4/6=5D_crypto=3A_mxs-dcp_-_Process_AES_r?=
	=?utf-8?q?equests_without_a_kernel_thread?=
Date: Tue, 15 Dec 2026 07:19:24 +0100 (CET)
Message-Id: <Wk.ZrLB.2SxQyOeFODK.1h8Dli@seznam.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
	<20261213231310.397182-5-tomaspaukrt@email.cz>
	<ayApTbzJoreVfEJD@SMW015318>
In-Reply-To: <ayApTbzJoreVfEJD@SMW015318>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (szn-mime-2.2.27)
X-Mailer: szn-email-ebox-5.1.42
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_221938_963546_2C82D61B 
X-CRM114-Status: UNSURE (   7.76  )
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

> > +/* Number of transfers prepared in advance for each channel. */
> > +#define DCP_NR_SLOTS 2
>
> why 2 here, I remember dcp support dymatic append new request.

Yes, the hardware can chain descriptors, but I did not see a gain from it.=
 The next transfer is started right after the previous one has finished, b=
efore its result is processed, so two prepared transfers keep the hardware=
 busy. The bottleneck is the copying to the bounce buffers. And patch 5 sa=
ves and loads the hash state of the channel between the transfers, so the =
hash channel has to stop after each of them anyway.

I measured it on i.MX6ULL with 8 requests in flight (MB/s):

  slots   AES-CBC 1424 B   AES-CBC 4096 B   SHA-256 1424 B   SHA-256 4096 =
B
  1       34.3             39.8             56.0             69.7
  2       39.6             44.6             62.3             76.6
  3       38.4             43.2             61.9             76.2
  4       38.4             43.3             61.9             76.2

> > +
> > +#define DCP_TIMEOUT msecs_to_jiffies(1000)
> > +
>
> Need unit for macro
>
> Frank

Will rename it to DCP_TIMEOUT_MS in v2.

Tomas

