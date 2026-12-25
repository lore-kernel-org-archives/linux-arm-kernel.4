Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC8A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 16:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=on4Tptsu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCd0wZh9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=; b=on4TptsuC4d9Cnt1lK5AS0pror
	RW8iRH4lt2A/fD9NBQd/H6cHDXidRXzwzvAdBfHNnreEY9/a4tlk40S66WtazCqyinwKzl71vDKAA
	1OfS6H9RF8z65Gu8dtdrqsI35MO7jL0qbB43h3KgyEdsVQRctPfszndtZcB0qf6pvQqw/n+9vpcrp
	bh/Imm/i3ZxHaUhUeUHU84+mLYQlvhN2AaAIl5wfc3MszHt8xRlzkOcaBLC8gU905zqg+Y9D5COR6
	O/viIcprtt3M7aTmZP8uteVzsSrnr/FKpThWBrPinstM94A/HKlH7V1+PeRCFrm/7Fw1skYHBnQHJ
	4B/8z2nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh87e-0000000GXZV-1LQg;
	Fri, 25 Dec 2026 16:26:26 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh87a-0000000GXYB-3J1V
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 16:26:25 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38d387cb0a3so109445eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 08:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798215982; x=1798820782; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
        b=HCd0wZh9wWCBmWrA+S51HDhK+2hhHWvm1yVmLHjN7WXcVxA8fm2gTDj4IKbZwcKvvp
         iJBSfEl99Zgrfgzb3dOobLhqhdEuWZ6FFboVWsFpflDFzbNDGMGYJ+omCzoUeRFyHzsp
         14KAgHqaJHA6ECA77UyF3s0P4p6BabvoMlCx1meDD/lDx8CuIeh5QSs6ed+PZnbpffV9
         pc1X0RlQYqCBvB7y3KAYNsY7XhYYLuyzyoeriJsEWrHVk3C+BrDjqxZemJLCYCZAgCyq
         zD5/U9YLy38hbDczjB3+giXhgf+rPjGnbjeE71YA1qlu84h2MmOC/k8CpL5FP4tK82XA
         O/dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798215982; x=1798820782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
        b=Z5HOslbYayKsTXyi4x0pUGwnXv+WAtY/KoW3FoJ/MGTN9y+VJgRj75Dclcim2GiejS
         L0f/6OaC1d+fFwpN6TOCOpCOaHJyUCyjT6HHsYxfMs99A4n2/fuhksmkublLyE32bipa
         GRBuss10d6D6O5XLWC9nG4vmDfW8P7Ga/wsc0upPm8KwHNrr5bEXi6RQk++K/dxgj0Vm
         nUuvRdoEh3BSOYBN4lqrkSGUHUMs9AHkSdR+xvhOStMWGNBcXriX3pJWCKId4baPuuVm
         WxbBEHToTMjy97pYGNRAkYrGkZbEjNLnUs3Wd4xcORZJ3OHwZYM6j5DF9QA/q03P3mxW
         Fntg==
X-Forwarded-Encrypted: i=1; AL+hErFw2TYXsxdM1LxGKod9f8hvGMbij9VR3E5jANEwKxAYK/Ir8vrQO4/xCVkBRJY3qa23jj6dYMsy7n7RX8cbB/FX@lists.infradead.org
X-Gm-Message-State: AB4q+uEHBYyWxQxP6dEf3FnOuKnB7QpH+JTfSMpGykGQsGV/XO1IFEYX
	tY0rWCU6WdrtNUpL/8G2dD9KIlVgGR+yB23FYW2FimSb3MVaTiudn0AT
