Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1769E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NQ+r2OuR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PsH+zzX+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=; b=NQ+r2OuR4m20f0
	P4R9o6g+mpERKteVZEsEwu6aRJw5K+vEtxw4pJ3VCGFlKSCAKakH4b8KiKEpffD0y2eTTcpfZdwcf
	9ouRBP7Cvz8ZIBaGNOl29AgjgziAT/FtACKFNLSpNdqZattqLseVYc5snOzO9QB40sRHQzXoiFEpI
	X1/+b0lrGrnJdgd8cOMFY9eL0iKGnwV/zpKdR2DiV5aVZWsrhbJs7mR3WP/a6xxayypgN+lxtbezH
	IxlFXJOD++uLtkPCWk6fkx1Nw+9CbyLSzL4hlain0CgIY3JqpIdnrvyqhMV0+8bGrhHSArsM8s/FG
	oEM2aG88i9FN0N4XDTFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFTB-0000000CX13-2vAH;
	Wed, 23 Dec 2026 06:05:01 +0000
Received: from mail-oi1-x22c.google.com ([2607:f8b0:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFT3-0000000CWvt-0MoP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:04:55 +0000
Received: by mail-oi1-x22c.google.com with SMTP id 5614622812f47-58b241fef78so186924b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 22:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005892; x=1798610692; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=;
        b=PsH+zzX+v2YKWdJKuZun2R4ny0B/kGBSZDFwDRzyHhwtfUxlnQH3tiSz65CJhkdTYx
         fDBFF4PgTYrZqL+I/TOg9EKUuTt83uss4agdaD+PnUC5UZaygAIjZALMENYHKGWYSE0E
         JeNFH6wPtaF61by2rDPRQPd0Q5boEeO8lFRCLpLKLkdleKlWbtaqm3cqmY9CsI8v4lVU
         AoNO+jj9z/qLu9Bfchj2CBgNHm8FjZBuFA+t6syXbGyn0Wr0vUjcATQzWrwMBauD0TOR
         AWcdR86qG4hPbfx4fQ4SCJBzNsBUJUD/rQlBP4dQJtL75nmw3hHZ3lsrocfawXG1NLX6
         u0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005892; x=1798610692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Puwvzlx1tvDwy0LGaQPDaz0R9PUbgKittp0q0L/3D4=;
        b=ujl09D0c8fepWd3/9AngpRxx7jDIe7i6qhENRC6rw3AjOMcPLxPMWjj85h0/sGVYXK
         cqWOhKOo5DJhiSfuAdy+d97APQ7g1j0bT0LwMuo7WDgJ1F5wiLBVrP8EMp3m+Urd9On3
         SYwHvL3oLHajB+ebiwKlTZdxqvv1roUGmD5pZ9Cf79QtfOCFubAEXmH/t+yv1p9kr2Z1
         U/ZysN1t4ucQqJq/pHGwPs+I0TWoa7Z3xwIEKtnOzgHrCQIs2sbTcyuTcRfdDp6qJD6e
         wX3hz2RBs2pwWrYVCJ6l8MbtEMspOoMbvDlKsOSOvuoHYOqteo2+3MKfoIi8/7FzGtb2
         X9Bw==
X-Forwarded-Encrypted: i=1; AL+hErFvAVVTYnWTp8OUNmykeOW4qcnHGzeMiRXf6lak7jeHAYro5k/x3S80f387cRwR1R4hx0xVgVqTDUtWshxjPlW7@lists.infradead.org
X-Gm-Message-State: AB4q+uHeiDT7F2H/XsN/fL1G+t/jzs3gCM5fwi9PEtxYc/3mKwDCxus2
	VMdOz2zOI7oTLyWjSs0Hx7pzMd7kjHR6NDWFWVlkzmQrTBh+B2uKsOBz
X-Gm-Gg: AZFdTZduCtWOMEGwCDD+xueqj9XxZp8tuY5j7ZVtKmwtoJodJp5m0ecf2ot8yq1eunA
	JnDZ/ztMWUwKLM9+vj8tm+Xk+do8MVJmQ2fatrBbqa03E1Ia+LqUy12buwRzofdnfCV44Tq/K7P
	juZlaPc7iXznzyrGL1uyjXzmefIpNZXmcg6KaulgxVH4hooVVNiUMMWM+8OB+TpB5E+urkdgWWU
	7nQ/jWmahdgw0ICAoYhdVwyuL+rNloOF4lSQAVTf/V8RYAdk4JZaX38I6w3YodID4YLHYJ4xq+3
	W7HoiROaatFJPG/Hg/hUXhswYStWAySQEkAwXiMSL74SGAgDYvTD8zcCzmc7dQwMjbtMhO+Et/8
	tTF8qZybeWGgc+c8EPy6SeL1oLLsVp7oiWLg8SLIY7V3Ei4CaTKK+cfz6dC7/+KKsI8MlLJSQtD
	ulPBy/eopXo0zdyMUkLxCctkpM/peK1hCluY3RjqcTPMa86tQBlp8zCa00UHwTF5rLQZXLul8hm
	9xmY9bz5fcK72KwYM2DawAp8MIiMIeZRmqFG8xWrMgFrFWWv6OZpjm8tS/9a5Ne2v9BQmv0Sf6G
	C1Xn909397cCYeCXPCQKtMiyg5NSYD0CHsD9rHqScn347FyYnsV2wkbbACF8VN9kGMWRqUr6Kbj
	ni/64KYNxOPr/S0xTTLLgvX6s6VEVW9e+k1ckxfk5Ba+7BF4hWYAi4B07ztJebmyiHAv9TV2/zH
	RJMngAuZIk7yWk
X-Received: by 2002:a05:6808:6716:b0:53a:ff9f:4d84 with SMTP id 5614622812f47-5899b685016mr3831912b6e.2.1798005891925;
        Tue, 22 Dec 2026 22:04:51 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/3] ALSA: hda: cix-ipbloq: Disable clocks when reset fails
Date: Wed, 23 Dec 2026 06:04:20 +0000
Message-ID: <20261223060443.2802765-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_220453_190543_AA99A1AC 
X-CRM114-Status: GOOD (  11.54  )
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

Runtime resume enables the controller clocks before asserting and
deasserting reset. If either reset operation fails, the callback
returns with both clock references held.

Release the clocks on both reset failures.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index accab933f4b2..a57d80e03b5c 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -385,19 +385,23 @@ static int cix_ipbloq_hda_runtime_resume(struct device *dev)
 	rc = reset_control_assert(hda->reset);
 	if (rc) {
 		dev_err(dev, "failed to assert reset, rc: %d\n", rc);
-		return rc;
+		goto out_disable_clocks;
 	}
 
 	rc = reset_control_deassert(hda->reset);
 	if (rc) {
 		dev_err(dev, "failed to deassert reset, rc: %d\n", rc);
-		return rc;
+		goto out_disable_clocks;
 	}
 
 	if (chip && chip->running)
 		azx_init_chip(chip, 1);
 
 	return 0;
+
+out_disable_clocks:
+	clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+	return rc;
 }
 
 static const struct dev_pm_ops cix_ipbloq_hda_pm = {
-- 
2.56.1


