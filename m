Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F028606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=twsuVsYJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JN6gCdCj;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=hPxDyOHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dOdm9/yFk8DVIQTRFjYEFIR0pkYFzRegnyT3hlaGpIw=; b=twsuVsYJ4/kuvp
	4XC6C0460TWV0ovqaFatmZHmwWWfpGNGYKWeSq5u1fTv9DAumxcFZNnP6oNzb9f/EkiwSqGraahoe
	1Jajkx2Oc1tzmRuttnzykHdUwiKq03nHH1mGL9i0aG+mGGOLa0+D48eqsBRfqrktkIPLEDaX88ixP
	EWBW2U/T3Tl/SAvcndUYNaCHHj++B2Bh/JzfHmLzNXXIPx5hrdzyDUdaBWve0JoZ1EyePPrF7TL32
	SQ5eC0iT+yLlE+aSXUmvgFeKg2RPPL7QLgqmfJBkBOfAPxrAvyGmHAq9S2aZlGw88FB3ZxGQC9xbR
	QDPSfEdg0a/bEFoGknLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWDJ-00000002B6z-2tfT;
	Fri, 18 Dec 2026 11:33:29 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWD6-00000002B1S-0wNt
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 11:33:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=dOdm9/yFk8DVIQTRFjYEFIR0pkYFzRegnyT3hlaGpIw=; b=JN6gCdCjSxfvv76hEO7gYfylz9
	rUTGltM8j/4RP6Nz+twLzQhgy05dF5V+mHQBYei3S66fLNKX9uYR7HVBNvZrRinuDNTVqYZSudV9y
	WvUZr0OuY8jH4MGDE4/Slvw8Y0ixz0v4Jts9OczBT3C9x2krZWk6WCtbqstzO7HJ5hPYO0Crlb5FB
	Wgewa0R7bHzGZjzbeBlyV/YZQo6XKXGGpL+X6ByaNpEcLCQZM9/GVOeHOE6gBjod6e8E3FpIU5YNa
	u1Y9oQPJ7Th1IoMKg3Y1oyY+Xzcf3je5ZfMUQZGfV5B3KG7RKaYidrRa8tD/U0c4e1Wqlsr/XHOkL
	l3i3YNfA==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWD3-00000008Ush-14AC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:33:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797593689;
	bh=dOdm9/yFk8DVIQTRFjYEFIR0pkYFzRegnyT3hlaGpIw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hPxDyOHwJw+O6+wTMn74JHx8ZexXNNh2+8puuvZ3xneeuvdpECBqAwIHrsbHRuSqt
	 GJCVaEs29RvfJ74Kc6tdXU+4L1N7W2/ilq38fjvrksdD6czSjCeM6H2P2OfpCLVdeV
	 WxkNaoweHWjGdvvWLB+UHz1HZeVNzxwmuKM2UdIgLvhHjheShL2IelRfWIldDMmDt1
	 QUcH4xIMqMUqrXSkhDeHqZuL/qIk9Gb+0GsRTmm/RblNG7eSuOxKGHJqAwIZhfTbzX
	 i0tYtl1RleAnsBDHW7g/fU/w+Kt9c3WX+hrsK+vHR4bTgqIeffMaGNJM96daSVs5Ev
	 8aoVkUkU6tNJQ==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	daniel.almeida@collabora.com,
	aliceryhl@google.com,
	p.zabel@pengutronix.de,
	daniel@fooishbar.org
Cc: akash.goel@arm.com,
	karunika.choo@arm.com,
	lukas.zapolskas@arm.com,
	chris.diamand@arm.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v6 1/5] drm/panthor: Add optional external reset support
Date: Fri, 18 Dec 2026 19:32:41 +0800
Message-ID: <20261218113245.3008548-2-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_113313_336948_B33BE811 
X-CRM114-Status: GOOD (  11.74  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPU on CIX Sky1 needs an external reset before the driver accesses
the hardware. Without this reset, the GPU hardware cannot be accessed
correctly.

Acquire an optional exclusive reset for all platforms and apply it after
enabling the clocks on resume. Platforms without a reset keep working
through the reset framework NULL handling.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_device.c | 11 +++++++++++
 drivers/gpu/drm/panthor/panthor_device.h |  5 +++++
 2 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
index 9687c59de350..3ae0acf95af0 100644
--- a/drivers/gpu/drm/panthor/panthor_device.c
+++ b/drivers/gpu/drm/panthor/panthor_device.c
@@ -229,6 +229,11 @@ int panthor_device_init(struct panthor_device *ptdev)
 		return ret;
 	}
 
+	ptdev->reset_control = devm_reset_control_get_optional_exclusive(ptdev->base.dev, NULL);
+	if (IS_ERR(ptdev->reset_control))
+		return dev_err_probe(ptdev->base.dev, PTR_ERR(ptdev->reset_control),
+				     "Failed to get GPU reset\n");
+
 	ret = panthor_devfreq_init(ptdev);
 	if (ret)
 		return ret;
@@ -511,6 +516,10 @@ int panthor_device_resume(struct device *dev)
 	if (ret)
 		goto err_disable_stacks_clk;
 
+	ret = reset_control_reset(ptdev->reset_control);
+	if (ret)
+		goto err_disable_coregroup_clk;
+
 	panthor_devfreq_resume(ptdev);
 
 	if (panthor_device_is_initialized(ptdev) &&
@@ -553,6 +562,8 @@ int panthor_device_resume(struct device *dev)
 
 err_suspend_devfreq:
 	panthor_devfreq_suspend(ptdev);
+
+err_disable_coregroup_clk:
 	clk_disable_unprepare(ptdev->clks.coregroup);
 
 err_disable_stacks_clk:
diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 31f9341b5aed..562606be9093 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -21,6 +21,8 @@
 
 #include "panthor_device_io.h"
 
+struct reset_control;
+
 struct panthor_csf;
 struct panthor_csf_ctx;
 struct panthor_device;
@@ -169,6 +171,9 @@ struct panthor_device {
 	/** @soc_data: Optional SoC data. */
 	const struct panthor_soc_data *soc_data;
 
+	/** @reset_control: Optional external GPU reset. */
+	struct reset_control *reset_control;
+
 	/** @phys_addr: Physical address of the iomem region. */
 	phys_addr_t phys_addr;
 
-- 
2.53.0


