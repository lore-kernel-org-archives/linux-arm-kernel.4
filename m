Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24C7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 10:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ooAyYmf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zy7+iKpx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OvcBiw+T7s2q+DzoDf1MoFLNF9hKlVze+5cKUbUVv7s=; b=2ooAyYmffoSU0e
	E5Q1Rz+T2ywMI9Sa5av5zqkLFW9KWMZhyDHTs6lNkkUOrDZNNLXxB361xWNx3q7l4LdlVorOGIA6V
	hubsmX5uZft/H6XiZFaxjtyLQhk040233g2SPF1VIUeUkyZEZnmb9Zh5Yj+fAFdV0Q7iqTxaDK5mH
	1FKtjnHglGCjFwjEJrfUQXUrKEmgzwBw1Oyc4FtixZNeG6Gb+ThnaR/OL8YuCtOVGKPX8IH3yy3m+
	q8B+nqz5WR2a165eLjKCuatOQtMaZOZLkBv8aznwJipx0We3l6mtrlQujkwX9xn//vu6V35zQwGyq
	1z/AP47yKbvlt9KYytkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhlRD-00000000aox-2TP7;
	Sun, 27 Dec 2026 10:25:15 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhlRA-00000000aoY-0jcA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 10:25:13 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so26576155e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 02:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367110; x=1798971910; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvcBiw+T7s2q+DzoDf1MoFLNF9hKlVze+5cKUbUVv7s=;
        b=zy7+iKpxNxCxndvJxPdi5VeDMq2iWeIMnbsGaWGfA2PJNhr2NPUHawfUlsVJsDcHr7
         a+18gR/TA5m7VOgcfk6LwJBwObJMyjSEYQqnvfMdj4QL5eCQAeCYtnTP4CGr378GW99U
         IBA49/xGUgGk8QOflsuNKDhfEo5bWQZKm9IOf6LmIH2FTHHZKLspRZ7vTn7s2oRPvhrH
         noz2p0RdJrL1Vz6ZCVbEXQTTYmWxJxvfLYTMcNMzTewJmOhwvqwKyFzKJmKNGDWriDy5
         uySlLExXZL2IUZBPqNBqVpO12M5OxjiCvCCykJ3xg1E2JBfckf4p+dQKoC4qwosRIbp1
         5WsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367110; x=1798971910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvcBiw+T7s2q+DzoDf1MoFLNF9hKlVze+5cKUbUVv7s=;
        b=cXf4zxzIW1SoC/6reu+VqKlsGfqzakKN975sqH/2amyLa832W0/C0tHvLX0VRjD2CB
         L9yeS0/XPPeb4VTSgmOuBMdP/RhzlxMB3dejMcpXLmlcSOST1yqDXZ4xAwGYshNPVUYn
         b7+AjMuuN5TczOlGBt6y47rz2ghLjY03Ju5+ECi/lreT23nFtFbvKpU/cMXfJL7BlGBn
         Ijusk0aR3ISJp4ict5xt+CO0Oyn7uuyWRmHnYRPUkm6n80fEOC48b/qPq6eB9Kmq3Ygb
         FbAmKUPyztbwhDhiTpUMWnj05ObOyfgfAKDcwNwbtfxus52steHim9s/FDiRlG1prmDi
         DdMg==
X-Forwarded-Encrypted: i=1; AL+hErGB+ii+wbLswnLvViTmYhgkNMFHKuQRADZiucxxbG01dzARkH4VBTNGc4XDja+T20muWwgd/0FbKRaAf5p0Zf0p@lists.infradead.org
X-Gm-Message-State: AB4q+uG80j1SU6C2LptzKPmIy6k7tBi5GnKqlS5J+sJ8XKt0CE5KSWpq
	qNd32e2hR4sE5OiJL95B9yh+cA2VxEumhJqIgpoKisDJi+DZpBg3Y15J
X-Gm-Gg: AZFdTZeVoBE8eSUXwN29rBQzKeEl1HmWMJpLX5u8RlCwElecszdg6ubQobXukW/KCkr
	O5BGrrU6Xh9U0nf+ydYnjPvHAjLaKsG+4rwVZHjdPHyxUorAPD1Gt5aUGqmsAUeHZONiztaEO2a
	AJYXYbo7fzLP5gtIOb/9UG8jHaujjfW6suxDrIE7XH2FfRluqghcjCiYEM+rG/PQVii4POHfpZo
	ZasLiQlEFTzlN4aWlWZ9E52GzKQ7ZeHeZihj8Ht0PFG4HaUjyZ8SNR0FPM1fIz3etKz+cSQzf0x
	JhjpCOQGzHYIuT51QbjlxknRb7AdDnpexJh4gVtDg/NbCN3NO3REGiqIijSQS6mbKPV5W1F2FMA
	os1BMx5KGoBBXyDMJd7WaNcgOCkPwl9v3ngDE1kQpwYQtLobSD3Ryhsi6XbDR05CgMOUCwX54wa
	VMWZOjQl3iXR5kHts5nqLDFyTMIZSmfSVhEnL5PpDUxRbAtLTpigcxm2GIx97v1cMGDS0W97H6N
	IhQZCYh/gwaU3SXGEcLcgxQXeBbkz6+8fknKhQs/l1uCgkJrRKDtwFr/Pjt4XD2SZIi8rr/om7d
	Et0md/kbtdTb/B0eQTDs2dToD74vt4f7lrTuoA==
X-Received: by 2002:a05:600c:c4a7:b0:4bd:b54d:318e with SMTP id 5b1f17b1804b1-4bdcf8d71c0mr268056925e9.21.1798367109758;
        Sun, 27 Dec 2026 02:25:09 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm632685115e9.5.2026.12.27.02.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:25:09 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Cc: mail@taterr.org
Subject: [PATCH v2 2/2] drm/exynos: g2d: Replace create_singlethread_workqueue with alloc_ordered_workqueue
Date: Sun, 27 Dec 2026 12:24:54 +0200
Message-ID: <20261227102456.7865-3-mail@taterr.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227102456.7865-1-mail@taterr.org>
References: <20261227102456.7865-1-mail@taterr.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_022512_250500_E9FF4E40 
X-CRM114-Status: GOOD (  12.66  )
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

create_singlethread_workqueue() is deprecated. Replace it with
alloc_ordered_workqueue() in g2d_probe().

create_singlethread_workqueue() passes WQ_MEM_RECLAIM; preserve it so
this remains a pure API conversion.

No functional change intended.

Signed-off-by: George Karagounis <mail@taterr.org>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..a470ee58fead 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1464,7 +1464,7 @@ static int g2d_probe(struct platform_device *pdev)
 
 	g2d->dev = dev;
 
-	g2d->g2d_workq = create_singlethread_workqueue("g2d");
+	g2d->g2d_workq = alloc_ordered_workqueue("g2d", WQ_MEM_RECLAIM);
 	if (!g2d->g2d_workq) {
 		dev_err(dev, "failed to create workqueue\n");
 		ret = -EINVAL;
-- 
2.98.0


