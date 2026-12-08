Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C6D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aGavUgpl;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XIWuYW7s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=; b=aGavUgplNLwkIZ
	YhlE5Qcl1WzQd5qzn1acLKAChkQtBXXhCOYYTyAtjh40A5CdvgX2rK3bHIoNTWZ1Mb3XpcCrxDV7c
	M6obT1wGaGywO6TfF2bQVga/NmT3EVUU0YtXq3EBUm1JvlPi6Xp64ITHL5sN7tbcFbsSHptfJHlEZ
	QB+9/Yz/3A6b4S5Pk7YFo7WKq7shui994n5WI0jnyg+3GgBe0+4BP5Ii12Pxnhf1Pv1aPnPazt3js
	whd9XEeZw//inZIQuRQ9S8h26zAi8uM+R/GTYF6nuv0tXFATLpWUWujlybYJhII71V4Oq2fnGDW6p
	0jIBwtvs+a+Dt5NXC6nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0yY-0000000AAZt-0rX0;
	Tue, 08 Dec 2026 19:35:47 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0yP-0000000AAYc-3B34
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:35:44 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c4d28f75d62so11010966b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796758536; x=1797363336; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
        b=XIWuYW7sGBOUSmS7JQdJhvZx17UpKDIbWPmATDjxDF8XnbHNhwDTI8/D5MWwH/gvkY
         xt/aF095JbFsTGnyH3BCIDfqU8FWcqHgL8uq4C8KAheEiCikI65rGd50Mt7J2+iS5Yx2
         6UnZLBPzxcuF/dsTJafVNJRxXwH9eshl7C58k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758536; x=1797363336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kf3wD9ISLy3kix5RqFJuVpy5Ms9KDnThRBz2FBx6tw=;
        b=knZpDR8fexBilQZZNLMQ/uccDGhb9wkxFn+3414b2t4eHFBKeMtldUyGMVNUmMffX/
         BIW+fScA1ocK/MSaTETtcdXji9X+8uX3+7AK0QO7v9buQUkIDctIjFh/cpl0xQzhvPqR
         knS2vUEpmqW6dNEqm1a5Tqc6LV9XhpPAWkdCTAlEdCxBn7iRR9SQVSxpo16VMM0LRP3W
         pXwNNc1gsyUsTBzaTvVreOu7qX+y7AhaN7E/+7+P5zph8HasfVeQcSZ6VMCazMjd10wn
         fe5aZ5dxQ9+uMVL4A7DDWQtM48LZFeWIWhIu2WcDv3d0+aZj+wlP57Z5M/UJLHMw7jtE
         1hhQ==
X-Forwarded-Encrypted: i=1; AL+hErHE/A2EYRd/BxQnwjdHrfHUdJvNCbio1xgd7oZwLjRUeiRqa/xHB6hoCyU66SETggor/nxMw0EehOpDIDYN/XtJ@lists.infradead.org
X-Gm-Message-State: APuU4Z81DglDjhfu9DTj9id62i0E13F0XQrTTGQAtIkz22f94z+2s9IV
	hn0BDC525o8VBJ2fr9vmiUYNE8dli7oS26FHtAfo3GcMJepDAMOJr0gHe/CEm+IMyvkafhy9ZDB
	38bye9Pms
