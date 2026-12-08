Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075A1606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZBg75jW0;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=npU0eT9r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ggGitxfsuxmC65LQ0/P7B3NM2rOQ/87QyIHEC8tQ4Eg=; b=ZBg75jW01acihVyuQ4/zZi+89d
	gkwAGwMyJPFNrzCYoZALw/jfSHGXH6SBwjLNjqmDALFMMS3Kp4duS0d/R9N6ApC+lt058FZyQM5v3
	04vZVJ82TQjsla0PHCgtJCwwyhU32JrC/vPula6BOEULkwVWSuVNu88yEfb1PbqrnaSZet3efHsKa
	8BqlWzbSlzVNs+/i+MGhf1Bva0Dh2A4cA0YYwia5IGAjTKQBsbRHKtC3/eGEeDY7iI+pjmNBtTezp
	IVGlOYEpR0zhqSPXgQIwBu+w8K/dJNKox1+88G+ResGYDcSkycTDkYZdldhgpfbJVapXqfNFSXe9f
	ezDKDfLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajpM-00000007u87-2Cj9;
	Tue, 08 Dec 2026 01:17:08 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajpI-00000007u7Q-3lGK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 01:17:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=gg
	GitxfsuxmC65LQ0/P7B3NM2rOQ/87QyIHEC8tQ4Eg=; b=npU0eT9rtRcgGNZ6n+
	UTgl/ML7HM9eYGLCxRWkYH8bXacqVTKN4CZQ87EcJOptA4PS2eEkfLilRLQsI+b2
	DdirvyXSWDbR5FoEeRzZqCZRPd1ia40F43PPmptUVau5n1CIdYijEu4muMO6Um+i
	GBI+EaUVEFf9NHy48wDwYm9MA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wB3O8uFWhdrNPeEMw--.46178S2;
	Tue, 08 Dec 2026 09:16:54 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] media: s5p-jpeg: reject zero-sized compose rectangle
Date: Tue,  8 Dec 2026 09:16:52 +0800
Message-ID: <20261208011652.353-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wB3O8uFWhdrNPeEMw--.46178S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF15uFWxXryUJF15Ary7Wrg_yoW8GrW5pa
	yfCr9rAFWDGr4kXw1UW343uFW5Wr98JrW0gF47u348t3y5WwnrAw1j9as8JF1DXr1vkFyF
	vay0vry3CFWjvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piLZ27UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gZYlmsXWoY5GwAA3k
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_171705_393001_DF70F0F6 
X-CRM114-Status: UNSURE (   8.89  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

s5p_jpeg_s_selection() passes the userspace-supplied V4L2_SEL_TGT_COMPOSE
rectangle straight to exynos3250_jpeg_try_downscale(), which immediately
does

	w_ratio = ctx->out_q.w / r->width;
	h_ratio = ctx->out_q.h / r->height;

A VIDIOC_S_SELECTION with a zero width or height therefore divides by
zero in the kernel.  Nothing validates the rectangle before the divide.

Reject a zero-sized rectangle up front.

Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Return -ERANGE instead of -EINVAL for an out-of-range rectangle, as
   suggested by Andrzej Pietrasiewicz.

 drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index 7670cc7..2e8e13a 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -1703,6 +1703,9 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
 {
 	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
 
+	if (!r->width || !r->height)
+		return -ERANGE;
+
 	w_ratio = ctx->out_q.w / r->width;
 	h_ratio = ctx->out_q.h / r->height;
 
-- 
2.53.0


