Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CE3606A698
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t/Mnas1c;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oN2dWBnv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sedm3WTVeAi967UewygHGJ2/NJoZETxPw/fqQjYNX5U=; b=t/Mnas1c+NUFO68eGP0dUYkMUF
	HOUOKFfg0KS+XDxKJhnjU7TuQ4PAqJQSljdm96ciPiqDO262a2i3qJStlSN++AYCbvO2/9mpdXABY
	A+n65XVclkOlFVvgklsDghzO+4yRqiY37XEmTBtyFPda1rnO7vmKvA4JvzNg6gbk/NMRXInK4zGd8
	lqOOi1s+/omDxVWaKP+8oa4NLKTjFOlkEFcQWhanh4HKIrZ0Gj0he970mgPasHVpLrrWL1L2uBb+I
	7EcvrS8XzCyNQO2TD466eq2Lwpce4so6HIYer2mxvPKWiRlFno5iHw5XZA7cMjpO8TPOoDO4J8OCQ
	PTcD4O/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayWJ-00000009jO2-0aD7;
	Tue, 08 Dec 2026 16:58:27 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayWG-00000009jM8-2zxK;
	Tue, 08 Dec 2026 16:58:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796749100;
	bh=Y4jIyZ5fWrhNDj0PhwardFIz+wPRRXk2KGbqlQwkSok=;
	h=From:To:Cc:Subject:Date:From;
	b=oN2dWBnv8KI9qKQIMFAT1qiJFMvjn7BPhaffRbFLHaPEKT7PzVXw8t8AGAnlNoULp
	 S3dLLFKNHWLwLyS+5uPKWaMbV912n+NN+WJELIDLxTPDkDUsap9wS6DOD53zAxCAKH
	 3ibHoaBWm6pwBYh9R10wXH8GU+Nnl4y1H1yoNdQtIMU3BV77XTVU/0JCmrbDTbDAZZ
	 Wqz1G0S3179GPpkYz5QAQZb6Lu1VBTquj1We35mTAt7we0N+v6bs2yCaS8bgBEDPU5
	 ePafJunGyhZfLnUYqKiwlC9m2Zkg1Sj/TuwVmWaesIFhwKktGsM0BSYf/YmetmA4Yr
	 tsltKhX9kV3PA==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7015117E0BDC;
	Tue, 08 Dec 2026 17:58:20 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kernel@collaboar.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v1 0/4] verisilicon: G1 rework coding style
Date: Tue,  8 Dec 2026 17:58:06 +0100
Message-ID: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085824_917792_7025D1CD 
X-CRM114-Status: UNSURE (   9.20  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The codecs implemented for G1 hardware do not use the `hantro_reg`
structure to describe registers bitflieds, unlike the codecs
developed later for G2.
The series changes how hardware bitfields are described to unify
the coding style across the Verisilicon driver.
It also introduces a new way of programming the hardware: all values
are first written to memory and then copied to the hardware in a
single operation.
This new approach will be used in the next generation of hardware
to improve performance.

This series depends on:
- Simplify mv and rfc buffer allocation
  https://patchwork.linuxtv.org/project/linux-media/list/?series=35887

Regards,
Benjamin

Benjamin Gaignard (4):
  media: verisilicon: g1: rework VP8 codec
  media: verisilicon: g1: rework h264 codec
  media: verisilicon: g1: rework mpeg2 codec
  media: verisilicon: g1: rework post-processor

 drivers/media/platform/verisilicon/hantro.h   |  38 +
 .../media/platform/verisilicon/hantro_drv.c   |   6 +
 .../media/platform/verisilicon/hantro_g1.c    |  76 ++
 .../platform/verisilicon/hantro_g1_h264_dec.c | 294 ++++---
 .../verisilicon/hantro_g1_mpeg2_dec.c         | 204 ++---
 .../platform/verisilicon/hantro_g1_regs.h     | 777 ++++++++++--------
 .../platform/verisilicon/hantro_g1_vp8_dec.c  | 406 ++++-----
 .../platform/verisilicon/hantro_postproc.c    |  96 ---
 .../media/platform/verisilicon/imx8m_vpu_hw.c |   1 +
 9 files changed, 962 insertions(+), 936 deletions(-)

-- 
2.53.0


