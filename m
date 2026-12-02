Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759D4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TPbKv1KL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fs0h/JEb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=; b=TPbKv1KLqXix96vFUfVqFvV6a6
	aEfFtkX/hnuERC6W4bb0JmICB9a64LWQlDSUKJ4FBIgR8dzslULw5YVNTnGgAH2wfORbLMU3fqvgQ
	6mZDasW1LxmaNEokkZJlHUKxZX9i3KyURnVtkbuzdoxpMNUZ6p8yV6JuWC2d+fxdISl2gPKOf+AsQ
	plb6b8Tj3rgMpyFA9pZi6P0nq5j9WugJs28u0WGovv53qVOUJk7yK9twOKznRChGLNJU7jTmZ3Nxc
	vnzWlkYBqn/OdGtWvOlbKA2cAfZzrp1mtunC9RQ7VjK4pkkpuONjvekRwOSa/JhNmzAsFgf72MX+e
	F+lxS6yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfhe-0000000AecF-0pI1;
	Wed, 02 Dec 2026 08:28:38 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfhb-0000000Aebk-27JT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:28:37 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-14394530ec6so8549345c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 00:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200115; x=1796804915; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
        b=fs0h/JEbozJPnll2kBXeBNd0RfeZB5FVaWcIYcrwEXwpz5cooCMHLxEwSZNxnP0NnH
         hB+2EmsYJngQVAKUsIziAKkvqCoTqYH1cE9VcfBq9H+qdlzVoU881j8mAJuIHszOM0Kj
         lVV/4TP40Q+IHiH+fuIh5MUxTHzgiFWHfq2M+tM4KlPcjsQfK+jzbmczHZhrEWyAr6e9
         8swaecLqYDG9HqpC4YUxrUiOqdJCYH97/wcfEzUOHYiS235NNG2SUi7kub68berFnk0Z
         A3drYLchCM2UVDJ+mnlrb287c+CS0DTr545GYgJU61M4ngZuV1lATXCg/UgWfBmaaT5a
         pVUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200115; x=1796804915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31zPv5AiZEBECp06D8Qc76nA+WB9Yx0GCyZMlb5MX/U=;
        b=QbfSJ5MVbCrsA9ucmXDc5xM0iMo5ZgMO7fnUs+peRoRRJDSZhGn9eOq1tLr2xAuiq/
         6oj1CLBIj94OPUa+wlVNjPyEbc69Mb2H8IRdMCuuocQ+1ldu5aSiZ7ucninqOPNtzvm9
         dufvVTut3J9hH42TZbql3UmFl65SLOwvQc2h6iRgRulGxB9tRQiy7B/FUdP8dDgsfUrn
         g1AV+PvUTCnXzX+1TvmZTo5NoeyiXXLiqVVRkVtWek5nfCOxo/fmmfssr6eTty/pPn9T
         zyf39S7mVhu8VuurmcqoJCB/ch9M6VpRL5k0uPveQRlLHFrASTEk8fYpXm6cnNZKjBvX
         l82Q==
X-Forwarded-Encrypted: i=1; AL+hErEL4OLffSELcCq5POKl+IxoatmcnmBE0QEkj59RwWlStEw4j/hkpbbQmxoH6ybtUrO53xk2H/FaxEmw9Hobzm08@lists.infradead.org
X-Gm-Message-State: APuU4Z+HDN610qrec87QDO/9Ffp6jDDULWEifNzpgm1hfjyWP38QAATu
	fmodpcKJnEh0Zont6vAOW3YijradTuxRjnxitugcHA7Ok/vGS/1RccZt