X-Gm-Gg: AZFdTZcDRjddOeV15nBBmVsDxQYcM0nGa/zuN70vwbgx5irNiJiAs1ka2rGhYKz+uq1
	5sEUoF90Wrl0loeL/ObBmmo1AkOWf4m4CfKvz+e/G9wyF4oe2hwTIKPpc/ycywil/JXQNZwKoCd
	IV+RgiK4Z3Zd+d7oobsrW5FxnfprJEiBrEUQwFrI039fWX11zCv6gtN4X9G02tib6vXsqOyD4h4
	DgdZUIaHwM1gKgkc2GYudnJrGltYNK3LuM1Z3WdKOeZ73euuM210Grhmd25vnEiF1f2dUttHRMD
	XEZ1pokTfO/PeIQXhNIcudqxiF2/sd4s6WEROMdoJb9vKbh7MTBJTxBn/V48xDoryiCIa5oaIm/
	H0qJKGm7KBc77zlXqIwmyoU7J9ACOJ4SJfjb4UhlNxslfms4hSyKknbf/v44WO0kMDY6HafkkoW
	uYEkMQUWbzSOnOjXDsaUYEz6BHtcgF9Jy4jTR6NpbUWssOnPcTmvRETztkLSQlphZMHm4Ol50Ce
	Zu3mzDmOFdEOa3i7J9ZefKxIydEVafhPtH5JgbRgKgMWDCEOjSgAoS/xHuQy1LKo15yXSJVH01S
	NHzkGDxfTLQwHf2pVg0loEJH/WTBBJGhxmzPTxvM/JgeSlgISUO1Siioyooy5TTE6+2V7XAaW/N
	ZYG455kyVfalkwYeffz5LTtAIQVBK4I7E+l4x3Gn5jeYN/tfhQw==
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr19752875eec.7.1798215981731;
        Fri, 25 Dec 2026 08:26:21 -0800 (PST)
Received: from nixos ([2804:3868:f3db:cf00:1146:1047:8735:34f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm25519090eec.28.2026.12.25.08.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:26:21 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 RESEND] phy: sun4i-usb: don't touch PHY0 from the detect work after phy_exit()
Date: Fri, 25 Dec 2026 13:26:06 -0300
Message-ID: <20261225162606.2759897-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_082623_432557_32E83E6C 
X-CRM114-Status: GOOD (  16.85  )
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

sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
forces the session end, sets the PMU passby bits and re-routes PHY0,
and doesn't check phy0_init again. phy_exit() takes the same mutex and
can finish in that window: the work then writes PMU and OTG routing
registers of a PHY that was already shut down, and sets the passby bits
sun4i_usb_phy_exit() has just cleared.

Do those accesses under the mutex and only while phy0_init is still
set. The extcon notifications stay outside the lock as before. A
work that was already running when PHY0 is exited and initialised
again may still apply one sample taken before the exit, as it did
before. The run that init queues samples again and corrects it.

This race was found by code inspection while reviewing the PHY0
clock lifetime. It has not been reproduced on hardware. The change
was checked with an interleaving model and a W=1 build.

Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with broken Vusb-detection")
Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch PHY0 route to MUSB/HCI")
Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby for peripheral mode")
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
Resending as my mail client mangled the patch. Sorry for the noise.

v2: add the three Fixes tags. The diff is unchanged.
    v1: https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
 	if (id_notify) {
 		extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
 					!id_det);
-		/* When leaving host mode force end the session here */
-		if (force_session_end && id_det == 1) {
-			mutex_lock(&phy0->mutex);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-			msleep(1000);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-			mutex_unlock(&phy0->mutex);
-		}
 
-		/* Enable PHY0 passby for host mode only. */
-		sun4i_usb_phy_passby(phy, !id_det);
+		/*
+		 * phy_exit() may have run since the unlock above, and it
+		 * holds the same mutex: only touch PHY0 while it is still
+		 * initialised.
+		 */
+		mutex_lock(&phy0->mutex);
+		if (data->phy0_init) {
+			/* When leaving host mode force end the session here */
+			if (force_session_end && id_det == 1) {
+				sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+				msleep(1000);
+				sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+			}
+
+			/* Enable PHY0 passby for host mode only. */
+			sun4i_usb_phy_passby(phy, !id_det);
 
-		/* Re-route PHY0 if necessary */
-		if (data->cfg->phy0_dual_route)
-			sun4i_usb_phy0_reroute(data, id_det);
+			/* Re-route PHY0 if necessary */
+			if (data->cfg->phy0_dual_route)
+				sun4i_usb_phy0_reroute(data, id_det);
+		}
+		mutex_unlock(&phy0->mutex);
 	}
 
 	if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0


