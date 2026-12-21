Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A4E606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 05:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1/r0p3RB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItXunC8a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=; b=1/r0p3RB8X1twSTtXTOB6wkcDY
	eO7oeMFyZToS5QiwwzfGgy1BkapSbc4Gd8fde1kiaGZ20nlfTfV1eDT/y/MwdiJonkaOXJbc3Wpo8
	2aryIkNSNTgP8EeQeSMq9K3NV13P40kSNfLEVhsnbOs9TjTI3eouDhdGKp1uwefGWvso8hxG5H4cX
	gFCD1y7lzgm0mbtE/xym3xa4D8Dklwj4xe1ZWhhe+0VRL1qx+bFTL8SfxhNxq3+QWcxBovofGleB+
	ImUfNFe4jQPIDVZnsb4kyM7NchWYnAME+VD1z6VNHw4c8TmI+JUiYB3zimFYweNA615E/NuRXKrU0
	16N1v3Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWHf-00000007E17-0Bks;
	Mon, 21 Dec 2026 05:50:07 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWHa-00000007E0b-16rQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 05:50:05 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3624749c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 21:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832201; x=1798437001; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=;
        b=ItXunC8aqMy00GNqJ1VuBe9ahckBid2n+Ipc5L5Bpt4kJZj6EyA997UzT19uBBF7rI
         lAkMq6Xw+MqxhQdhX7JccxfPy13FgQW8LiXemTTtmUTuEmMixzGgp2RGVWslPVXcucTM
         B4c+ijBJdxK/QPUHOhktPUJ5gWJxRfSILLQ1lftCHrXWYQBfApYfBTG0WNWeqF59HzuH
         zFg8p6xzAc2std5w+nsKWiopSEU0mHht2keVkDFZjTVTUsc6aWurv0L/Tt7zN49vO2ty
         EIY29CCIbX2VTimS4LSlN5Y26dct3Dc8Blp0oSd0Pj6ov937sCB7AsgDWo3KRK5dM1KH
         qFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832201; x=1798437001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=;
        b=L9oCzQvBKKuappZ4+v6ux6WxhqFSh01t0MSf7ASfD2CebkQd1DfCfKtAadU81E53cF
         8iW7muj7UeJmVr1N00J8/64jhw+/8u37fXJImMvGnhcqEvoeJQu92Da2ZVcKCM5YRNWx
         X2qJZNDIeafoPmdoSzzRmimu7rOtrk6cojcU1X6IGWflqgLREbi3KNm1L3dEQG+bs76O
         1kmnNn8ivvxEPmybiyVg5LVYAqrEN2OguJNJHiasdRIrS3gWupJl2YMKxFL7u6qVFiA6
         T/0MudxXkEfWp4mYgoj15dB5cLSBOyU42ok7wwntDprppfj91PfZrV1fHzeTzXx2srEn
         2NWA==
X-Forwarded-Encrypted: i=1; AL+hErFguqCSBqIcxDjrZ+bUwx+kuiQPLJILOmTGOsRYzOIQJ38tqq6b2Seir5rPMLlDQ/UZCFqUyNrVUupfmPtGUpoQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFOD1iu7gw/l2r2SZhpH8d8uOAman8qP6PiEi7bY0AnGt6x9R6V
	1DD8pA3OLy91yhLnlQRGzw2CxI9Ssl5QWI853naWE7eVHKh8xZDQh0CodaE96Q==
