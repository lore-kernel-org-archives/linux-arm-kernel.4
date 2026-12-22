Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C4B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UhNNEfSD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zhfdJy9+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=; b=UhNNEfSDW5Qnxm1Gk0L2y/cI8O
	CudGAOl9e+fNRhCMgVJQxD/QohG8KZVzgHE8TE7cyy/cqBlEdZAXsbnHTTlix0xW4MRxjQgJRNGso
	RhBNdcWSYgxQFrlAFl2f3UM7Tpwl7rElDX4x58MMeQJiPcfgGdWHpzecybQAq1AuL4C3vAaoZWEV4
	SKgLZT7Q17UpzlM9yEDzG7nFWayWOk+ZOj8DCbowTf3RllqrnOBr/2EtEJ154MfBfTtQA5gZwGvZe
	yCCByguCaf7AsYtK/8HdT1carauYti3axSR2NB9HtLD5k3IdnlUzCt75E5r6t740IStmN+JWTqL4w
	onJeZoJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz9n-0000000Afth-21wC;
	Tue, 22 Dec 2026 12:39:55 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz9k-0000000AftB-29jp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:39:53 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso681496f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943190; x=1798547990; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
        b=zhfdJy9+8HV9oLSi8oeFJGKuWUx8nKgetr5uxq4WiP2+aQPF1DFdOR9sY07V8nP775
         97HhqtesLJBxPv/Z1gkAIfQE2CZ04Uy+mkXnvL/mzAOUBQTODW5e1sKVVHh8T4jmN4An
         d+ydkrpCzxzGNG3gXPouC+bi1LT87Wqf5gRUnfjo/AYfT3KfBAkRU8eQoWhhAmrIUa8a
         RkOBH6xT0QfQvm01nhoLUc4k/RnhL4PEsitHYJERocuPX5NN4PVf5WQkBHnMjmx4St+a
         Rcv2Cgv6MgnMfT42RJTx1+sxsGIjZbxhjt6vQUpnqqSRWn7/4LcoEYfgo9qFVdW8GSbK
         ltlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943190; x=1798547990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HHbIjZ0FkPQ8PfrxNJkWEM4Q9ZbxXm7yACOe5yUCC8=;
        b=RRr88/571V2I9d447QtntrkYSfDjwAAQhb6zVfc7B2Qwnm8EtK5HWeevMPFwoc55gH
         GYiTMdQ/yBEkEYxVRYw7XIvTPYkcfKSWCi1RLs1hrCNQYOYHzSMIP2V8Bc+Hmn/TiapT
         aRuKRRweWz2qDwZoFYEwt9SxBpeS3V9cc/ZKN44sCU5XhNB2b987J+hexNXs7IM5lcRO
         1Tmx8354jjC5VOVjPLNLtDPZ/ERtPPSnlU3fWUj//FrWLKSQSxTxVxenf8wXYB4xDqxY
         iY04xcjm895iBhmZ4McBD+X6xpYf+8j0GSiYjPsf3EPaMEAqqM5I/QbotelKYYcNdwGH
         0xkQ==
X-Forwarded-Encrypted: i=1; AL+hErEbDnKF0sErt9vBeDjZWIUS7vrXMHUEcByVh/Xz1bCEvTLTtUJyvjUKW9orcTl4LvY9P/xuNqxr3HTi+RR4MMQF@lists.infradead.org
X-Gm-Message-State: AB4q+uER3E7SeRQPDP0QPJJbvRW4C54/cdC8NLcHWLsehozDWGjlsjks
	5tNrLubrjxgbk584HolCxtH0eOmJfMq6TNEnEPlABrHq0PSlMSiUO9V2
