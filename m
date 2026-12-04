Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF919606A684
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OkFTtN51;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7m2oNOI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=; b=OkFTtN51kVvipBuUyCug79K4CX
	k9/2WUI1P9tUdh7k7tTxWtQooNmeiNHDWCSQ+BW6Dq93Na3dor+x4nU0pHex5jcJ8aoY+02ND4ssY
	I4f6+Ri54ABVU2W6icHbsDX5PDO2Jgm1NDMBok0b+6XfMUywJlOCqpRljW+vJU4oyo6tyhYU4ci6b
	upfU3S+U7+Twem3zkMyPVtwePV8IwTyuT/OKZQ1H3SE4PEn40PFeVT8FxsV+rOfUu6v/2tus3tciU
	JGpxXe0+eXJeCQhOIQITx10qr618iMAn2zrkyjZmD8IjjeNwdp0d/k3BYHoY3bbb+0eW2e4MsP/SP
	bK1UeRPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQt2-000000002mq-2QQc;
	Fri, 04 Dec 2026 10:51:32 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQsy-000000002ly-0MsT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:51:31 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a42b34e930so667108f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381486; x=1796986286; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=;
        b=W7m2oNOI0MCt2r3qh1r+2RqwqFO6X7zcFoACUScdWIwBbLgV07nDA6sPucRGkOdaIZ
         YBdWTFiKWHxq8mL5XZKX7MD8e4DA+UyCgdXQY8LkrOj/AqOZWt8PSviy8OtGuZO2wT3j
         Su8XiJQzccQqLZ3GjH4Abm/Jgra5KurzEfIcO3ov2G6FQDz/AAaph55PjQKE+7FIiM/a
         5z2ga9ti3a5bEUxEZFwZsAL8G+FvRa4zA8ZqPd3vm9PKY3Qf1PE+KnwfnF6PBrOOqqqa
         jSgXxckPNIxDtSnQ8U8JrNHEu5slnPFB6HHcruwk1eqDtqDed7fGst9AgBD9BYqzjtMZ
         wIrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381486; x=1796986286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=;
        b=w2qWW9a3DnyaKEMh0KcLdqJLjnLC1fBgSfHeFN8ovVj4FA98Mewth9CSB8qr3FEv+N
         Rkm13t5KmOPIbh22hwm91zWXGxSNZ+MhuyExl4M3ggEHqhV49tqZd7Ri2XbElbs+aJNM
         nPPGM9N1F+QJn7O60eEmUZ+efZzxbZlKrqZ7Tsfn4hqQqdH4UUY+G39Fs0WIFGbfhwVc
         /e3EGt4mFC0oSz7znk2y24g7rlaJBERR3nI1PCk4DvpTEdW3WWoihBB4N/6h271av10V
         yTYHbAkqOioSSL2Jjrsevs7mTbluJx5ZQ+g/WU/zrBrYYzwSgVnbcbHVBlvmkSg1q7Ek
         UQTA==
X-Forwarded-Encrypted: i=1; AL+hErGflNYfrebNBw6av7RXh/ssKs5U3nmPViFgb9kifGX5Zuwx75jCZrHuZEoY8cAwvvzOUjW9UoIfH0aOlI6jG+HK@lists.infradead.org
X-Gm-Message-State: APuU4Z90/N2JK8N4s5Igui0OCTYHflgUj553Y4yLeeJE8JaZ6qdc7/ES
	UqcTs9VjCGvo6Bz0A6Tj2InfiRlPH+Ekoxq/V/fJZkR89N/a/ajs7ViM
X-Gm-Gg: AZFdTZcEgaOyolLIZN3PF/s9qaNQ4YlseTgkC9dxW9+FxnZRjyCkAtRgu5iG9x/78Gr
	1K2ZvMv3DweHlIu3hIEH84plHiawU4QM7jkhlHv7Ka7Wd9iQmIfiIwqRtJ+w+iM6kNhWV5bJ2Rx
	5N1wbNwhJOb0B/6qP/ugOECD0hmn0hCbN5tlXlLte2Jl798ICLiXrffJGqTLfcKDzb5jqewCy8s
	xKuUQtzTX+zfL2BhHvwTodCiBbuHIGrRGOfjpNb7m0DaFEqPQ5JPQ2jCRsw8rv4O1ikAOJgEkyF
	BIMhhx7OwG6r4GVEWpiuuJJ7U3PA30AmewCubMG1gXyc8PzZFo9VfENFnFAjgRw3oDwQieQIc4F
	hRQ6QSd0YpTqqeC+IKjeRPw+FLwyBzzM0v1q64pJ8oms3v7JZMCgMCF0S7jdOf1CikQM05x4XkH
	XBx7ZaUP0RMMA6cLtA2mOzTB63XMTYMbdl1aVTUwf/5rsG0kv8jmot0+acnlgNEQJgS7VM5n9Iq
	iNpX8w10XKUNAJX7ZB+647HmehbHN8vx1MPLqIzIiDLlKTSkDteASSUE5s9IirAiHVXZsv++PLy
	yqWyZDoCylyjVxi28gj8aGWEhMhAhVfaFVfAajtpIuH29RCpTiRSCmih1kx0ke/bQPrNnlX0owo
	2fJzwsBiDYsDQrNNBuQgaTDcWFYwMaP0l
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbeb895a79mr29938375e9.17.1796381485965;
        Fri, 04 Dec 2026 02:51:25 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm41159185e9.13.2026.12.04.02.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:25 -0800 (PST)
From: Arash Golgol <arash.golgol@gmail.com>
To: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: yong.deng@magewell.com,
	paulk@sys-base.io,
	mchehab@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Arash Golgol <arash.golgol@gmail.com>
Subject: [PATCH v1 RESEND 0/3] media: sun6i-csi: Improve capture and bridge
Date: Fri,  4 Dec 2026 14:21:11 +0330
Message-Id: <20261204105114.23758-1-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_025128_141130_7F7DBF3E 
X-CRM114-Status: UNSURE (   9.21  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I'm resending this series as I haven't received any feedback on the
initial submission. This series improves sun6i-csi capture and bridge.

Patch 1 fixes sun6i_csi_capture_format_prepare() to align both width
and height to 16 for NV12_16L16, as its 16x16 tiles require.

Patch 2 adds vidioc_enum_framesizes() to sun6i-csi-capture, using the
same alignment.

Patch 3 removes duplicated mbus codes from sun6i-csi-bridge. It was
posted earlier and carries Paul's Reviewed-by.
Link: https://patchwork.linuxtv.org/project/linux-media/patch/20260527124552.33815-1-arash.golgol@gmail.com/

Tested on LicheePi Zero Dock (Allwinner V3s) with:
  ov5647 -> sun6i-mipi-csi2 -> sun6i-csi-bridge -> sun6i-csi-capture

As ov5647 only outputs Bayer, streaming HM12/NV12 is not possible on
this setup, so I did not test real streaming. I checked that
v4l2-ctl --try-fmt-video, --set-fmt-video, --get-fmt-video and
--list-framesizes report the expected sizes for HM12 (16 aligned) and
NV12 (2 aligned).

Arash Golgol (3):
  media: sun6i-csi: capture: Align size to 16 for NV12_16L16
  media: sun6i-csi: capture: Add enum_framesizes support
  media: sun6i-csi: bridge: Remove duplicate mbus format entries

 .../sunxi/sun6i-csi/sun6i_csi_bridge.c        | 12 -----
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 45 ++++++++++++++++---
 2 files changed, 39 insertions(+), 18 deletions(-)

-- 
2.34.1