X-Gm-Gg: AZFdTZdLoE1u8065caTnO/ptzJhC/bbBeBNHjYf6gKbhcrkzEgiLInrD6ptkyAiYCsP
	XHnbFR4VYzPe8N2JDhTKluEyHiRO8luPsLuSDn881xex/Sf71XF7qrzHY6XmoCJo9oVj9eGJmlx
	rQ62IxMKd2SrPXBydrMmGRZn71ofz2YukFBdoBYJeV5LGcwrDgcPUCyIRx79DqGOpigZiD1kuX2
	/jMRCNhW/PSeE6KRNWeQIrR6TAHwTxSDSM19JdtKNi9drJdgvy9qCctEJLIymnBb3yqVJYTpOqs
	1khDK5CdzH9leXnJK8uJ7QLw6eY2nkQhh5DKI+I1aujdjmm59O4rFL2boJhMnCfZNdMFFXOp0nW
	sR2jFer1JCcSC+npd/yV/WPd/b7L431D0CvzEx2G3EM0RMmmoPKVO5ZsKGn0WYpiqtcsdjSCeEW
	xj+SUZOJbvBMIStQwSsMaHrxtAOQtm2G0cgoOFz/UsgvNofftCjkNCg3YpnnZQKgFGJ9nTeM6iW
	8Xg7lM4LnDOJTm4WRGCZnDpV7Vkfzb1xFdigcVEeXzabxfKVO6oouWuzLiVZrZyNLvHVKbN6+1H
	tu7gAAqwyzW/Kj/Sc9pc+7x7tuDBuDF98s2OFkMGsIkha/XCVBmp1l2J02qGmPx1Yzc=
X-Received: by 2002:a17:907:bd3:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c559642b246mr27123066b.10.1796758535685;
        Tue, 08 Dec 2026 11:35:35 -0800 (PST)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com. [209.85.218.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7e77sm5983666b.42.2026.12.08.11.35.35
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:35:35 -0800 (PST)
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4d28f75d62so11009766b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:35:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkMjXeSOMJzOkp/sFL8K1TARm3eyk2ei5IhxYDivj9fwzU7IS6xZm9JqCmh6yf01bap65ZDS+zU+fkaiuCjYrk@lists.infradead.org
X-Received: by 2002:a05:6000:2887:b0:4a7:557:fc0 with SMTP id
 ffacd0b85a97d-4e048983425mr649227f8f.32.1796758168999; Tue, 08 Dec 2026
 11:29:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-4-390b739ce0db@a-marquet.fr>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:29:17 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VqpMBJQ2H-TTxAuwA-VKHEa+0fH6PBoKspPP29rh_7fQ@mail.gmail.com>
X-Gm-Features: Aa3M54ohTpmCZAkg2TiKYWBWeaM_UVxBr-x1dLYpqSa2Plrx4pUZSnJ3QPXxUjI
Message-ID: <CAD=FV=VqpMBJQ2H-TTxAuwA-VKHEa+0fH6PBoKspPP29rh_7fQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
To: tb@a-marquet.fr
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
	Inki Dae <daeinki@gmail.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Lukas Timmermann <linux@timmermann.space>, 
	Henrik Grimler <henrik@grimler.se>, Hendrik Noack <hendrik-noack@gmx.de>, 
	Nikita Zhandarovich <n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_113543_284683_4775F79C 
X-CRM114-Status: GOOD (  14.41  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 5, 2026 at 3:44=E2=80=AFPM Alexandre Marquet via B4 Relay
<devnull+tb.a-marquet.fr@kernel.org> wrote:
>
> From: Alexandre Marquet <tb@a-marquet.fr>
>
> Add an entry for the eDP SEC LTL101DL02-002 panel used in
> google-manta.
>
> Delays were matched from the code of the downstream kernel that shipped
> with the device, which waits:
>  - at least 500ms before toggling the power-on GPIO: matched to
>    .unprepare.
>  - 200ms after toggling the power-on GPIO: matched to .hpd_absent.
>  - 97ms before toggling the backlight power-on GPIO: matched to .enable.
>
> Raw EDID dump:
>
> 00 ff ff ff ff ff ff 00 4c a3 0f 9c 00 00 00 00
> 05 0e 01 03 80 21 19 78 0a 87 fe 98 57 51 8c 27
> 21 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
> 01 01 01 01 01 01 14 69 00 a0 a0 40 2e 60 30 20
> 36 00 1e d6 10 00 00 19 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 9e
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>
> ---
>  drivers/gpu/drm/panel/panel-edp.c | 8 ++++++++
>  1 file changed, 8 insertions(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[4/4] drm/panel-edp: Add SEC LTL101DL02-002 panel
      commit: 2e9292a0e30062868b1caaa8335a8d3991a3a631

