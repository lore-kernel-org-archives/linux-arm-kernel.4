Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73651606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 05:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ygd6+8QP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fu+0YUVc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=; b=Ygd6+8QP3ikyRu
	ee2YWMPRvMjmw3Ed2rx1d2KwdemXTmUcu+2idQfApun46mrEQ1RC79g5MPOn1u/zVuj4NvkYhoxKB
	UyApAxMFboAPbjj8gM5abBof1r+h/uglBViwLlylZQJd0oLwidh7yFSBiU3rwNPGhmor3gp0vCzDH
	5kRHC8VN7DUD3PmLLMuPFAljeCuJXFatOJRpjWVlsEYhGhcpRmeOEd2+yAv0uE+lXYjq8uktc2iNa
	baCYydRzTWIkFtmcQVcYWcEKd9CMMvdaVUPSVsz4jM1IFWPrkyIv/HZ1AWCpfRmuRjbq6h2B6Ah3v
	UsNEHinOPRM4q3A/4CSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9X-000000054Dk-0DQR;
	Wed, 30 Dec 2026 05:23:11 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9N-000000054BN-0Zsm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 05:23:02 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-866a9a463b2so3487342a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 21:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608180; x=1799212980; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=;
        b=Fu+0YUVcDSSikAYOOreDn6j4XjdMw0D+k2npePNplWbT0C+pTcH8NW0o/DIgZtpv3d
         ayM2qm2yqaX31zWAE3YNduH4IsxgBYhjEJx+G6POmgu2EOOjkRGi2vOcr1DFTiO2hV/z
         bhYLCh6ktsQ8tPjc/6+UShxQJFnPVDGFhpFKmMJ1mcgo3bztkG/NaB0AKwQZAV/ceqmC
         bNmtP4Rt8ys0yDVC7IdhChgSEvmzDeO0VZRFG65bs+P8ceK6e5RFplPr2mwIfMfCO8Pg
         KsS8Ql59Vpe3fZT8UlEmZphKf7kwuasAcx5EzdVU5QMEISASEtlAlWqj0yiDv8Ze9gWu
         anuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608180; x=1799212980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=;
        b=HHBojzrgxe0xNXCzAJ9bdi7K4hYpr2NAcUlgk9+rUQCO0Q5tzIjF88yvW5GN4EE2y8
         6adVR/qe65oXIX7YhYVesMFSdVeKeTskJtdBjMr1DHM8NXmjJLoMbvIojPVK3nITp4aw
         xYS1/UWnxlNSbdFAnK5eoQ5R+r02xUiQ5/xQEra1S+6iHikaMf5mWU0YIPrx5Fp8W/C+
         9T2lNGbH/+mZ9T90IU2jgcKPcqtHLCxTtNl4E65VAegSUmAwyzOFJZFNSPtFiJD9eWHm
         x1UPpOROKVSYvc5SheQhwYj3VoIvlu4ZnH7NhVysApDML8K5wkdFIFfqE6GiWuI9rFto
         V1Jg==
X-Forwarded-Encrypted: i=1; AL+hErGCtl+ggsQrnzxITTrMQgtRoSubI/3+01vl4qSy5jDnLu35qZT/YaWYjtR4+W4t3/tv9T1M1WfLJAoAR/suyBhV@lists.infradead.org
X-Gm-Message-State: AB4q+uFF/MccWOr9jka7xGaB0YCDAB/njDE6IgxDpRcDc1nC+UmkVEHT
	GNQt6p1KSvV9dWQJo0nWpnJdYWvL/1I+g9LRcR9S74hlaCRjX2F691pF
X-Gm-Gg: AZFdTZc6LJN/142reqlK3JmfQzvecguDx9x80HxychkwRz/ICPD4LOReSRM5k594IDu
	TrR6EVzr73HXrzaWeUmZgrgO+o6vwVd43Gs0GuH5fXA10ukSjUtnqa0yVzkfqlYOrhZ1i+jTmzq
	SnEZ91YKT7snCWDxP0VDWqWbGyfP6x4Nm6Bg2dmFTpH6fxKqqH4ONwBSOB4o5eDTDU3WUipvLb2
	nJoeMOe38JSsCm9yxzd68q9vp9C99fjjmlFjMDHVi4fngNR94VgBsBOJNxLZOKlR3tOrhIXjI7U
	TjwB/g6DOthu6ZDlHdsUn0CfU9+f7bI9NAl7IWD8Ox6HQSBp7TjYqvPHGUAsSdI/Z/vYA3eXmLv
	X5i8kQuw/A+vhgfNWIjthtks2mRwIW4ARG0+l767fRIPhLzGKjhNw2+Pf9PSwN8n+auR/iLfQKC
	dzD1rXsMr0isedJ1Wkm3nA6PBAhhEci7YAjg0UZ2debpw0j7CtxjYijzW3vH4oOxD+6MAlJJtPA
	qsMt1qH7c5MTWAunYNnEdl2F4kOnnXjKrJJnJMxIoROlSH9LSHJRSmjRiRKFKLs6qKyBi+I7qRl
	g8l4HhwxXv9othKACm5UjI1e5l49xT9EdMhn8lehYFp+8c0M0NQKAtWQNHpXz7aV5Qr+XGtDCEe
	BCWbA8teCoRAkYbOmtgj2fD4J2UXeTIMsBumZX5JIe8bG7vmz3oB1Y6K7ycuITJzGk2NJHMY1Mv
	xDzPOuqPMAivq55A==
X-Received: by 2002:a05:6830:2302:b0:81e:a323:f3bc with SMTP id 46e09a7af769-86684008460mr22631271a34.13.1798608180394;
        Tue, 29 Dec 2026 21:23:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:22:59 -0800 (PST)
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
Subject: [PATCH 1/4] media: i2c: ov64a40: Disable runtime PM on probe errors
Date: Wed, 30 Dec 2026 05:22:44 +0000
Message-ID: <20261230052254.667640-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_212301_183680_2BAEA8E4 
X-CRM114-Status: GOOD (  11.77  )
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

When a step after pm_runtime_enable() fails, ov64a40_probe() returns with
runtime PM enabled and a usage reference held. The next probe then prints
"Unbalanced pm_runtime_enable!" and the sensor never suspends again.

Undo both before powering off the sensor.

Fixes: 03d93f8ed7e3 ("media: i2c: Add driver for OmniVision OV64A40")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/i2c/ov64a40.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov64a40.c b/drivers/media/i2c/ov64a40.c
index 6fa7070a969d..88b27c1a8dc0 100644
--- a/drivers/media/i2c/ov64a40.c
+++ b/drivers/media/i2c/ov64a40.c
@@ -3591,7 +3591,7 @@ static int ov64a40_probe(struct i2c_client *client)
 
 	ret = ov64a40_init_controls(ov64a40);
 	if (ret)
-		goto error_poweroff;
+		goto error_pm_disable;
 
 	/* Initialize subdev */
 	ov64a40->sd.internal_ops = &ov64a40_internal_ops;
@@ -3629,6 +3629,9 @@ error_media_entity:
 	media_entity_cleanup(&ov64a40->sd.entity);
 error_handler_free:
 	v4l2_ctrl_handler_free(ov64a40->sd.ctrl_handler);
+error_pm_disable:
+	pm_runtime_disable(&client->dev);
+	pm_runtime_put_noidle(&client->dev);
 error_poweroff:
 	ov64a40_power_off(&client->dev);
 	pm_runtime_set_suspended(&client->dev);
-- 
2.56.1


