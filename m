Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7F6606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 09:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HzJEHFE/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkcwGkrS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=; b=HzJEHFE/IbYwrIJQGjPB/euGdf
	xlu2RzppWCe8vwmicpa2wmZpxEJp2C9oaQXPjQHBBpw/5eqjtTR4G8Lu/EKLhZQj2YWIeJ7vVhPpk
	HYoa7gCtiwXmgQ8lUXjZdqLcxUYIubdpmOKYaX/RkOdVpCiWaEagGnEmNPo5nClYxqKHRPs2NL6Xb
	+bG4RbKeyZG8ybETEcl6yIsWLCILNXAXwzdXaWdU/Yqv4gGPtUSkh6aJ/5BZDQCcJ/Ewi+mwNR8IA
	io0oo/J7nETCFdh7S75zB2rWoCMt3t5VSxhWa/tK6xq6rqpyBWdlJ+eMHbR9NgaaXEv9gcrLbBngn
	LztIM9jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZmMQ-00000002FNo-2EZs;
	Sat, 05 Dec 2026 09:47:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZmMH-00000002FHm-3xQV;
	Sat, 05 Dec 2026 09:47:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15483609D9;
	Sat,  5 Dec 2026 09:47:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796464028;
	b=NcAzKRFXjog62HinCNcnJ3Xms0apqomttWbxllNSsDVpM8w9o0iYtMK5qzNEgTCZTDch
	 o9ooEJvaBz86PRZwxqdrKEuqX5xb6T4mno6xbgLJFB/ypLmROGVfUdcTwMvmpunAIJB0t
	 eyCKSLB+qW8sP34NLfjqO+Ak/y36luPT+zuv4i0LOUU9N+sDgLBuVsjwDOdYC2XoVHPc+
	 q7rqXRYsMHjdvczrDFb7MomWapl7NHAMPwYqKJWTmSXUxoVoqEPtE2pneb0ocFBJqn/CF
	 5+13YuCWc9Xrviu1OI68opykx4ZuWsuIPG/PML6Jk4G3lrunbvJE0+1AlarM9ji0gfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796464028;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=;
	b=l8utAaD+Gz462AOBRY+EZ99gZuC/60AEdnMOsaHedcLtL5MTBO2sJv5IHK4jTUMjqFj1
	 s6q67wfDwzXyo7PK5yA2QQahjgX4D3yktyghqgR66DuoRT9dAuyhzlvL5ptI8daJZ1w8c
	 X4hPJXErqhDsaMRV8nhWxFNz29e9/FHC2Pu757AJOsfLxMXwiUQ9y0rzzxrVcJMs9yjy1
	 1UER8JgRCouCxIY39k5pT2Tcy2yF0pv6uEoyQ+TRP7n1lsOF+YL93Q6SmoyMiGUTgeA9b
	 gV8MloHTaFi0NlmMLv5k1ldsVJkDHhiOxP5GIRdZ10AesrFW/9RcvoJYCWSFKIfWuyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2AFF51F00A10;
	Sat,  5 Dec 2026 09:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796464028;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fkcwGkrS5aAHb8JP67rJxPKpeI5vYosmPbUon1EnQ8DAl/Ak2NgX7gn5gPxxQb4pG
	 jZ9XyCsKtI0L6butRJkxH2GFRJjxjuJkHl89tJAmd8JPW/lHyS0UuTukeOo/ZcrCWh
	 20C7DbmQImujlNOM9+MOxV2RonIUC9qjDmTxXXWwo6wFihDs6RdqLDw51/PdM+PT6f
	 tUXlCvV4lRuK53cfbUYed142J+AHHSnFqXTVx3YKNesgF5VV1aHBfh6fA6t/m2FcOQ
	 BPPLHbHOPVmiqAB4wtWcVN+IWcgF/uPltfOvGT2fru0YvxE+svIeFxtLYwdgR7KJea
	 vzB4lNSk08XaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEE7850284;
	Sat,  5 Dec 2026 09:47:07 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 09:47:07 +0000
Subject: [PATCH v2 2/2] media: verisilicon: av1: Lower the VPU981 minimum
 size to 16x16
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-av1-ref-stride-v2-2-e8bd05192673@gmail.com>
References: <20261205-av1-ref-stride-v2-0-e8bd05192673@gmail.com>
In-Reply-To: <20261205-av1-ref-stride-v2-0-e8bd05192673@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796464027; l=1008;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=SVX8VYW3cE8c1/1O+ypyUjpPhfWIC000kjTPhW04MV8=;
 b=HHFwnn2h2ccXhIqBWft7OOTKm75GVcyuNTS/1vy5i11QrPSiIqA3/Cqik/YRgNemk5hw+tdfp
 XK89yMNRb3yATU+d6OhmBSkjHPqoYkL5mcD9/VIQSeARaVPk0+pR15N
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

Frames below the 64x64 format minimum are decoded today, with the line
stride of their own width. For frames narrower than 49 pixels the stride
of the 64 pixel wide format does not match that.

Fixes: 003afda97c65 ("media: verisilicon: Enable AV1 decoder on rk3588")
Cc: stable@vger.kernel.org # 7.2+
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 1248f9086ff1..f3e7c881d85b 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -19,7 +19,7 @@
 #define RK3066_ACLK_MAX_FREQ (300 * 1000 * 1000)
 #define RK3288_ACLK_MAX_FREQ (400 * 1000 * 1000)
 
-#define ROCKCHIP_VPU981_MIN_SIZE 64
+#define ROCKCHIP_VPU981_MIN_SIZE 16
 
 /*
  * Supported formats.

-- 
2.55.0



