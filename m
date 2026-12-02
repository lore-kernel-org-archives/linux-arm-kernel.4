Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F125606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T+veP37K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4YTe5ai
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=; b=T+veP37Ku/Alrw
	gDnJgGrHlxjuZem8NGmkohkI5PaY6+Qk44WbgdqDE4Z2vYBZ9LEHCyQS6P0IPv1sdafcCQzN/eTJH
	432ynDtHFWfjVmJ84ugd75q9HXfPtckZ2YIJBMpmi2//qg23dmEpaTOxontf5GRqxtqHlVU1IWfNy
	hdZt0rdezmZ6JrG0uxpiOMfiuEk1alLI8wt8ST7dAn0FQZQbenVhQs0eIJ36R5AMNzL7k3bG3N08v
	Wq+s5pvPv5wvaIjo+9w3yfna0ZYMiz2i89vicOEyy5nIoOoaBTAPPXNL4lvvO1/rWgIdiozr1Xw1+
	Rdl81nFMq9P1l8K8pVUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYreq-0000000Co2R-2esc;
	Wed, 02 Dec 2026 21:14:32 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYreo-0000000Co1r-08kX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:14:31 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso165081895e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796246067; x=1796850867; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
        b=M4YTe5aiw5QyF6yKDzEner7/5hGNGq2InGcT8gh5fmZvhXaAcCk9buJOnZ2bjXGHPj
         Jpz1w7ee6goPBcE5RctsLOmdTlLSofuPlunCAXccwYti8wrXZpSzeflOe66kH5EaQS/p
         2wcs0/oeVFvQVzqTK18bmoR6ASRGB+RXBlPvcLXx986Oiu4gGfPpJNx7nPNfZuhm8MWe
         SjUZVm74E/c0ataMGPo3xtZaPjUO03KM/yYBcTICNfKTuOMPd7QsIkMj8/H9hrI13HuT
         Yax7J7jj1eNczPrmmyaAGI8xFK2VfnSzZk8tPfoFMm3Cb4t/6ytz2H5C0/KI+jrnAudW
         3hQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246067; x=1796850867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSrgoZyFkvQQWecAXnEm8aIxvIZbWGhy2x4IpWm+CNg=;
        b=RbrWQLXaDwiemninAqSqdHknXgwHVDhYhxiHdH1u0396o1kYj7VhkujJcIaIX5VMHO
         CinsaMivriqeNPjEEQeWKTozNzmFMv3vDUFnNjl/8kS72ISrZBWoVlCgnQ3/fM/lVGsL
         ldz3DkTWhJnaRtk1Kruq62+0a7uMRmJajs2xjZjP1HFHRe8GunP+xlJenQ9wudVQMgB+
         gRFlY8Hrxd6iwgUyktwBwR9C6LYgInqhLiqJqDSNF4iu5rfv7JJSQjNfNssJkW991SI/
         dpAFhONsTG73ockk214g6mTAA9qQcgTn8JJjIAzceRWZCeqp94ibH0nb6ZWvnRdgp1iA
         5g7A==
X-Forwarded-Encrypted: i=1; AL+hErHd+NEDRGl1czcwmJvIZTk7VG3aoLxKPMF1mKjwyU4OHTp+cAEUqOabykx/CdxP9NoIyZ/coqJAXJkmuPeKhSTS@lists.infradead.org
X-Gm-Message-State: APuU4Z+LIdsNWuMV7YM8O22+cAEO0CAxxbfkyFVB0rVKJvFjxaFYRki+
	mvbI4q+shB5UDCozr/eyMJI2rISaMfVhhobNzx/nwSNJlcFIkDXOP8HK
X-Gm-Gg: AZFdTZf3M+3wGarmuZ+w4DpEnZWRsexD3GaMKtqzf73LD3Xso7EtenFWvAMDazeMEvg
	0qjJe7sTsZI39asB6tTE/aXHVah3x+0z/XYh+9+JYt2DIrAg/UaojLPgH1bJpcDF5D904wh+rDY
	lANQH57a5YsUx6S4xC+6i5E8+hgZuddhtpV3V8Tllfn/k+rFUMWft2nz6FLX3edOo7sFoYdqgmq
	jRz4fa1Dj7r4RDQMBiVJTDqktbShWoT7XE8ld8AAD71dSGVjU/zHBhnyPxGbMHjQjJptej8RCxG
	cfHHDlMCnLe57C7vjbZwaXDdn2Me8ceLvUBwAjmix6EVeA753NVAN3sPMNxQl089nUFoKMmoGUo
	NQXAnIc8l4CNaS9mJqrX/a1p7J8cIOHZnDT74NZsGBxhkouWrTGSnIiEb/4CPoiuCe8Upi11Xyo
	e+ipy6Plcd6ZUWRuDTtorSMN/i908kpTXjEZGIuj4JjQ7xI2WivnDy1n7RASXSYsuwFRZZMrm88
	QHZOBilcsVb3bRUauli654npkJjNay6Tb3GFLI2/upibDaEUVp3UQ5Gv2YwiOeOsJck3z4JHskU
	Gx8vMT/8wpNoEzRwW0HfH4zTyVj7+JN3rRwOo2B5WIaKQ5mdFL8imhLmSNF3gXwVYztchrSakT9
	0AJphHD2xOsGDNK2Cju1LQZ2NA3pF7WT0htrEitHgDKrlr48nEzOzuCIMXFee1Ld7QwzBVsYO7m
	tz3ciiuxYvoDCO
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr812530825e9.3.1796246067403;
        Wed, 02 Dec 2026 13:14:27 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm16085235e9.10.2026.12.02.13.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:14:26 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andy.yan@rock-chips.com>,
	Liu Ying <victor.liu@nxp.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the hcomponent lbcc
Date: Wed,  2 Dec 2026 22:14:25 +0100
Message-ID: <20261202211425.3026105-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
References: <20261101143031.880389-1-romain.tisserand@gmail.com> <d6ce12d1fe788a227f034232c4c69c9d396669ae.camel@iscas.ac.cn> <f18cf9cee3d2a4bc106bf0f9b0623e7fd0568c4e.camel@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_131430_111715_F7DED5A5 
X-CRM114-Status: UNSURE (   9.16  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Icenowy,

> I wonder where is the panel driver available now.

Just posted, you are in Cc:
https://lore.kernel.org/all/20261202211233.3024959-1-romain.tisserand@gmail.com/

On burst mode, I tried it again today on the GPD XD with this v2
applied: the panel no longer stays black, but the picture is striped.
Non-burst with sync pulses gives a clean, stable picture and survives
suspend, so the panel entry stays non-burst. If the datasheet shows a
flag for burst mode, I'm happy to test it.

Thanks,
Romain

