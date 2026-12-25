Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9E7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 16:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oZb7P0V4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kY6anJWu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=; b=oZb7P0V4mAwVLifsReHSomycyj
	VyFAuxf1cYysx8rO/ngXWybcXofkHAX8yzlF1eqy+4w0sejrotADCewOmbID8+mkleY7Gf5FQIncR
	B38Bg85SRyuG0WmdVGoqQnf1WvWd4utHBRgASmKEWS6bbhySBcMXvZZha7/W93XEtkiIJv7IJQ6BQ
	gP79uW1+p/4ak8iSTK7swwZd2/efBHtfJCOuRw3253ABhfCyLQBVSk+CWwmt4Y0dbH4FSfUB6zami
	bUI63XDPr7z+zkKn2kttxZEvbjU0HtlxzcpNZ0JAQs6UNzlTYShvUssnl82M+/4vYXrQL8/CHkNsu
	nMhGSlew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh82s-0000000GXBH-2Dcd;
	Fri, 25 Dec 2026 16:21:30 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh82o-0000000GXAS-48TA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 16:21:29 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4402162a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 08:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798215685; cv=none;
        d=google.com; s=arc-20260327;
        b=ZcD9tTzGGm0GFABO3sN4yJwWM0W8mpFlnjWZDQExWG7UAUW/3BZZtwJ66nw9I4TkFM
         BYphWrkfUJ/Fc6R5xWvPZUdDThLl9gxvEy8e0K4ubKrag2Tf6ZXh14LEOJwhxF+eeH1F
         mCpIdBjQBlr4G0HqSsCT6lGu8YMBYng3oLvy+YhO7yLfKLPcEEuwQeUbyxbfHjqDPT3P
         Iq0rJuumQQYxwv38oJOYZ8BqTdzVKSZZowYvueiHDNGCXR/UWPa/h+qbB/IUED6guBaG
         p5Xq/FOuhNqIkkZfs5+tbMt/O4Ia1zzTUkFDlPsG9S2CQv8/WzEYzyW10Be4Z/BjUKv1
         IPJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        fh=m/FC+CCeDpeYl0rhVMxgFzbLXlJSZrUIxIcjMMrNj6k=;
        b=AleOtW+YdeQnCoGzKl6UUAcg6iKdkJW90azTFcg+SvAaTpBnFLbNL76QpScXykrsXT
         lfV6TM2hFiAk074gxRjWr90ptMTZWKvn5pJdLk09YWYpTyq603lMAHwKQcU6CG8r/S6f
         Zb7c0zMGIpt4eSwLO3kZBd+UPYT2WWOxIhGXH/gVzcAXgjkgRmYsQNBg1+odcNcyXp7R
         SA6/5r28F1QikwyIYEWOSK14qcGWIf+LUFFE3MYeINyzXGM/nSpIP6LdwrC92+iuV4bL
         QGahsl8D07JtVTYWFPzbv9fMIkJBZTcFGl0dGXHviez/eg1Qv5R7WL/Rw7RaVC8VmyKy
         2kXw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798215685; x=1798820485; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        b=kY6anJWu6jz9FEPUST24eXDm6NiLQpDWKxPwlPonaNyYMrc+WBa45YKtYamWxX24DX
         flkmUzsopMeit7Gofhs5haVOvMlALaF/eLb8n3vwSsH25gXXslyZrggBL+mNtwt/8gNY
         zOM4LNN/K2lp96Wx+rP/I+shUFnRZPGaSeFa2mE+hq1jkPDhlbRLmg48V92vXS9pA/BV
         +9nJBXxk8D7BzbnpPvKHChRBcDgntwNYBu8K62PbyomOA/KwGz7Wc8GaX2scx4eFOTBe
         raaumt4UMBDQw5OWRGwBzbwyAI/c9o6SAdv35OVNaPFVcNFrPh85rNlwMYKUeHv22e+X
         YjHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798215685; x=1798820485;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        b=1T2kJpav7XvNklxidtVKfXSniqXLvS928qlnd0jm4ZLtFh7lgM7rd12FMn1qcbXzao
         iSKI0RD/bU9WASP76qZUrhZ+vblOlQ5ZT43MSw8upWg2Xw6cD1kI7LwytW2Z6LO4xBUY
         EvNszIEHRTbKK7Zgkc6W4wVIyIkH4kTDi5yldQ879LBEPemctx+77NAEMAO+gah5XtKw
         29WmmI07j6hYHkMUb0Ge4sRSK0tHovX10XkhwFCbouINjFUZMICVMqSf9tc4/ImvEhZU
         Xf7VBckm/QngaJUInqYFmEsuwRzgorks296vf6Qc+tbpAnoQr3tRpehihflqWOut/+31
         kWrQ==