X-Gm-Gg: AZFdTZdf8Csf2xCUPxmhfxk5i4y5pluziszIH7sthOkkwypOktzAryKQBErdF5L2P4Z
	YaZUyhAPee8N9tUPYx8aL6yF8uhuKdLAKBixVEfpmHhI8xq4MUS/Y3s9E9awKwS73marP6oiuKZ
	UXMwTC0L17gNlRHPLV+h/7T/aXvVa2HBxVLy3oC5h3nUOx98cRUuQTKDGz/BIIqGDWLeBuzXswT
	SdjWjh7dr43Y2yjmz5vGLbZkuqWGionoCC8toW6B9rfJEArhToP2xdKyoqcfsy7UC6xV0DzvPzA
	ML2Fwd5iR/SrF7pAvptrhzkVzzt4hZzdaPfMTNJnfFklBR2rICFdjgAoiquvArsDiH0170pQewO
	ufJW36UdnH5KLTGa9NGuF6XlCsykf2tvpQejhvjCzd8qChu+ScwVXsrGYwFta+ZAzq5YkYgs6bD
	ULQGD/sVk1jMmB4yz21OuU6VbLS9XCZZjp1BsDH05BYl1lJCwxxRF0FcWCbugGlf88rg2NEzoLv
	Z91Ig1V/Ci1IZ6Wl/dblQuf1srR7jP04+1pAhnojzeko1FILT96KkmEuix/V22aIiOmJanhZkk/
	4IhvWe6qCH9IGRGwX3eOLX9cMKkBHQixTIRVDPhMGaLG6ikA4d2e+g7ZYnmw+rLEgqULGweeYuI
	iJLIVAG/l9SoDipYheGFAcObm2CLyc0YPCafS5Le1G2SWaz0+wrI71bE=
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr38752155e9.6.1797943190482;
        Tue, 22 Dec 2026 04:39:50 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm296568765e9.7.2026.12.22.04.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:39:50 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] staging: media: sunxi: cedrus: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 13:39:43 +0100
Message-ID: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043952_601634_E311B8D7 
X-CRM114-Status: GOOD (  10.38  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align multi-line function call arguments with the opening parenthesis in
cedrus_device_run() to match the Linux kernel coding style. Some lines
exceed 100 columns due to long V4L2 control macro names.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 .../staging/media/sunxi/cedrus/cedrus_dec.c   | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
index 9f8b0555b..48bcae4e3 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_dec.c
@@ -42,48 +42,48 @@ void cedrus_device_run(void *priv)
 	switch (ctx->src_fmt.pixelformat) {
 	case V4L2_PIX_FMT_MPEG2_SLICE:
 		run.mpeg2.sequence = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_SEQUENCE);
+							      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
 		run.mpeg2.picture = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_PICTURE);
+							     V4L2_CID_STATELESS_MPEG2_PICTURE);
 		run.mpeg2.quantisation = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_MPEG2_QUANTISATION);
+								  V4L2_CID_STATELESS_MPEG2_QUANTISATION);
 		break;
 
 	case V4L2_PIX_FMT_H264_SLICE:
 		run.h264.decode_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_DECODE_PARAMS);
+								  V4L2_CID_STATELESS_H264_DECODE_PARAMS);
 		run.h264.pps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_PPS);
+							V4L2_CID_STATELESS_H264_PPS);
 		run.h264.scaling_matrix = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SCALING_MATRIX);
+								   V4L2_CID_STATELESS_H264_SCALING_MATRIX);
 		run.h264.slice_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SLICE_PARAMS);
+								 V4L2_CID_STATELESS_H264_SLICE_PARAMS);
 		run.h264.sps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_SPS);
+							V4L2_CID_STATELESS_H264_SPS);
 		run.h264.pred_weights = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
+								 V4L2_CID_STATELESS_H264_PRED_WEIGHTS);
 		break;
 
 	case V4L2_PIX_FMT_HEVC_SLICE:
 		run.h265.sps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SPS);
+							V4L2_CID_STATELESS_HEVC_SPS);
 		run.h265.pps = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_PPS);
+							V4L2_CID_STATELESS_HEVC_PPS);
 		run.h265.slice_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
+								 V4L2_CID_STATELESS_HEVC_SLICE_PARAMS);
 		run.h265.decode_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
+								  V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
 		run.h265.scaling_matrix = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
+								   V4L2_CID_STATELESS_HEVC_SCALING_MATRIX);
 		run.h265.entry_points = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
+								 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
 		run.h265.entry_points_count = cedrus_get_num_of_controls(ctx,
-			V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
+									 V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS);
 		break;
 
 	case V4L2_PIX_FMT_VP8_FRAME:
 		run.vp8.frame_params = cedrus_find_control_data(ctx,
-			V4L2_CID_STATELESS_VP8_FRAME);
+								V4L2_CID_STATELESS_VP8_FRAME);
 		break;
 
 	default:
-- 
2.53.0


