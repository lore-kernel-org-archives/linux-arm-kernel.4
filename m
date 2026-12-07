Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30A5606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UX4bEpTM;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dYJiL8aX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=; b=UX4bEpTMLau/Q/
	zo+WN5R8wBdjBpTmzjmyRnR2rsJtFK2KL1zhYzFYQpKvmyuJ3Z+pXrXe3Pe7SyLkrpfL6vFZSsh9s
	VocV9WhZ55WnpU+dgCMtO8E5Jv8471PUk63cRcZILmH8bdhHVZB6oJ8I36uQVZU2wlDsvceE9t3g8
	/+EKRbfdAdMNpW2srdCtqD9LpB4zGXBw4mNh2RwdWOnyVD4XNDNeKuqYOb1pK09RGkk+vFCr2X9Xn
	NutawqN11Z5XrnQtjaiFVMhuvdl02f30z/BEamloSN/YR1mr6PGWbJl7LNCIwDsejAyLqCYjSTQiC
	wwGjjx2rAExHhPBnAlvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsk-00000004My2-2djG;
	Mon, 07 Dec 2026 01:51:10 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsX-00000004Mko-2wry
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:51:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608256;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=dYJiL8aXj+qoSO8uLivZBh9F6SbvpyajW9exenLUSwXd1EM+eZQ+SKwKt+2CXRiclyNsM2
	OBG4P9ICha0CEl7wkNrNiael5Gy+9euuWgtQpxIwFcpRwGxBD6KxmCc2ofPbhb2gdRozV6
	YONRSqfXaFmZuI8sjJtcDnGqDal0LrY=
X-MC-Rep: binary re single
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-641-nIaUz_zqPX-5VrGrUflJhA-1; Mon, 7 Dec 2026 01:50:52 +0000
X-MC-Unique: nIaUz_zqPX-5VrGrUflJhA-1
X-Mimecast-MFC-AGG-ID: nIaUz_zqPX-5VrGrUflJhA_1796608252
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so508563185a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608252; x=1797213052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
        b=JLE3ZhgkFC89qEJb8ZeAgveQI6GfZpHdwhcvFOv0ERy+X94QH6jX2n5K+CTQzjTybD
         3BXhTIlc5TFl/h0gy9fPE2y3LCNJ/rnhnN+ds/ctPnVBNfNNopoZY8XfbYuhk+Q93qDX
         krWGyHJdxF/AxcBCNOHJ6oJuErIdNbq+91xjycF/TOP1xmDdwX3ZCRRA2HMWw/3tQklw
         GP9uBXusG8fdl1piQDntxcWEq7B04tQPN78LpndNaEN4P6wrMBbddFpZixIBs8QOFz+h
         rcGWqCKFgZsefhzIrOYEZxcJwHFdwseyrsvi72ROsTQSKXDCKuDO2FUZ8ey/0cHLrepC
         LqoQ==
X-Forwarded-Encrypted: i=1; AL+hErEZNAWCd8iALbaOrnBRzD/2t+pFNmY4F/TfTJH3r7ND2cz9Qt653lTzjnreb6oLh5ni/LvUJKPcDqR0ya+j815y@lists.infradead.org
X-Gm-Message-State: APuU4Z+UGbIl6aO9eqC7lVh5It059P8lg11IZkwnK8bIISgNzw7gfK6r
	/oWCw01qWQrKs1PeZv0uSz1V5BuF5hdjGKmbQ/DYABJTpHv6qWXqUm/Hg3EzknxJ//q8HnwPsm4
	ALCYvsN0BTRpF7DKV0D1FO0ecO9pgLlgP/V8sNcIZDO4A5NO1JFrk6E7AnGsuqAm8zNh6MTU/R0
	v8
X-Gm-Gg: AZFdTZeD7oQLLys6L9zB3HEQ6X04qy1Jy9noEUQny9J0jZVqLtnNGPyjDGKVDO/kWbH
	m/iRR1OWF9rchH4qtO3G7DmsWSb9BOk6pnnf8k+bGcKL3rfOMzYXCeIl9up2PnKNEFiMIII9f7s
	J+jGnJWcpu7NgMRRsNJt4qe9qmadpqX9zj/9LMNuU/9jUPeV7CE+Fv1BixadxC51ud80HIsBa8x
	VSfveAPyKkTBFVjuuBn7j4u+rbQp7lO4lFAnQ6IddNbSy0HGXIRz6RSRoKTl+e54yQgNzf1+AEo
	OXV3Bg/pJkxUo6c4b24ulpPd0ZGx6yYpJl79Rd0B2R+FOVvCL5J8SsoOSFMQI+pX9OW5FJ5P4+v
	+fpaI7/cebQDnuLcJcyBHE+xIthjI6hPSwovRAqXXNZGRJO/jiCgKkUDiAqEi738aIcZBipB9fg
	HJ5Y/hkIeSV1+YU0pAabJE66KxyFMDnoLQ3cgRbIegyyKdurRwNm5yddbi
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801601185a.16.1796608252088;
        Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801597685a.16.1796608251634;
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:40 -0500
Subject: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1510; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=uzMHl5MZyKtxr8gPOgJr2tVyJj0W4Jbqx/CGS2v45oA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK7/ufFkmQZzsfiibaWbGtV3WG6u/37k9ayZq24cP
 8qV+fZ6eEcpC4MYF4OsmCLLklyjgojUVbb37miywMxhZQIZwsDFKQATKfZgZHjXsvTvBwFTTXtj
 vVmzbd5GeS18cPGT86efVYr9S1iv8QYwMsya5XZ9NfPbhP+fHRoYZ7HVTzynnHhGPe9dBec9P/a
 lkVwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Ng9LqnSmb92QWlJqSFxOF4lXQm3O9Z7akChvn7e6HTI_1796608252
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175059_344902_FB03214F 
X-CRM114-Status: GOOD (  13.07  )
X-Spam-Score: -3.8 (---)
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

Set in the core pmdomain framework a sync_state callback of
dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
drivers once all consumers of that device have probed.

dev_shared_sync_state() is used instead of genpd_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index fb40827895df..737ee89f849b 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node *np,
 		genpd->sync_state = GENPD_SYNC_STATE_SIMPLE;
 		device_set_node(&genpd->dev, fwnode);
 	} else {
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 	}
 
 	put_device(dev);
@@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_node *np,
 	if (!dev)
 		sync_state = true;
 	else
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 
 	put_device(dev);
 

-- 
2.56.1


