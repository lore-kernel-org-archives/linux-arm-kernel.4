Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4E3606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 18:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1MtbXs+C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtSSCnuW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IZuDFPuZy+7YDyaYmWtTAS/LnBWLtgyCl9nuFwPasbo=; b=1MtbXs+CooNTwztuc1VWmr2C0Y
	nDf/dSycLlQE/O8nzNpASvBuZAB8MfJLpvJMI0BzK+2JJ1UIgli9LGbiodX8fOvXEWwS59qy0nU/n
	tGX30zzQFvMchqEaxKs+PFQwWXiX7q8ZneFIOXwuPqjXVpLk7BUcnIGNBGPkr4TFeX+1SIsuBSqdW
	LCJVJzXrOXCJZ2lGFZNJSEnyPvZHk2zUYNd5TO8bwAzbmM8kVw8qFRTn7Pq4C2ILsvHFkYjbf+u2h
	BoqFnOb9e/AzUTIOzoPQav5cDXI0vgfm+W6fSgg9M4rfsp0Qn96J4xj/qEwsnduYoaOQJ93WRzY0v
	flqU1H9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZunh-00000002n9T-0nDd;
	Sat, 05 Dec 2026 18:48:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZunc-00000002n84-0ZIV;
	Sat, 05 Dec 2026 18:47:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9306F618E1;
	Sat,  5 Dec 2026 18:47:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796496475;
	b=24t4wi1P2CSKiQmhd09ov9KUj78ghWi1cdDE91kTS0ihkoh9h5yKPpGT+oK6hkM1d8Vr
	 agzvMWEpabvMeFDGWP7rZaSK1gE6Xx0SkF5N/AAimhYFOcPefNht/wd1WJIspSVMbL9Vq
	 FkYdEgYKMSmo812NBd/wNAIwsfFFnHEamucAEGKVGfyOdEW4j3dnqqmtneBkl+c/uH0Ul
	 D7hl2XGKTe0DvosooEqXgIwY+gyvkf1SCcXxdixlWeHRKATQbtKkh0prXsm5VFBj4y26k
	 wGZl/zw2AJyZbismi6DkxJ52z9WcyngCrX7WyE9Ru24rwKYpvTumLLNmOuZ10/GOu3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796496475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IZuDFPuZy+7YDyaYmWtTAS/LnBWLtgyCl9nuFwPasbo=;
	b=uEFa0nmaib34T9znwd94L+QbAxkmGdH2/isr0Ef3bgN2/1J2gGdNLDu+qwwvhFV+XEr+
	 ji38tFQMFdhn9N7LtWB4/w65VQTc/hhmZUsKs4i8tJJTvfj4AlSQkdUf8/jDgoy6Ycv+n
	 gY8r1QDclgF0KSSJrSEsKvkgOXe02rl9QXxWIbB+Huq4y1zHJDhze2C1mc2q0jzKbQuY4
	 82hFZwYwHSsgv2kHa08ctLP6wnTrByvnZA8qKyNrShBaBrBwt2On6IgivgKiLPXTCzvbn
	 jG3Ei91Fx/8tRhrgpzmPErSKH8BoD+IiMxkNWKMjub0JlTABgX87ZCBMKWXwCHz8eXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D36011F0092B;
	Sat,  5 Dec 2026 18:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496475;
	bh=IZuDFPuZy+7YDyaYmWtTAS/LnBWLtgyCl9nuFwPasbo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BtSSCnuWCSYmA0l+BwZBWWymD6ReHwRd42ilV4D7lTwrdcFUl//y0eebiMKwmnNkS
	 osjEYUVJ7y9F/xFvwmYRAOtoXAYVxlfp5G/aOUyHtgxklSWVJNeNjVaqRTiYA5XAa7
	 dEKiur7YxT85dnHpqC8nmcw7VP5/cSH2zynizb1SJ7jSLhLdCCrL8Z8Bn7DT81FTd9
	 zDeqmwuM+39QjekJXR0nPUlZs/rZ3URUGzmwiHF7GqGWwnod+U+mNkbvDLYviypJVM
	 kKgSaCgQWwmK1jllQIbs85yfJ5Kka+4QXk+Y60Wi/Nr2Ld2XR6oA1m7U+qgcPUeYXP
	 l3tnSEDMYr/MQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60D985043D;
	Sat,  5 Dec 2026 18:47:53 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 05 Dec 2026 19:47:44 +0100
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Mekotronics
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-rk3588-mekotronics-r58x-pro-v3-1-1cef1cdf1e13@pardini.net>
References: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
In-Reply-To: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=893; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=tdZ5Gv+020lndTtofgOunypBXIjX4W1b3fbo3BuNVP4=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFFxXOE4SasI1vmOv4CqklbYsb534BTsaCjchc
 OXvrA9l7kGJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxRcVwAKCRA7Xj/jnsft
 6QZhCACxyLP/+3rIf7QeYpobLJlyYZhpzq7NHYcmljJPcqOfvqi0u1c9shPplAcqLsu+tA/AbKl
 m8oGLnf4NhOsoX4JZ8QTOosQVDTaFpzdoJgSNEU2FVC9aYFIWF8qXO/6j9nT0WvP8NU+/9AbWPL
 GfnOpll298S8GGfjuh4NxuIlPt4yXmCWQnYTBLvM7F8FQYPcergge4iOGg2QXXGu+UMXHinoZXi
 IM0BXA4btpND5CjA0ldUO1MOZHklg58k76/bR5aUsX5WNsfVB67doB+UqxIKdwRZiVPnHsxxh6g
 KnpBF6FEWiBPx3zLpwn4rj0eMslx2ACUC+nGtTeCTJ4q04/L
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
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
Reply-To: ricardo@pardini.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Mekotronics is a Chinese manufacturer of industrial mini PCs and
single board computers based on Rockchip SoCs.

Link: https://www.mekotronics.com
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..ddf06858856d 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1067,6 +1067,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^mekotronics,.*":
+    description: Mekotronics Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":

-- 
2.47.3



