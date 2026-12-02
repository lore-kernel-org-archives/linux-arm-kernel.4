Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED99A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bc5ORbQl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZxgfNsd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=; b=bc5ORbQlhv0rxq
	LwUn+LczfM4uqnGUcmKbs2IRUZglDA0zBj1z/B59RUGOxHTtrIGwZ8rYluGV3ljvQ3AIY4u98NmgA
	rrJ3gQx/Pz63YODH4H6mID+Gxjo2LP/gXjjR9RPspR9DPgfwxRQpcQHn6JZD+/Bf/eLMA0ywRgU0X
	BHpr680tQEOOWwlpVwTSjlLuSdXcCCPXBls11RkJ9t3NqAn3Tu/5s/AypXqt2EwdOtSjxAIwc104S
	X6H1i2JSqLKas4NxsBZ6ku9VjSuNHVdO6yyPobO98IZ3iU0NM8Zyq/e+wuUTrk5KEqFQ1aFdw3JWV
	kDzMwp5gCqjHtana7Aww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhWI-0000000B9KB-2eVR;
	Wed, 02 Dec 2026 10:25:02 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhWG-0000000B9JQ-095g
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:25:01 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386cf1041cdso13684634eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207098; x=1796811898; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=;
        b=AZxgfNsd9S6rETnQ2GZDATCtCJW0JGKC3ZOQ+HTYIGmT9cdG1/J3kviMi8r9STAYN4
         js1izKxnPl90C7HS91mTbjXmCillNpZxKcAyWI9e1wW//rWfEUu6X6P/kJ/uSPGwg8/k
         qxSMFw3xJJSy5BmGHl5l/v/LY6WEoeS3xHf6B1XtKA+jbWoEpFEvCmHsPX2xoxCYBz3w
         8ngGoGuXceX9XMJHx+VFZHBUfB1SBe4S1D1tubdDHfkFKRq2X0IZJUvofTCFWBNGLSTk
         9ZbkQjgvG4gudMdYb4m74ftoppjld+xCAAuVeWJcc8ojeROU2fPShpXpsgUgsdkQ6bum
         gjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207098; x=1796811898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=;
        b=TIT80FmNl9RPNTXmz6VzgkxlIxi/MS4vh4JhyourtB78aO6r4hAeu+lIWDIZvIFS/V
         kEsi2gFDovy40NqMI5nWQqGQFUwivNCyZyBXQnwJlcmULUTOhrHxDs5f++ApXXK0nRob
         hp2xnm2NtQfvteTuOhR11WiZCmRtE1sz0B1QLnzHd+UZwuaCg0cF3XCkTG67CadOB2OM
         pGduwBQRSzAMjP2HwC3wsK647MDJY2PVSkJXffe7KNcCRJoNwAv6CIfHDi7kkBTRPbr3
         SrvSiBnYcycxss+2E8ZmujH6xpdbV+2uLHiw2vLGUaF1USgwkK6bRdtYS+EJPTtXXByS
         Z3dg==
X-Gm-Message-State: APuU4Z9gTuXqQ2wv9DBXADXEGvGjKNlXN7hCPaq3kc4DhYheIPjsi3KQ
	y+9dMf3OuORkpaIwMzZE/w/usYRl9cKgaMkUjrVM82e858GsDYeYJEsN
X-Gm-Gg: AZFdTZfh44aC0pwZGrWG4qWSjcyUfJbzYNjTwKklBzJop6nuLi1jK31NdIYsTLctynv
	fdg8L84HYONcazRvE2FtI1NCXSCtn/EjC9MML0lHNoihteJew5dS/AHSN9CUZ8sCK9towIrInY5
	kE7lgZvkFeos11sbsDFtR1U7StDxy3AhjWBlKvYxwXZjcyfpJ6BJwvkfViZECkGHtxk2B89tl7R
	Xu085g4MOCSPXRekzDHP4fKBIvkJNK/Z7zvJ1YyxhWK1bgGuO11+mXMoo7rb+lgEEYmboT5AUbL
	NhzZ1yYZj3IMA6DcFMZ68amDtCUGMcJNBj6Rg96JRRzVpWfcg0SSOGkGuFyspuZF6+XLZSZ5Hnj
	02IvDZwe6Swe9QVZ4aBEtu77mIVx+OC1TgWrnURi6ojWI7W+rp+CYtnp6bpNEaOPnAbO5mfLr0j
	2i/4Qg/WkBj7W8hYGWLfmLaCvd/q2yQwaCKNWgWtgGDvDMTXxs4N3+CU01EYoj2wTvcfgwEWtYC
	VCBZfZApmsELNrHqzA4Do7tTqwXasl+7itNydvT7Zd1VerSI6sWUnRvoHHPsMg5161lQ7oEbmzb
	jH2/3JAflEZwrfdBRAkN4Y9OD+6cPSEgHRfdVQT5AWAYrlS5jPdb
X-Received: by 2002:a05:7301:d183:b0:386:a728:6c11 with SMTP id 5a478bee46e88-386a72872d3mr33725825eec.17.1796207098396;
        Wed, 02 Dec 2026 02:24:58 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm148606136eec.11.2026.12.02.02.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:58 -0800 (PST)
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
Subject: [PATCH v2] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 10:23:25 +0000
Message-ID: <20261202102325.4818-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
References: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_022500_076745_BD3316C7 
X-CRM114-Status: GOOD (  14.34  )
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


