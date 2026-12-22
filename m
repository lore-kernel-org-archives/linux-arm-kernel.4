Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B507606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OgX7/9GT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=URZwGJCc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7cchbfmZCgijdNnyEqQutqkfP3rlHq7imctIPvphdPI=; b=OgX7/9GTV5PmBg
	CdPWBrJfU9nFfBznKc108he2Qz6aOuIjHN441rEM7aMkVUtewBGsLXERR37DTzPx1kbOxCC9s3g+s
	49Yr+Y6fwLQPUMmX5t09jMdJUstXZAUd8qjN0tm9g674yYxSKQfdM/jTjtkAxNXUMT0/RHmEmy48P
	WzhSYtkFHMywgI3ReBKr4Ha3si6WCcNpgBTagewNRli9M+SYXq9vehQEGupLIYYBUqtIxyj9PI3HP
	kz1YgVe7h3J0WGRR2jg+4CgL2smlcxyKPxsfzlrahkBhMGl0J7j8o9ax/AurfpbnPjAB2kKMnSxZ0
	AOhv7xmEDBqNBsMmqf7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1P5-0000000Atok-2Vns;
	Tue, 22 Dec 2026 15:03:51 +0000
Received: from lx20.hoststar.hosting ([168.119.41.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Oj-0000000AtfB-3QrX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:03:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=7cchbfmZCgijdNnyEqQutqkfP3rlHq7imctIPvphdPI=; b=URZwGJCcAmQWxOA2vFi2VZgp9O
	dCQ731MokS09bHztl24I2UX3HAt1ta43s2p7bQPhucXUHkiCluKG5A6U+QGJoBwhVq2j0AOxHIMjU
	e5ucjXzWe3suSZd3ff6GYsr3xIT41yigcXq99aGdSRfzHWRCsA9uYi9rNCG16VkitCYg=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OV-0039st-AJ; Tue, 22 Dec 2026 16:03:15 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:13 +0100
Subject: [PATCH 3/7] media: nxp: imx8-isi: fix pitch for odd widths with
 chroma subsampling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-isi-fixes-v1-3-37dda656b8e9@emfend.at>
References: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
In-Reply-To: <20261222-imx8-isi-fixes-v1-0-37dda656b8e9@emfend.at>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>, 
 Dong Aisheng <aisheng.dong@nxp.com>, 
 Stefan Riedmueller <s.riedmueller@phytec.de>, 
 Guoniu Zhou <guoniu.zhou@nxp.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christian Hemp <c.hemp@phytec.de>, Matthias Fend <matthias.fend@emfend.at>
X-Mailer: b4 0.14.2
X-Spam-Score: -1.0
X-Spam-Bar: -
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_070330_093590_9F384B30 
X-CRM114-Status: GOOD (  10.80  )
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  For formats with horizontal chroma subsampling, the minimum
    pitch is calculated as width * depth / 8, which is too small for an odd width:
    - For NV12 and NV16, the hardware writes DIV_ROUND_UP(width, 2) chroma samples
    of two bytes each, one byte more than the pitch. Each chroma line overlaps
    the start of the next one, and the last one is [...] 
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [168.119.41.54 listed in list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 DMARC_MISSING          Missing DMARC policy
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For formats with horizontal chroma subsampling, the minimum pitch is
calculated as width * depth / 8, which is too small for an odd width:

- For NV12 and NV16, the hardware writes DIV_ROUND_UP(width, 2) chroma
  samples of two bytes each, one byte more than the pitch. Each chroma
  line overlaps the start of the next one, and the last one is written
  one byte past the end of the buffer.
- For YUYV, the last pixel needs a whole 4-byte pixel pair, two bytes
  more than the pitch. When reading YUYV, the last pixel of each line
  takes its chroma from the next line, and the last line is read past
  the end of the buffer.

When writing YUYV, the hardware writes only width * 2 bytes per line,
so the V sample of the last pixel is left unwritten for an odd width.
The correct pitch doesn't change that.

Align the width to the horizontal subsampling factor when calculating
the minimum pitch, and set the missing subsampling factor for YUYV.

This was found and tested on i.MX8MP.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index 823246e554c8148a8e658c71b9a26688afce0c48..78385ab50e16feff4be399fbb7b35a6c598e7cb6 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -46,6 +46,7 @@ static const struct mxc_isi_format_info mxc_isi_formats[] = {
 		.mem_planes	= 1,
 		.color_planes	= 1,
 		.depth		= { 16 },
+		.hsub		= 2,
 		.encoding	= MXC_ISI_ENC_YUV,
 	}, {
 		.mbus_code	= MEDIA_BUS_FMT_YUV8_1X24,
@@ -552,12 +553,15 @@ mxc_isi_format_try(struct mxc_isi_pipe *pipe, struct v4l2_pix_format_mplane *pix
 		unsigned int bpl;
 
 		/* The pitch must be identical for all planes. */
-		if (i == 0)
+		if (i == 0) {
+			unsigned int hsub = max_t(unsigned int, fmt->hsub, 1);
+
 			bpl = clamp(plane->bytesperline,
-				    pix->width * fmt->depth[0] / 8,
+				    ALIGN(pix->width, hsub) * fmt->depth[0] / 8,
 				    65535U);
-		else
+		} else {
 			bpl = pix->plane_fmt[0].bytesperline;
+		}
 
 		plane->bytesperline = bpl;
 

-- 
2.34.1


