Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5199606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 10:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eHCVr5YX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmpoGcHz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IN3RIjbG7uNf+jhNqctfYi97zZoE0rWriazcuc0AUU4=; b=eHCVr5YXSJwnDxptOzopFRV3y5
	nBnYuGC4Kgj8YfdAdVS5UkWToY86TzSpnsu/1WnVlJC/bjUkPqaH+ql90Ea/SBAvvl/V06UksD0Yq
	FN6inqDXvNPBw30fIChfKY8ftBJAIA3Em2s9MRhm13o19r1WfRu3p5u37pRSsJHMKZtihIR2ddOcD
	HRBeHU17ZenkTF/XeGA61OKi6yuUFdKyoV2v3ty8Z1nFsHxBfuQj3Yksue/FnFKClXUeLbl3nQesB
	ntqW5J4+ib3ROiC/1A0IXE4r2vUkmE5noC6VoxPyvlMcKCRpR5qMWb8uePN48INLigE8vmHW/+lW9
	W/0u/7Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesA1-00000004dAX-2p38;
	Sat, 19 Dec 2026 10:59:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes9l-00000004d3o-0xVh;
	Sat, 19 Dec 2026 10:59:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ABB3A60D5D;
	Sat, 19 Dec 2026 10:59:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677956;
	b=uvEaCSZb+1jYB+rWA+IHHgQRAJ+/Gm4Dab87lZLsiNmaD2hvPZ49xSGokrX4YUU4UxLa
	 Jq1sgizeA2bQOm7YNE7MA7RbovxUexSCIhBuOSN4B+zaFxkN7J3gsiObkY7ypfVh6Y33O
	 TmA84HZPvrYLcRqzdjL7iTFRzF0OhVvdI60Oxw639+P4QjxhFOsoO54oGzvx2YdCgRi9V
	 wvD3K41oWFJxx0zWYGBqEh5pONZ1s86P2quDxZSvoKAKzb/VuMnl27911F6aTv+hZK9m2
	 uP+thdSWJiB5vMvrJFtT4L8j47811s30LbSBHvljhpIqXDDWjSH9R1x0JB/ZYUQlmFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677956;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IN3RIjbG7uNf+jhNqctfYi97zZoE0rWriazcuc0AUU4=;
	b=Gb4oZXwxKRBRKNHvA1z9sA1LX19TuspRePru/Mu+06SIHNXFbKjXO/h6q7Gxr3s5nASu
	 hhpgM30GtYWhBaeYd8g/Oj1d87Qbtx3CrP6yMsR54SbuMDd4MUPCVFFCP9dtQwU1lWPhj
	 tk/0+I+5g7fq5lDXaNuCioSQNUXkSuBMbRS3DUjyarT7O6yH17M/VDKAc7v9RgAATgFyv
	 tmtTyOeaadlbm623vS8Aie/oI+ZB/lYtpXEq4Km6Rbo683jb9LWrADiNKsjZcVgm/Vcsb
	 E8mo9GYhh4hKxZkygscRntqHdvkF+qKfDVb8YBczwWaDRcVzb+bYQkCs7M01U5TEweA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1E261F000DC;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677956;
	bh=IN3RIjbG7uNf+jhNqctfYi97zZoE0rWriazcuc0AUU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZmpoGcHzkW6L07J7Mn6orE7WE9lqSfqFSPACFLVUcNsPjCEQjanaIv7xIn9wEe/Oz
	 HXWNTHL5qpCL1RYphr6N63bOPfJGktATPDtUUbHkkEqNnr4GLj4s4mkkZtsP5ezd5R
	 ZaqFgCdG1Bt5pOQoiPEhHWdZILSc8j/ZYdCU4yPxNtJ9mNwpYvc0uv7QgqZ9K+W9c0
	 q/MgyKJlnn4gR4rRjiYYgg+aenuIdMzj0fK5RJ+5XlQQXwiAKaY7pvRgNJ6FQURh1u
	 ZKrtLlqQrzaZEfOG3LPgul1tI0BkeFAAjPbEQILCX9SgpBFzim38IqJtCnh2lRREeQ
	 1d66aO8hNKFtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F5FA5582A;
	Sat, 19 Dec 2026 10:59:15 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:10 +0000
Subject: [PATCH 2/2] reset: amlogic: Add SC2 reset controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-sc2-reset-v1-2-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
In-Reply-To: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677955; l=998;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=R3TXDkbVHF5BfVNBaBZS0aXxuP/txnayo9lX5jq29Vs=;
 b=9jywfUpanIlmKbuxen1laklNzrFpc1q8dEBnR86zDAPCHDm4T2OBnXSJ0XP1OBWBqg/153hz9
 kygEWQLqCLHCR+7qh34H7m0kaYtwbpMNSuA5jNxGYxW6FKhC6jfTSzl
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) reset controller has the S4 register layout.
Match it with the S4 parameters.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/reset/amlogic/reset-meson.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/amlogic/reset-meson.c b/drivers/reset/amlogic/reset-meson.c
index c303e8590dd6..1243aca35b95 100644
--- a/drivers/reset/amlogic/reset-meson.c
+++ b/drivers/reset/amlogic/reset-meson.c
@@ -55,6 +55,7 @@ static const struct of_device_id meson_reset_dt_ids[] = {
 	 { .compatible = "amlogic,meson-axg-reset",  .data = &meson8b_param},
 	 { .compatible = "amlogic,meson-a1-reset",   .data = &meson_a1_param},
 	 { .compatible = "amlogic,meson-s4-reset",   .data = &meson_s4_param},
+	 { .compatible = "amlogic,meson-sc2-reset",  .data = &meson_s4_param},
 	 { .compatible = "amlogic,c3-reset",   .data = &meson_s4_param},
 	 { .compatible = "amlogic,t7-reset",   .data = &t7_param},
 	 { /* sentinel */ },

-- 
2.43.0



