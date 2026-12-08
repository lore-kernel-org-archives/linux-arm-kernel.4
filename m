Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DF7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZgA1fJ03;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7XeoNGA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=; b=ZgA1fJ03or0UvX
	1izIVjzX4CywsInm7+k+IJsaXOygqBYR7SIjsXvXOoMCgmbKmSJVQyVngNEL3hJTaChbo8IT7kVv2
	svVkxtiaRruE8vt7unHWSrcaBoGTRkz9Xa1IEqIMXbC68HmR3uVbKDHce510EOoMiLL6ksrt1ThF0
	37w+cKBvDRs0yhAHSbV4LPF85xbztcwUcoNN4rrSuo3KvNC/Ule8s7yP+sPiwnqgaOZllkC7w/ZKo
	ycF6TyADlrdD5wc0M0f9PjeQ3AypBavXx2VPc/vThPDmYfUPcznERA+cGbUUcuX25qb0r/GKPbyf9
	rltAS4gJwIzoMZwr2Rdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartj-00000008gBa-0roC;
	Tue, 08 Dec 2026 09:54:11 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xartd-00000008g2c-1Ya1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:54:07 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso38261245e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723642; x=1797328442; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
        b=C7XeoNGAFyF05WknwkLI6mk1tnVo6mPqpa4HUxjG2lITKL3+2KPko87IBqsfjWsAk3
         b3cRlT7+9qlY4TCt3Z+/0kAoAnx3FKZFoamfRFYuSITC08wkMuiCHwZoR27kBYN1TeVs
         4iRJFokhyNfPPfylFlKr5Uk9ANeAX+uyYft9FenIqUsLzU4QM7gvJWLTAuBPDWcQiUtx
         Jz0U1JBwc676LvM/LIBBSnWcaaitNV9a7ghuZ6FpW7BBiBY2roG8QE+OBoVGzeTjpFCh
         tnMwDJGeNckOAKgOF+aoPpuTEjo7HNLf/KJc20YRJpqzt4oGnwKZL35Xo+j7Hl2eaMJc
         0fiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723642; x=1797328442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TSZrfQ0/mUswZ8jWA4I6OJvE1wxxYw6DbfL044V6eQ=;
        b=q3QD9fLpH1YSmGlVv3wxobDw1WKi6s3no2mPDqkBAWfUdFcLJIyg3Zbsc7AW4QHbVh
         Lc8luUr+qjrPFIaGtJufsKd4+YBqwXQ5/H+qilAkfMvjohRTFGSnDfPbqfVvS2AKM/33
         BssMQVg0P5gAAFRA9NW+lp9Uy/retKxSd7z8H6KvAGeQjwlyvsM5Ylgcd2UQxNBNBIoU
         8ziJ80RFzHReaOc9BUzxQzQpZgE0CEvI0CBYOu7oCfjmlhB6/lxk5jk9d1j0j2k404Yi
         W2qpZtJCI/rIYnW1CWnrCI4YLXLQQ2nD271N0d+ePtKS2yHg66rukekoEogHnLYOzyQ3
         +8aw==
X-Forwarded-Encrypted: i=1; AL+hErHUeagGUaKQCp99pUXEYifagqH7kJ0DoQchpApFrklQ/wRFmGHJcHWLbS5n7sN/qMtKi2qWa270yLeHct5WmPa8@lists.infradead.org
X-Gm-Message-State: APuU4Z/6cJZeNdUP2ZKzlN2NVbXPanQCukpzRi190dUG2sWHsihmE+Nu
	a+XV1LoJ3UYwbyvQel16JW29EyhN0euVmZl2QL4kxQnGVyscJjqisDk=
X-Gm-Gg: AZFdTZcpS8B9avyObWr/k3AZHrwPnZv73IHZ7H2JyJJqLLpZomzvS4ywyBXyAxdGQCD
	q5h9kd7edPNEzI9WpVqJ8XdcMRwrJr1BQ/BA/qA6pyNSFYG7BLw7Cb6OnOZDDy5avt+yA3PZWF4
	t02aNZqBlUb8g8oQ9XBGzhKeaeNE2l3V4A2tUWhGArAa/arvcA7a0KKKz7gCrD281jSQa+Ug3yE
	deOdrJlhxQR81ffIEOzB8yvCl24QrNuaCmNC0iGXOFWq3+A8r8Pt7oRbcIStgssRBGKErJFsNCa
	pJpWOGa4UdIxOh6xHImica8RBY+la//AF7hSUinAVD+K15xM2HYBsavM+N65zKmFz2wv+pbYa2O
	mVSvN+I+5TfARjzxdpvS8iwZ54VGKGLwWXEYBERw1kH6iQEZiSLZHIIN1ha5xnLU//U+GT3JwE9
	5A1jhZm3vB+fhxAia7CVrwQgVVRMLQ3/7SDndXYbpiv0A+Z47KruXmTeY3wrS2tOaqiVO+bxBwi
	SWybSyG6ByU/3Kc/mtiGF+9hx0u/i2EwlGTAdF31hfsRWNp+03XY6bjWuFrZ3waWC4EWiZnlfI5
	rdYoOiRfAJ4gQFjaDUywI4A34hMes+mItv+ZbqAZCAIHIWlhqcqqpVs61Lge3wa6fuSmzZ2ikJ2
	5Jm/2WHMoTx0bVNhGcdRErv8xOAz/RUeHlpt1UA==
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr288675855e9.8.1796723641830;
        Tue, 08 Dec 2026 01:54:01 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.54.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:54:01 -0800 (PST)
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
Subject: [PATCH v6 3/3] media: rkvdec: suspend the device in remove when a usage count is held
Date: Tue,  8 Dec 2026 10:53:40 +0100
Message-ID: <20261208095342.67877-4-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_015405_475728_491210D4 
X-CRM114-Status: GOOD (  17.56  )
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

rkvdec_remove() counts on pm_runtime_dont_use_autosuspend() to suspend
the device before runtime PM is disabled. That works only when the
usage count is zero. If something still holds a count, for example
power/control set to "on", the device stays active, the driver core
marks it suspended without calling the callback, and the clocks
enabled in rkvdec_runtime_resume() are never disabled. Each unbind in
that state leaves the enable count of each clock one higher.

Use pm_runtime_force_suspend() instead of pm_runtime_disable(). It
disables runtime PM and runs the suspend callback if the device is
still active. remove() has already waited for the running job at this
point, and a job drops its usage count before it is marked finished,
so the count overridden here is not one held by a job.

The probe error path is left as it is. It has an older bug: when
media_device_register() fails after adding the media devnode, which
resumes the device, the suspend callback can run after
v4l2_device_unregister() has cleared the driver data.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 81686fe322cc7..9b22dc6a808a3 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1921,7 +1921,7 @@ static void rkvdec_remove(struct platform_device *pdev)
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_force_suspend(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0


