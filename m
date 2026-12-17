Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA126606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1IgntFrZ;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=JLB5BJSI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=; b=1IgntFrZdHHilQ
	qKgUFoAcMJoqNZtEHwm1byShW04SWzQafcnlcmsLUt+0PV+3AQqQdcbqlVz3949imIdZavsMwBqnm
	DPQdHJEkCdzoObD52C0DIrzgqj86zNs2/mqmzshOzsfaVhxmDXvnXFpcSP5wKSGs7ns8aZuycs1fs
	nqxA8tcfqOoXCSkXIjj0eI3RVZw1s+nYtt+H3rr52KJzmbNzEug31TP3R1Lg7xcAcEVsnE81860t3
	IPVLLut7PvwspAaMWloKq6MI+NqiKEdw0p1F90j057A2dMOHnETwSghqE+3Pb+hnOJ89uO/DvAlGV
	M5cpQT9k31LVLlMfxXAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBUX-0000000GrpH-43xi;
	Thu, 17 Dec 2026 13:25:53 +0000
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBUW-0000000Grom-0N4g
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:25:53 +0000
Received: by mail-yx1-xb12d.google.com with SMTP id 956f58d0204a3-67db0791748so654321d50.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:25:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513950; cv=none;
        d=google.com; s=arc-20260327;
        b=UV/KPxXBu7yDYdEoDrnVXC1GRF3mBs4AS1TFT4QNfirZeg8ml+xhNdqqiunQinPnjG
         SA/k0sBQf+gIe6Fv83gjfMQAUXE7bAv/QZxdBwN2wjkj8DwKIo7ikZ2IYGY1n3A9DhuS
         heGyMrMvp6gFa/LWcyrY2SOx8xNDFKlFD50d1kSrs21E+bVUpUxz092Eh+53ZrMeFVh5
         hxIaKA8uun0RA9t6cT28hmypHk22LyeKRo4ryfc+FUozb+L/Is8rPtMIsGuO4Urz/qaF
         3KpNR7pwEFrr0vmDd35CPkHxoPzw8K/vf3n26zyBc1dbdi5ptIgM25D4ddB3nXxBSfnr
         7ufw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        fh=S60czka3X33G5KY4bq6TvB/7JwcGP4dkJMUqfI13MQI=;
        b=H7opGNtHVE3OG0Tr+lvcO326H1fAim9wyrViwHhYwaCQlRST9Z6pUBEix5DnkrnGtq
         fyysuqUE9L2wOnrAi/FYGVnmf63Ow+OWEc1bGp9bCcbE56GicWcIrt1kvnzu8mODA3PK
         mcgbZUkkuwQ7ujgbX6yUJ1ZPxxBNwg9GTwkp875ni4Qe2BUbd1fqW1hUjlzEp99BJWgp
         2WrFz+KZuDTwSmSGSnc+DdtQ2V/oMkjE6UoIfLULEbwN/ewOmljTSJ/57psBeu/a4rf7
         vzwxcWGjmy3XFlr1hbLT/wLkLIvnPrSFQDrYr+dFdLJIJNEe/wyu+RbPgo+7y/Mcoi3y
         zCrQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797513950; x=1798118750; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        b=JLB5BJSIiQoHtiapOGzDKey9iQvhpOpIDiTiud1mofXMNvjoXPN5SMPPHic+Hy3oAg
         1o4hvws3N5MLaoXlVOtBA5vAb5CbD+rUHe7KqlxxBXqN7lKKBfyLmlzPQMCAY+iTtZz+
         FdFt5QkqBOqPrgTU2a+HV7IJKutGzzjGMmGWk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513950; x=1798118750;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
        b=nnQKABZXCrKzLnDr8g13o9Ui0vgLCmOI4ZCbTLWvQO22v9pEtQVHmpEXUr7YJuE3uW
         mf0GBdIOvaTIC8fPFCVeTfV1SjRbi/uG91dY7g90X0o3iJR+hlAKJ4F2WJ1xSifuDZxT
         U7hxgUUVTQ+A3HXSHxG3gvX7tBDCrtbPkdtvLuMQGbARfYtAkJaHLSrpwZU0IBrIvS7b
         Dddk9rwCiYDpec0r39zgt1cRLx0E/IoR2qb0Kkoe8pnOYx0tEjOO8kMtCo6gpd2KbVcZ
         ts57elHTV/Xtr0BtQARt4AErGOGDuVpmv4BfUJ21NNZcAJOV63UwxPHNLq4jKDmRjr6D
         bybQ==
