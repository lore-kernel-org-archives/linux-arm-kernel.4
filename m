Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4897E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TUwGHLkb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRJLi1Xu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TPFG+lYosqmIv6D2K8pX05y2uD57VUWe9zSeuUa5hcY=; b=TUwGHLkbngxLCaliHocMJj00OL
	pyO18KFGT8BMk2eGxsTlmxe4Z5XIOa9A1PcyrHpIyee+FILUaTLJMBjy8mLUaCxgi1Q//d8TsAwEH
	g8DduuqoDPGJ09rLtJEPrlPg0+OZq9aCV6ILKkipDpCWtkaYw2nqa2uY47C0yJ9c4D9EVASQMae44
	BjDWGROBOSeSKJchYVkURrIgZpJfJXDieAcGh4BDL9O6apx8VSVx3QbfDDhb5u69WUDN2naVTmo5w
	fY5x5XLm715DLKToPRKyw/aaLOgXk+vE6Qw8MtAuJMtkIp60+21rivsBujLK9fIQIR6SGqjDuusSz
	4CZcabdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxAR-0000000DJYJ-1Ews;
	Thu, 03 Dec 2026 03:07:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxAQ-0000000DJY8-3iwI;
	Thu, 03 Dec 2026 03:07:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B2CB417EA;
	Thu,  3 Dec 2026 03:07:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796267250;
	b=3TAerUdeBAOmG4ai3fCQynMhD6f6VqVsfkVhNlQxFoAJdnC/TN6a+W4U350Bg4QWWOhI
	 f3ZJfzBniaAgzd5NFO1Dsce1PgRg9Qu0bI06PVwFw6yGRNcW5dA2ebuTWeqddtfHKOI6Q
	 Ico+a8InsKGQcus0WCNB3aqwnWeSlSr4JnKWLOwlDD6LjBGxtJBlpdFnJfjN/8jAGLyFe
	 lZmguVyfy0dU7VRK9c6yFmgqwVaommPUEOCiGBu4KfQKj7jhpGwM7gQFS/80AAAZIsClj
	 Vp1RKi1NWrWRvxJqHMxrw13HG07FquTsAXIZTzhxe9EHuRWfjllgmbNps7V7/JrVWrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796267250;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TPFG+lYosqmIv6D2K8pX05y2uD57VUWe9zSeuUa5hcY=;
	b=YlYlaY77QfGAxKUN5bZznDLkAhbk9J3PjZzelZE3eJ0sUI/7c60IY8FGdBHQ68kEJy4L
	 bTYGKcQBV03wu8FchEQvE74Qh5BVgq0sqqvfEXxfuqc862UnKVIxycRakhsmFfNO2GKx1
	 PiUasocKTqvL5WPXGxT53EGIsVNX+h2tpqXZuj3eF9Jua0NRqXydR8PV9sI/MA7tXz2yw
	 CAyV7qCiz/cek/uB7nIzCWEjmVSxnm4rP2h8te4+CwIm54iJG5mo96OlvLHNA5Lm7IPAK
	 kE5yD6PM2KjarcOWAV+6SiPDtnmh7wBb+qacg1U1doxO8rUTo0V4RtDzH547DSni8pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA9421F000C1;
	Thu,  3 Dec 2026 03:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267250;
	bh=TPFG+lYosqmIv6D2K8pX05y2uD57VUWe9zSeuUa5hcY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nRJLi1Xu2tDV5MaP2hco+C9YMBDMInOmhJMvXd5h5q5pl5EmcZ+Dic+4paIPExaTd
	 ubDHq2Hbq0/Py48qqsyqN39n4TSPr1zWKBESCOA+0o9xR8BVquPUQoYVezFeGz9RX5
	 HRVgJttyP2Zl0JvmpQo7YtaCLU5hcwizOFSUK8/jdmxm0JXoPA9UQqzr/hMXvLkcSh
	 JruQ+4poGtpkSkVvOVH2Dcd4qAV/l53QH+UQSdS7B5KDLkt7BGsXYZu8thsB5opnn7
	 vkTKm8pz8FD7UhWKL86xGpNwl9WbTpMeiNV5p6MUDmU9qbjYWH97lqyI+Lb3guml8e
	 GiPpdzrO7/Iig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A7884F76D;
	Thu,  3 Dec 2026 03:07:29 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 11:07:26 +0800
Subject: [PATCH v2] dt-bindings: i2c: rk3x: Add RK3572
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-add-board-ok3572-c-i2c-v2-1-507083440946@qq.com>
X-B4-Tracking: v=1; b=H4sIAO3cEGsC/22NQQ6CMBBFr0Jm7ZjONKC48h6GRWkHqUYqLRIN4
 e4Cbl2+5P/3JkgSvSQ4ZRNEGX3yoVuAdxnY1nRXQe8WBlZcECuNxjmsg4kOw13nB0aLni3qkqj
 IbWlKMrCcn1Ea/97El+rH6VXfxA6rbV20Pg0hfrbySOvuF1HM/yIjoUJVq8Ydc6NJ5Nz3exseU
 M3z/AWoYszoxwAAAA==
X-Change-ID: 20261203-add-board-ok3572-c-i2c-391165c9a91a
To: Heiko Stuebner <heiko@sntech.de>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-i2c@vger.kernel.org, 
 devicetree@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796267248; l=1408;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=66i7jWqUxDJQ+rCKQVUr0J9nhCAAFfZJFLyWVxDXe3g=;
 b=uB67eWLP1RcWlS9kgE1+wA1OvtdNraHmwOXiEqb+UJI+ycmk7AeZM2p4g5a0p4JbzqgOT1Ndi
 y+F4mYqPhPPBPWocBoZbVR3BSfYTtRZt3jNDandwYNB1Zp4ua0rtO8d
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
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
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

Add the RK3572 I2C compatible using the RK3399 fallback.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Acked-by: Andi Shyti <andi.shyti@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
This is one of the subsystem submissions for RK3572 support.

This patch documents the RK3572 I2C controller compatible with
rockchip,rk3399-i2c as its fallback in Devicetree.
---
Changes in v2:
- Split the original RK3572 support series by subsystem.
- Link to v1:
  https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com
---
 Documentation/devicetree/bindings/i2c/i2c-rk3x.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/i2c/i2c-rk3x.yaml b/Documentation/devicetree/bindings/i2c/i2c-rk3x.yaml
index 91805fe8f393..bec2b9cfdd11 100644
--- a/Documentation/devicetree/bindings/i2c/i2c-rk3x.yaml
+++ b/Documentation/devicetree/bindings/i2c/i2c-rk3x.yaml
@@ -41,6 +41,7 @@ properties:
               - rockchip,rk3528-i2c
               - rockchip,rk3562-i2c
               - rockchip,rk3568-i2c
+              - rockchip,rk3572-i2c
               - rockchip,rk3576-i2c
               - rockchip,rk3588-i2c
               - rockchip,rv1126-i2c

---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20261203-add-board-ok3572-c-i2c-391165c9a91a

Best regards,
--  
Cunhao Lu <1579567540@qq.com>



