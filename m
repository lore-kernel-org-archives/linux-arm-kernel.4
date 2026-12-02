Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C89606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GRdq8XEn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZmOuteW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=81kQFUPemk3+aXBlvz95dlCCQrkQWpSyKEbSeKXHJcI=; b=GRdq8XEnepMfSh
	aDQ5YXAju3LAOM9lGUo5Iv9+SfYiLPrljqya7Mwj8+tnMdyGNgNACjcXDivmWmr3Tdb3BU1Svez7a
	lUiW23wL86B8d+TKi957Gd/Bp91SiwneV1RhFmwHwvzTcxMjfCVQq7a+vQO3YoHtmVO0sWqEeIrfq
	5YsRAjv3rxPT5NzftmqRFiJLe/1dub+rGqNWOGyVMS69Djx3aEEYJYk0uOct3luXJXTkfw9Zoixwd
	Nqw4K/pEVvKqQtjChSf4skTI+fP/4VWXqxAvulRalRmIScNsfpx4+8aVj/2/0BLIElYp0ThDPkyBq
	nNuRxTyrZeIZCOAEEQ+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhgw-0000000BBGm-3Sb9;
	Wed, 02 Dec 2026 10:36:02 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhgt-0000000BBGP-0CT2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:36:00 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7705034c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207758; x=1796812558; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81kQFUPemk3+aXBlvz95dlCCQrkQWpSyKEbSeKXHJcI=;
        b=MZmOuteWfCfYhge5VUwpRWxHpNpRNBSWECI7G5MIRpVOOczU8IM66AR9J6dC3VWGxw
         wpFzCsaq/vdCTAYlebPTY6lov0JWT+VqS7aOPVpysob7t3BssbULgPIca/WrW/CKsFGp
         7DiFoABFTVc2qdKuPv6vp+tPDRoTTeF/2HjvCokO84ezopNU7fuvScEbRY6Q8HZJYshq
         566kRgaGlu54cj4sdZJkE1tD0fo5Nmq4w0/A4v8Ck3y6OARCVDtXZADyHNVwZNROAsw8
         pPAgVqjYWdIoNZziDcOPoVajKnr9sE7Qr+HF9dbEoDDruR9CfTVuJtbTT2vjZ9sB1iww
         U+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207758; x=1796812558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=81kQFUPemk3+aXBlvz95dlCCQrkQWpSyKEbSeKXHJcI=;
        b=1QoxafGre+23NMDCat3lTjlmVDxSDVcIS/awACytN6hIu04lTgZirO0CWGi4M5JXWB
         hbgMfxRQl7+m6z4RbgBj5RCkujoJ7STkDEIIsN9LQph3zXHP27KPWnKNLp5IwLL6285J
         izZQRX1mgIBQJVRPdv3H3DvUr0JNB5pfNg9uL4bIYBiMUFDfQ0SDnGYjzFmCay7hj1Sn
         1bqCvlbjIGofDuXyHMetRYinXmGe0aHWOvmJHpCYQtQ0d+ut8GNaRzp2I3LUqFCviroi
         uiweUiSZiSQ+rC6WspgLhNOGXmMzac2dZ6LV3KZV8YDLukPgg3/mzjQRDs82qqa5Bw0f
         jrpg==
X-Gm-Message-State: APuU4Z8mS3JkAOPAbNN8igXAI4+ox8juZDl4NbWklyNGWuyN1zAr0H3W
	zenp5PNK7JbEOFa3T/uOwhFSg+nz9rfrPmS4h1fB2nWOkx/oJIJS/fwp
X-Gm-Gg: AZFdTZcSMJ8c6umpeNGEzB5DXXr1TGWwmmAkVNkdiTySYNrTeGgkV3auQlLTKQ4lmPg
	Of1V7+QEMWeWVDIh3x2axEQABe4GujKKrE4zGU2Nz2mcQgOHlj7QnUuKykHUn2mJeIqXOBf/iAp
	7vUlDpK0IJ3XmuTofrp+nGPwDI5mOktNTNqPBcO5Jmr4Q8BW4OCnfCggrEEi2ppPKQed50zT/Jv
	eScOnxri8zNsXB3l0Nb0QWCChFwHFAlvkXj9U3MfR2Fc01RRaN0KqesQ2Bn8KIzBTZCZmOxbuJz
	4YX96Aioh1RC182Z+Qg655U9AWwZXNZ2dsGSxCSIDwZHyJIP6U6zCcq7FQXefeeS0Ze/xlbUODZ
	qh9BlroqmgPjUHu1YsvRoEk8/mhflqpdjv4VU+DW/ohBET4FYkGpMegfz/Z10PkaYwuaF4n8SV3
	+NUPsn3EqCS5W4fCoWExbxhAMplAUEbq/BkLFvj8FBvR3zaizYAzp+769/UOQjLYVz7rB6K6Y4z
	VxdXjIyGxHSJLlpKkCqFJfcQCvYFMMu6iBmbLctGFxMB9LS21dmK2+xPVoGfwouEuMzDBljiO1q
	RPvjWACHl/bHUlM0G+GJpKGdmUW70X6KEMNbm/KSUIuUMjw+TrUj
X-Received: by 2002:a05:7022:b056:20b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1b5568e371bmr42767760c88.32.1796207758214;
        Wed, 02 Dec 2026 02:35:58 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm150885334c88.9.2026.12.02.02.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:35:57 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v3] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 10:35:18 +0000
Message-ID: <20261202103518.4945-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
References: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_023559_091964_0A51CC24 
X-CRM114-Status: GOOD (  15.40  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver enables runtime PM before calling
pm_runtime_resume_and_get().

If cix_ipbloq_hda_init() or cix_ipbloq_hda_probe_codec()
fails, the runtime PM usage reference must be released.

However, calling pm_runtime_put_sync() before freeing the
ALSA device can trigger runtime suspend and disable the
controller clocks. The ALSA device cleanup may then access
controller registers while the clocks are disabled.

Disable runtime PM first and keep the controller clocks
enabled while freeing the ALSA device and card. Then balance
the runtime PM reference without triggering runtime suspend
and disable the clocks explicitly.

Also disable runtime PM if pm_runtime_resume_and_get()
fails.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v3:
 - Add the missing changelog for v2.
v2:
 - Fix runtime PM cleanup ordering to avoid unclocked MMIO
   accesses during ALSA device cleanup.
 - Balance the runtime PM reference using pm_runtime_put_noidle()
   after freeing the ALSA device and card.
 - Keep controller clocks enabled during ALSA cleanup and
   disable them afterward.
 - Handle runtime PM cleanup when pm_runtime_resume_and_get()
   fails.

 sound/hda/controllers/cix-ipbloq.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..10ae8729c312 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -237,6 +237,7 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	struct cix_ipbloq_hda *hda;
 	struct snd_card *card;
 	struct azx *chip;
+	bool pm_ref = false;
 	int err;
 
 	hda = devm_kzalloc_obj(&pdev->dev, *hda);
@@ -284,21 +285,37 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_pm_disable;
 	}
 
+	pm_ref = true;
+
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_cleanup;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_cleanup;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_pm_cleanup:
+	pm_runtime_disable(hda->dev);
+	snd_device_free(card, chip);
+	snd_card_free(card);
+	if (pm_ref) {
+		pm_runtime_put_noidle(hda->dev);
+		clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+	}
+	return err;
+
+out_pm_disable:
+	pm_runtime_disable(hda->dev);
+	goto out_free_device;
+
 out_free_device:
 	snd_device_free(card, chip);
 out_free_card:
-- 
2.55.0