X-Gm-Gg: AZFdTZcQ2Y1CVJjjOMki6NRSCjSKy8vPjZevHe5XqTV5vHcNhKCZhWkx/SGN6ra+x60
	tERDvruL8EWlsD+yil6YImrYxEHgG/SSkgvsujjC5CaYItjL9Lw5P0H1qoKYFHzU4l3QVYAU57U
	e4rBuBcg70FZAO1N1wZq9isbZSTw9+Z9nn5zkKtJoCmMwsY45xHZ4e2n5UzVVDG5FKdLnA4eCwb
	SPsuJmw6ghirzEfgTScd6Tf9fKsv3KV7BXYr+i8oq2dim5xPfWTcbbxfuDg0IgeE95t9D6Pcr4z
	pfeqJYNOQRbiXs8pWfODWChRe8V3QId9o3WKmkIlTlAtKHRgrw5tZDplXe2tdhNMJWKUEna6vcw
	WPP7HltntYXvqxzfChFh56mFt6kZ/NRdWNkhvakl165Xj6pDk9VQYh3CMgZcB9GgZvS+0pte2fg
	5Ad5vg/XEvDcpCyB+hvBZqOWyV2iH5S+X24m7R+2ZfvNnw0itNCjazzGbtec5ipyJU5EWArK8UC
	3l0A8FyIoNkpzIMukeZPGII+60CYGRV5m6iIH4ydWb7lFBFqvKg1YYLHsgEE6Ez8yQjtnhNRPBt
	AxqGX4YQKS+ubqWvyAkEr2HXTdcEJlhHGdtPwYd36HxqKHfjv3bIld06/8a37zaKmpnwoyOVjel
	2EEfwdmaV8K9snj6f/rLqnhjFhhN7urIAxkU=
X-Received: by 2002:a05:701b:4192:10b0:1c4:b62b:d6c4 with SMTP id a92af1059eb24-1c4b64a7abfmr2694702c88.25.1797832200847;
        Sun, 20 Dec 2026 21:50:00 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20471470c88.12.2026.12.20.21.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:50:00 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: s5p-jpeg: Do not read past the source buffer when parsing tables
Date: Mon, 21 Dec 2026 14:49:45 +0900
Message-Id: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_215002_312042_271A912A 
X-CRM114-Status: GOOD (  21.57  )
X-Spam-Score: -1.9 (-)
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

On Exynos5433 the decoder reads the Huffman and quantisation tables and
the SOF0 and SOS headers from the source buffer again in device_run(),
at the positions that s5p_jpeg_parse_hdr() stored when the buffer was
queued. Nothing limits these reads to the buffer:

- s5p_jpeg_parse_hdr() stops as soon as it has seen the SOS marker. If
  the marker is in the last two bytes of the buffer,
  exynos4_jpeg_parse_decode_h_tbl() reads the SOS header length, and
  then up to that many bytes, from behind the buffer.
- The SOF0 length is stored without checking that the segment fits in
  the buffer, and exynos4_jpeg_parse_decode_q_tbl() takes the number of
  components from the buffer again. The buffer is shared with
  userspace, so that number can differ from the one that was checked
  in s5p_jpeg_parse_hdr().

Add a helper that sets up the reader for a part of the source buffer
and limits it to the payload, and use it in the four functions.

Fixes: 6c96dbbc2aa9 ("[media] s5p-jpeg: add support for 5433")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
I do not have an Exynos5433 board, so this is not tested on a device.

What I did check:
- A userspace model built from the unchanged function bodies with ASan.
  With the SOS marker in the last two bytes of a 4096 byte buffer, and
  with an SOF0 segment at the end of the buffer whose component count
  is changed after s5p_jpeg_parse_hdr(), it reports a read behind the
  buffer before this patch and none with it. A well-formed header gives
  the same register writes before and after.
- Compile-tested on arm64 with COMPILE_TEST and W=1.

Found and fixed with the help of an LLM (Claude) while reading how media
drivers use the OUTPUT buffers they get from userspace. I went through
the code and the results myself before sending.

 .../platform/samsung/s5p-jpeg/jpeg-core.c     | 52 +++++++++++--------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index fdc9d7e0be66..12edd87ce457 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -762,6 +762,22 @@ static int get_byte(struct s5p_jpeg_buffer *buf);
 static int get_word_be(struct s5p_jpeg_buffer *buf, unsigned int *word);
 static void skip(struct s5p_jpeg_buffer *buf, long len);
 
