Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538BD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 17:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BuQiRGJg;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Oeve80kK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=; b=BuQiRGJgGYzFAK
	PK2of4VkWYU3eDyOM8h+tk1IcnsijGr37eUKmAJU50fDJWqChKDrzdXagP2NV/0XngBEw20VsLnYM
	OUowZ07Eb7ipUmWaAuPjHqtfkSob9D8bwuqK03g6nx16X8R24ma0kFOJxVcyR3xEJ8ybjo7va2qz8
	PaR69R1ouz1t1UGLbPnF27V0GYU3Hw8r5r6/5e2SmkvYWVlJQU10hiux4KgNTcfA61DaKNPrXepdX
	swqVPzDf3uzKMBmzc3u/cyZqeiPLqh0oPawit8dLqlxigCv1X83M+ArEIu34zyf3hImET2CpLfyQH
	SbmuP9znS8cspIxQ7TDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xib49-00000004Mkf-3765;
	Tue, 29 Dec 2026 17:32:53 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xib3z-00000004Mit-2U2Y
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 17:32:44 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so4464418f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 09:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798565562; x=1799170362; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=;
        b=Oeve80kKdriIB+sB9p6dtVLiRWONvmR5+0cQ9Uu7EEKLiT3qDIJ/9/V1SVWqof0oEh
         jtlu3+qyxAoOsOCEov9uXYLviiH/m/rCMe0+IDieqKn83VZ+swWlr45uPng3YgOQ9MOl
         F4s1BAbgo/08pETDGd6R88YRxsvI6aTJ8GUyI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565562; x=1799170362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0BCgsu9hBJSDlNnqJp1EWOH7tJTCwLS6jqGG543hjQo=;
        b=erCfOhMAVTET40td9jiZtyRifiXOnZ7f3tiYGE+juw0r9ew+lGIe+n5VLImD388kOF
         dS7FKYaup1UlRXopJKam5809o3Kgv/Ud3b9i48qD5Ya7y0Qi6y1pZ1oB5u1UyLG6BFIk
         PAjvDYPGOHUdytlE9oreIzZdGAfvlSc3PToAqLzCswwY0/t7OFueARjY44VswDZ27hBI
         5dQ+ToIWs2gy03WP0u/yWhq/OsKep8l7eIF7MSavgSYnIh+hMPK/rbNG4CD9kb3sS0rM
         4jFS2vLbCNOk6NWYMDRU12jkxSFlUgGuXY6nzcjiSYvmcT6/8s3pMQj3sZgKUkPHP5kN
         4e7g==
X-Forwarded-Encrypted: i=1; AL+hErFgDmi0yVybim6n2NLAfJ7nOHfMR+b8o7hkitJ/B4tuU3VcKtXNKueI/olvAGnJ7gxxIO8TZUAJzw7hsXhB3xN1@lists.infradead.org
X-Gm-Message-State: AB4q+uG8tlgdL6WGyCx3nL1XTSkS+7IvNzjES0NyVSged27bC3iCPr0o
	SQOZhwRvO1SjWi/sWse7690AkpGN1Ge0if6wf5waHbgVxmg+IMIuoPk3eLAyceBluV0=
X-Gm-Gg: AZFdTZepCpR6Mlm+TkNefJlnsop6ZdPgiADAPJcIVzGrcgugN9RGdNmN0YJ7o5an+hz
	eM/PWOrnoodj4ZpfPZmYS87UZCQKjZELdAR3uS8IPBBD5KVwShQ/D5fFRkAmyx1X91/vTZfY3Q5
	jxgqaRJWWZ/q7wifHUeG3No3QatfVwNbQ+SDdmKAJZB4m6Gpqsfv4pqo3oTwpHos3O3Mhz3GwAC
	qP2TYYxmtionz3+JBCgPtLzcBgQi+cVy3jxJhucOwI0JN0ujeBScN2pRogQkijmhveGgcYei/bt
	SQJuYRcrjH/69F0WwmUPwfV4rRZJhUxR24TRw/5emp/bRV8y/5Hi4DtrSE2LFDgtcOZhimHrNXA
	s/cgFAG/w3TwSa7RVCiBp4fNSJ/1ChvKX2F3qPYeA1I25Xvjm4/HIx3vlA6Up/lgrPOFBMJDaNI
	UWpwyBqvMVEcYtfRN2AE5QA+bW1W7rLM6ccUtEW/xOw50U/2b/gTlhbbSheqzMcQ344vaw54KAB
	hxCfZieekeIfjUBbeu8CqIyMnyDz70o8bKqRpYFe3169H2XJvCiX9bUkCRzMIj7Y8ScRlZDYQTF
	sZCWHbFCp5lqCu5+lbVZq6BADTWTvZ/+sDrv/QHZUGvLBXwq2GuZ0GO8yLGWauO8A5PmQoXEJaT
	5/HwW0X9o/BrJtiLqySPOn126rxttmgm5QEiAEC/xQ03dNEQV/XYwJfQYCPj80U0xylJ5WoR6SD
	bW+43Q8kwKUCgkThv3TfmXuT7CWU/+rwvkZE/+NKiNW2oX
X-Received: by 2002:a05:6000:2886:b0:4f1:68df:c7f6 with SMTP id ffacd0b85a97d-4f168dfc962mr12330511f8f.57.1798565561699;
        Tue, 29 Dec 2026 09:32:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm66924770f8f.9.2026.12.29.09.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:32:41 -0800 (PST)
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
	Yiwei Lin <s921975628@gmail.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 2/2] pmdomain: imx8m-blk-ctrl: detect boot-on domains on i.MX8MP MEDIA
Date: Tue, 29 Dec 2026 18:32:32 +0100
Message-ID: <20261229173236.457952-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
References: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_093243_645646_D1092503 
X-CRM114-Status: GOOD (  15.12  )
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

(no changes since v1)

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index e1990adb05a1..2b8ec35e3264 100644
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
@@ -1012,6 +1012,7 @@ static const struct imx8m_blk_ctrl_domain_data imx8mp_media_blk_ctl_domain_data[
 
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


