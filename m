Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97848606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 17:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ow02Sp3m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEYjKV0F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tmrkQipUIxUlQoZjRLJQkc+oJPWIRc9pT82q2NTkgL8=; b=ow02Sp3mJ3tvqhNVrYwq1F/tZz
	BIMrp6y/llaOt8WddxaKCp2yzOpMZeP/roG1X8Fo7iEeo5Q3GgZ/bSzHCu/bdtMvi5Z6l3kuT0O6N
	Pk4MizxpakqYx+0+7lCQnRn+CJBT2TGBkygQQWW8HgSg7wAofcOBfHYlZVl6Su3i2nvgfp7TWypqR
	lL87KFEpbJoCZNMBWEB7BlnOFvzAULwKqpVwYwfFKozKnZYVL3DrVBejy4iC94SmS8MBHMTv8yhtv
	zyLb/6rpGtCpn46lR/CqjnC5/+eYuvAv2X7WeJOx3BL2a9Rf3hp1mwbN2HoSchKXx2BhBNGehdU/I
	uVQqe7JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVdo-000000002el-1jku;
	Sat, 26 Dec 2026 17:33:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVdj-000000002d5-0yg7;
	Sat, 26 Dec 2026 17:33:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 76E52609CC;
	Sat, 26 Dec 2026 17:33:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798306386;
	b=WlQ+gTHGRJJHkGae7bza0uiYf2whGQnB4VVr8/+i32k2hDywTeRR/E6LZn8rQsTHZ6nd
	 yC7n9bUsXMX4BAkth6NzptTs056tR6VedLvcL4Ck7WC+OM/d/RnaRbyHR3ISVFWXbhVlf
	 jNGkb6C2LE6HZ7fJZX/u7TRQoG+At3pqpHgEu3oPL/a0kg83yeJB1MVIqAxbLKGfTO2FU
	 5DzqSJAUVR4mUwUv03mf/36Lq7kVbHL4roj3IJm8GbqMRFm/eXr/pQDay9LO7CTEZcCaE
	 ikKkI+tJDO7Q7WpnU7iJSF0oJ8UwjikOJw9FAn6Wk934LYSSm+bwT2y+dG2w8RJ5yhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798306386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tmrkQipUIxUlQoZjRLJQkc+oJPWIRc9pT82q2NTkgL8=;
	b=AvGGKvPC8ZHQgZtNaAk5v4A1m9rCn+DaZknt/83iiA/lBBKG3PjyN/WF+i+HChoji2hg
	 +tlJobFxdWvYduNfI7wgb/5tnWrdcMXaY1S263is1ZnTmyVkj2lcm1bof2Qx4QgKSC8Nn
	 ThhfH3F+WFlDT4W5nz5Bc5POLsTfHuH1gKDXyFo8k5MmCJYYY3nGmydcpvhi09QJ/JSae
	 PTl9aAU6Aip6FRyqh6mtDD+VviKC4CJK79FFgsY9RSyOw69Ofr3Mb4m/iTy9EhFA5zijE
	 EvnZoCtZTlKrUPuhcEx319s/iOBENnDFxmC/pLYCPybvXgUxNfXb4sLKYvdpkB2mx1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E30D1F000DA;
	Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798306386;
	bh=tmrkQipUIxUlQoZjRLJQkc+oJPWIRc9pT82q2NTkgL8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dEYjKV0FMeaz2HlXtfQax5D3slE+NJbBgiPJFiCmU72wzeyRtzxrWdme4PNwXh7eJ
	 ks2AAHuki6DePFnjzaFKV94xtCr4PghnuWr3Oz4m1cXzD0Jfg5goPjOVhYycKfvBQ0
	 QrPyLI0SkyQ3RnX4LZ93xzVWUQPDZrU9KBaLdL7PbEojPQ2BMeMvm9GXn7xC7fxzPr
	 2XrzAA5UsdsHmRvg33EDdkYGfMYGrJye5m97JlsF6ySTJCXo4xIgT6pkMyNLwaqwyq
	 zkBiZwFKktHo2Lh4eZdyaRPOF5EATI3OdQ8FbSyYkrHM/NQCbHJfejlYzdkb/YvLWB
	 KiUTbUsynFpGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F0DE57D94;
	Sat, 26 Dec 2026 17:33:05 +0000 (UTC)
From: Chris Jean via B4 Relay <devnull+gaarai.gaarai.com@kernel.org>
Date: Sat, 26 Dec 2026 11:33:05 -0600
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Aislpc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com>
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
In-Reply-To: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chris Jean <gaarai@gaarai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798306384; l=988;
 i=gaarai@gaarai.com; s=20261226; h=from:subject:message-id;
 bh=E631cq3iRqAq9fIVPloUfqr15N6ciPk1Nc15wvgzd3k=;
 b=HnXXNOKkofGVUV4xhowFNK8SzXC3jgs6PUbHqqogP36E90bPWAlvG6MFv7A/Qy/EYkVf+xbcb
 XzABbLo/IG6AzNoyq2RB7nJVJkOgaUzQP6HkJ5BsCgSHN6/T4eRSzx3
X-Developer-Key: i=gaarai@gaarai.com; a=ed25519;
 pk=Jlsngc10KV90nc06Nn2tgbDIar86dSCWeODyZ3qZxGw=
X-Endpoint-Received: by B4 Relay for gaarai@gaarai.com/20261226 with
 auth_id=2001
X-Original-From: Chris Jean <gaarai@gaarai.com>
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
Reply-To: gaarai@gaarai.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Jean <gaarai@gaarai.com>

Add a vendor prefix for Aislpc. The R36Max handheld game console is
sold under this name ("AISLPC R36MAX" in its sales listings); the
device itself and its box name no manufacturer.

This patch was prepared with an AI coding assistant (Claude Code,
Claude Opus 5.5); see the cover letter.

Signed-off-by: Chris Jean <gaarai@gaarai.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 6dd6f08e1563..aed80759b75b 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -82,6 +82,8 @@ patternProperties:
     description: AESOP Embedded Forum
   "^airoha,.*":
     description: Airoha
+  "^aislpc,.*":
+    description: Aislpc
   "^al,.*":
     description: Annapurna Labs
   "^alcatel,.*":

-- 
2.53.0



