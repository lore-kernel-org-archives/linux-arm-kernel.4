Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE5C606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 16:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R5W+9c8R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fRof6RI/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=; b=R5W+9c8RsrA+4wgZp4HbLFgPGE
	6B2AldS6JVP59EykMRSnxug+ptk/ePN1bIOVbM978ECDenE+Y0gyUOcCoj0XUK4YC3xFCGAX0Rk4c
	TWiyqDJrgEr94YuKKaGektKsDhkv6L+d2cQpQD25ItSW61OwDwofS78+BJ7Eyvl39Pi8bak0Sufx/
	3vi+hWgl4OWWtVxZAPuEEAwdqBM7ECqLAvBObiTZeW4s8AGobWEGM8Kwif9MtALHf8BWAo5XTDo83
	DiBMzRBw5Dh6cDnP+MJtaPcp58XEuC0NaudoeJ1cyC1T4m++XfoVNCVBQRaXiRm0L5czwr0O9PaDz
	9mTDUe+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb1c-00000003AfJ-0Hag;
	Fri, 18 Dec 2026 16:41:44 +0000
Received: from mail-pj2-x09.google.com ([2607:f8b0:4864:39::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb1X-00000003AeZ-16uL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 16:41:42 +0000
Received: by mail-pj2-x09.google.com with SMTP id d9443c01a7336-2f47db694b9so8887685ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612098; x=1798216898; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=fRof6RI/r/wQrbm1PhmBafqx4QjTLpg1Uw5NOJu2SZkF9Dftt8MB+NutctJIDmf7Nh
         7PcWka+T/tL5cKVM2M7CHJ3sZhSPQUtLrrwSPkVAQ977TgCBZe/L0BI8Uysq+TdkY0Zx
         BmxlKMEuCJUBYPOVKhw1wEYmVojf19iYOPhpGGeUOUdGeICc9UE4ZJ3R0DMUfBzQl9Pg
         UVe8DDR5k7CCnIBDPzZXUnubUO6L3FHZ6yUydt/Cib8cSkAR+qV7RrLbLpGcK7hd/9uW
         2Ayr+n+ES/dorvZ6xAlnpkf6Qp5dJnO26eWsp5yxSCK4AjfJXaNZhaapE7rA3gCoTv3T
         NEzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612098; x=1798216898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=RRM3l5rmMt1ljzqBagjeqWkSwwPrbwH39ctQpbsVg6MCmHGCTzdiv+QZGMFlvj5GWi
         E20aCMzG958XRbt+tUYbU9AkGfiCIXpWdlJsIzUXcbsDrXM3HuHWtVZvZGAUtZdqY+N3
         btBG/bxzBKfFKai3U6sfEbEyAF9TjgadQ1UxRJcMExvVbzJMt7MEfUFnlBWetU17CPGA
         ns7RTUIC5HGo4dCnNpmNKew6XlmnE0hP/90Zo0ZqIDNVK5pnaBkmM2tXHn3rA4NuSbH1
         pftIca/LTpVYWuZzFeDAMMrzThQyKlf2VxuT1ZNpd/n9EwyjzG3u1cnK5GsvIyhcpFN1
         HBwA==
X-Forwarded-Encrypted: i=1; AL+hErGA0eMOXZhE6JU79xsmtuI5uh7wDrsvbfMOiUwEoJXVlJBwE13apA0C11jD4v4tdokS9ospqk7ft1Omwpzf2/UP@lists.infradead.org
X-Gm-Message-State: AB4q+uHhVQCEkUG5CuOuY3PYld9Bm5EWJ8zs4FsYIM7mDNNGVMxm4AjO
	pDNYfCcVcFYTtb5yGl5zzPRamkrBkdwQPV0ZxTRNWenS3/QSq3YW9xGg
X-Gm-Gg: AZFdTZeJRHL6ikAj+yRHwx5JZAqcH8sMbqHnxtiTAMAHVriQ+rKelAEruQDNy0bSB9I
	+npMneTtfzzkG1BHdGVZ3CCQdpsxgKcmVgzSW4inlLe4Dr5MWeZTUaAc/cvGwsoCUZjhuaRcDOd
	Qqw5z/KPRZzSP7devH2ub0d5p6SXxOLgQFEaWxFmb3xrAV6fw1v3kuK2lCzL8AoeSQPj6/fZZcr
	N81LtXKx9DkPmA6MiT71ey1ZIWAp5if7PZVokfAYRk9CPz07Vhlvzk97wUpIhrpMG1XV4zzmfwU
	ZZqV4tNywFOJQag8GkAAy2fL4VcJEb6NmkTIxBOYWOw3qsR529VfNEwe3/d1TDcwyNEV9sGYnBH
	fXb45DCN8Y54mF9zrxZxdPutY2OT5mzhUNFroKgi5C2Y6ZZkdtrgcWhiBds940oIQ+dv+0+j32P
	ihON0VuCpW2Rbx+p/asChhvAMzaBjwtpH+nE4gCJDvYObJKE4RiBBSNfV+UUT+z+8975q6HFJXE
	96r3tPwWObjaigp4/0p0juZgNLVdKrUJ6vjfL4y8DLZa+IMT+58nIOLW0ay8qM/o3HqJxbkTiON
	UXHevXaF4La/MRA4HVtAh+qd0XgDkKOlQtDgKT3ut1i+eRK8fToOPVpdZdZ8vj5mNSPq9K+VqWc
	ylWOj
X-Received: by 2002:a17:902:ccc2:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f56b6c08aamr25094485ad.64.1797612097561;
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm73442825ad.40.2026.12.18.08.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
From: l1za0.sec@gmail.com
To: s.nawrocki@samsung.com,
	a.swigon@samsung.com,
	djakov@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	johan+linaro@kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: exynos: register QoS request before adding node
Date: Sat, 19 Dec 2026 00:41:28 +0800
Message-Id: <20261218164128.4065204-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_084139_307478_7FA21650 
X-CRM114-Status: GOOD (  13.39  )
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

From: Haocheng Yu <l1za0.sec@gmail.com>

icc_node_add() can invoke the provider's set callback to synchronize the
initial bandwidth. The Exynos callback updates priv->qos_req, but the
request is currently registered only after the node is added. This makes
the update fail and triggers a warning about an inactive PM QoS request
when the provider is probed.

Register the request before adding the node. If registration fails,
destroy the newly created node directly, since it has not yet been added
to the provider. Keep the existing cleanup for failures after node
registration.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/interconnect/samsung/exynos.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect/samsung/exynos.c
index 00c81b7..107f5a9 100644
--- a/drivers/interconnect/samsung/exynos.c
+++ b/drivers/interconnect/samsung/exynos.c
@@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 		priv->bus_clk_ratio = EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
 
 	icc_node->data = priv;
-	icc_node_add(icc_node, provider);
 
 	/*
 	 * Register a PM QoS request for the parent (devfreq) device.
@@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 	ret = dev_pm_qos_add_request(bus_dev, &priv->qos_req,
 				     DEV_PM_QOS_MIN_FREQUENCY, 0);
 	if (ret < 0)
-		goto err_node_del;
+		goto err_node_destroy;
+
+	icc_node_add(icc_node, provider);
 
 	icc_parent_node = exynos_icc_get_parent(bus_dev->of_node);
 	if (IS_ERR(icc_parent_node)) {
@@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 
 err_pmqos_del:
 	dev_pm_qos_remove_request(&priv->qos_req);
-err_node_del:
 	icc_nodes_remove(provider);
+	return ret;
 
+err_node_destroy:
+	icc_node_destroy(pdev->id);
 	return ret;
 }
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

