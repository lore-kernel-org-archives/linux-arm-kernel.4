Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FA8606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ZIHkGTW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOOY63sE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=; b=2ZIHkGTWfpN96drQo7TdxwFSW6
	BAVxcMAst1emqLyhIzSBj1IAcH42TOW07jfvFf0BMa4rGhT2aCXFhtqG51MMYOd8RFZeSmDAhUpT1
	vLwTNPNGaQW33/ZfWlHAQnV3Cpdlli+zd7j+prJ/Pl4XVkLgiC2o4WPPl3bHc2/mEoCojZ24iuTEu
	LIsInqPUxDtnOeS51BJ/KAq3HoXbwlFRiRABGnlSoa1ciLIe6ESkUv1jcyaEMAG5oqPe185pQ+oNf
	WZEkjyKLFeoWdiNxgphycziq17zJjvBwMwCOwnbkUYFzT6b4C79ODt40fHJQhRUk/WyWK0nwTa56b
	LUtD55VA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMnt-00000000VgQ-0PkC;
	Thu, 31 Dec 2026 20:31:17 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMnq-00000000Vg2-3ZlI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:31:15 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15640102eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749074; x=1799353874; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
        b=dOOY63sE5kECUU+KYFGWf+qcOKwvD5e2mDrFO27Mt0TZo7UzLDMbHGymTtOK0IdLAk
         0JL1W9k8GacM7wCHA+YsiiYBLEq+nHv8ve73FBJXl4JbnK7wfwZM8ckUrkljeFDzD9Yj
         Tdy50+vtIu+z3f+91kBXs+jFnkZcPsuP1jYB6oe00vbgRrGQO9Mzws+mBd7VjCPxEN7o
         BIL7Lfz8ZN78wBMbWLIBLus3zXeN7lBVitZE90ynE4MAyczXtuo3jNW3tQjo17Fk3AFE
         3b0UrKOSuH/NkPr4OEPbQ+82XdsFpO8dh1/jCtBXgkWfI3ssFbxPriwSL7Gm/HC2rcPF
         fKfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749074; x=1799353874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
        b=ec+W4VlzEKEDM3McfmZcHML60//pHbEcOzfDeQWYKoooJjISCk9TODLFX/7YJKxrhK
         CKv9mUPptx7X3mK5e2u0Lwx/qR58+aasYXn/eNxqoMJqUGjQPxv1ggphRT9S+BIy/V1P
         ho56sX08isEPSVv2sJFrrXN2dw8B36fZyVBSTCDFl96sMoUwn3vgDOjf5TRHWF/eTBQC
         Q6YS9Y+V3cSjpnNHWYvXbAzN1P8PO6/tqzVFvqrnaAQGVtUQ/yzK9Ph/kuwF6XPXou+m
         GN6//0dHiRJIdjSTupgEamJANx9GqUz7kcYAzAh0sW7oLeRU/SIb4A1swhhg+KcLDGU4
         2STg==
X-Forwarded-Encrypted: i=1; AL+hErE6NmJ+LPxBgR0DfyJX1aZFogXmBlhZnS/SyZXa9J38qeOkJCOiI+fzB/PUnAYkMaN0uaR5F+9zBplM/wNSab14@lists.infradead.org
X-Gm-Message-State: AB4q+uFXv3eFFceB/cYfcQ21moKc8ZJd0c8t93HX5IaQKLK4wIJ3HPO4
	y4sfCBkrP/+kfdBdXRbVFleKJ+L8I2bzhMN3xGYLKv8l2cdUdftHo6/j
X-Gm-Gg: AZFdTZc8hGsdqNufbucs08tOHbwO/keoWQi3G9c13zvQNwn2HhFUPZ+z4jftLE0rJsD
	u/Bj6qQJJNuYI+NS6RUFTZ01rsWjyBS5eAA/LMwy4oUp2mXoG+d3rPAcYptlib+Bd6otUG/O7aQ
	7g5kkAabJUYCSSCMyL8M1hppMo7qPK9d1UkEGH7RBjCQM+3dwmW8HQAfqomFlfKGmvUgkcL+wE/
	481m7DRdaGA9UtNO9tHR9LzbQqNHK6TIa2kHSgSbKb0xWSw5E4N6/wCYS9ysQHFw/1CIJQjmzsg
	0QdR0w9BKM+ya+wriE1/dyN3qHms6AmfTa4UX7mYRyLBp3HM72n/ljxx6LAIHMHmg7Mgwvum//1
	+OJzSjwuqbToiL2BRTAXyoYw31WaYAb4jKLrc2llW54TjUq3qmGxk3F/Nk5nRBIqzJuYcbua/V3
	zwSeptf0PTpqiyW39s5iRX2aK+KGPl4cwpT4Kmx3iBz8Ef1JrUxdQho6dGnuNSuvaH/wobKWlK3
	F9oWXKNDNLC1Kh+wI0/h2iG/HZhXhq0QPD6GNKHgC3k+97cd/gBUuD5pzNzikejHfvVwZ9Q/ls9
	otYQYLTtOxyDBLsni28zJ4MuKpmTkhDq73U=
X-Received: by 2002:a05:701a:cbe2:10b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1c9b8c27c9bmr28893673c88.24.1798749073977;
        Thu, 31 Dec 2026 12:31:13 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm106770349c88.15.2026.12.31.12.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:13 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: hdmi: free the IRQ before cancelling hotplug_work
Date: Fri,  1 Jan 2027 04:31:07 +0800
Message-ID: <20261231203107.3228185-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_123114_889578_040D6874 
X-CRM114-Status: UNSURE (   9.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi_remove() cancels hotplug_work but leaves the devm HPD IRQ
registered until devres teardown.  The IRQ handler can requeue
hotplug_work after the cancellation, so the delayed work runs after the
hdmi_context has been freed.

Free the IRQ before cancelling hotplug_work.

Fixes: 724fd140d568 ("drm/exynos: Debounce HDMI hotplug interrupts")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index 4cf92f2..70a4f2e 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -2091,6 +2091,8 @@ static void hdmi_remove(struct platform_device *pdev)
 {
 	struct hdmi_context *hdata = platform_get_drvdata(pdev);
 
+	if (hdata->irq > 0)
+		devm_free_irq(&pdev->dev, hdata->irq, hdata);
 	cancel_delayed_work_sync(&hdata->hotplug_work);
 
 	component_del(&pdev->dev, &hdmi_component_ops);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


