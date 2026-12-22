Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D182606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t+xFvPmo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=MkNt6OnG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/JxEexrL0vzpV+5BRr7BClTs9GP5CHLC6rm/aofWdQ=; b=t+xFvPmotphY4M
	r2mFbAOEzGEqRBF4baBhnVstlQ/VLJIAzXNbPhjZbg9vxHg4VJjMcX+CRXcqnNEhqEU4dJqw98EJs
	lHwtfQnv0llUNVpLkilF6cTSIUzjZQXuWkm9+fD1/8HOCiNez6NN9bMMf0cs9oAHe7fTKAq8n8O/q
	sITfOZ9N8ZozGAejrkZGrb6tAA/uV4OMs+RiJhH6tUHfXjl3Q3z/8uD42/YvrS99P2Jni8xxn0Hfw
	6qrwh93M0lYL7Xk+hHfbWuwFJELGgnlUxXh3nWzcwhNNYay7Q1Igc3jfSkgksiV4+RQL2GtI3AH1n
	EkOg2dXVWuuxj6fnmpKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Om-0000000AthS-0vSk;
	Tue, 22 Dec 2026 15:03:32 +0000
Received: from lx20.hoststar.hosting ([168.119.41.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Oj-0000000Atf8-3cxc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:03:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=r/JxEexrL0vzpV+5BRr7BClTs9GP5CHLC6rm/aofWdQ=; b=MkNt6OnGXqa9SShG9tTKnLBqpp
	Q7S8L1EvBngdzqhXKTL4vyMyxM1IrdXu+IPUFzdcyzSlAtEKgTvCMQfFtSRl3u9oNJdn0QvyCAGou
	qxoYZLjZ8ZsZ20kOq6MlVKD0vyc+YMrwcK3qDU62Pgu4fc1ZP1GjTbO5Glpewb/4ESAU=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OY-0039st-4e; Tue, 22 Dec 2026 16:03:18 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:16 +0100
Subject: [PATCH 6/7] media: nxp: imx8-isi: m2m: reject horizontal flip with
 odd widths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-isi-fixes-v1-6-37dda656b8e9@emfend.at>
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
X-CRM114-CacheID: sfid-20261222_070330_090870_B542557A 
X-CRM114-Status: UNSURE (   6.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  With horizontal flip and an odd width, the channel doesn't
    write horizontally subsampled chroma correctly. In tests, chroma samples
   were lost and the remaining ones shifted by one sample, depending on [...]
    
 
 Content analysis details:   (-2.1 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [168.119.41.54 listed in list.dnswl.org]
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

With horizontal flip and an odd width, the channel doesn't write
horizontally subsampled chroma correctly. In tests, chroma samples were
lost and the remaining ones shifted by one sample, depending on the
format also with a garbage sample at the start. As samples are lost,
this can't be corrected by adjusting the buffer addresses.

Example with YUYV 5x1 to YUYV 5x1:

  input     10 a0 11 b0 12 a1 13 b1 14 a2 00 b2
  expected  14 a2 13 b2 12 a1 11 b1 10 a0 00 b0
  before    14 b2 13 a1 12 b1 11 a0 10 b0 00 00

Reject horizontal flip in this case when starting streaming, and when
the control is set while the capture format can't change anymore.

This was found and tested on i.MX8MP.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 04e0f9af434def921aacf848c3a2f11bcf23fcc8..6886ffeea71c6166fbf0d2b608291ba8d7a4918d 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -247,6 +247,12 @@ static void mxc_isi_m2m_vb2_buffer_queue(struct vb2_buffer *vb2)
 	v4l2_m2m_buf_queue(ctx->fh.m2m_ctx, vbuf);
 }
 
+static bool
+mxc_isi_m2m_hflip_supported(const struct mxc_isi_m2m_ctx_queue_data *cap)
+{
+	return cap->info->hsub < 2 || !(cap->format.width & 1);
+}
+
 static int mxc_isi_m2m_vb2_prepare_streaming(struct vb2_queue *q)
 {
 	struct mxc_isi_m2m_ctx *ctx = vb2_get_drv_priv(q);
@@ -258,6 +264,15 @@ static int mxc_isi_m2m_vb2_prepare_streaming(struct vb2_queue *q)
 	bool bypass;
 	int ret;
 
+	if (!mxc_isi_m2m_hflip_supported(&ctx->queues.cap) &&
+	    v4l2_ctrl_g_ctrl(v4l2_ctrl_find(&ctx->ctrls.handler,
+					    V4L2_CID_HFLIP))) {
+		dev_dbg(m2m->isi->dev,
+			"horizontal flip requires an even width for %p4cc\n",
+			&cap_pix->pixelformat);
+		return -EINVAL;
+	}
+
 	guard(mutex)(&m2m->lock);
 
 	bypass = cap_pix->width == out_pix->width &&
@@ -442,6 +457,10 @@ static int mxc_isi_m2m_ctx_s_ctrl(struct v4l2_ctrl *ctrl)
 
 	switch (ctrl->id) {
 	case V4L2_CID_HFLIP:
+		if (ctrl->val && !mxc_isi_m2m_hflip_supported(&ctx->queues.cap) &&
+		    vb2_is_busy(v4l2_m2m_get_dst_vq(ctx->fh.m2m_ctx)))
+			return -EINVAL;
+
 		ctx->ctrls.hflip = ctrl->val;
 		break;
 

-- 
2.34.1