X-Forwarded-Encrypted: i=1; AL+hErGubUr5uoCvA31I42ARv4fGDzsXc35r0qR8nJRQsI2omqkLB3zbOO15H5x1LdfxhjLkUlVmdo+1989WiJmoDMEw@lists.infradead.org
X-Gm-Message-State: AB4q+uFpyFWRDl8XZMvMK0qbHH4R2Weea2pHE3ufD9dh5C6v5Rq2jMD8
	E833THZkFtaQ7YUeoZ2D+JtmJ7Ry+Lmzn3XojCJ2l5bEc0xVbCRf4v105W971esw6A2x8Ay0QFt
	AYqCi54yZzn2tYnOe3ne+mkwtYrohVqw=
X-Gm-Gg: AZFdTZeORq9DlaC8IWwiN+3X1lJ3sCZdGtXZ4GMX+hGS0GrX+ApPDqVSEJdsUIjHtcN
	9YyD8FaTZ8tB/E4YMsmAzvmxbzODjcE6wCl0nzU2zt0qyf2BDektJPChR0cI1McsClyyZTnN/qZ
	1CAaxLDhkULdR3L0GZSkFcTM9nY24cCE0L5CRUPXVBgdZT2uRKp6pWtD9+nkUjaaP/MYGHI9IuF
	VuhZeNqH50HvQ3/iGJKjGgxfXUDOncV+OG5+sQV18ycADoXf/vL9alrOMMt4B4UZwr5tmunYeuI
	vggKwdyh+O9vBBhc7F+w+tXjILvHsD3MS0askDM5pHztS+XwCoTAOO+AfIJMZOR/3Rtli9B/s5Q
	lKFp4WaUk4neFhdIKvAScERRvNpCB+SKDXTMMyyUx6a5Go4pmn5c/Ny2VkHhHKSeH+Fb51oDEBO
	L5ARDFggqkAfu6fCMn+8C+FtBoLvqho75Clg6lQlcC8lZYC20eopFiv9bQlzbpEsTTGOb0GE8lo
	cKK
X-Received: by 2002:a05:6402:3554:b0:6c5:54d3:abee with SMTP id
 4fb4d7f45d1cf-6d2ff01b7a5mr5741894a12.10.1798215684653; Fri, 25 Dec 2026
 08:21:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Date: Fri, 25 Dec 2026 13:21:11 -0300
X-Gm-Features: Aa3M54rQ6x3jOWQIGoyl3o3PHpxQmjkYVrbkq36CepZXFim4P4AmCyY7o892QCQ
Message-ID: <CAAc-3vKjH8vBuLmgP1KV_MLTa9yGXVyeTsN0RXVi-ciM+Jv9Lg@mail.gmail.com>
Subject: [PATCH v2] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_082127_057743_6B804E9B 
X-CRM114-Status: GOOD (  16.42  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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

Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with
broken Vusb-detection")
Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch
PHY0 route to MUSB/HCI")
Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby
for peripheral mode")
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
v2: add the three Fixes tags. The diff is unchanged.
    v1: https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c
b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void
sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
        if (id_notify) {
                extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
                                        !id_det);
-               /* When leaving host mode force end the session here */
-               if (force_session_end && id_det == 1) {
-                       mutex_lock(&phy0->mutex);
-                       sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-                       msleep(1000);
-                       sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-                       mutex_unlock(&phy0->mutex);
-               }

-               /* Enable PHY0 passby for host mode only. */
-               sun4i_usb_phy_passby(phy, !id_det);
+               /*
+                * phy_exit() may have run since the unlock above, and it
+                * holds the same mutex: only touch PHY0 while it is still
+                * initialised.
+                */
+               mutex_lock(&phy0->mutex);
+               if (data->phy0_init) {
+                       /* When leaving host mode force end the session here */
+                       if (force_session_end && id_det == 1) {
+                               sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+                               msleep(1000);
+                               sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+                       }
+
+                       /* Enable PHY0 passby for host mode only. */
+                       sun4i_usb_phy_passby(phy, !id_det);

-               /* Re-route PHY0 if necessary */
-               if (data->cfg->phy0_dual_route)
-                       sun4i_usb_phy0_reroute(data, id_det);
+                       /* Re-route PHY0 if necessary */
+                       if (data->cfg->phy0_dual_route)
+                               sun4i_usb_phy0_reroute(data, id_det);
+               }
+               mutex_unlock(&phy0->mutex);
        }

        if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
--
2.43.0

