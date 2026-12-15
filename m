Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEB0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 06:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eUNna3IM;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=qwtKtqMS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Mime-Version:In-Reply-To:References:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=60Pwu8q5OSJxRBePuwVhCOLaUOzOxzETeFAOtrBRwNU=; b=eUNna3IMiILtoR
	hoD3ePgGluQicj06kY7DtwruF3a8nC04NPJWhfsDuykqEzj1y4LIC6emvB4irLn3EeIRisq84TMV+
	Rio+EdTlf5x73D2+4AtVPpLF6epdfAQoZgWmLnPZfIGk72H7uxZNH2Nu7ZOyR4G0BmSbkXgrMC1kM
	1jrlhsbOLzL84lRogKvB547y9kTCCjphHuIdFxs1OSgMzDyvga/KQ4fOvez0X6GQNpv57JA434kfL
	p7TgQLylHe6ef7U7h3smJkUa1s5hLLLA+xeKrAvrfWtlkTKZWKvwSncUs96pcglr/7smpluz7LbXy
	fNOqXyPnkWcgJgr8drKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLqi-00000009hvm-1hBk;
	Tue, 15 Dec 2026 06:17:20 +0000
Received: from mxc-3-593.seznam.cz ([2a02:598:96:8a00::1200:593])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLqa-00000009htZ-10df
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 06:17:14 +0000
Received: from email.seznam.cz
	by smtpc-mxc-5dccc5fb47-zmkz2
	(smtpc-mxc-5dccc5fb47-zmkz2 [2a02:598:96:8a00::1200:593])
	id 03a4e0d7fd50527d032a6ecf;
	Tue, 15 Dec 2026 07:16:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797315413; bh=60Pwu8q5OSJxRBePuwVhCOLaUOzOxzETeFAOtrBRwNU=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=qwtKtqMS6JVD0v1f+V0LG5LGsxoXAEj2eOENCa7cs4G0ZuJo/VKEVhwPH0abuZMNq
	 THJ171eXQ0j8VeDQpo9+2a43nATaoaqeQ4wUo4Dr22UQHXLRrke8hv3MsHPkKw0zDY
	 0RUZ1ldi4IhGfow3halaG8EgBtjpUdtIHlYOSw2EBtylzhPgZYKcGnrJdpgPjEgG+M
	 L0lwjaimtXA53QJ9paH8stp+fEoEdsRrBXkk1AuZ/P5P6i+qOGsAWPvOYv5voZ7Zxq
	 zNCmb+iHhUE4eem1WH+NRiA8CoOfcLh+je2rDUJ/xRXupi7P5TbewX8FJeXgvcUy9e
	 8GVHUNCiVi59g==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.42) with HTTP;
	Tue, 15 Dec 2026 07:16:49 +0100 (CET)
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
Subject: =?utf-8?q?Re=3A_=5BPATCH_3/6=5D_crypto=3A_mxs-dcp_-_Do_not_map_th?=
	=?utf-8?q?e_bounce_buffers_for_each_transfer?=
Date: Tue, 15 Dec 2026 07:16:49 +0100 (CET)
Message-Id: <Wg.ZrLL.6CbparHR9z{.1h8DjH@seznam.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
	<20261213231310.397182-4-tomaspaukrt@email.cz>
	<ayAoFx4kz1K4yl2v@SMW015318>
In-Reply-To: <ayAoFx4kz1K4yl2v@SMW015318>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (szn-mime-2.2.27)
X-Mailer: szn-email-ebox-5.1.42
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_221712_734522_B19DC8F2 
X-CRM114-Status: UNSURE (   3.31  )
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

>=C2=A0Suppose have performance by this patch. Can you put some test data =
here?
>
> Frank

Will add them to the commit message in v2. With one request in flight on i=
.MX6ULL (throughput and CPU time per request):

                   before               after
  AES-CBC 1424 B   24.0 MB/s, 30.1 us   27.6 MB/s, 22.8 us
  AES-CBC 4096 B   34.7 MB/s, 38.0 us   37.3 MB/s, 29.4 us
  SHA-256 1424 B   36.3 MB/s, 24.3 us   41.1 MB/s, 19.9 us
  SHA-256 4096 B   56.8 MB/s, 27.7 us   61.4 MB/s, 22.1 us

Tomas

