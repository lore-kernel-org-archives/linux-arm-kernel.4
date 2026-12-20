Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B011606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3YS63JB6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLCnGDea
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=; b=3YS63JB6KYd6traHWUABjFpqCW
	UjfVwrcTRgrHzmKzEVPoLaewIEtxL3CspMRAjRD5pATFHuH4v/ItSBltDvlUWkbdpI+/mykOa9tWm
	KG6wKHbnwpw30WqBjMVg/0rrSwJzM6JoaievepTcxGZDKE8byVJbZhMcX/Ps4xa39bWmOLnu1oXQQ
	lylxCgakkrD0+lu+JtUR3dPHWYvUcd2sO1O5EUDpLShd+UmH57boym26HzhcMxBGPD91DVkUoAJlk
	+MG3gu4sniQc6QStcVF826BE+FXwdqnJJ4kX2bZna5lx8qMvgAYlxEg20g/M8hjzgpaN/gbiA7loj
	dKOwIwAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCqj-00000005svT-2SqV;
	Sun, 20 Dec 2026 09:05:01 +0000
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCqh-00000005sug-0wor
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:05:00 +0000
Received: by mail-yx1-xb12f.google.com with SMTP id 956f58d0204a3-681e3bfaee2so405752d50.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 01:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797757497; cv=none;
        d=google.com; s=arc-20260327;
        b=j4x7bN1qOwJEks9i+bsq+E1CU/b6Ds6PQLnDSpB/YMdRa2Q0Mg51Lgu3Jm0u2V47+L
         LuSRbmlvR0b43yFDstlnPcGgMCeRoUH9q6YBYnIhbAFUTx4FTInE2OgrRxnpUOLUib/M
         4XRjfnUH8IzgPo/fm0bb9Slhrhnfc5CRIkgaEyh1R76VVJoYPMvYve3RvcQEy4PUjJtT
         l0HJgmiztg/RUwpUaI3wwt/r/HbF4LelPnbbH1/6+FPDX56cdo6xsvwMUMdoMeu/+an7
         Q9O2OLnTmLQI7FIplwTVHO1XjtrFgA1BmVf7VHPVeLNweLwHc4siO110glK97QB7t1/M
         CoWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        fh=RcEm+iWVqUJE/HlDpt9cRf9LxxEBulb1XPWEYEXSffg=;
        b=kT5+vlHcPFSTVqLmGVBdzNvABsPcxHXW2JKSOrkeuAbTL5azHL8HVDqgkomZZIDmPk
         E8L3HzI77Yxz9dJ0qawGdqtD+49y9tO7LVs8THni4YgWtqNHCU3V867Cf2z4EYC3pn9F
         MJlCCmkFot2imhCATz2fr8CgMKvQkhBnN1cB9s4YvHDXKbRzU/glzNj3ZmTb2Ulps+bt
         ua/Vw+wyU1xfLIzMovEQsOJZffd5ON20kQSjrGPqmpkLeur9msBUacQhlQsJPCFr7R07
         uxvnTmHx0EtWMkc6Z4hHvpoHROtRUd/dFDHxOOzsNEOzkD8RKbDhg2aIIxutxp8PujlR
         Yw7Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757497; x=1798362297; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        b=xLCnGDeaMkGuH6I8YiBFeczEzhFCIOv2toJIfBGKs6jbv5d2eGn4IltHv2I4oWclLe
         wacatLJl/7bUV1kb2A6Mxn1TMKIGcwd5pMxHOAELJhYyUoXHrs6gs7I65FKxCv8733nN
         3IA+q+voz2vUbsbw2yKceey5RhBUhPfr0EnPDN52jmjQjpBpq7JH6xetQH/kaiDrxKcN
         goKFr9MrB/KjcaD9bnml/NNgotSmhIzVvIeKY/kf0wjZjy7ScMuCwunTbD++dyEA1CVd
         yy14CGVUs19bqVung47wIkoaVUkDPUtcDSwy+FQYN73xlz+VFNqhGhGHVBYm8itxCu2n
         KlrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757497; x=1798362297;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        b=rP4Pv0qe3MtQY9O9apeEP/eWPshX58uT3jyElu94C4ohfwfddYZXyhTzz/JXUFcgMk
         nCMkOXtQ5t9FJqvkkD13FEcE7lwbZ1Yl816jQ+4fwkdFklc/HXbdSb+RKX0UXkDuh4eU
         JpomGXPvFItJVIZDVbTz/YpKExkOa1qB3KGE9MdepP5sIV8Z8/fjmWXPeC1uAD/xKvZH
         5k6K5ZNJ1L05oOkby6go27Fnr7psXGVls1LDhY/JbcyuBnv9kVVDRezUVkV1ybUQG8cF
         1jka2vjiLyRamXHdrlmmqHWvXru6uXkOyJOwgtroVjz7MXZ5lTNpKmXYrJ7bn5iSOoF6
         camw==
