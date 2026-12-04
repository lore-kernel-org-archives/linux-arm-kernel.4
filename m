Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A8C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 22:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X9i9My9S;
	dkim=pass (2048-bit key, unprotected) header.d=foobox.net header.i=@foobox.net header.a=rsa-sha256 header.s=fm1 header.b=RtK+vg2m;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ehrBD44i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9Pe0GffSsSptuf4xFOpihJU9r0tqHjlji5Q+4YN53GM=; b=X9i9My9S2FX0bSw2oY2HIDpbQI
	zavWwY8XRAtxNae49KO1JirHg2Y3BhzouUSKi8bUudYIwv3qQSfxLbbsGuW9sC042h+zq1XWiuSnD
	v6MG3cD71EtLn8ZrIf5IvBUHxuG38qiRvANapiWiCJsSx29qMeZUP1rhi9goBhpe/lTRLwxyHVBf/
	iOyXogA9i7O5Ets4V9b1RXcHkakdvJ3is5Mebcixu3iPdn5RdXSjw0t365ooZpDw2/l917qjb87Rs
	fh5duMtZa1k3hPD8/LYrN9glKYYp18KV5iEx5njwr4hsWOA88plvpoaWDdsKEraltKF5KmDwbVSCO
	CA5kS0FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZc2B-00000001hB5-2x9H;
	Fri, 04 Dec 2026 22:45:43 +0000
Received: from fout-b6-smtp.messagingengine.com ([202.12.124.149])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZc28-00000001h9y-1yKB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 22:45:42 +0000
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id EB6E51D0011B
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 17:45:36 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 17:45:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foobox.net; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796424336; x=1796510736; bh=9Pe0GffSsSptuf4xFOpih
	JU9r0tqHjlji5Q+4YN53GM=; b=RtK+vg2mqMepRS1rhx/0ee4CIqhybw4dUdRTk
	FusfK/Coyz7iqtkuwzGMhk1d8/PCe1ZyI0puuRoAsNNoxRq5x8Y2ZPX3sFTepbQE
	lNYZl8rGHs6GQSHG2qcda9DzvpnBVS/ZG9Y9ufzVGVWUZZkZsbMbAwFhdbBUHJ7A
	mIl4t9jA+Q71dEpWMt/HmRtyEH+E/x4EQwcaiHM+iPY+oFdw7ALdq9oIqlHtjkbU
	I3J2UW/M/oHnksJNmCUY4rKp5T6AAyV0l3N+4h3jqTXcu8Eps1Af12gsW21yb8cV
	v8zY38WQxFZJ/t0opl2Q0rnb2d9FLExdVUTveUT5d/01X1Baw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796424336; x=1796510736; bh=9Pe0GffSsSptuf4xFOpihJU9r0tqHjlji5Q
	+4YN53GM=; b=ehrBD44iG9iYYR/fC1exbLjmOvS6rQYAG2fiOb9m53kk7Q9ECjq
	o1tdQun7XK/k9Nk+bR1gBqkKNOTO9mdCFn5i+0J6Q5gIcFHM0knGelIaqOjawuzI
	fuTgJMlfEMCmRyBZzhMcw8liAcDn7RM2RwIYH1dbmqRS7Xq7Dt7O/3o2tUV7h5wN
	SmQkizMiAFK2ltYowB2EPzBNPn812A5Po7jGSWgqH+BHDXko9z7CD9Ikr9P74bK+
	1961l+A5HhYo8xdJ66t+NW5WPAyorNygvPjCVO2a2d9gRVw7SBaqdYnSrd4wgayI
	vRyfG920PGXaULRRqSaqdxMv37tqIEonIRA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=foobox.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796424336; d=foobox.net;
	mf=PGlob3IubWF0dXNoY2hha0Bmb29ib3gubmV0Pg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:pnp3pw0Sld86hiJ9Z1iuQcNYEhLQ0LFC0I65ruSIvb4VkCp
	LziQHcdPWNYTLHXpNMKzLqxcPmx+w/MdDePpEUeUBuN2PdEQeEdXlyTgZIXWiKJG
	INoRv7rWDlA+cNuT3HKGgMzCZy5rOAw7AFp7L09I/GSWTVOT2HVGWg41hmBYaE1O
	uv/WiHI3lnoOi7zxN3J2QzyUBWbKK6rc5HjO0a3y/kX0np1+ZP8NhbY8wtyIe3rf
	p2DmxXvCOV+OMzJWuB8Lm8uiyFGI9evAnkR6xH6GEp5ersz694A44jaS96sENlKy
	WNez7eFCw9K2eERQzqhTwZqOXNpl+uAk2/JGAQw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ap3QdOk4RCAcVf4W7MixzwUxWEb9HwpALy/fDOEuSJA=:biZdJfzO1dqFv5l1ckuuR6CDO3GWMHPyo1kkARnXlrM=;