+/*
+ * Set up @buf to read @size bytes at @offset of the source buffer, without
+ * going past its payload.
+ */
+static void exynos4_jpeg_buffer_init(struct s5p_jpeg_buffer *buf,
+				     struct vb2_buffer *vb,
+				     unsigned long offset, unsigned long size)
+{
+	unsigned long payload = vb2_get_plane_payload(vb, 0);
+
+	offset = min(offset, payload);
+	buf->size = min(size, payload - offset);
+	buf->data = (unsigned long)vb2_plane_vaddr(vb, 0) + offset;
+	buf->curr = 0;
+}
+
 static void exynos4_jpeg_parse_decode_h_tbl(struct s5p_jpeg_ctx *ctx)
 {
 	struct s5p_jpeg *jpeg = ctx->jpeg;
@@ -770,21 +786,15 @@ static void exynos4_jpeg_parse_decode_h_tbl(struct s5p_jpeg_ctx *ctx)
 	unsigned int word;
 	int c, x, components;
 
-	jpeg_buffer.size = 2; /* Ls */
-	jpeg_buffer.data =
-		(unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) + ctx->out_q.sos + 2;
-	jpeg_buffer.curr = 0;
+	/* Ls */
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+				 ctx->out_q.sos + 2, 2);
 
 	if (get_word_be(&jpeg_buffer, &word))
 		return;
 
-	if (word < 2)
-		jpeg_buffer.size = 0;
-	else
-		jpeg_buffer.size = (long)word - 2;
-
-	jpeg_buffer.data += 2;
-	jpeg_buffer.curr = 0;
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+				 ctx->out_q.sos + 4, word < 2 ? 0 : word - 2);
 
 	components = get_byte(&jpeg_buffer);
 	if (components == -1)
@@ -811,10 +821,9 @@ static void exynos4_jpeg_parse_huff_tbl(struct s5p_jpeg_ctx *ctx)
 	int c, i, n, j;
 
 	for (j = 0; j < ctx->out_q.dht.n; ++j) {
-		jpeg_buffer.size = ctx->out_q.dht.len[j];
-		jpeg_buffer.data = (unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) +
-				   ctx->out_q.dht.marker[j];
-		jpeg_buffer.curr = 0;
+		exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+					 ctx->out_q.dht.marker[j],
+					 ctx->out_q.dht.len[j]);
 
 		word = 0;
 		while (jpeg_buffer.curr < jpeg_buffer.size) {
@@ -868,10 +877,8 @@ static void exynos4_jpeg_parse_decode_q_tbl(struct s5p_jpeg_ctx *ctx)
 	struct s5p_jpeg_buffer jpeg_buffer;
 	int c, x, components;
 
-	jpeg_buffer.size = ctx->out_q.sof_len;
-	jpeg_buffer.data =
-		(unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) + ctx->out_q.sof;
-	jpeg_buffer.curr = 0;
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf, ctx->out_q.sof,
+				 ctx->out_q.sof_len);
 
 	skip(&jpeg_buffer, 5); /* P, Y, X */
 	components = get_byte(&jpeg_buffer);
@@ -901,10 +908,9 @@ static void exynos4_jpeg_parse_q_tbl(struct s5p_jpeg_ctx *ctx)
 	int c, i, j;
 
 	for (j = 0; j < ctx->out_q.dqt.n; ++j) {
-		jpeg_buffer.size = ctx->out_q.dqt.len[j];
-		jpeg_buffer.data = (unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) +
-				   ctx->out_q.dqt.marker[j];
-		jpeg_buffer.curr = 0;
+		exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+					 ctx->out_q.dqt.marker[j],
+					 ctx->out_q.dqt.len[j]);
 
 		word = 0;
 		while (jpeg_buffer.size - jpeg_buffer.curr >= 65) {

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.34.1


