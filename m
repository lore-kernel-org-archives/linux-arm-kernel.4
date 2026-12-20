Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EE9606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n/8E4Imm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh/FBg9Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ier4+oavDIsnHaA5D6zBhpmitC8SDN9Kq45zILV8Teo=; b=n/8E4ImmmDPuDoPbEbqkcMLJyv
	Ht0JUrUg1CGSqRTj6JfabetpWFMxClRNFgg2EHElsXoJ0AZk7CKDfWmhw6exeTIXdsCHADSd1eSU9
	1DYRxF0nFf5IaBxCZp1Ls/j+tSgM1ANvnp+wvFynCovozx68N/ARgVVDYZ+wakkrG+mEWve/+PbeQ
	3rVZHe+oVCp7STqneUOte8bc2O7hye/EQ7QJB4PKfuYryi1A5hIgiVHCD7WZnhb9ixwnA5IEOxWnq
	eaVfL6jg1meSKZTqpI0iRhJLD2NZUAmpGrPDdB08t1HTQ2uKNt9qBAn17Y9/F2o0qoKGYDgfCeuaP
	u23OuNOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGsA-00000006E36-1fF9;
	Sun, 20 Dec 2026 13:22:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGs8-00000006E1E-0wdA;
	Sun, 20 Dec 2026 13:22:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36FFA61238;
	Sun, 20 Dec 2026 13:22:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797772962;
	b=ZphK+xk/umfn+uA42Z0mj9mCd9QL+aLFnfwzi423fCZT6+Bp2ZT2CC6ODpw6+2oEjEUp
	 8jnW+YK/23RS68qiPJHpINe9/AoM5YYfM9F0DjEP8TOCCtd9TPDOXecgnOy8Mkrqe09M+
	 rC6BJFaC9QJQEvaytbLg1R/InydnFBKjUmzgYDOR4/qOm3gg6Y7fWew6K4gYDZXNxbymh
	 OEkP9s3qveubRknZhDNm1gbgy/0E/Gzdo+wzRcU1s8W0pGy1TM9kXPVZYKEWp4k/MEFdB
	 ounQoDLkFo3vtqYhwD3iXm+r33keBph8BIuwZslyya1QFPqy0TZkeUtABWZ5ztCmrmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797772962;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ier4+oavDIsnHaA5D6zBhpmitC8SDN9Kq45zILV8Teo=;
	b=n+CxNmVP4rdRjDkk5tY5PEZjOulaXLB/pbKnAhx/0GM2PN7OwsCRJ6opumT9RZpJiu95
	 1uSxyG5+X3zYZMtWOZSGJ5FXSguLPKTzAl8rd3pEXIQrlAqJul1S+iSCDnAtkeD+NiwKM
	 OCf5cpNCPEXoB6P7VHQOCbvnLnm9zE+SO9ogUn+IJlCL9aoLPyd02MoLPYsN9oBGmNmsZ
	 KpWRpMQ3GXbN+ZrOsllRWe732Es5s/Jnz61Ao/0SD5J2bfkRX3C5FmxoMz9XMo9Wlf2wU
	 74zQ9HUnTZk8Z9e4aRizX05Mq6JwBfsG3+w3OHqSqJ1nkiPtcifKv8EEQSPu0nQso+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 679CE1F000DA;
	Sun, 20 Dec 2026 13:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772962;
	bh=ier4+oavDIsnHaA5D6zBhpmitC8SDN9Kq45zILV8Teo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sh/FBg9ZBmShlHkjtqy3LFofk9TPlJE7oS4eyW7RPuLZYOuDV/PhxkS2KpOFzowx2
	 8KF/tLEdSVnkkzdz3hOEb/V7Qgd0iP0jxP4hvGxgZjdgXMVWQ1YTLNLtE/GhM/hE27
	 i2+HGvzyjw/v8JnyfmNqvtaKgR0jC2b/EX9GhJRMBvCZezPZKqF/xXIiMSgfV+J2kw
	 BY5ouzIlI1Q96N8H32S6Tpb9S7lad/jFz/teyV2o8cJtLxLjHhzLQ0EmkdyJ9fQMzP
	 zuEuJ+IMtj6rH8I7CC8Jxi/mkOPtAUXxIMneHBPc3vkpt+/dmuCl7FX5eJMo00tUHc
	 C47lWrsOZqsFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E749855CC7;
	Sun, 20 Dec 2026 13:22:41 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 13:22:39 +0000
Subject: [PATCH 1/2] soc: amlogic: meson-gx-socinfo: Add SC2 and S905X4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
References: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
In-Reply-To: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797772960; l=1003;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=bushgg75THjJhrIEXysTPF87zV9h7uLtHZqMGktZpXU=;
 b=xfN1xKl0I8s8HSo8UDU2tvWVoxyJD0pcw7iKD3B25sDwGJW1bg5pcwz5aH7pC3daMylZVAoWR
 7B65gK3kRmcBXEt/paZgygbqfVlJrMUpWapZ9AjIYd95wEHv3WIQPg4
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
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
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

Add the SC2 SoC family (major id 0x32) and its S905X4 package
(package id 0x2), as reported by the chip: "Revision 32:d (2:a)".

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/soc/amlogic/meson-gx-socinfo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soc/amlogic/meson-gx-socinfo.c b/drivers/soc/amlogic/meson-gx-socinfo.c
index c20f685e56f9..5e85690c60a6 100644
--- a/drivers/soc/amlogic/meson-gx-socinfo.c
+++ b/drivers/soc/amlogic/meson-gx-socinfo.c
@@ -41,6 +41,7 @@ static const struct meson_gx_soc_id {
 	{ "G12B", 0x29 },
 	{ "SM1", 0x2b },
 	{ "A1", 0x2c },
+	{ "SC2", 0x32 },
 	{ "T7", 0x36 },
 	{ "S4", 0x37 },
 	{ "A5", 0x3c },
@@ -84,6 +85,7 @@ static const struct meson_gx_package_id {
 	{ "S905X3", 0x2b, 0x10, 0x3f },
 	{ "S905D3", 0x2b, 0x30, 0x3f },
 	{ "A113L", 0x2c, 0x0, 0xf8 },
+	{ "S905X4", 0x32, 0x2, 0xf },
 	{ "S805X2", 0x37, 0x2, 0xf },
 	{ "S905Y4", 0x37, 0x3, 0xf },
 	{ "C308L", 0x3d, 0x1, 0xf },

-- 
2.43.0



