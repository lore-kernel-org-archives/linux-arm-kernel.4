Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F443606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 17:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p3BoTup3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yig8u6tK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oaqMAPDqo4CVsQghvM56aonjTa5VMPXE/zJHzseSvyQ=; b=p3BoTup3cy9s2j
	FUGgar+WnD4kJOI1qK5/dpaR2TAEWy6/kuBhUCaFRUqh5GlkNwJSR2+b8ckBV6vmuZXe/VP9qQnvk
	G8GSdL/r9dfsbH3vn2pz5jq21r2QYcvTEt30CM5IxQEicI+LDU6PIA0MrQkfqjmHz8S2rv3GF3AKB
	ylbEGdhpbP371pZXmSKgrZVVel6tV7kxLBPG9sxzi+n2Iuyig1+cXVCM60CbaAkRV+9Zc9ykKVV7k
	KMe/+RGEy62lGLjUMTLfDRmTy73oLkr1vH8fwFtwfA8TbB45FzwdpNAdS8aZ4NVbjrnS7xYN838rh
	5KrTpkeCEbLl4B8vbi9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLIf-00000000yiX-0kli;
	Sat, 28 Nov 2026 16:29:21 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLIc-00000000yhc-1FVO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 16:29:19 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso64588075e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 08:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795883356; x=1796488156; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaqMAPDqo4CVsQghvM56aonjTa5VMPXE/zJHzseSvyQ=;
        b=yig8u6tKn/xMauY8SV1UdXNvL+eVIkOopT5IybjGr/tVN3oPSOIuQvxXMGQd/lelaa
         2DuDTCSKgcOWK1J68tMC/2vOPfQf10Ubc8ZKJ7vMopKd+raI2+3e+uX7Jpc7giPpBZ1w
         rfDUwYhFNf6hqoENk4zQ3KQLLoWWm4kf05qq8i2XC/3kgViHMXwbgDOtV0AET2h09czy
         Z/Fx57Ed8BfS+OpBc6HSuTV8Pcj0zAnA2Rb8KNfwHfOQznHiqYZSIADaFNDLD3rpQvPY
         vGFGFbZqsYbupMnDki35UMqgLHKKi9S0KUeiZjIL8mDv5qh44ByyrGm8lxnefLyL+baL
         ZaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795883356; x=1796488156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaqMAPDqo4CVsQghvM56aonjTa5VMPXE/zJHzseSvyQ=;
        b=zHZzn2X+Gp19JOcrIQQ87Ydd883QQyiKO4G2JgF/dVO5aJjtbUeINCwkouXfclLItr
         H95W8rNSFsEFVsB0apUjEb5DkFO2MCfCGM+zlKtT6GuNG+3wGSdy+zFxNqnn9JVE6neh
         yp67MuH0X4hiJddA8MGyvpzDT3TdmEHHAAb4APKukM1It5IkZJtu9+o+oSt74IIychmH
         VTn4QOo/6SN8NvLcIrowoafEhBgbFokDMgxd63mm9n940x5hQG4bSaPeBZbqjE8y/LVC
         rZ+RgHArN26AL9bLIaYPuBlOrPcMsEWLwM9R8vMkdHW3avd3qX0RkSNKqyGKm6M09XZN
         WF3w==
X-Forwarded-Encrypted: i=1; AL+hErHXAvUPcTFuryojSrn1oaeThjASGNfzen24ZcVwO56BqJabCMGMKrVYcIxrjaGw5MBrddxlS4XGzd33QJbXnf6h@lists.infradead.org
X-Gm-Message-State: APuU4Z+mArSOZQhvDWkSe77tl4KH6TlHzQHFRyPSS9HjbUzUCo7c15gR
	VA1v6ZZ8ZzuwnZrnbFBPdtdmfVozoZ8FtYvuCSjkQOF8tXnfgi//teS+
X-Gm-Gg: AZFdTZcxHSO8Z0wuT5XOnry8avLhWHZgucqdSt43U8WFt0AIGzfU++rP7PjTCzZmuS3
	CpMh5ZMobKPxzGM3yhnKjtU7iqD1z24sTV0lVFpg1qXjZ7Bsq30JJGfbcGDD0HmwWy+97kz3+QN
	MtYPXyFt3ebEWJ9SQ4idWoV96epiF0JGbEfhAwBJC8PEguQajXK52sF2sAleSaLZWgQ4Hqd4YeX
	rMo1hrrv7PX0KfWRHkOXnLh+rqiTAiEaV9fBnMX20ZxAFbVRcf7LyYv3+qLTcyF1Pk8cqtQ0N8X
	5S96xX563tHTdTo01vYLYegrGYGFS7DZnuAUSziiRlcXXt2VAzo57hTuE4PxDitQlbRmZroLSEz
	G7+0tsnKQiREWvel3KmI7OnQwlP3KiNL7YYnFj3La7f7d8quyVti8VlFZLg7FvBPmYrSoaUX7gH
	xhGX57OLKfUwI8R9PoI/8stVQ1VJ1ZLHaTr9PP9ccy+lmbIlPiSxy3qlbuU4/yow1KeT4j/XfKt
	aJ9xUCaHWl6fdKFawa5HKvBQnH3btP7QqQ/Ce/23mAVfuP9SOU+xyA/H5pf/ZCO8T5NElnjAwjl
	VcPJqqkxpPxxR0U8ggY4z8PfidxhZ7MJnJ4B67RCZ8dvtijaPp3FEKSo/AlvCraK14kdfWf5lNh
	qHPMj4n3MnUPBJi3W4W6lXEMeLWT0qVnxS5ZgkE+2RtSPAZjAK2vV41vsc+LATEBZqapS
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bb8881fbd2mr569003715e9.28.1795883355573;
        Sat, 28 Nov 2026 08:29:15 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb895f7bc1sm307819185e9.3.2026.11.28.08.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:29:15 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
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
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the hcomponent lbcc
Date: Sat, 28 Nov 2026 17:29:13 +0100
Message-ID: <20261128162913.2534854-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
References: <20261101143031.880389-1-romain.tisserand@gmail.com> <20261127095556.1794628-1-romain.tisserand@gmail.com> <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_082918_350897_B2F2FBB1 
X-CRM114-Status: GOOD (  12.16  )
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

> I have to copy the ugly extra lane bandwidth logic from the rockchip
> glue to make my panel work.

Then the callback should help you too: with it, the TH1520 glue can
return its own lbcc from its lane rate instead of the core guessing it
from the pixel clock. If you try it on the Lichee Console 4A, a
Tested-by or a comment on whether the hook fits your glue would be very
welcome.

On the GPD XD panel burst mode is not an option: the ILI9881C on it
gives a black screen in burst mode, it has to run non-burst with sync
pulses, which is where the lbcc mismatch shows up.

> BTW is it worth to get a GPD XD for $50-?

For mainline hacking, I'd say yes: RK3288, 2 GB, 5" 1280x720 ILI9881C
DSI panel, RT5631 codec, ESP8089 Wi-Fi. Display, sound, pad, Wi-Fi,
touch, accelerometer, LEDs and suspend work on a mainline-based kernel
(6.18 + a few patches); headphones and HDMI are still open. Boot is
from SD with the vendor RK loader.

Thanks,
Romain

