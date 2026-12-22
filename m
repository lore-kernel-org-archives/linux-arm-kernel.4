Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88793606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lsUKazcz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=emfend.at header.i=@emfend.at header.a=rsa-sha256 header.s=mail header.b=hJQeM+vc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b91oQvVb5Bbl9EAhTqbWZrzA5ipZxAHfLGx9nys5YBI=; b=lsUKazczIUo7P9
	7OcNbo25XmRHDK+bXvoMC050YrZAvWMKUSz5jv3FtYwcrd/XNCaiWK7L76ZjwgNu1jT52Mo+JDDyh
	PjCDVJlr7zDAmmKlZLNz0lRH1gxhOabZoH4s+wJvLS2AfTHIrr4i+JX8pow/DoEw6juFLM9TGbJ1E
	7HyYuFTyae9hjPb78RDAweCieX77eAyNvr+f1s88abYrggeVlRDSTFUs/WIo/BbVhF7P5JSECUCVy
	gz5VMAZ2K/BMjjXq9MMJsYpen/XjQ4P0q/hhXne5SHFs0lywL/cjcAaWI8hzxtoTa4jqD8bqGl8gE
	6UnDbA7sp4NH1Sz9L5LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1P5-0000000AtpV-42ui;
	Tue, 22 Dec 2026 15:03:51 +0000
Received: from lx20.hoststar.hosting ([168.119.41.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Oj-0000000AtfL-3OiT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:03:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=emfend.at;
	 s=mail; h=Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=b91oQvVb5Bbl9EAhTqbWZrzA5ipZxAHfLGx9nys5YBI=; b=hJQeM+vcoLbacAB8/4qSLkq+gj
	ZwRJoGAoEWyh02DXX65ZakydbcvXZa0QOwl5h+Y0GqrqrXYfWW7W/ckZo5ss2vk1pfgAYbvBcpDcv
	47/jHL6937d9plyggLU3sxUJnVIdqC70b0mjOgjVms0yjY8fVW0RZdCIyzd/Q/FwUiVQ=;
Received: from 194-208-226-106.tele.net ([194.208.226.106]:56834 helo=[127.0.1.1])
	by lx20.hoststar.hosting with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <matthias.fend@emfend.at>)
	id 1xg1OX-0039st-64; Tue, 22 Dec 2026 16:03:17 +0100
From: Matthias Fend <matthias.fend@emfend.at>
Date: Tue, 22 Dec 2026 16:03:15 +0100
Subject: [PATCH 5/7] media: nxp: imx8-isi: m2m: fix chroma with vertical
 flip and odd heights
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-isi-fixes-v1-5-37dda656b8e9@emfend.at>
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
X-CRM114-CacheID: sfid-20261222_070330_107112_3DF2A9F8 
X-CRM114-Status: UNSURE (   7.46  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  With vertical flip, the channel starts each plane at its last
    line. For 4:2:0 chroma, the hardware seems to calculate that line from height
    / 2, rounded down. For odd heights, the chroma therefore sta [...] 
 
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

With vertical flip, the channel starts each plane at its last line. For
4:2:0 chroma, the hardware seems to calculate that line from height / 2,
rounded down. For odd heights, the chroma therefore starts one line too
high and overwrites the last luma line of NV12. For a height of 1, no
chroma is written at all.

Example with YUYV 4x3 to NV12 4x3:

  input (YUYV)             before        after
  10 a0 10 b0 10 a0 10 b0  12 12 12 12   12 12 12 12
  11 a1 11 b1 11 a1 11 b1  11 11 11 11   11 11 11 11
  12 a2 12 b2 12 a2 12 b2  a2 b2 a2 b2   10 10 10 10
                           a0 b0 a0 b0   a2 b2 a2 b2
                           00 00 00 00   a0 b0 a0 b0

Start the chroma planes one line lower for odd heights, and don't
enable vertical flip for a single line, where it has no effect.

This was found and tested on i.MX8MP.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Signed-off-by: Matthias Fend <matthias.fend@emfend.at>
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
index 6767e3a21c3d58282be393c578ca8efc75578733..04e0f9af434def921aacf848c3a2f11bcf23fcc8 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c
@@ -124,6 +124,9 @@ static void mxc_isi_m2m_device_run(void *priv)
 	struct mxc_isi_m2m *m2m = ctx->m2m;
 	struct vb2_v4l2_buffer *src_vbuf, *dst_vbuf;
 	struct mxc_isi_m2m_buffer *src_buf, *dst_buf;
+	const struct mxc_isi_m2m_ctx_queue_data *cap = &ctx->queues.cap;
+	dma_addr_t dst_addrs[ARRAY_SIZE(dst_buf->dma_addrs)];
+	bool vflip;
 
 	mxc_isi_channel_disable(m2m->pipe);
 
@@ -162,7 +165,8 @@ static void mxc_isi_m2m_device_run(void *priv)
 
 	mutex_lock(ctx->ctrls.handler.lock);
 	mxc_isi_channel_set_alpha(m2m->pipe, ctx->ctrls.alpha);
-	mxc_isi_channel_set_flip(m2m->pipe, ctx->ctrls.hflip, ctx->ctrls.vflip);
+	vflip = ctx->ctrls.vflip && cap->format.height > 1;
+	mxc_isi_channel_set_flip(m2m->pipe, ctx->ctrls.hflip, vflip);
 	mutex_unlock(ctx->ctrls.handler.lock);
 
 	src_vbuf = v4l2_m2m_next_src_buf(ctx->fh.m2m_ctx);
@@ -172,8 +176,16 @@ static void mxc_isi_m2m_device_run(void *priv)
 	dst_buf = to_isi_m2m_buffer(dst_vbuf);
 
 	mxc_isi_channel_set_inbuf(m2m->pipe, src_buf->dma_addrs[0]);
-	mxc_isi_channel_set_outbuf(m2m->pipe, dst_buf->dma_addrs, MXC_ISI_BUF1);
-	mxc_isi_channel_set_outbuf(m2m->pipe, dst_buf->dma_addrs, MXC_ISI_BUF2);
+
+	/* Workaround: vflip writes chroma a line too high for odd heights */
+	memcpy(dst_addrs, dst_buf->dma_addrs, sizeof(dst_addrs));
+	if (vflip && cap->info->vsub > 1 && cap->format.height & 1) {
+		for (unsigned int i = 1; i < cap->info->color_planes; i++)
+			dst_addrs[i] += cap->format.plane_fmt[0].bytesperline;
+	}
+
+	mxc_isi_channel_set_outbuf(m2m->pipe, dst_addrs, MXC_ISI_BUF1);
+	mxc_isi_channel_set_outbuf(m2m->pipe, dst_addrs, MXC_ISI_BUF2);
 
 	mxc_isi_channel_enable(m2m->pipe);
 

-- 
2.34.1


