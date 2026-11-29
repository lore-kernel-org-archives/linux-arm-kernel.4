Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC062606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 11:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oJvVd86Z;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B0ReT4Am
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=; b=oJvVd86ZO4jUgZ
	5HaU9ENhLKl6EeuGmcT73s5Sui/q8/zTbHyUpUHSXjBWP5zokitguSW4BvhN8/WOofdDfmLGV/w4U
	+pod4eWhVYcNV45vHeM5cFwuf/su3EckLXBBoC14CqU+Herd8hwyS6u1alFMPvairMI1Gf9rL9IJ7
	LjMR2rawymGUe3lPoZLaiYYyUIYBQIShOgBmDcSuIFY0YsYQRaklGFr4YjMLvJBj2D+HGW9yIol/Z
	mxveWbpz2njDcc7R+RqBAPlBK/b32rUCFo+wNlAqBuB0RocdhN/i1MXNjnbGdshn8tgx38u3nMz70
	kOQitA8i5JKPc8Ng65mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdFJ-00000001uQr-1pbq;
	Sun, 29 Nov 2026 11:39:05 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXdDt-00000001tcF-2me1
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 11:37:40 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-497614c95f0so5320393f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952256; x=1796557056; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=B0ReT4Amn1z3UE4ZIP6Rfah6JP4+iYSjYnmwEnikzLFMGOrhmuewtpAH2abojwdA4+
         tHGSnWi69KaCShNEbum2571vYrvZ2oVrTiA5NY/K8iggfMWJJzKI7oT1kyBsc06VBME/
         6C8GIXRZMN6odN6g0cL6VGN6aSvIWrn51gfaG/LHsxwYVNc/2in651f8+SzyPKJi/9t5
         zY5NWAzd5MkaMjKNBOh6qK3ARTCDu17WI4m2SoUuwxhbH/SXLVmo7joKIdXO4DX7VGjF
         sp8bZuv+QB43ZcwyW4GCWgm/I2sba1vZEt1RY9Hw1N7nIyrE+6Mu906OOYxpwSTyXwwr
         lngw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952256; x=1796557056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00s78g+IyrPlvsKp4G0WwwqwHfUMSLYuv3sKQP0hJA0=;
        b=ZQ9yMrD3spZ0ryFMw0WxgRbAZ5k6uIm1OsCYz3F3sR1aXCfyqwavgF4p0OY7V/0C+h
         obOfl0LGAcSGQJsSrsVTX5G1D9K6w3g8wSbN5yVmvRYe+TEvpG/68i/5fiYXMhqlNjZ7
         SyW3BvJsN4aKeT/wqYGq2tuWFWYNsqglLKIMAx1kFbKa4zmGl6xAALtPMYcPql3dksOJ
         /Kdfyf0/De+hoQzvJDsaEs2mBwAWNKXUdloROqnonz7A4X6gPSkeo1DrBfYQ2+nJH8nC
         NKnCHnAg3xZhI77vD/CZHSZWgAA3MBNcWq/hGN/5Ys7mwOUmj3azXfgviJe63WaR934W
         Aw/w==
X-Gm-Message-State: APuU4Z93PJ8Umjw3nvJ32Y912eP6GaF8tD6UYgYXq5bn8B2Fg/n6w8PE
	CKgpZKknpY8Rw1u8DgPq/2RN4PP9z+sWOZXdqKByDuU3w5e7jddlBbYk5NLcy7ziZ0M=
X-Gm-Gg: AZFdTZcK26rXBzgbMEWNo6rwILINMLiwRDC3EDpH2xuDiZsu9taEXCMPZoDHeG/tEHI
	f9G8ifsrtd3UCdTzRIgzp7ewe0HJheAjdHFGaiOwXxJ21ODnlpZMqd6FOTNLz02HIHZJRECOsQE
	c/jL18Fqx1rjiB4pdd0jgQXXLs6sGJcjnWYDRnbpVXMcCaOHmQFym/5BV+Qmk/R10HXcF7t/fFl
	OmY1tjcXjnVg1sjqbzw4htiV1v8pot6wvqKhBvT7ztSFWu98x4CZ3obkGT73e/gJJSbbI/rkbby
	6dE9ZMKsBVJ1nlSLcGHWtrfNtYjXDir2orkwmkCuy5edzfOjoRfSUKUnY2iDGufH9K3DJPAi0aP
	2q8l/gdHcQbckrIqax00fHPnjJhYdEDsxF3NsNzfrf1RxrqNYrymt/pb3GTzNzhKs37TDexGilC
	RLUkBHt9z1fwdmecP9F1Qx6Ea5cztY+4rgpZdmE3y72iOk+an+idicAIv/dgQbdiJwPWN0M13Au
	v9lnjpdPW7s9IVy8cATIxvR/qQUkVd9CcuCJFwNJIsD20gm6lWduUI3LwPyTronWXBCKbEcDcEn
	PHF20ClGAoJaBMeHPKvECEDY953hlWFLmAOv4A6o7HgzTmbMv62dysTJmNGizgqy5con/7BWnvj
	eI1HcPOANEjWPqXGQX8CP36uTBPHq9vNVg7ZtXqRVuSJiORg1AA==
X-Received: by 2002:a05:6000:41d3:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4abaa97737emr58068157f8f.4.1795952256014;
        Sun, 29 Nov 2026 03:37:36 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:34 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:47 +0100
Subject: [PATCH v4 14/14] arm64: dts: ti: k3-j722s: Add second submailbox
 to the C7x cores
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-14-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_033739_530281_73BB8A06 
X-CRM114-Status: GOOD (  12.59  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For firmware that uses something other than RPMsg for communication with
the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
---
 arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
index a59c3648d805..611220ff2655 100644
--- a/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-j722s-ti-ipc-firmware.dtsi
@@ -86,6 +86,11 @@ mbox_c7x_0: mbox-c7x-0 {
 		ti,mbox-rx = <0 0 0>;
 		ti,mbox-tx = <1 0 0>;
 	};
+
+	mbox_c7x_0_client: mbox-c7x-0-client {
+		ti,mbox-rx = <3 0 0>;
+		ti,mbox-tx = <2 0 0>;
+	};
 };
 
 &mailbox0_cluster3 {
@@ -100,6 +105,11 @@ mbox_c7x_1: mbox-c7x-1 {
 		ti,mbox-rx = <2 0 0>;
 		ti,mbox-tx = <3 0 0>;
 	};
+
+	mbox_c7x_1_client: mbox-c7x-1-client {
+		ti,mbox-rx = <5 0 0>;
+		ti,mbox-tx = <4 0 0>;
+	};
 };
 
 /* Timers are used by Remoteproc firmware */
@@ -152,14 +162,16 @@ &main_r5fss0_core0 {
 };
 
 &c7x_0 {
-	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>;
+	mboxes = <&mailbox0_cluster2 &mbox_c7x_0>,
+		 <&mailbox0_cluster2 &mbox_c7x_0_client>;
 	memory-region = <&c7x_0_dma_memory_region>,
 			<&c7x_0_memory_region>;
 	status = "okay";
 };
 
 &c7x_1 {
-	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>;
+	mboxes = <&mailbox0_cluster3 &mbox_c7x_1>,
+		 <&mailbox0_cluster3 &mbox_c7x_1_client>;
 	memory-region = <&c7x_1_dma_memory_region>,
 			<&c7x_1_memory_region>;
 	status = "okay";

-- 
2.54.0


