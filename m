Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4EB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 12:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kMKChkFR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KApMkpXM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=; b=kMKChkFRUWLT1jibLWaXwUhpW3
	N13yWMsqLissVSCM4es72+54RsEsxOcQv6Za9QTyGE6yol9pucxsBWlTVerpWIuajQZqzlI7M0I3W
	bV994KYOJ4O+aCchQYKUvOHL+mraF5u9holUBU8fxj3RFbW1vzkg5eWhuAaQDaKDFPW2RyszNez2X
	mEufOkbCNlsr6ZjGeTXqMl5qSficttzzn77x6pBXs06CrmPOzIBvRXXLw5+dZz8uk1hOoFoGoH1pG
	qySUa/oKX/T/GS5lM6qREjrf2MY9Q5iYBWLVipA1Y+fZhth6QIdzWO/Ji/leajizdg+OlkYQLiGx4
	b3SWrrZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAFQ-00000002Fc7-1dWo;
	Mon, 28 Dec 2026 12:54:44 +0000
Received: from mail-lr2-x07.google.com ([2a00:1450:4864:38::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAFO-00000002FbL-2Ois
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 12:54:43 +0000
Received: by mail-lr2-x07.google.com with SMTP id 38308e7fff4ca-3c290cda39bso27756671fa.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 04:54:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462480; cv=none;
        d=google.com; s=arc-20260327;
        b=ollY/aAP5tBMgjvoBynKqQhkAvoJHSpR5QkZ56O3BXxjM/yAPEgClJbL05dtyIbysx
         7NHxaIhuPcNvtmPqNlntLulMsK03PSobnWL6H9sbQ4hzLL0sf4+djw20POij2tws4f2I
         YUvvLN2MBQHFGe60J3ob3YH0y/h72KNRsUEd462bkrj5IErB7CXAEhKaJOFUIjUpni4u
         vqC3s+ZRyzwtML8QPS+9O09FmT/VsX+jW3rvaVXHAC+6H7ZxrLwolsAqM6Z5slyh5JBI
         rR6YNkIU/a//FHA13CZDCL8Yjb73vEoGgZiHk0aeJ0mnXW8g64U0JcHyDwT5N84AdxsW
         XyMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        fh=8vNO1dkkRYv2WCqrndXkrgBOYNK44ZQ6URpdFRIB6Ck=;
        b=J9lv2d0+UyMsPA4h897hattSCFw9cRYR+OkIjQbi2+bEju9gCk9rrEE3qd+6ZtFyJo
         DFL4W1rvfYnn8UqgZh3TSOEPNh3o+kpkI9pE+DKM8B1fkWt/mq9IK2sqWNSPc+MCLHnB
         0td0Q4O+VfCHjhF1XX87GzRJBkLuc7ja+4Jgki75Uo0FPd1N3Xj4rQG4bIjEqdv/3G5b
         4gq67gkjIymrnyQOJP1ftiKlNrOyAx4h29+xk+mkaqREiKsPKUSZ37BKpZQSENkd0gDa
         ZZVK+6vVAtyFa9/WUAqfT4FA+mYKKrKF25k3SFuODhCmh+uoSIBSKq36CWs+DRro88Av
         Q+XA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462480; x=1799067280; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        b=KApMkpXMPiPtZU829B5ZaYwdtoGWIe6mCTmNwNJstebVB5z6yPIZ325B+DrLdaUX40
         t82St974brxioF2W9zIPPfIucmG9jDUjP7BWZMJoCF8NsyV9/ill/klLSaYeuJItZX6M
         HceOI4etMo+jNuoRHaWg+s/sNMO+MEYC3EUYgMauiKrVmgQwdG4QOI7aV/qM6DjJjjrv
         rYN4dYruZeJol1ocPeHMa6ojy3Ay6nZamH08IlWM2VCHtL4QF4ynvW5jggIuFSNiRTxy
         lcZjdFq/HPjhP3h8+hKA2ofiAnbtgNxmhs9UuGXXS/VrGBA8+zlmb4qV9igFd8J8bFhh
         +dYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462480; x=1799067280;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        b=EzoTug5UkU4P3kV9eaF/H2nSW9K4Z2vintowJbKogOHePU8Jl2eKEtPa/jVGjZRDyn
         Zg9PYtTN4P6H4vxmL2d3hpzhPXgH4HgGkMWEL0Drh8cWSybG7zfXX6OiDfAXH7SPzPlo
         jApO/NSXLBVhZgqHB6KFhmFM7lorTVKLz372I+Wf8PGXTO4dfaYw7IFJUUBWvPi7dA8h
         9tsQK4dYb5dNWacxCheT75mdn/SMSQ0nEFg/X5RtsHYfPCP+gFgupkucrAGdK6KTO03C
         PLvS23IzkpFgTcQLMgdNuROU1l0kJw98x5IBNrHjv/hAIPD5CjVFubyyFo2Vp9+oy5rK
         iFkg==
X-Gm-Message-State: AB4q+uGAWMIorSRuBrC+zvMxNVJYvZ5UoMoJ3HulK6dh4hnxJLYVbM3a
	eQJqCx7HRhnHNNflLlwrTBW8t1+JLkWANHEzhDjqjPL1x6Baajow70aVFyds5kFS/VKBtqjuT4K
	OE1BEs8Pq/W+F2z2/c95G/5U+GHkiR2UKU9oFYv6Q+jhmfKk=
X-Gm-Gg: AZFdTZcbLmoNE8t2BqrhInoqlRQ6HA3TXZ8s+l7DHAGojbdmEBQUjTipa8GUOlnApgh
	Z8DQUf44qRSELDwU7SEzgl9K2n05B9e8765RiVQ1v3sH9JNhdH1nqSGjbIlQauwyCadntRnXwvo
	1EMBm4t68E93Wgh1n3VmIYaZgh0s75GC0cQJjb6NBiPZljTVGGQW04esRoODd3nP4mbBe3meAxv
	y+d4JWvodX2+SixektaJk3PPb3nC83YXxz2iDbfBPIx1V/XgzOOZjrPilzOQNIV+iMy+FneV//B
	+G2j9hQsRMWS4DIMmUFe9NtG7mNFfInLGanu73oN471onCvWtLSrY4f3vE2bTVZKsK7LAh7J63P
	jLRwvyrvJd7U9jP7olQ/XaYXXrDDGc1NuujUOzA2zRe95BxT+2EOXgNTgnDlCxCujBvbi0lMdYR
	2R9om2B4JRXQy6bWrCjXM2qFRVXvNx1L1yn/qR
X-Received: by 2002:a2e:a813:0:b0:3ab:3bf3:1606 with SMTP id
 38308e7fff4ca-3c255abcc66mr48148411fa.24.1798462479948; Mon, 28 Dec 2026
 04:54:39 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:54:38 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:54:38 -0800
X-Gm-Features: Aa3M54qlVLziEyptbrjncv-DgPbsoHZNVHY_yZoLl7JZqoyQs_X8Ey3L5ryySU0
Message-ID: <CAKoTxXNPpe4PGy_X4gKEmvsfmtX3mDqd-vW2qRvBHCMBvFCsUQ@mail.gmail.com>
Subject: [PATCH] drm/imx/dc: use clipped framebuffer address
To: linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_045442_628924_5223E8AB 
X-CRM114-Status: GOOD (  10.07  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dc_plane_atomic_check() calls drm_atomic_helper_check_plane_state(), and
the update path already uses the clipped source width and height.  The
framebuffer address is still calculated from the unclipped source
position, so the alignment check and the programmed base address do not
match the visible rectangle.

Use drm_fb_dma_get_gem_clipped_addr() in both places.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/imx/dc/dc-plane.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/imx/dc/dc-plane.c
b/drivers/gpu/drm/imx/dc/dc-plane.c
index 62dd0576fadc..35eb5039f5ac 100644
--- a/drivers/gpu/drm/imx/dc/dc-plane.c
+++ b/drivers/gpu/drm/imx/dc/dc-plane.c
@@ -65,7 +65,7 @@ static int
dc_plane_check_max_source_resolution(struct drm_plane_state *state)
 static int dc_plane_check_fb(struct drm_plane_state *state)
 {
 	struct drm_framebuffer *fb = state->fb;
-	dma_addr_t baseaddr = drm_fb_dma_get_gem_addr(fb, state, 0);
+	dma_addr_t baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, state, 0);

 	/* base address alignment */
 	if (baseaddr & 0x3) {
@@ -146,7 +146,7 @@ dc_plane_atomic_update(struct drm_plane *plane,
struct drm_atomic_commit *state)
 	src_w = drm_rect_width(&new_state->src) >> 16;
 	src_h = drm_rect_height(&new_state->src) >> 16;

-	baseaddr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
+	baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);

 	fu_ops = dc_fu_get_ops(dplane->fu);

-- 
2.98.0