X-Forwarded-Encrypted: i=1; AL+hErHTE12TxFC55af9g3twM2YKziAH4QBXOvPKtV/csNYwFy35gIqiQDiq8F6/3pHCcFQCYDDE9pOkLw6EMlXM0/dy@lists.infradead.org
X-Gm-Message-State: AB4q+uFvBSR6kqdYqm6WdBN8e9Qzr/hkJPgSfT/S0BlHFD753sbHn20P
	V3ibjz06/ePxWrKmbTQsPVwOZ37c8w01r/eMdtjLxnHqDO359mCFK3SpJPTK/WKwOlhSdcVWMoK
	YdaXTaTZbHutfkLDdwFet2UH63IA7DleHJXMqflLBAQ==
X-Gm-Gg: AZFdTZf65JwdOJ+ASUQg73HI8P9Eqp+xnxqEgNXzg5GkBa32ijOoHOo7MpolzmWC9jI
	M9nhkHZm3gHCYC03WHQ9KnhpxgJJiivRMlkqJbNjNVOyTAzELZoalP2QgtnnaawAor6RdnSHeJr
	20PNEwFVtz3NHc3vieTG84Xd0L6Zp5tVEEZV6sZ8ljjR+aXsJokfGQmCyeajUp1UK85IYRssvq7
	d+QMWumHD6rMX9ju1FlGK+R+C831NEzFxjWlwvtpGEhvBBsLxysNRkAysEaKLZ85vkdlCw9lAIY
	Nwyua8uvmHRFxkhXUf8DHSraH3UHaxc4E3tn+D+aAXPujTkF9ppFXrmvo90OFaJ6vkUxtfqv9FW
	di/Hi0zeAzRLF7LhCHIkQdtLaiQSzJ/YsIURUu48TEuNKD+IGTmAIenbjUU836/sRBXTqGJ3128
	K2joGN00E7pEsd
X-Received: by 2002:a05:690e:4510:10b0:680:95b3:5fe5 with SMTP id
 956f58d0204a3-680bd5abe83mr477860d50.30.1797513950152; Thu, 17 Dec 2026
 05:25:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
 <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com> <179732852525.298758.15646485013440395581.b4-reply@b4>
In-Reply-To: <179732852525.298758.15646485013440395581.b4-reply@b4>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Thu, 17 Dec 2026 14:25:38 +0100
X-Gm-Features: Aa3M54rRRQBsd2ADBOgTEsUOprZIFJ0zFDHXNXT0RCmxvVqYjmvBsa6wRJhN8FU
Message-ID: <CABGWkvpkJf58W5N1kEYr-yNKBRoPbi5JidjSr=YrRL=AYSLg7g@mail.gmail.com>
Subject: Re: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maxime Ripard <mripard@kernel.org>, linux-amarula@amarulasolutions.com, 
	michael@amarulasolutions.com, 
	=?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
	simon.holesch@bshg.com, David Airlie <airlied@gmail.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_052552_178336_F27DC4C8 
X-CRM114-Status: GOOD (  19.92  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luca,

On Tue, Dec 15, 2026 at 10:55=E2=80=AFAM Luca Ceresoli
<luca.ceresoli@bootlin.com> wrote:
>
> Hi Dario,
>
> On 2026-12-11 15:35 +0100, Dario Binacchi wrote:
> > The state readout of a connector is implemented by the bridge
> > connector helper.
>
> Even if you didn't need SRO, this patch would definitely be worthwhile! :=
)
>
> > Use it, as the LCDIF driver already does, in place
> > of the connector each bridge creates on its own.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> >
> > ---
> > The bridges used with this driver have not been checked one by one
> > for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.
>
> Thanks for clarifying that. I'll be glad to add by R-by when that is done=
.

Done. As far as I can tell from reading the code, all bridges
connected to this driver
in the in-tree DTs handle the flag. I only tested the BSH board
(samsung-dsim and a panel).

I built the in-tree dtbs of the SoCs using this driver, overlays
included, and followed the graph
from the LCDIF. Here are the results.

Forward the flags to the next bridge:
  - lontium-lt9211
  - lontium-lt9611
  - lvds-codec
  - nwl-dsi
  - samsung-dsim
  - tc358762
  - ti-sn65dsi83

Don't create the connector when the flag is set:
  - adv7511
  - lontium-lt8912b
  - simple-bridge
  - tda998x
  - ti-sn65dsi86
  - drm_panel.c (all the panels)

Requires the flag:
  display-connector

This shows the relevant lines:

  git grep -nE -A1 'drm_bridge_attach\(enc|& DRM_BRIDGE_ATTACH_NO_CONN' \
      -- drivers/gpu/drm/bridge drivers/gpu/drm/drm_panel.c

I will update the note in v4.

Thanks and regards,
Dario
>
> Thanks for converting yet another driver to the drm_bridge_connector!
>
> Luca
>


--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com

