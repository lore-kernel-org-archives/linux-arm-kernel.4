Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473E3606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d/kooQA9;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OVzx3CuX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=; b=d/kooQA9X05L4f
	65MD4DW8k5RrFBLgAF0eFLrKUidpd7d8rX0r021Zt5USvvpHUnioFyYgYqvpk2bXEOG5vAnh5v2WM
	F2lIbtBtQRHg4ytZ6NuqnaSGoRgXWCHYIP1y0taYVAh3IsXxD7B3yodR2nc6YJzEgsRanUr3XfLzl
	gCEg+GADUfHvctQ/ZI2o5rV9lYfT6gXDadN+l/vi5PPF3uIbmAh0wPUFVadbfJK9twCEgRxRT1MPj
	eJHA/JgNqdmWuLfFbmA3n28RaHAmzeACTRys0as3bpjCLeBNiSwABToM6ZbeI979byubd3Y+3wCfI
	IJYdC8k7hrXHoc98KqWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsU-00000004MhO-2okF;
	Mon, 07 Dec 2026 01:50:54 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsO-00000004MXQ-3Ka4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:50:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=OVzx3CuX3ErJKLedRzzu3FqpSX3S6Ix7lQT0im6KB5/0Z+dKVcY1ylk54luaExqp0xbO1/
	AKDcjcTTbb+rXlWeDk2FA19ZkA7NW/1U7kqU6ZgoXxiTcVE6xXorOvZJaqJY1WI0Gd1BWr
	QN88/4S39PMj6NMo9/ria7/dHxPc8MU=
X-MC-Rep: binary re single
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-OlZPP8vfOAGB1rZ1o2Pkkg-1; Mon, 7 Dec 2026 01:50:46 +0000
X-MC-Unique: OlZPP8vfOAGB1rZ1o2Pkkg-1
X-Mimecast-MFC-AGG-ID: OlZPP8vfOAGB1rZ1o2Pkkg_1796608246
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5383d650f2dso54078051cf.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:50:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608246; x=1797213046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=KVeUoVK18oHt2FwugHihcZMexpXidM8BNknIBXmA2IxvpVn7/MSpAz0vEQE4qhdSMp
         ixKoVAU2bw5eEtr35vjz04I2syUqdYnJELytM+xl3/tFO73t0EbHly9bWgxUg+hQOIdm
         WRWdvh40CrTz91SkraUt/9gpOofHQWXc12GaLiE27e2RpTSv1qx2CcN9DfT+cTD06Ycg
         3wEJHGzMcmtV+09iHMUMD40GySGjK30fwRRhp8LKZgiiltKxggx1edKoNO8AzC5EemjV
         Ws9mX7uL7prH/g0smsHVFbmniijnyuf9qsLEDunBWHtQqal8QKIi7DYkd/5XfQEtOjbw
         kvhw==
X-Forwarded-Encrypted: i=1; AL+hErH44gZLvGibDRe9eOVig/+XhaOz/IunOJ9PaZLrwEQ+degOxVMd6dO2bO+0waoP5S8jlm2iWhiN4qBLtYMiZ8Yk@lists.infradead.org
X-Gm-Message-State: APuU4Z/+E2cf/T04PiFhMJVdPPSYHQ5/iRrEbZ4XCHAsH5mu/IAcFvhS
	L5081Dbh3ZITvV9pHvlwtAVuJsB2QZfrzXtJ7Z/S0EhMeh49QWi9DJ4bdjXOuX6Tmw34bgHObwQ
	mW5DT2BeqXv7QVhy5xbt/wBvErYnaj2q8dXm+69uBhDY/W6T6pr9M4NG7CPRoxW2X4IAzzkMzfJ
	2m
X-Gm-Gg: AZFdTZemADdEuw4U31+7HUKSAkCazrj4hvm2ev2r0ieO+gtSPrSzB7gkBThX8fiPY5R
	XgTI48NTtxQ/O+0BjCW35YRl4rSqy4+Oja0flXUimR6mk1rr6JHJnp6knlLNn9JkgzPDdokuQCn
	tpqtrOSLa0SHo8wqmtzl85CN/2Oa7tGDTeJ+rrUOCcSBxW6yHnbDy5Q6MbqFgS68oaIrbAA+M8s
	anaYt6pSez6BFvJn7p5tAhLrVccIigZLum7mDI4K8D+akfaMNYDpziOSTU460xqHThfOE7f1HFB
	1DL+NKjaVTPg9SSa2YK/R/Qgjh8gc7EWgd85Q4T09mAZ9Arnrbh0vE8VR7ulZHILFVGeR6W2E4U
	Gkbs5o/J5+t3N4Mvpy18iH/an/OxPJ1oGubvzBbTpZWWQCGGWSFpg4TUx2AzkiAugifcW+lF1jN
	pomnD+C38wcLo7z5IlbTsF34o3yFJ7dnMLzbt4cAb17JJ2cccowxFBuKSu
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298551585a.61.1796608245680;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298548585a.61.1796608245229;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:44 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:38 -0500
Subject: [PATCH v4 5/9] clk: set sync_state callback for all clk providers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-5-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1444; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=m9WMADNBpgy30H8Y0aUNrE2PAVybLrdGZDD6Axyxp2M=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5FqS+RPu/hzacqqs03e/nZlurji+YFsn1NvmXFw
 fFs08VtHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExkQy0jw/z5zOYSl9VUpmho
 cnPtvLDOdfVO0/t356+TNbr6lLtXlpOR4ZbAp02FKziEg6srOKeuWyW7yOCsmtisJGaTxqWsiSk
 JzAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Y_I-S0B8dBvGNqK5OZBDj888OsW5lgrMeVYuguqRXMQ_1796608246
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175048_971734_CB27D76C 
X-CRM114-Status: GOOD (  13.32  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set in the core clk framework a sync_state callback of
dev_shared_sync_state() for all clk providers so that unused clocks are
disabled once all consumers of that device have probed.

dev_shared_sync_state() is used instead of clk_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/clk.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2b983fcda3d6..574a2609a5f7 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4556,8 +4556,12 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 	core->dev = dev;
 	clk_pm_runtime_init(core);
 	core->of_node = np;
-	if (dev && dev->driver)
+	if (dev && dev->driver) {
 		core->owner = dev->driver->owner;
+		if (dev_set_drv_sync_state(dev, dev_shared_sync_state))
+			dev_dbg(dev,
+				"already has a sync_state callback; it must call clk_sync_state() to disable unused clocks\n");
+	}
 	core->hw = hw;
 	core->flags = init->flags;
 	core->num_parents = init->num_parents;

-- 
2.56.1


