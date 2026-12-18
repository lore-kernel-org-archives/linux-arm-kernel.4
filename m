Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB67606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=avcBHKcL;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=PNK9BBeb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VL88yTFC1caL5WRrEtfqrgjGT/YK4/ZNnMQK0lbSTmQ=; b=avcBHKcLg63x6M
	OVP6RJH+cUprMpgor0NqmjVhdrxehPm4m5azZSM70orYNdp36U67gEhTsDYiytZxgfE98z7R1Fj8p
	9wGRIfVEbf30pOVVCWtobIZmwC+inWUioWrMkw8QdU63h5SYkc2+B5dAq8rI5DtXRUVCut3/9hAje
	UiZIe/9LPwmI6CBWiE7vNAgCmDBLIJvIpw75iefjt28V6pkEc6MXL+ep7sihFuzd0B4rf89itXKLG
	h3hkanqPekA5DhYsJk3PloWtFMWDz3psSS5FugqpJKBHPQc1FDuBuhapOmQ0LkkX3PTWFHyXCcCK4
	LVeF7q82fPsQX6nBeIUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWD0-00000002Azd-177M;
	Fri, 18 Dec 2026 11:33:10 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWCy-00000002Ax7-08mo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:33:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797593699;
	bh=VL88yTFC1caL5WRrEtfqrgjGT/YK4/ZNnMQK0lbSTmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PNK9BBebEDe6YeJyjx6K4SdT1aYfe8E98WJ1Mozzh5c8VzXJNRanPlUkb8mXp4hyv
	 B7b6C3U6cUrZsa3XB6s5Fs6yDUTvMuaUnMDw5TFOIR1xu1S8V+OPEu4xUfN/UCTYjW
	 0lpnxwooHsgxW6W5Wonle+POUZMOgoOv5Ao2Si2upbM7NUCiMRPFihGG8uQffUgr38
	 M5vFbs7ck4uhh0Ka3kIK1is9qhX1wzfWtVKvazoUCFHS9y2dWkkwmBjzmUMi75ZdNQ
	 iu2BFUXshq9xb2/aqdgVYBzHsCoP4WJibIDeSMq0aAOciMIfybA6u+B5YWUCLU4zMZ
	 L0oV1Vie6iO7Q==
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
Subject: [PATCH v6 4/5] drm/panthor: Add CIX Sky1 compatible
Date: Fri, 18 Dec 2026 19:32:44 +0800
Message-ID: <20261218113245.3008548-5-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_033308_244539_25E3902E 
X-CRM114-Status: UNSURE (   9.71  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a match entry and SoC data for the Mali GPU on CIX Sky1 using the
cix,sky1-mali compatible string.

Set devfreq_disabled because Sky1 SCMI firmware performance levels also
encode shader-core counts and are not mapped to Panthor OPPs yet.

Set sysc_never_alloc because devices on the Sky1 MMHUB bus cannot
access the system-level cache, so GPU accesses must not allocate into
the system-level cache while keeping GPU L2 caching.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index 94320799d5d7..d623cdbd515c 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -1877,6 +1877,11 @@ static struct attribute *panthor_attrs[] = {
 
 ATTRIBUTE_GROUPS(panthor);
 
+static const struct panthor_soc_data soc_data_cix_sky1 = {
+	.devfreq_disabled = true,
+	.sysc_never_alloc = true,
+};
+
 static const struct panthor_soc_data soc_data_mediatek_mt8196 = {
 	.asn_hash_enable = true,
 	.asn_hash = { 0xb, 0xe, 0x0, },
@@ -1887,6 +1892,7 @@ static const struct panthor_soc_data soc_data_gen5_am = {
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "cix,sky1-mali", .data = &soc_data_cix_sky1, },
 	{ .compatible = "mediatek,mt8196-mali", .data = &soc_data_mediatek_mt8196, },
 	{ .compatible = "rockchip,rk3588-mali" },
 	{ .compatible = "arm,mali-valhall-csf" },
-- 
2.53.0


