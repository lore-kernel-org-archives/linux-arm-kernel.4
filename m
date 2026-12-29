Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B06606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=He+VcC3a;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qnLIe/NI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=; b=He+VcC3aGEjgviT8DUsrbs7B/9
	MWjOJvCePP22vmrK9CGKCaGivDEke4zJzAkSiGRdNHHiraLO+ZCLQXo8SpeWmHzxKMSCj6Z7Tlv/d
	MDrwKreDlQxPIVkHym+kNL9LBjdXFWrom5b8j22Vu1ESv+EtPbmTJvnuCVcvQ7t/bLnlSdaNCWoZW
	yB6yi0c2LbWNmh6y/W5EQutx9GS5YgAzpaLTSyXuo22UdWi+A0DVsWbAX2u+t4a7gl+Jb0Rnyce9+
	nJh4HYruOxsDJtGsbnDQ9QGo6ivZpSqueFJ+apfKf+QjLzP7SfEpFjftStheiSsvVQgmsQhn/i34x
	cBpVI8pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZoa-00000004D6z-21ki;
	Tue, 29 Dec 2026 16:12:44 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZoX-00000004D6O-27wU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:12:42 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso42383805e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798560759; x=1799165559; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=;
        b=qnLIe/NI5HljQTJTowk3uZK0lYB9qBXLJ2rSxBbUsbPhZG/xjlPKWnI7JEf36mZnff
         mQJcMStR5oQP+b7ggPc5l9jTnQnPOjRID117ty9GxNufs9dmwx+Fz+MfnVALDV8l8Pn/
         n16nb6lwzI+IazQllxNFafmgSxnvq6LSsuTcI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560759; x=1799165559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=;
        b=azLOak1PBlSkIGyYjIq+Uoa6j6YW1lvLjPLzdjP1Roq0MWy7GmlvQ5VrOtpRROzi6S
         4LSQ+ke/jtpDJSOUUMUp4Js2xLyXAzU66exhAIqa2ZLhbaOn/ce6gitNffgd1k39eInO
         gLaEXzLCSivrkZy+rmaqumxBJrDmoQHeIJq4zdOITKO4HSjG6os0H36xZZM93Y75FDpf
         PdqAR7JR+rXGZ3sZdQCuhBgh/OvfDsTYEfUt20ZSYgUe8ez+oz83+6B33qRTK0GTSl+F
         XYvtT0R3/VjhHl8KHg8ALjfUHluQ0rO/tq/ljkPZ80egXAat8eT8I3p+nY8XxvfP6cM7
         UuaA==
X-Forwarded-Encrypted: i=1; AL+hErEUiOHmzOaIy42WKElA18U1+nx5DdpvNA9KZkKHP1R6wKRxpYEX043vdrZzr/Gj+v5jVsXx8DwENmYg1i7orR1W@lists.infradead.org
X-Gm-Message-State: AB4q+uFnUi8s3j1tAwXw/3laInEEjYVTnLkbs3dHvyyTC/uWNoV3i4Pr
	EtGG0DUQWmB8yvSkuwjICcCuBWcuPnQ3jVl8G2Nw+HQeozE73nqXdR7UAguRKI4TzBg=
X-Gm-Gg: AZFdTZdmERMr0F4ZGvyHpx9rvkOOE4oit5880FmHFLcXGQjKTxV9jw+vgipm4dPlEdo
	P282RgmcQ9zA8qoQ6pAeBeEraEizxH/obFn3fd8YR6oNTrUfTnyGZ9GA2BNipoAeJstWJhrEqMW
	lLWyjC5ggPCkR20JRIA2CnevoI4x48gcOPh+SpHlG0tHfVVmeT/LNFJoRb804r/wrtkRwlw1Op4
	jncKr0HuFzboUdG7SVk0ssikLjswnEQd5dtJv7qG9qn1SMu3yQMPbcUMTR2BXhMX0rM6H2j2Xv7
	R0LaY2MxRhHOQ/NBg3eAtKZLpqC7hSTSsl5giuyT1r89rQBz92xHkvzeqLgtFktagBKfeEEMIHu
	6rX7DUwUy+JPtfq7ttDc1aci+rBfWDMAUPWagBOkQBUqiEv8pGgyAh0qUIKXQ0HkTRQLMQW+78T
	eqm9CSncwj/N4B3TV4SZCTudpTbLtqQyjTCwNUMtHiGsMCUOf2zYj3FYaE0OmVsOtu+yg/OHLoK
	fSsYiheCSBHY/EHpW5rkQyw0eqVqGiVsFplH/ky8HSxtjKWt6n8q4vcKCFKvsMNNNI3kh2SUnR7
	5Rrohc9tD1LWmI+5rM14BbEa0/e7nEkiKnYqPKpq1DviSqzXAk9JOzjg1hRKIWXKfbRzBQ58QiJ
	XclMYHww2Q+HQpqA23EcZLqPGxNIpeOaCXk1/t6srfCxjienS4bcpRCB/7i9r/hjpvQbQ8GEVVg
	JGi/TWujIq4gKyAkCuheiMBq9hhYNQlRMDN5mwLJHjZeIs
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdcf8ccb48mr354538155e9.21.1798560759377;
        Tue, 29 Dec 2026 08:12:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm504749205e9.1.2026.12.29.08.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:12:38 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: michael@amarulasolutions.com,
	Lucas Stach <l.stach@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] pmdomain: imx8m-blk-ctrl: detect boot-on domains on i.MX8MP MEDIA
Date: Tue, 29 Dec 2026 17:12:27 +0100
Message-ID: <20261229161234.381463-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_081241_570666_8F058C06 
X-CRM114-Status: GOOD (  14.43  )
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

The domains left on by the bootloader are detected only on the i.MX8MN
DISP blk-ctrl. Enable the detection on the i.MX8MP MEDIA blk-ctrl too,
so that the display pipeline set up by U-Boot to show a splash screen
is no longer reset.

SFT_RSTN does not reset to 0 on this blk-ctrl, but CLK_EN does, so a
domain left on can still be told from one that is off. Reword the
comment of the flag, which only covered the i.MX8MN.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
Tested on the Engicam i.Core MX8M Plus FE C.TOUCH 2.0, with the LVDS
display left on by U-Boot and with a U-Boot that does not use it.

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 4f961dd74c09..b51c733acb47 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -89,7 +89,7 @@ struct imx8m_blk_ctrl_domain {
 
 struct imx8m_blk_ctrl_data {
 	int max_reg;
-	/* SFT_RSTN and CLK_EN reset to 0, so a domain left on can be detected */
+	/* SFT_RSTN and CLK_EN tell if a domain was left on by the bootloader */
 	bool boot_state_readable;
 	notifier_fn_t power_notifier_fn;
 	const struct imx8m_blk_ctrl_domain_data *domains;
@@ -1008,6 +1008,7 @@ static const struct imx8m_blk_ctrl_domain_data imx8mp_media_blk_ctl_domain_data[
 
 static const struct imx8m_blk_ctrl_data imx8mp_media_blk_ctl_dev_data = {
 	.max_reg = 0x138,
+	.boot_state_readable = true,
 	.power_notifier_fn = imx8mp_media_power_notifier,
 	.domains = imx8mp_media_blk_ctl_domain_data,
 	.num_domains = ARRAY_SIZE(imx8mp_media_blk_ctl_domain_data),
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
branch: imx8mp-media-boot-on

-- 
2.43.0


