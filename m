Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A19606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0chER9v;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=; b=U0chER9vg/XNRg
	jusZUkd8RZNNFLIKy4rcikWwDKmRhKj7QzLUhbF5nBvcG1HW8Mlm4KMZmMy4c8x4UhjNsqPqOaZah
	GDOWGMsjWxQ++3kmGK+a5BqIgH3rZYjfLJ/BgN2HKMAIOSdtjElPBf+LNJXWxBbNiADPT2cbEgkin
	wy5dWYkl/9WTkkL1a2ecjQtVAgLAXtSbppEA3gERbpFebQ1PZpxx4LoadrnsKoAJqF/6v65bjoZ2K
	u6v/rvnMeqUlDC7XrNfLqiJPUCepBebbx/r6MT7AEWHLHgCE3I2jVCjQku43zemNrsicZmuCwqY62
	WCnnBDuHJh6RAfY4s0DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsh-00000004MuK-17wt;
	Mon, 07 Dec 2026 01:51:08 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsZ-00000004MlR-07xn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:51:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=Dba735RIIwI7CSZTSNuScIGyKrnhqyXWpiFQkgwEwJZnvTPnMIqma96UTCx3w8V1eteu3G
	dFr/cQV3ECPVLSgz9m8bXYxB0KaRLHlok0DuHcBYmbt77z2qhHe8gmDbzkodQ9oi6NSS1y
	dJqI4+mpWaBmShtMWLjL44EJPz0ROhA=
X-MC-Rep: binary re single
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-190-qDFB5tsKMVSk_oTPHvm97Q-1; Mon, 7 Dec 2026 01:50:56 +0000
X-MC-Unique: qDFB5tsKMVSk_oTPHvm97Q-1
X-Mimecast-MFC-AGG-ID: qDFB5tsKMVSk_oTPHvm97Q_1796608256
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dfb7ca12so54274116d6.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:50:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608256; x=1797213056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=uXQvtz1Xka5PWi9yE3/iCisP+054eRkO9cUyEYSEVXkjjm7JlJ/7/mddjeFoTNgHKp
         idUSu4eRFMTtSNyyi/BVeO7Ubj3+rALR3eFp47av6CID2EBimczBvujF6SUGADz6p3yY
         N3MupiiZa9MAY1zr84jzKmyQo9BiJSbah4kCJCnjjY6VR77YeoxiqTsiWO8cp1kDYhYG
         jc1RQMsK634Rg70tYuPg6Qj2Aa0vvx0oIUAIko73EZ67crHPlIaJeXQjIeCS+eJmzq/m
         LMzL6i8jcMgsJkF1DJNobSmtZPUDnLtQGU+p0vzR3ePgPBkC1C2pzWRkchkLlLdRlPyM
         PI4w==
X-Forwarded-Encrypted: i=1; AL+hErE9eN3OO/5KZorq36pyLUqi5QdJ5HFE6IpubyHi9h4SfqKcTN3Nx/CNoK4z27Z9lOcavIP837hkPl/VFjjrVSmb@lists.infradead.org
X-Gm-Message-State: APuU4Z/uH6eDU1JhDJA12/25Adw0jpotfaz6MPwqPrvdeo6hdlSGRITO
	T5UH1lv3I/VZ8JPAOXX0zYHNUZtK5nSXbOMNtOaHKDkMP4ZzJygKOYcV3sp3EWqOIjuDBilSiFU
	tigfo+1FTk+yvrfRT830cKT71OlYXa3F7O7hIyi+eC1wRQjHJXz/bqSXCoFKOFI92Txy0YvaOj+
	2B
X-Gm-Gg: AZFdTZe2zBAj9XC0m/JFq9+HlivaDTi0xPWWx+gIKWmMIe9srK2K1D830ijoe2yePuF
	cQDH3xSj4m95iWAavEBy3+EW4O8sHbOo+s2Ku95X/9ntgpCBVTIc/oZ7v0chf50aQPtFi/MGfjC
	nRqzlq9zL0ecBHH44pxhRbZI4xhX8W+kZqj4s0kRFXebecjpbN3goe5HPFSJEisO074063WAmcp
	Tqmd3bvz3eOK3g9tXNJN79ZnXWwTeRqjrstt5jG6jI0dKhMVyQ659TBWJ3Rzc8t1oDfsu1wfh0H
	P+JOY7hPIzAo7n9l2/6uGJmkTmrzXUDMe5KqkaNBqMwwQ+YBJh/bzdHQJguSMQARLhL4ljCAow7
	Kwtvy5DIo1mp5WMeYuZsDrt/4u8FHeRCQJTJQ231qrT6uBsU5nDJM709V5OpaVhXA5h5nCNPzSt
	xjJbavCXBsTAJfPWLzvj/xnrh3U47Kenq4qqNKpi79mxHrcOOtJLOc2Ma/
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277873585a.11.1796608255654;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277871285a.11.1796608255060;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:54 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:41 -0500
Subject: [PATCH v4 8/9] interconnect: configure all providers to use
 dev_shared_sync_state()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1245; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=S31xnCOz9xauZ3M+xN4gwMnEe3rDF7yPNUYA47ZAChU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBG6E7lqzJax8+9aJG39x65UcOSYntnTlwalnbyx8n
 6CbzMsg1VHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBE5i1lZJjZsudh67SN1RzL
 E2SPHY40/LqOv9qKcZr4/+j0FfrhD3oZGRb0OzL0XEmb6ba9V7nRyGH+fOd9G1a9kA8w1nadxdz
 PxAYA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CPjp0oadP6S-vn7EHZcRNR8QiGKMCL84cd3EDI28jds_1796608256
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175059_461963_8F302F92 
X-CRM114-Status: GOOD (  11.62  )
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

Set in the core interconnect framework a sync_state callback of
dev_shared_sync_state(), which is used instead of icc_sync_state() since
a single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 88b9f5552587..ac719026edc9 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1203,6 +1203,10 @@ int icc_provider_register(struct icc_provider *provider)
 	list_add_tail(&provider->provider_list, &icc_providers);
 	mutex_unlock(&icc_lock);
 
+	if (dev_set_drv_sync_state(provider->dev, dev_shared_sync_state))
+		dev_dbg(provider->dev,
+			"already has a sync_state callback; it must call icc_sync_state()\n");
+
 	dev_dbg(provider->dev, "interconnect provider registered\n");
 
 	return 0;

-- 
2.56.1


