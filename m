Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C64606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RJQp6wCd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3RNRbFY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=; b=RJQp6wCdiSuc40My+6lna7KYO4
	deOaN8cdBXyaBxfg27QJNv60IqLzrDOxUCV2hjcLqnmtxhTJZQjrwgmO8IKGavF/OcIaZpv0OqaN2
	Ur1XGvSdGE7mw5b0K2oWFTBFGZ/FBqf2+EyFZYFxmCkc73eZ4ZxzQdUMkmD+Sq41y2YlfHDIgi7Ll
	pX7mNWJ5hlM1TuGr5jblNrlXpcZoPFFbhOPLzqKHnfzjLQmRMncTaeOvmmSTgYXitmAShfa9aLkb2
	WqS6ZA0jCnIkHuOgie+GpWQQKkq5Zh94EeM3inE+I4F0GjzUQ7EfycWKqgxAt8g2JV5P4oHCegyu/
	ZU2MjArA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjy-00000001jlE-2A8U;
	Fri, 01 Jan 2027 17:48:48 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jWf-3Eb6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:10 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f16f23042fso2494189f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825658; x=1799430458; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=I3RNRbFYH9KW3H6fE8gjVpmIzhQb6S3bXVvwsrEoNwUDp9mR+p3fXplP4KyZzjCLff
         agrNi7w87T5ZirFcjK1NKy67mPRVntmyWRnQxC0c8sushPzwUM1DWkox0JKr+x546ED9
         TW5YBu3TA5LCwSfCfDZY9jpgbyF41zEFQ1lgahVWdCM5Z1ivyEb/yOe1A7M5b4eNhydG
         zbEn4pbUnxerzzU/vBsHlL0DNBbvJj4TxuVYwjza0KX+VBIgpRtQBza9+1d88XYHkZAu
         OGGe8kHYPAL+Nw3K8Opy+KMjrOXsUEw2+bfXd3+Js1EILWcz13z1i64grqb1ogGVsLkj
         /zhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825658; x=1799430458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=2q/+yu1OhpsUnLxyJPhZEBU7lTO+EQrqvEIYjiudsivQO6AAENhjr8EuBG9r6vKMYX
         qkVo6zF3Wvp/6q+o7Y1flRL5QsGQZ4Bo456gOOM/HVDeB2HeR6DAqjbc1f3j9I23Pyze
         eI0mAE1q54XT0wfSN/TZYlQ1kTq13pXjjHigMsKX2i3uMwGqU5O9GlrZ4dQIolSPaEsm
         OEfeeAYPOrKMsLVGbFsjcV6gBveedCYnSMp8HONASnHTpiCUOIYgU2d9FHhbaYvQejdn
         cv3awDDuNbHPcL0D+ltwKAc9h8/BEhGA6nze9vwYWdMoaohYtehkOelNVFh2zf8nAyQU
         VKHQ==
X-Forwarded-Encrypted: i=1; AL+hErHvreyp/EAzMua5OHhXSxz9xxscJqV6ndYr08NFvo2a8Rg9c1kZG1iNrP1lJcUxVt5WIu48eJUpBusu0qs+XXXv@lists.infradead.org
X-Gm-Message-State: AB4q+uHOoXFDcqZpnWOwo7c0X7EZO2vIY2iLJyNMP8wronHcMEYYM5kj
	qs+f/RQ1YERkEcR0ofumqt0ka/Q5UwjyCgEtngUH/J1khu9tS4YvUlPU
X-Gm-Gg: AZFdTZdq3JRoGcliiVV6WlRjsNbGTmi1+A+2Xq60WfE5sDrHHRwZt0vmEpPsL0CsGe0
	rD6KO/dqhrYaZNrb8UKugA3UM8bdEXPt2LB3p8ToMyqhuok4BkVoYrxDdgDrbMRZmJ1Fii/ckSg
	9NixPLVUd2JUc8+5Kx5/ynlZOEWRkMri8AZ0MlOxVySkFF0avm0Li1AHG6oDyIPDrE9OahRaZoA
	pQxdL6N1ejiC/QOW7AK0vJVri3fvgMR5z6dDncYYNlxRucS8W62YkysnRAA4om8JbxUpIoMzKmf
	74zaH1qEH7LZK8gkMV2ikypveboZlc4H3i5+JQrEhrd/pm4TusB1UwZKgZIGZ5Yqlii4YxsAary
	ppg+B9+grZjhEgoMKBoZpjEBBqGABEF70swR1Y32rKPuw5/rUuuh3SHtCXGpbCuvGW+Pm65TdcS
	jtRwaI+0U6AEvKQHlMAvjDYb/koYs3HYm8Wl0arMWkVg5qreB2g0839OsSGwi+zk8SH+ZVfXQhV
	6NKxNIvTowoGDBfiY9xxoxsfm+0n2BueiR8hF7937vpZaBJjGS9vddbRe3mrY2IlJ5AnGZvaTSb
	ZDIUP7TirvobQZZPQwSe3RcjaZi0VR1jLR5MrdkIbkhm54B/Lymo91fyf5uFApQuqRaXx947nzA
	ig0NwCEJddlogN1f9C7w=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr474552715e9.10.1798825658055;
        Fri, 01 Jan 2027 09:47:38 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:37 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 04/10] media: meson: vdec: vp9: give back every unused hidden frame
Date: Fri,  1 Jan 2027 18:46:53 +0100
Message-ID: <20270101174659.883-5-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Note: CRM114 invocation failed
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
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, christianshewitt@gmail.com, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

codec_vp9_rm_noshow_frame() returns after it freed one hidden frame. Now
that it skips the frames in use, it sometimes frees none and never catches
up: the CAPTURE buffers run out and the decoder stops. This happens in
less than 2 s in Kodi, with a clip that has many hidden frames.

Free all the unused ones.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index de7ccfb27..067c06fac 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1255,9 +1255,9 @@ static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame);
 static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
-	struct vp9_frame *tmp;
+	struct vp9_frame *tmp, *n;
 
-	list_for_each_entry(tmp, &vp9->ref_frames_list, list) {
+	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
 		if (tmp->show)
 			continue;
 
@@ -1278,7 +1278,6 @@ static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 		list_del(&tmp->list);
 		kfree(tmp);
 		vp9->frames_num--;
-		return;
 	}
 }
 
-- 
2.43.0


