Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE11606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IO4U7i/F;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GhxtPjne
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TZDSSlfHG/Be4jvs2h67Nqf4iP/Axy9uU5yEuslPMmE=; b=IO4U7i/Fd+XMGo
	uxJRUc67g0l3mwmv70vTlu+TD3Uy3P4HWZlQo+oFDWSnKA26gdHHnjK1K+zHcXNQXjnBiqRf8K77P
	++2K/l20nFQlspLNdDp788TH5r/cZEK6U7q1AD1x0c3BaTDUfBcsa5Rilp/j0b98NE5g2lbHFGgQU
	0ZnliZXKU+BdfLwltXAn7SwUKZe3gJoypGZSrjGnwz+7DdzvdVfyS383qpLy9tfYWbirPSODRcX9/
	Lm8vg4YV/iEWiCgBHy2vQaHfNMq/dpaTigjsLzRn6qa4JWiTO80w6EbrtgMUUfJbFZm7T3YPwvRbp
	qhbLNgyXFL53sI2oKvnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc13O-00000000rbu-0sQk;
	Fri, 11 Dec 2026 13:52:54 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc13C-00000000rQ7-1y1s;
	Fri, 11 Dec 2026 13:52:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997160;
	bh=180VwuKkT5BOHTUXDLXB/DdYHlprNzOvkB1tzpMgnBg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GhxtPjneDw24LFDAa9p0U7j5GrSCf2v9noCpQQUavkxQ+nE+zr7wRhoGhNbEGARlT
	 QLZ+Agyzgcsy+cNE4SaLJSAZRK8hjAsRANpNLOruekYnE0zi9Nghm719brZ+NdxTMs
	 QPO4F4u29BgYBDzZ15osqgQPrX1mlZfDSur7tpRucwWhihC4CyqRnMOeO/2LZB3dvh
	 t0VxYXtzozAURS6Eo6pxmKg/hr+r3IITzYbmY+fGtaCRxfZZf1PT3sgIcnQ43UiSgp
	 g6sYxVGspExag/Tlzd71MvMN04dtdQNU3vVlmCfiY4oa2gNRmFEpyhpO6EtaTbINCX
	 /pnX5z1Q8Darw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0A47817E013F;
	Fri, 11 Dec 2026 14:52:37 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 08:52:24 -0500
Subject: [PATCH v6 4/8] media: Add missing types to v4l2_ctrl_ptr
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-v4l2-add-ftrace-v6-4-6204ba8e0db8@collabora.com>
References: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
In-Reply-To: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055242_889788_E2187567 
X-CRM114-Status: UNSURE (   8.71  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The v4l2_ctrl_ptr union contains pointers for all control types, but
v4l2_ctrl_hevc_decode_params, v4l2_ctrl_hevc_scaling_matrix,
v4l2_ctrl_hevc_ext_sps_st_rps and v4l2_ctrl_hevc_ext_sps_lt_rps are
missing.

Add them.

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 include/media/v4l2-ctrls.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
index cec9217d97ac..54c60ecac753 100644
--- a/include/media/v4l2-ctrls.h
+++ b/include/media/v4l2-ctrls.h
@@ -49,6 +49,10 @@ struct video_device;
  * @p_hevc_sps:			Pointer to an HEVC sequence parameter set structure.
  * @p_hevc_pps:			Pointer to an HEVC picture parameter set structure.
  * @p_hevc_slice_params:	Pointer to an HEVC slice parameters structure.
+ * @p_hevc_decode_params:	Pointer to an HEVC decode parameters structure.
+ * @p_hevc_scaling_matrix:	Pointer to an HEVC scaling matrix structure.
+ * @p_hevc_ext_sps_st_rps:	Pointer to an HEVC short term RPS parameters structure.
+ * @p_hevc_ext_sps_lt_rps:	Pointer to an HEVC long term RPS parameters structure.
  * @p_hdr10_cll:		Pointer to an HDR10 Content Light Level structure.
  * @p_hdr10_mastering:		Pointer to an HDR10 Mastering Display structure.
  * @p_area:			Pointer to an area.
@@ -81,6 +85,10 @@ union v4l2_ctrl_ptr {
 	struct v4l2_ctrl_hevc_sps *p_hevc_sps;
 	struct v4l2_ctrl_hevc_pps *p_hevc_pps;
 	struct v4l2_ctrl_hevc_slice_params *p_hevc_slice_params;
+	struct v4l2_ctrl_hevc_decode_params *p_hevc_decode_params;
+	struct v4l2_ctrl_hevc_scaling_matrix *p_hevc_scaling_matrix;
+	struct v4l2_ctrl_hevc_ext_sps_st_rps *p_hevc_ext_sps_st_rps;
+	struct v4l2_ctrl_hevc_ext_sps_lt_rps *p_hevc_ext_sps_lt_rps;
 	struct v4l2_ctrl_vp9_compressed_hdr *p_vp9_compressed_hdr_probs;
 	struct v4l2_ctrl_vp9_frame *p_vp9_frame;
 	struct v4l2_ctrl_hdr10_cll_info *p_hdr10_cll;

-- 
2.56.1


