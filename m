Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7523E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUvenxyo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drbdV3Wy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=; b=qUvenxyotF4A9a
	Ij98/5BgHIuzlLLmVMD6qkcuxwqqMYehQDEd6dcxZ98dC7zF0Vmo4P+RAdohv0ZmIS3BAg9wR6O+9
	qxlJ5YTb3E3NQudMNU3qYTJxRngPTReKJzI1NFiGdkDTO69s5DIVl8l4ihGQ9z9dUD/wiszR6Z1CQ
	WIQ9TZwdPqpZ2uh1qI7wGLcKVkx3X2swhDxeBqgqsHSgvaxH8s5rkBFkjXhyvuoRM1j+CtR3vo+fn
	wW5kMfM/X3nvA/Xxw30hUw/IXYFFhilvXP2el/CKtXpqjxdaQAquirz5t6p4AexAu1LLBXW5WKd33
	UyGUk+cLeavR0T7sWu6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartd-00000008g4j-1Nq9;
	Tue, 08 Dec 2026 09:54:05 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarta-00000008g0e-1j54
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:54:03 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-49d05d51553so29610845e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723639; x=1797328439; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
        b=drbdV3WyTUMs3LefBB7PcTovbH2wcfH2J9edCWg8T6H4sw2mLA397cmXu9d148I9Hs
         IJi+EiK9YV0cisJPCLihjN/ROvZHWRvDXg/+bJzNZVQROCi2846E2AbaCDknVtYR+2A8
         uCeIPRATS0juEPrdkr/WAPZELssGFAORw3g+KW1pdmIjn0m4uy5cbzNLOlN1SqXrmfLD
         zLTjE9eg8w5I4P3YH/s1ERh+jFZbcGnEzVGREVWkQeRU+RnSpUJZqlIcR7uR6819GYE7
         zmCtMbrUgSWAHuffTwUE1fwX8TBeXiky8kuzKwN/uSvmCONv9lytmegLN3BiFZKokt+/
         KWjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723639; x=1797328439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fdOWCIwPhNDji3SEAD76Gji4N1L5q14xCJXB+bYay5w=;
        b=fgW4igElLdijRMO0XO60UwxpHRY9eYGpK+rbOI9e2Y3PKZ0e5C6Vl+g1mPpvZ7wybl
         nBSIyn3+e8iw0i1hjUqKjjG6c0irNSutGsJC6lU3oV2gIsnAFLcS0bx6kEknNFmhXO/w
         0MKsqKRBo4j1NuLKDwUK3KJ/FPvfHS11ggg0/KR3d+WchZ0EXOwD/hDay9nqH7P+mAPM
         /qhdBPAd78lun6iTd+ml9M/eb0XvQAb7mLDL4obrAUpSdwVr9L98ohKKTk4iBR0V+YDS
         LK1g51OCELp2NS/C/utMJiAHoFBQjB/g3hsfEtCKv+MLsdCmnZFpuPTeTkcHl30qg3/d
         OzUQ==
X-Forwarded-Encrypted: i=1; AL+hErENMB/c8KCG9BDaXQBby3Cea8NkPumGAbgLvaB7MmULclBY/Z93W2YGi7HiX7HH4NfH4g+7DS7cz4pv8InFsISM@lists.infradead.org
X-Gm-Message-State: APuU4Z+D8evxGHzts6Ba7MCnCijRBa7kl19YNMulcHnFBNYp2zfBl9se
	eFQ0gF0rCoRIFuWHs8je66KJbLNA8AOsiY0MNO6rRo1mzrU+goQhUmw=
X-Gm-Gg: AZFdTZcO3CYGLkMSS97J+7WSXswRwfuaJNn0OFs9YW9iUrYumaCx4uSw4qratlxYLCK
	nxNSM94MS675g9h/qJXWzv9rpMVninCtXN2j9X3HIfmNGYCTOM4TqWKCJ0/pTLnPciMP9n0ebS9
	7Kp1DABUVCun938gwxFGmogGZ7C/tiDxuxjdF/4UNgqbbUZaiK5pOVf8mr/Dv/vaqVwrIgR3iwB
	Ll7Wr4QblYqieJEjw99i92NtorCbJCzPOzbY4LQVPJ4907vUM4qnSKlptNffzS1KoFXgvHnB+1j
	SEQsVnXchibha8KZk2UhmrTck/+Otj57x/vSwLtpIbBtflqSXMNhD8YQz2/1g6ez4rJI1rdQwn/
	9jNbOR+mSXBxjwY6f75mxqX+DMLaCPlCLGtMz/hJgggr9AC1JW2KIkJQxZKl2LBcRDRZ9ljFJDY
	k4kDUkFxjOjbQMEtw8IqbJWPrkYralo6JfV4a/n+2mTlmXtbb9DHEJq4079V8ylfktZMDtRg5VS
	mqXfcgettDTBz7dnxD7mpS+veTZ2SYSBfCz/QeO3PcmecQmSe/WZI1Yvq9R74Oo++uS/gEWVz5A
	+eSpjsrxM64Wka5yA4srt9NgFRdm+uEE1m5A2eVW4YCaZh/i1uT5z5chsitbrmRKPeQOhX05Kpi
	94qlth8IRNsViuEr8
X-Received: by 2002:a05:600d:82c1:b0:4bb:eed1:4c49 with SMTP id 5b1f17b1804b1-4bbeed14c66mr272743435e9.15.1796723638793;
        Tue, 08 Dec 2026 01:53:58 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:58 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/3] media: rkvdec: fix clk reference leak on unbind
Date: Tue,  8 Dec 2026 10:53:39 +0100
Message-ID: <20261208095342.67877-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015402_489263_F15DF8A7 
X-CRM114-Status: GOOD (  18.68  )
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

From: Jonas Karlman <jonas@kwiboo.se>

remove() calls pm_runtime_disable() before
pm_runtime_dont_use_autosuspend(), so the second call can never suspend
the device: it reaches rpm_idle(), which returns -EACCES once PM runtime
is disabled. The probe error path has had the two the other way round
since the driver was merged.

This shows up on an ordinary unbind, also of an idle device.
__device_release_driver() resumes the device with pm_runtime_get_sync(),
which marks it busy, and calls pm_runtime_put_sync() before .remove().
rpm_idle() adds RPM_AUTO on its own, so that put only arms the 100ms
autosuspend timer. pm_runtime_disable() then cancels the timer, and
pm_runtime_reinit() relabels the device suspended without calling the
driver back. The clk_bulk reference taken by rkvdec_runtime_resume() is
never dropped, and a later probe does not reclaim it, so every such
unbind leaks one enable count.

Drop autosuspend first, so the callback still runs and drops the
reference rkvdec_runtime_resume() took.

The callback needs the driver data, which v4l2_device_unregister()
clears. The previous patch moved that call to the end of remove(), so
the callback can run here. Swapping the two PM calls without it oopses
on unbind unless something holds a runtime PM usage count.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
[fsp: left out the move of rkvdec_v4l2_cleanup() to the end of remove(),
 the previous patch splits it into an unregister at the start and a
 release at the end; wrote the commit message]
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index cf5e34f7d7793..81686fe322cc7 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1916,12 +1916,12 @@ static void rkvdec_remove(struct platform_device *pdev)
 	disable_irq(rkvdec->irq);
 	mutex_unlock(&rkvdec->mdev.req_queue_mutex);
 
-	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
+	pm_runtime_disable(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0