X-Forwarded-Encrypted: i=1; AL+hErF6y/RlgnHZMYrt6ozO4IL4yJm7pUoq1ULEeHCy07QxANjDvDARGsInmZwx6eHoaFqCDI41Epaj9kQosyloST80@lists.infradead.org
X-Gm-Message-State: AB4q+uEOf/rItnBNiHO4QqfNXQn+Mh4gsccZgmEdnTJr0rYcvNx3zJTp
	5ocUxQIgDlw18BKJPTPrxscN7w2qJ8jYsITNIV3773DsIxAFsNOTSoa+jNmB0Mnx+d9Qj8PwZJQ
	GNcYBaNX7cfujO1oqpEkeQg2KDZNyK/IJzEC3
X-Gm-Gg: AZFdTZekuI1SvqKwhNNwIoeL8wZQYmkrtWXoWW2L2s1XpGQPmuxz0TKLF7Qdi8s2KLS
	/h+fmIHPPU2vIivho4edNYj5Q1n030gwOq27eFWRnOBx+o+/YP+DTL81djNBeZ7rMGBZPRRCieG
	ofNNO5LiEloNPcJ/mAn0btKkVYOizgXdsYUJjjxrtQhLVyUWxcbIjHv1LMAlwYrj6XwC4IVi9FE
	sKoxqO68EluZ5qBuGAIUvffBLu/SKwpp30IeFhkCqMGuTk+d0No44uQ/zix+dmBL7z5kM8yAlWH
	UasI8TFWjs0chAdpElXrNJvt9bDrcsyRAhEu5ihpUIZT/AnafiScRwdQTLnEnXQ6wCG68cfv7kU
	loaSWn4DZLV6Tf6FYYwDSwQMYM595PbbspAzdfyTvRJF0CK2Vp8AwSsOB
X-Received: by 2002:a05:690e:1181:b0:681:e3ba:e9e2 with SMTP id
 956f58d0204a3-681e3baebf0mr792405d50.51.1797757497308; Sun, 20 Dec 2026
 01:04:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 01:04:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: dongdong Cao <dongdongcao84@gmail.com>
Date: Sun, 20 Dec 2026 01:04:56 -0800
X-Gm-Features: Aa3M54pULeUvFjrAKKmAwU0t9rhXxNxKM0Fpf-ko_eJlQOKchdJnR5RRiD5qd9Q
Message-ID: <CAL-Ay8j_r5vp64GYgB5KHMkxJTS46PDvephfdfr39TZr3fR+Mw@mail.gmail.com>
Subject: [PATCH] media: staging: sunxi: cedrus: Drop shadowed sps declaration
To: mripard@kernel.org, paulk@sys-base.io
Cc: mchehab@kernel.org, gregkh@linuxfoundation.org, wens@kernel.org, 
	jernej.skrabec@gmail.com, samuel@sholland.org, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_010459_299182_A87FE41A 
X-CRM114-Status: UNSURE (   8.01  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: minyu_c <dongdongcao84@gmail.com>

cedrus_write_frame_list() already initializes sps from run->h264.sps.
Reuse that pointer when computing the motion vector buffer size instead
of declaring another sps with the same initializer in the inner block.

This removes the Sparse -Wshadow warning. Rebuilding drivers/staging/
with C=1 CF=-Wshadow on x86-64 confirmed the warning was gone.

OpenAI Codex helped identify the warning, remove the redundant declaration,
run the build checks and draft this commit message.

Signed-off-by: minyu_c <dongdongcao84@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h264.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
index fc54d99..e3d5b27 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
@@ -140,7 +140,6 @@ static int cedrus_write_frame_list(struct cedrus_ctx *ctx,
 	output_buf->codec.h264.position = position;

 	if (!output_buf->codec.h264.mv_col_buf_size) {
-		const struct v4l2_ctrl_h264_sps *sps = run->h264.sps;
 		unsigned int field_size;

 		field_size = DIV_ROUND_UP(ctx->src_fmt.width, 16) *
-- 
2.53.0

