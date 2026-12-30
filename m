Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F1D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 05:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j8Pu7n34;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LnV9WmrZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=; b=j8Pu7n34YmAf4T
	tiDGMuJErb5t9QYz/vnEINBdwoLvJKPF/EcFgZASwOGcQ54BplV8l6nmIJOqyV9m2sGOmpUqoeHKv
	IDoSxIM3k4mSBM/qP11xV1jFgNLj33G/jjRyRtBMKlkkIOYEUN/rwHn8BpwMw34rCXAP0PLynlEzi
	Ii2Ix3j2OrYH3LVqmEVQEVnAkEALMt+34xmFRxQnwKeY6ulhIv3Q7Gxz3vssoADvJG1z0vC6uu9k7
	3RUq3uuN3Ur4Ri2aggVgVfPpY6sJamZgk7L401Xwdl/mY5cxLzUFlxnlZbtnQIO1wlhnLrIIzn9VS
	mIgT+B/BSvlTSt/Hvu/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9X-000000054Du-0bro;
	Wed, 30 Dec 2026 05:23:11 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9O-000000054Bc-2iRI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 05:23:04 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-75badb9eb2eso328012eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 21:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608181; x=1799212981; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=;
        b=LnV9WmrZlY7MgFrLm/JwBkvQ/+gHZ0zjnKvSFDE5Pp1An3njQ4lxnNypGRq11vUyOw
         fpo+6H1Wd0wRXMJQ0APnqOK73cNJqmmU7hty4LXdxj+lJgG4F15ejsA2Uenx2EMqTbNN
         Oh4JEJxUy9b+JZd4Gn1amakeijZz6blYXLH7DHxhJc7FQua0gMeWG09IHrs7o423rFiZ
         LPWyJF/5vnX3vwzbaZ7+H2l8beKy0avdgv2Iu14R4RAYOhwcLBKdYEcO9RRPD9wSf+/O
         rCI5hQyFO2mGIfUR1kcmYLRwbeer7TzaJpc8hSRZOwP22Zmdme01bJj3kDp5JfWhXTJF
         7zKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608181; x=1799212981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=;
        b=fmRKIyfeH+V8E1mXaEMo95l9S4MS7gWDbiXT1e823i8WTMMXPS2Ui0YVpYIeHeoPfB
         +yR7CgHpJ1h1XZFqFJ/QzkiTS3VBQytFztwBRtM2Lm36wFeHBlO+6nM0ypDwNZNoFQtg
         cV9YVKGqKu9ND0A1hbpJ9yWYiFk1lAMBhmikEZFNubmjCHxolVUorUEwk6T5AonoRZQy
         ldw1B/Mm6ndKrVm3nqsD1p+NDcVrr/cTmI4ORUzT8zj0nRtDs9jyJladWm5uCnYDfgXx
         HmTVkl8d7tlUrQXlijW83z1PwwO/9KE97h9m8RqAyGLM9fo4yCPatDDe+1i8NYbPgBl2
         k4/Q==
X-Forwarded-Encrypted: i=1; AL+hErHImHr7l6v4ZZG+e7rVrP/VLNlvC+EMMFbK8jfPfDyAY18IPhqRjJvZgzzkRjjwwoDA+zWQimBrBxnqaOoYGdGI@lists.infradead.org
X-Gm-Message-State: AB4q+uEw8Gefv0vKRhq9bCogzV+FjzQRK62+Dm9MKTCN3sqXRcF4gn15
	EpD8JU2vBydjfhEeTF+8VxShvMMTcVA34daY51QR0vl/ZMI/hmavvMX5
X-Gm-Gg: AZFdTZclfC0bkqn5WMxKEygntqQpmz01QKpK5SeZdGy6aAdAu7m0WEg9sr6dAaDXv9h
	WLrZSiwltf30cFrYZ8YWO3/06O+4AhpxkeYL3X52qwhLJUQkwaONKb8ed8FFcfpRoeINlCOvW8J
	To5dKJeilscpn5+hA7vzhFoqCDHa0vG+RtFzt6HuxPNMzlcoAVVu6CwFqgpw3bzamUCBzYZjjrE
	A2e71Czh774dmhfGmU+nyaUzR/dRW4tkjLI7SdR0+6Czq90Ea+xCq0Kgn52+I16Mf3NSbM2+ylL
	ugdU+Rj9JTiA3BdX5Shn1YAQ7gZvfA1qUOnA4MPmDktlo7NhAvqRJd5e9RizrvqZdVfAvCLhL4h
	b7OQAaHIuQv0dBheK7lLUIubnWQa17ArEeXHJaAEo6xxDZCu/DrPCi3WLO4re+uH/Uje4YuR4Sk
	C1SeISngYJ3vZRbjSONgsChh6hh/+j+Bz9176yEbEa+n7o3iZ3S8dXgHLYdUOayXrzYZWk+jEU5
	OT1LmVwgnRazgTc112MnZ2vq0P+plFjOKLdqFND/G/FtiTsiJomgEpa/XRZ3Wf23Dxkbp5QqU6R
	ZIi5PsZVszdM6kX6oV39hwKYeo5qNtiktOQ3Q6SyZZRdMBLUr2ppa9mkDHcdOvyA+k3FzUuSmrv
	T8dP36CzcC3+j8d61ZA6ILRq/ZoqLpV1PHxOR/ltyfrpslKwmm23rHT2QEXSyxfKm1FOCMqH4sk
	WmTaSsDks7QrAm
X-Received: by 2002:a05:6820:c746:b0:6dc:8f59:6ba7 with SMTP id 006d021491bc7-73ac7ca3711mr13014764eaf.73.1798608181438;
        Tue, 29 Dec 2026 21:23:01 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:00 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/4] media: stm32: csi: disable runtime PM when registration fails
Date: Wed, 30 Dec 2026 05:22:45 +0000
Message-ID: <20261230052254.667640-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_212302_690156_A68B5D7D 
X-CRM114-Status: GOOD (  11.65  )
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

When v4l2_async_register_subdev() fails, stm32_csi_probe() returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on this path.

Fixes: c631dc74b069 ("media: stm32: csi: register subdev only at end of probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Two other posted patches also
change this driver: patchwork 14738665 and 14628544.

 drivers/media/platform/st/stm32/stm32-csi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index c2b506e46f16..591da51337a0 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1052,13 +1052,15 @@ static int stm32_csi_probe(struct platform_device *pdev)
 
 	ret = v4l2_async_register_subdev(&csidev->sd);
 	if (ret < 0)
-		goto err_cleanup;
+		goto err_pm_disable;
 
 	dev_info(&pdev->dev,
 		 "Probed CSI with %u lanes\n", csidev->num_lanes);
 
 	return 0;
 
+err_pm_disable:
+	pm_runtime_disable(&pdev->dev);
 err_cleanup:
 	v4l2_async_nf_unregister(&csidev->notifier);
 	v4l2_async_nf_cleanup(&csidev->notifier);
-- 
2.56.1