X-ME-Sender: <xms:j0ITa1-luSz65r_ctWT_s-81Bh_2C8dY4Q_Vc3SS04aiDWhuKFQDAQ>
    <xme:j0ITa_s6NYTdL0UPOazkh6VPOKpELJm2EMA_N195-5qpcNsoUXVW6E6R_WDF8epR6
    x86ClNnYhOnuVFscyrxGFlXR4w3j87snR6bF-WYVoUVl0tu4mON46KZqg>
X-ME-Received: <xmr:j0ITa90HzLrND20s7x5yJJgbWOTcCyT76ApznLlVa-hVbxSdbbIqdCQVAg-Lzkq0X-7V9LewdYabU1y7baPP-uBM3eIW4pkmqivWFh6jKjKHnA>
X-ME-Proxy-Cause: dmFkZTG3gHBwF/1HfeOb1sRvKAVvpshOwF7i7lq16WuUwp8A9lhm6GDA23tWjs49pwrBuL
    hIwuoTx0YMBemF0KMo/NIcDumnlXOl2ZEFcOkIBvDSMp9dDNnKA5vwjcyu6nyAWFrYP2eY
    bG5OGyrI0a99rhq2mVXUWBJe2W57/ZzrF4ua1alJ+RYBK42V+z8LWY83u/+LpjbBi5JDH7
    pxqHaF7DArjGmLpEGMb+IixjS/SJ0zliNVyG0TmHbF/nw+Qj8Z+/T+yOBE6r17HGQXaWKa
    giqiCZASVTnoTkrmjqOI9EjG5Irtlz/Na+Ghiz9zN5byiRqMu4s2CmkGMm8/U8QyGLzgkH
    lPXb1ZqGdY9lBikEQXu1HsJ0rfk2wHZMNhemDumVQ0xpO1lY+t6oPCg4B4xq1r9A24HR6P
    /EqkyXy6dcrKyfuJXSZtBtlRqAIldWuTfsAqC3J0btuViBltEQGvDRrBVMS0V/WlSYT0Uz
    fuDrs/ED32pn9lV9uPSmcMtRejQ+n6ey4L721MHDT0hmtYGt2061ubEcEi6QXM5/it3DPx
    kVbOV3iEIb39Ju3ZogY3+uR/U2CWhS1PFQLL65XKZcpw3cvKe9GhEutuU6CdHCq0+UpLoi
    10AuJIxmrelMhopTcFFxUmsJ18gICkdxEXSUjWI4Fh6YtSX5AI6iG5SMV6fA
X-ME-Proxy: <xmx:j0ITa8T3HYDpE_X1aSngJ5hnLlyUivh_TQXFGM_yktFpmaVA48jjRg>
    <xmx:j0ITa5dYh2MXGaFiH6ZmJYTRva4lZ1W6XIUVViXZeXR6tMxPpbs2xw>
    <xmx:j0ITa1fo5Pnh4jfAkXQSyPsC298zn1xPkZpwnHlpsruWpk5eb49dkw>
    <xmx:j0ITa71at6i_OYbkBW1Y85E97eOT2n5WwoFvTLcIVJ0m__q2Za5Z6g>
    <xmx:kEITa2N0V--9Eut2rSMecp0GcQuT6PbvWxSFLakY7IX-FJtcrKImBCVB>
Feedback-ID: i7f494978:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 17:45:33 -0500 (EST)
From: Ihor Matushchak <ihor.matushchak@foobox.net>
To: laurent.pinchart@ideasonboard.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Ihor Matushchak <ihor.matushchak@foobox.net>
Subject: [PATCH] media: nxp: imx8-isi: avoid duplicate media device on rebind
Date: Fri,  4 Dec 2026 23:45:02 +0100
Message-ID: <20261204224502.16170-1-ihor.matushchak@foobox.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_144540_791101_D993CBB5 
X-CRM114-Status: UNSURE (   9.44  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The async notifier completes every time when a remote subdev is unbound and
bound back. Skip media device registration if it's already registered to
avoid creating an additional /dev/media* node on each rebind.

Signed-off-by: Ihor Matushchak <ihor.matushchak@foobox.net>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
index 2005584a1215..7c22413b1be7 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-core.c
@@ -90,6 +90,9 @@ static int mxc_isi_async_notifier_complete(struct v4l2_async_notifier *notifier)
 		return ret;
 	}
 
+	if (media_devnode_is_registered(isi->media_dev.devnode))
+		return 0;
+
 	return media_device_register(&isi->media_dev);
 }
 
-- 
2.53.0


