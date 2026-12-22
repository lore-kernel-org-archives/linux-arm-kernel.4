Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F4E606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Hi8lmqW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=ZcQ2aPXc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UuDbaW9BXRQFbb96b1EKZErxF7lcyra6BeQjVPOSWSI=; b=1Hi8lmqWpQNjag
	eeN3I/WJzT0dImiiOC/Rwx/oOoPG8wBR9CeACiriKu8uMLeMNG9IL2iBRBRKiTmBq4uux5JgYyEFz
	b4guTD0D2qZc8DZG6TlMM24PDaB2hbf3Fex3G3ZJfCkSuZ4+QRnEGMfiCyM27JadRZu4NnvBQ31XA
	5PJT30Pt2SpRFG2409nEIkkEZxxOGryBWSVQT0F+9ro2hackhbBEIlw77+ZZSz0/DgkLWN8hqXasM
	gePXRIIK1aYfCf6XdYRMvsarEgAiOc0biZ92e8PK3vHhcdIdzbhtZxnwYydt89iM2roounxV41bgs
	wBCZ8yaLRODXkxc5NBFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1P5-0000000Atp0-2s42;
	Tue, 22 Dec 2026 15:03:51 +0000
Received: from lx20.hoststar.hosting ([168.119.41.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Oj-0000000Atf7-346q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:03:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=UuDbaW9BXRQFbb96b1EKZErxF7lcyra6BeQjVPOSWSI=; b=ZcQ2aPXcFhb7yWqJILNL3y2Swt
	7wa1BzJ2jf7U61dLq+GeE/0/hku0vjUSaYWfeZjGY/1KcV9+yggYheJV7Jj5vYmpAkgF3WWPoiyXS
	mBexJwyi8cO+URzVL9elMqCWOUdmPxvmwKUtRm0C338E0vKqKy/UFsUFDZt8HLvqMhXM=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OZ-0039st-1g; Tue, 22 Dec 2026 16:03:19 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:17 +0100
Subject: [PATCH 7/7] media: nxp: imx8-isi: m2m: honor data_offset of source
 buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-isi-fixes-v1-7-37dda656b8e9@emfend.at>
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
X-CRM114-CacheID: sfid-20261222_070330_097850_B426F15F 
X-CRM114-Status: UNSURE (   7.16  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The driver ignores the data_offset of source buffers, so the
    channel always reads the frame from the start of the buffer. Add data_offset
    to the read address. As it is part of the payload, include it in the buffer
    size check and in the payload. 
 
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

The driver ignores the data_offset of source buffers, so the channel
always reads the frame from the start of the buffer.

Add data_offset to the read address. As it is part of the payload,
include it in the buffer size check and in the payload.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c   | 3 ++-
 drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 6886ffeea71c6166fbf0d2b608291ba8d7a4918d..29c727e4fe8d94421ab5d840900d41ec24d3fe73 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -175,7 +175,8 @@ static void mxc_isi_m2m_device_run(void *priv)
 	src_buf = to_isi_m2m_buffer(src_vbuf);
 	dst_buf = to_isi_m2m_buffer(dst_vbuf);
 
-	mxc_isi_channel_set_inbuf(m2m->pipe, src_buf->dma_addrs[0]);
+	mxc_isi_channel_set_inbuf(m2m->pipe, src_buf->dma_addrs[0] +
+				  src_vbuf->vb2_buf.planes[0].data_offset);
 
 	/* Workaround: vflip writes chroma a line too high for odd heights */
 	memcpy(dst_addrs, dst_buf->dma_addrs, sizeof(dst_addrs));
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index 78385ab50e16feff4be399fbb7b35a6c598e7cb6..685a94dcd301a4acbe2ebb985d526223a33a0169 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -977,6 +977,8 @@ int mxc_isi_video_buffer_prepare(struct mxc_isi_dev *isi, struct vb2_buffer *vb2
 	for (i = 0; i < info->mem_planes; i++) {
 		unsigned long size = pix->plane_fmt[i].sizeimage;
 
+		size += vb2->planes[i].data_offset;
+
 		if (vb2_plane_size(vb2, i) < size) {
 			dev_err(isi->dev, "User buffer too small (%ld < %ld)\n",
 				vb2_plane_size(vb2, i), size);

-- 
2.34.1


