Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25458606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eJVu+GQQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iUgsZhAK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o63tlKxv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=; b=eJVu+GQQTL1smi
	LMu38FQe0zqSMAHvPwA5TadpC7Am79rax2rIN5ahaBRNgkiprC7s1nkUCfsvqkEkEj9Qk87z6nNb/
	i/1bt+yq/f3mQxSR8Yy59ZIElheoivf5jap5nRLGMxucpu6RukJLI6MiCA76oi2bnYZ6hQd26sn0C
	LY7/Q6TNDn6Bbsn9H0SJq5nOGJkWGXBvpZWz3ymdHefel22NpLaQ4qpZA44FXMlGf9yf5bC6eLvmq
	7RwZ4e9E2vGwIql5gcdqrILJFqhZWXgFbAJvI7HfVdOPUMQ1gsvNK2/ZrBUe1Asp32iRAps8KfDs2
	nbMNTerdmYt/7HXUN9hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOiN-0000000H8h3-3g8G;
	Fri, 04 Dec 2026 08:32:23 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOho-0000000H8Va-3GaQ
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:31:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=; b=iUgsZhAKV2wGu3HqkOrDFhbMbQ
	ItIICWzKmMTqdMZw9dyINVtv+p47rnKc4PYecW9n/w4VWZINMnpGTOd7qE+F7SLWcpmhL6vrUiTsj
	oCXuRuoj/ohbemoJavX4sEHe5f/RDY/OUTXvCjAghnCt6nlihtQDjmz1WP03Rf3slHteMI1lut3W0
	spzlz7bonOIiTzsM+78/fPExHLHJJ3hjsxpd0BFgiiqfFm/pT28iWLL0pp4KQAjxVhySCMlS8yD/t
	/sdNPRFFqHarGmBTkToIN0qjIedd+J3jGpSfaB2XzyEXHPNyQ2kJJJKHBrlVzv0g8os8eAAsuCZlo
	N1qKSO8Q==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOhl-0000000EAPs-3OLx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:31:47 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so4009785e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373103; x=1796977903; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=;
        b=o63tlKxvlYBtPFzAWLbzswdU02UL/+gEOUzl+8/EPBb0iKHLupR5xtpYZ+AjoGcQcf
         nwAEt4MEOK3yW4en0yN9D46mkV7/wx5fEYZj0uWLoSOt0QugxwlP1cDTWvP40ox6sWDz
         AiYouL8DRzRkcfNK9ocD5NTNjxkDRke7LanMckW17juOHZ6UIDhcGQN/gJjYB9GJ99Vn
         muF3sd8eVxhZySwMqcI5a0sg+/PA2DK6fmHZ6wuMeLBLTU00e2VdR8Ui6eVZadZrBczq
         7sllj+447+iToWeo+ljqUwthxJ19lOa0+inZizY9/zGb1hcBfn+GgyiSwj+O+GYsEywz
         oYKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373103; x=1796977903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=;
        b=qehClAlxIU4lht+/0Se7q9kylGdwGGTN1tYuv5nyBRFCUFWiudXltOSeQ2USJoddU6
         oPrcbzV6kvthlwYoWfSM5kzZz2OWBqBn1J5tQ6u49djhLKXY9nc6i0XLcLgQDnJRrQaQ
         SncGL8qjlLAN3V1tJ02Zvuo16/a2GqdAO0v3SN/Ws8oLbWNWqClPXDADFh4JrYj3FSI0
         m4yKfe0UEefc0JVz4lKYCtHVZMF07FlQNdnwddoA5VjBiBSMljfKjHR6JRchlw+DTi2J
         o0SX/p6UmKP4Ax1u+fnROzosIXsyFuYv1MVSOMtW0MU+Y+DwS/bdQYPpt+m5LOhJVYZK
         1/dw==
X-Forwarded-Encrypted: i=1; AL+hErHD4XUmVky8RETon1vPw4eTa8WtRUlKK+EPZeVr/tkEsIj91nAVgD1jxdobchh6rnLWdEJ3tLDgqaa5Q/6usfTT@lists.infradead.org
X-Gm-Message-State: APuU4Z9So1NJiofz1GMWGXztiQh1nKBg816GSX36zVnNpnWBISbC81ws
	MWmjQezuqj3vQMO2DuFgdvWb4+QGpdOc5IkX52wAYfMuc/JM2r1m5wQ=
X-Gm-Gg: AZFdTZcrEP6a2vm/UvBpy4Wqof9NYTOnoSg4vRMlKeMxHyWiiZcBYCEzhNHQgosDd+6
	y8ezJHFcdrXjJVGH6c3sSIQdtPtHTFLzV/7filLTxj8bQKurtLmkvk6O3MPHUvAym7LDwajkLmu
	/zClmkkSLfrxSfNn5iq1Yf+JnN84KO49/dk4JPH1P3CJSKQs9NsiJNQyjHrEhJDeSIyGl6hbYmA
	5t3Ets2EPckugJzMl7Y+nNaob2afWlXBxKebUkDGV87c7ghLLa/LUkbW0TopL7PeH6Ez3lwH0GK
	igKhScJJIt9EzK71nFwFOjKw2s4XJFWDbQneVCTJIam5MzKE2QEvxKQFojYeVYqUsNQsHNWP/RX
	Hov6T+/lT6+beaPk5VWci0MZVQ0PtscO52aaR+20GYlKCz56l5/lXAfiXjQZ3dsQEIcl01Xy00w
	IezwJ/MUDaeGA1se1bInsH0IemG9lHhw6XPA1onQ+fxp7fd1RzUfsrVHfBGc1aVzpfseXEqGVwM
	PG5fw1MVkQ4XIm29v6KQczWzp+69GYaHtCngGdhZKLjUZfnkNf/MvxFjZRMKE4uTThflfh9m0b8
	xeWiIYtUSz0fPY1orbWfvFxWaysQ5o8s950aY+m+7Tc1ZN+t0tvZ5LHd37P89e3I9N0dP7oJ7Fk
	tyOjeN4OLBV65F2tM
X-Received: by 2002:a05:600c:354b:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbeb8d48dcmr19806075e9.18.1796373103323;
        Fri, 04 Dec 2026 00:31:43 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:42 -0800 (PST)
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
Subject: [PATCH v5 3/3] media: rkvdec: suspend the device in remove when a usage count is held
Date: Fri,  4 Dec 2026 09:31:22 +0100
Message-ID: <20261204083123.30740-4-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204083123.30740-1-pavone.lawyer@gmail.com>
References: <20261204083123.30740-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083145_784088_55511036 
X-CRM114-Status: GOOD (  17.92  )
X-Spam-Score: -0.2 (/)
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
that state leaves the enable count of the five clocks one higher.

Use pm_runtime_force_suspend() instead of pm_runtime_disable(). It
disables runtime PM and runs the suspend callback if the device is
still active.

The probe error path keeps pm_runtime_disable(): the driver has not
resumed the device at that point.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 8a0967f6f6895..476b545c89db2 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1908,7 +1908,7 @@ static void rkvdec_remove(struct platform_device *pdev)
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_force_suspend(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0


