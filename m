Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD086606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iiFm1CeG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrzSinzk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/PoyJbrKePoutTG5PEP66SXHyv14FWjb/h/eQ9QANqU=; b=iiFm1CeGtDVEqiMJeYVh0j9Ze7
	gmW8wjw110Odkmei8ogS2EKumngHHxFgX1uYpyLvUUoVqxfLmTVmi4jxsSZJ5zoxp7WFNpObhsCwZ
	9oMp6LAGPtvE2xUZrTo+0Y2go7RdaQT9fnNbJ6RSV6G22tpRIFozxaL211xRklsPRhTgK0CACFJmy
	2f7FbH0eLvLNmQPfA2XXxgWDVhAZjZQvo6eRpxxc5bUyt1p8nYCYc5Vhn0aaAjzFUHWRlHVdoJwpv
	JxFHjKQsRPBTm6nS4CTfXCPecj+ch5Vs1Ii630e/krkr+wMPlG64HIGmxw5R94+UcJ/623UG4leUg
	0DYadjrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgqQ-0000000AtZ4-2QvJ;
	Wed, 02 Dec 2026 09:41:46 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgqO-0000000AtYO-1QPV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:41:45 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-386cf1041cdso13619445eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204503; x=1796809303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/PoyJbrKePoutTG5PEP66SXHyv14FWjb/h/eQ9QANqU=;
        b=UrzSinzkCl4HcEfR4kZE+Z2fZuLlxlzmLy7NxJy0MFPG2jWS60B7ETUWouPe6hp2AH
         VndszED5CG7VpzmXFuqgsDDRTawRvYOO95SG8pi45KGscPSjNQk7Zr1UbyZt3TxLKnDH
         68CwH6WtZD5UxCmxV/ORR7l3QGpxzK+JGEgjHrGKffsCD65QoQ3CMBtye8KK29i78hnv
         OGaD4/gGx7BKJZJ/qsWuRJfwucDjYBJJQ4xIMr07aUccsu+5eIubhxFks7ixERSF3R+s
         szSHmUBwMzxfjsiNxmhAhlloHxC0rr3n1N7JzRXNkaGPw6uU21qU/ityCWNlZUqBx9ON
         dGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204503; x=1796809303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PoyJbrKePoutTG5PEP66SXHyv14FWjb/h/eQ9QANqU=;
        b=Gmi+CDCGXp8Z5FRYVpwPXIR8ZcX9F0jzGTyYHDsmDm5NEv6wjdyI5/L3Ejsn7nuXWq
         /9MzzJ51KSYwnb2/GFxyxEE2OBrBiVqG0C77e7M1loCUnAr+vJvFOMnzAnbC5nJ/p96y
         yhIvSTz4OOpJ4rac2HgZxSGYNn4IeQRxd51QcrzY6v4lc61tkfaRoZoxnjXdqTTjrS9h
         UQkDS9+4+t8icNZ9toI6eh6Z6AfClygVnb51Pa8Z4955aj4aw8ng4W7WqBOwN9h/8Taj
         gUWar73AypS+Hf+ndqeyyxhxECDc75xEjUVkx1E8D2vp3iMwLVf3dTI1j8JJqyNCNbzf
         NSNw==
X-Forwarded-Encrypted: i=1; AL+hErGJ6XG8Y8d1aE+KHigwMr7wqXghLnTPBC72Y51HH0DySj1bkR3CwWb0C3El1EOvx/ErMFa7sE5oBhik2Ho/zvsD@lists.infradead.org
X-Gm-Message-State: APuU4Z93anS1a08CQpscvnFRyP1rnYFJnPBWCwcd4bIIaTgpvRMQTHRN
	xQyHOvS+fD/CNrJ5q8x9n9uAjB5IJoUKYvM0F3a0kDLTZex6ZHbvo76O
X-Gm-Gg: AZFdTZdiqv/A9jL70u4PUKLUtpWpWmJb371tY3UnHetO2vL0G0LNaCCGTUCIlYEUB6X
	c1KvDaPQ0voA385IgYDzlqxL83oPutVxP7fW6K9DYBLgjHfcNB+ry2lT0Eu2MdGYzMlIuGuDlBc
	tqpp6MRAMlnmPKJrgOBAL3V4z4Dwl3mL+GvLGGa3MVk3Hnm/DI+ei5S9lptgMP3Juhx2y9/bd90
	XtdwANprNlnlGk1GgTsBYTxOIH2Ir7OGr3y6mKrtL3Hs1RPhw9Y54XBZJ13hC1zqTN1LeYZ92ej
	DNOE7fWk+GqVlMjfqWPDxWk2xn4sNRzYmoxyUon9S+w3ty+MkNsl4zhrRfjXIl7DnXIIUJ+BeY1
	qtgJV1ozSyk3dcsPIhBuz1jJRPaQj///mJz0PQP5gWAnkPqgJp9CKwRgST1OqobNLfRanoLVKhu
	lgxOmcBFXT7iDpg+2sJCNt9pUjSHKhFU7IrwDf0ZsO/0jOrTotJtEf7Qvu0phJk3jvVijxvSpHJ
	hMCnD/PfIM9I2YtLKoZUbLbJt31/BAfy9fWVyQDr7n3ob6fBfvu2NWR5a9YEPQpQaxz/mjNCRQB
	rdmc1y7sNxxuSfPSkdSN8PQwoJgytSdvwKZHbPNQDx7PNXwYcGqd
X-Received: by 2002:a05:693c:880e:20b0:386:b26b:d67a with SMTP id 5a478bee46e88-386b26be80fmr29655730eec.12.1796204503171;
        Wed, 02 Dec 2026 01:41:43 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm5003773eec.24.2026.12.02.01.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:41:42 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	cix-kernel-upstream@cixtech.com
Cc: linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 09:40:26 +0000
Message-ID: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_014144_379487_86F85C3A 
X-CRM114-Status: GOOD (  12.45  )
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
fails, the runtime PM usage reference is not released.

Release the reference on these failure paths and disable
runtime PM before freeing the ALSA device and card.

Also disable runtime PM if pm_runtime_resume_and_get()
fails, as runtime PM was already enabled.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..d1cb9c01aa16 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -284,21 +284,25 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_pm_disable;
 	}
 
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_put;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_put;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_pm_put:
+	pm_runtime_put_sync(hda->dev);
+out_pm_disable:
+	pm_runtime_disable(hda->dev);
 out_free_device:
 	snd_device_free(card, chip);
 out_free_card:
-- 
2.55.0


