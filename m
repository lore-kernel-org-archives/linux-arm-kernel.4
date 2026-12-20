Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F171606A337
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 07:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XRI6lUQh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsUUlmMG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UwDf2Dx9TN53qcF3/Abn62i/4UVSHTAvMalmNjk43/U=; b=XRI6lUQhBqCu1Lah+AaXP7xUnX
	crQlkld6MY91jdGa/+oBoGp3bux3sivAPCMYZkN4mwpQOmaPNykIfcXXJqORv4lmKJVTqAbpnWFKx
	6VpgaRUl4O3w0qnQY6IZIGYMtvTzkoI0CDcVEsAOVowMn6MI5dR07KQLVIeJ+aVcQMsneMC+YAdxW
	hjGC/D9W6uBs4NIN3SGG/j/oG/AiWYIC6NUI5gmOHZeaT8LhpKHGaurD6B8SWuvne8H/fWwrnRNtC
	3UvVh4A8XsP7kcxoaeIS7eEfJVJclQNMUpMGOdPLa4ZR7pTuhRls0s3vh9mXc6q2gDHjGYjfwu1s0
	plqjfmyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfAwN-00000005lfG-2DKX;
	Sun, 20 Dec 2026 07:02:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfAwL-00000005leY-3Tlr
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 07:02:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B27FD44590;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750160;
	b=A1tiz1CqnG7hfN2Xsfj3+08v4/NhjE2w1uvk7Lwdb46azF3oHdwnzHjTM1u+8M3LOV2F
	 WtQ7pwp6Tu89pj4B86FrQK+gQlCkhaDuwaYOX6sEdaJvtcnYauEr0L8g2h4c+l5eyDtct
	 s4yzJzMW83P/sW/6C8AsFPFU0Ogsl/67Ma6qakjiUYpYYTEZBIazs0mTqytLIDr27mFDX
	 UJFod/8JD6Gx7+wPj/ZfdtQ2lkAar4LIuBvSpEVnmvvFUbf11CPXLECrxOv4BErXt76Ck
	 QehhAWI8XrrbqqZuhLhcd/2HP+L7rgcogXhl1dsJzrYdMeFZvMhbrX3h+Us7Ek0ZEgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UwDf2Dx9TN53qcF3/Abn62i/4UVSHTAvMalmNjk43/U=;
	b=F+CJycJ60mZ3ZFqd44aZ19UuHkn+szS/bBbJEOxH58qD0FhheUA7FyZSPuzMPVCp5E6w
	 CMwFwkBjylxiV+C+gwO0qUFOzbf6b0UQo+tnTt21mOdUS30cqJKJ5M84WNrpPrCEhfjpI
	 9nemjDsmYP7mQfNJEk/e2WIujCVmhyCGsuxQeFX0RWBJ/JMSng6Z65tdrY1ZLiu3pmH5F
	 eabRAZovQe0/BrPj9BRVPvFgYO83FqNUADDBy2frCtRuC+Gk/XMZqqagDHyu/nLvqmwR+
	 dvH2lTubuZZNqDjiWcM90GmINKQuRYQHz64AFLbHA12cJkB9whcZenKpgintqXIzmrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 854711F000DA;
	Sun, 20 Dec 2026 07:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750160;
	bh=UwDf2Dx9TN53qcF3/Abn62i/4UVSHTAvMalmNjk43/U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gsUUlmMGo/FxvVcHjhHQ0lD9owKuSZnMBT+odU7SuDQBaB7humfGv7psEB8DWkSRN
	 99kyXd4Ddbe4pUDjRshW7pVmDcvxRYCdpm5Yzn1Vtdc5WgwANJ/AvMrd5SfKBCsV7d
	 s1s6HVdkB2DnlRGLGVsDaKy4I5ASQRmgRbQm65EpaoyAg4SdGb9vnpEGgg2UBUO6Xc
	 gCugSe/8KKq8w7ngeri4NQp2NkQv3xsKZbrHyU9vIDSeb31Tm3/AbJNrKH4AnngsA5
	 +eEpsBK5klUouXmIFeK3TQOcwjzSjMTgLSWVz9yMyk/9Av+Ya/Gm1tGSZ6cWWKYuee
	 coUWeJvv4NJtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0DE7255B4C;
	Sun, 20 Dec 2026 07:02:39 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:31 +0900
Subject: [PATCH RFC v4 01/13] dt-bindings: vendor-prefixes: add Yupiteru
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-at550-rfc-v1-v4-1-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
In-Reply-To: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
To: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev, 
 Yuugo Yoneda <yogo.0917.sabu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=853;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=65TJRYtIa1YUzw6sl3ctlqKpkKfiSeKHU3m69S2IQzk=;
 b=nVSJ1X9Uya3lS0C+oLPyEMW957h9MK8boqKqHQzzZjLxf2a6izPXP3jHVtJH0/tr/DxSCYn3K
 hBqhTBj8bWaCfAwLS8Sph9VzEkyyNgBgMBk44Zb5d6fu53IN8JOl3Qh
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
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
Reply-To: yogo.0917.sabu@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Add the yupiteru vendor prefix for Yupiteru Corporation navigation
devices.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f9..a8927fea3 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1985,6 +1985,8 @@ patternProperties:
     description: Shenzhen Yashi Changhua Intelligent Technology Co., Ltd.
   "^ysoft,.*":
     description: Y Soft Corporation a.s.
+  "^yupiteru,.*":
+    description: Yupiteru
   "^yuridenki,.*":
     description: Yuridenki-Shokai Co. Ltd.
   "^yuzukihd,.*":

-- 
2.56.1



