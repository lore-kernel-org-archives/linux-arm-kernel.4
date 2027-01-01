Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA4B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 06:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vDQSwIIK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHzzQ+yV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DN97GBLjUYCQk582wxQSXIdeeIdGHku6MRS4YaCKKSQ=; b=vDQSwIIK0jtUCWcOUOMfQo7aqK
	5IhPS3ZyPSv4oIsM8bzwxrT5p1IQEzM3U+G3KIrEbMueMvCXDUEDH6xC8pRcpf9zdznEuQ0dc/8bU
	+wz+ziysM9Fp8Huu4nTd0FphPSSfi11lRXWQUuk9a+YmGYYCHl9mkb8UtgqFGE7sTLhAhamxygTAn
	CK7VIOLCCMwBLAcVw8ZTjjgMpK/F5i4lJ8sWLtfRb3Uj7l3cTWQaiy/OyvhGcvqqFthKnt1uEyI4V
	pH1OGBQzMKp9FDSDJLj8clzzNlsbjaa24qBrNcybO1rLmomEnw8Wh7pSz5MFhxTRNOKfBCJp4wth9
	YIm1/iMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjVpP-00000000ubc-3y2y;
	Fri, 01 Jan 2027 06:09:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjVpO-00000000ubF-1THT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 06:09:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9D35444C0;
	Fri,  1 Jan 2027 06:09:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798783765;
	b=RET6okaEPVjfFyUV1dR8tlsgetDwEvYOZEI+to8Z61PPKfseZ26hVNB6A0co+OimK4at
	 IDGA20spfczj2gFd+q+SiqtmevK7y108AkLr6vQ7jTzPAqDqFcZAErJybTxYXPkMIDpU1
	 AT3LXudXq5WGajKf4Yp4SUJE0ouwE6nishNEKbcONKFw0dFnrbQGtv6F0JxQqTw9CV1xj
	 vb/YwdxR66IsTowcRq5ougPmpccyqdZsYKw6IzVWibcsiPOm/SeX7IoV4vUa1be/HP4BS
	 rdYkRDdDOvVNKeoIIzT+8vEObC+rsLTBq5lnl8fMIkQib6iZ6m+pv4X8oEk8cl841Ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798783765;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN97GBLjUYCQk582wxQSXIdeeIdGHku6MRS4YaCKKSQ=;
	b=1JUmCvo6kQevaYAWivbXoAvVS/pr47iwO2CNsmaHXs2ry0sXgdjtujnPZ85BTzxRo8aA
	 q33SShq+plA+vw6CslNRbdIP/zox2HHqn5Z9b2liO7zi8O+KGt0sEiSKzD/YzevzH4cK5
	 BHoD0ekNz2OauQqTTFFNDL5IYR3QWH76V8hWCF+UDPsYd121jPYasIAo4MGJ7VoKMWhhT
	 LNwvN2qArbxHBXti7U56LVNw+hvkIPuzgEJHnf5JIM3f6rLlmVFNY5HpdkI65TmYGOJjI
	 CPOC9Vvmu1Eh9TKLzND/ogH2z4qnR4AOZb+F0ZtBHVMqGxxzk3uCRC9v1S9kvBWwnYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A6B71F000CA;
	Fri,  1 Jan 2027 06:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798783765;
	bh=DN97GBLjUYCQk582wxQSXIdeeIdGHku6MRS4YaCKKSQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eHzzQ+yVq2X0ZXKbgPTDYN5ZZlFU5Sa+b2ahgZmI9haLRq8Qy58fXDRUhiNHEVDYZ
	 dmPdputkugqBVwg9csv3cHkCLyC/A43bf+bJfz9xGm/NhkWaqR5tp56tkfWS20hakO
	 6AA23v+juAd0/3ZDAiEHB/XclOm4CS9qNubMKRnvGEeBz5k+P0OCTaH2xsBj+9VjH8
	 Nu59TYBkJV+lUHyNla6GzlOAHhS/m8E6yb+88W2iEMeLa7rZ7TyxQNnl20pMgJP9zl
	 dA9tTxzAeg4/wngIiZVkAiFCyFdrEnrfSzBjRWHVjXXwdaDIJR9z6Q0U3+DPeMyeA6
	 y6bv3oZmTrjog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF1C754FC5;
	Fri,  1 Jan 2027 06:09:24 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 14:09:24 +0800
Subject: [PATCH v3 1/2] Input: stmpe-keypad - size the keymap for 12 rows
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-stmpe-keypad-keymap-v3-1-62ca78e3e65d@gmail.com>
References: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
In-Reply-To: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798783763; l=1822;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=hLcXd4SQWtaS0Bfd8Wl23L4wi58bZWngytMgJIK4jo4=;
 b=vkMMbAShLOqlW6Fv0VgQ56UDlPP7HXjvqmCX9OZ9YwK6ZH7yQDpWWT3wo8qPi/LX9vvh2hKIi
 YqDadlYMMHGAmax9TtpYgLezugQbKMiWQVYT1WBfZoC3YaY0Fh2oEQO
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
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
Reply-To: maoyixie.tju@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

STMPE2401 and STMPE2403 support 12 rows, but keypad->keymap[] has room
for 8. If the device tree has keys in rows 8 to 11,
matrix_keypad_build_keymap() writes them past the end of the array at
probe.

Size the keymap for 12 rows, and reject a matrix larger than the chip
supports. STMPE1801 has no entry in stmpe_keypad_variants[], so its
keypad is now rejected at probe.

Reproduced in a userspace harness under AddressSanitizer. Not tested
on hardware.

Fixes: a4164863e150 ("Input: stmpe - enforce device tree only mode")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260804151530.8D0881F000E9@smtp.kernel.org/
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/input/keyboard/stmpe-keypad.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/input/keyboard/stmpe-keypad.c b/drivers/input/keyboard/stmpe-keypad.c
index c295caeecfe0..f58438bc77ec 100644
--- a/drivers/input/keyboard/stmpe-keypad.c
+++ b/drivers/input/keyboard/stmpe-keypad.c
@@ -43,7 +43,7 @@
 #define STMPE_KEYPAD_MAX_DEBOUNCE	127
 #define STMPE_KEYPAD_MAX_SCAN_COUNT	15
 
-#define STMPE_KEYPAD_MAX_ROWS		8
+#define STMPE_KEYPAD_MAX_ROWS		12
 #define STMPE_KEYPAD_MAX_COLS		8
 #define STMPE_KEYPAD_ROW_SHIFT		3
 #define STMPE_KEYPAD_KEYMAP_MAX_SIZE \
@@ -365,6 +365,12 @@ static int stmpe_keypad_probe(struct platform_device *pdev)
 	if (error)
 		return error;
 
+	if (rows > keypad->variant->max_rows ||
+	    cols > keypad->variant->max_cols) {
+		dev_err(&pdev->dev, "invalid matrix size %ux%u\n", rows, cols);
+		return -EINVAL;
+	}
+
 	error = matrix_keypad_build_keymap(NULL, NULL, rows, cols,
 					   keypad->keymap, input);
 	if (error)

-- 
2.34.1