X-Gm-Gg: AZFdTZcyPQJ8xzeooDlxGQHIVIjMqq4AInjI8BNtxghKsUu8qSzbhKP1qZ9GT/lqvZV
	ewN8iDJCCbVpUZwg7BgJLKPgvC+u6TXsPi6cwqmzW+dfr7ua83DPEhoxo5hXBnMkegASIKf90U3
	jdn147PBGaM3LsdQUgekQCC5JLoteNifqEu3x2TPig7YG3FBG8y6r0DAzqdcW9JKUfY0PoI7LWu
	cnq0TC0QtsDpTvpyVvg63NsSkPXnwYDE/YFrLUpN3krFk/1oZUpoHFxd2E+j/xpSBcbz4j9uV6m
	4Zvgvw3kuKIc9qDO7i4L7q6uD4Cs7lVBuMUFCTM6RwdE2Pm+nxLLHJOicRuSJZeJ6LMXiq94f4a
	qf0pYUyTNnmTo8EZl6WKBAnqAf+ExJQT3q2NzuYM7DadGi/Ypieys+HMP95ohnjH8AmEqFYEGqN
	kn8tX7cEQq9jwGdj/7FeIeH2fsGNoAq0p4spWwxc94uyEpQOMUpb2V1uy4uJvK8K/lIRyn+9h1S
	m8y1UDIC+ucZ5K8zzaFM17gJ+paiL5OabfN9ySCpXauCuhGXBJCGYQBheHEINxTpzSGi9TBfBk5
	S7/wK3Y53eQn3Xmcmq+ijNO4gdGqyw1sbLFEtHAKxTBFg5wcqTAz1ooHbHkaNRJ7
X-Received: by 2002:a05:701b:42d4:20b0:15c:1679:1cc7 with SMTP id a92af1059eb24-1b556903393mr41283480c88.37.1796200114499;
        Wed, 02 Dec 2026 00:28:34 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm91558185c88.8.2026.12.02.00.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:28:34 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: Peter Chen <peter.chen@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-usb@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] usb: chipidea: ci_hdrc_imx: link to usbmisc to fix NULL deref on unbind
Date: Wed,  2 Dec 2026 17:28:20 +0900
Message-Id: <20261202082820.3764321-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_002835_543288_D8CF2E30 
X-CRM114-Status: GOOD (  14.54  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ci_hdrc_imx uses the usbmisc driver data in suspend and resume, but
nothing keeps usbmisc bound. After usbmisc is unbound, its driver data
is NULL and the next resume crashes. On the i.MX6Q SABRE-SD, with the
USB host port runtime suspended:

  echo 2184800.usbmisc > /sys/bus/platform/drivers/usbmisc_imx/unbind
  echo 2184200.usb > /sys/bus/platform/drivers/imx_usb/unbind

  BUG: KASAN: null-ptr-deref in imx_usbmisc_resume+0x34/0x2b4
  Read of size 4 at addr 0000000c

Add a device link from the controller to usbmisc, so unbinding usbmisc
unbinds the controller first.

Fixes: e14db48dfcf3 ("usb: chipidea: imx: add runtime power management support")

Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
and both USB ports bind again after usbmisc is bound again.
Suspend to RAM and resume still work.

I used an AI assistant (Claude) to find this and write the change.

 drivers/usb/chipidea/ci_hdrc_imx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/chipidea/ci_hdrc_imx.c b/drivers/usb/chipidea/ci_hdrc_imx.c
index 282314eea..af5485e1d 100644
--- a/drivers/usb/chipidea/ci_hdrc_imx.c
+++ b/drivers/usb/chipidea/ci_hdrc_imx.c
@@ -170,6 +170,12 @@ static struct imx_usbmisc_data *usbmisc_get_init_data(struct device *dev)
 	}
 	data->dev = &misc_pdev->dev;
 
+	/* Keep usbmisc bound while this controller uses it */
+	if (!device_link_add(dev, &misc_pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		put_device(&misc_pdev->dev);
+		return ERR_PTR(-EINVAL);
+	}
+
 	/*
 	 * Check the various over current related properties. If over current
 	 * detection is disabled we're not interested in the polarity.
-- 
2.34.1


