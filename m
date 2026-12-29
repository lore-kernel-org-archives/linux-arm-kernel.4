Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D99606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ALJ+lbj+;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=EyEvhFZ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=; b=ALJ+lbj+KQ5Y7Idr704+lOAmrB
	bMfqubvFRqqCS1ER83CH5nIBDnhA5BC4kSz2QjMEETTdf19kg7QYvOT4cGzMPF1BkSXtLEzkP79EU
	5YcKzpkgNsVx+A5L+o/UrwsIr84yO7FpisoDqeZbDh719oSpwzUMLTehOzaqm7iJB2q/0o3LgyT34
	Nr47YXnzxWVBd7+uzdZjyz9VSboIeMLyUGeaKTsrKW48Zvlso74ZQAgDzdVCU7zh1dNtVymOiY/pV
	g9AAyVMVLybIYMYHFP2AZC8fBprZu5oxZYC/TV+xBzSAjjNW7SITLnNLEagYZNYCHH0KuWLQKP5EY
	wZTBxcjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xib40-00000004MjE-2Uw4;
	Tue, 29 Dec 2026 17:32:44 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xib3y-00000004Mif-0iEi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 17:32:43 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so1379604f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798565560; x=1799170360; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=;
        b=EyEvhFZ6FqbhAfuRb6MEEEdC+BeFmJ+3vihaHcHHH6d8OmynYqzD1q3wySB6JtER1m
         erD19jgTFsgauicLNskFkdNxykZVx3jXV/tfkWTJ5oGaiJ4TfLbAc9vrwMU9hBvMJtvl
         95luYBb8bVNKqXy5cmhw8FrlGnDCZmyrOHLJw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565560; x=1799170360;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=;
        b=QlaBUg/V6lLQwUdkq88gsWHZyP7ChDuwRDoqBYn4bgI5PnbykiIXIfQq8TDPVZoNYL
         M6s+R8nWWf4cT1dhHTMUbe+hZzmJ4xTlyEaIPGi+Y/wvyx/WTlkUi2X3mck1nBQHHUIT
         4q8JtTP0OjU6CWRCtpAd5HMG04AGhsG5VEEDaDgSt2vzRNebk7ClrYKujcUECSGiWyVZ
         GFOOMpmnZXwmoKWcPO0vtUoDDI3lJpAOx4X6DVRqwvgYhbFx/A5Etx/6l0XfvYDRMNcX
         jnNPaau9FLQXiGbbyfEt+VTxCFcPhV0UZ+PLsYMLQwwGUtmI2mUA84mk5W6ntIDOaGU8
         ZspA==
X-Forwarded-Encrypted: i=1; AL+hErEP+SjW2ZIFUJnbDw1yENLjiVbW2a4UXOO3ZDabRsAqNuIWCMoaiFvctS9f/UbpF+3mG5M7d9OiEEY5y1UwU7BS@lists.infradead.org
X-Gm-Message-State: AB4q+uGe/hVxk37ET+nOu5rzOE2t1vubq8+bJ9ZvJEEV4/7t0bMRG+ul
	YIBiMq6dlHtLAQTppcR72Mqm94gyzfAKB1A2MCn/nYC5Zl4BW7x8Qu7O8lIOxLqwNso=
X-Gm-Gg: AZFdTZcbIfb7Lx/ZcGsdTnffzk8lYE6WgQ/sMNgTNO0TOOrvbQRO53EqUvCjI8peYbK
	MVc3oPyybg7v8XMW49jRgpUs5tyh54i0L33JIm+qxrSuK7ZAOLSyvn5+z1EPdDnCiXEUXZOVaan
	d5hZsk4iiEgdvA5g4UqCqbOMvmJJA69to/CqoOKfOgwMBaYIuSXpzosWpqIytkvRRbbdXMZJlU4
	tsDu8Xzbokh1eMdZD8a4pUkhWbHKCiz7VnAshAFEmv/tvQevTIpbC1IWIRncadx04h+BbyNCb8a
	xI0I5/ZBWlGwuJJIzsWrh5k86HRJmqsgDfiqbqEnnNJhOlv5JzD1NHX1cr1GUHU+C4kTr0QUBcI
	Yre+qN+IvAwjTQXyJbtx2dZHlMV0mUa4CIC6MADtdt+gRcVN0a3OlGeFIDUjav1uV1VmMUtFpCc
	wlKqf4TP3eSU0h1OUBbA2cRb21e8glGkG9BThhJmGSSKuCsYsQTRtzsHKvyDj6KW/GCcLsfze1t
	7qVbIaeFOCNimQSzKuoxBgELg2FQ8mgQHkrgCwvwJDHUqzRWsevd3kQyOyT9A1i0WAHiyEebnHp
	4IFMnIwCQfHJvLHVwdk4rlJ4uCkbVvsGgqRnfDInfAGxD3Rw1QCD9UGIPtfd9mqoZc6rCp5n1E4
	UAH48WcwdnUiEGst52x3PVU+h4OMXMKGgdvctHWDcmB03tYTLlFJRgWRUcObWA+byoA00CSu2ak
	2aUeLR+i83AwfB1tMsDXN9SlgHtftlRDhz8m6bAERVet+HGVNCgoJXA9uYbDTpEP+zTw==
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr387243335e9.0.1798565560108;
        Tue, 29 Dec 2026 09:32:40 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm66924770f8f.9.2026.12.29.09.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:32:39 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Lucas Stach <l.stach@pengutronix.de>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Vitor Soares <vitor.soares@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 1/2] pmdomain: imx8m-blk-ctrl: Run the power notifier for boot-on domains
Date: Tue, 29 Dec 2026 18:32:31 +0100
Message-ID: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_093242_240466_2174AC97 
X-CRM114-Status: GOOD (  14.01  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The power notifier of the blk-ctrl runs when the bus domain is powered
up. A bus domain left on by the bootloader is not powered up at probe,
so what the notifier sets up is missing until the domain goes through
a power cycle.

Run the notifier at probe when a domain is found on.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- New patch. Without it the panic hurry levels of LCDIF and ISI are not
  set on the i.MX8MP when the display is left on by the bootloader

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 4f961dd74c09..e1990adb05a1 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -470,6 +470,10 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 			goto cleanup_pds;
 	}
 
+	/* The bus domain was already on, so the power notifier did not run */
+	if (boot_on)
+		bc_data->power_notifier_fn(&bc->power_nb, GENPD_NOTIFY_ON, NULL);
+
 	ret = of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to add power domain provider\n");
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
branch: imx8mp-media-boot-on

-- 
2.43.0


