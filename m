Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253AE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iusTfwIR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GU7Qt6qp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=igjz2msV4CDcov2+k8Q19ZL/gw1ZxK1EzDXjqV6VHS4=; b=iusTfwIRdePgxZQ/DGVZ5GZjwG
	/CEfh7m1T7L+xxJHGCmxptofe/BcHXL6jKQx6JB5yFkbr/leyeZogLUNdOYa57gArMx7irDk0u0FK
	KuJbuzwDcoPYzJfTxg/zeRNckQiAijbjrqjV83ykfTJ6ZA3mhG1if28rT4yvLTcoqxTdH/jr5w+WP
	Mas4WKkV6tqcs9sph1ADyjChZHAkUvuhvOIB0gQKKzkzqMlwMrr+gxQJw8xk8oCLcgjOrKoAfE13J
	SBhuJHAM8txPPYM5/CkXNgOcn2NC9LkUPTOPj2HuAwl0PoPsI7u5LqVY6NUGsqiL0pT5ScaytCXl5
	Zx4Oe2lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip99-00000005E0c-0OKH;
	Wed, 30 Dec 2026 08:34:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip97-00000005E09-2uUr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:34:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A811618BC;
	Wed, 30 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619696;
	b=iisbHEBSDdRxelm/N580S5wsNCVYY3CKNYZyfZDJNgkLwVWKLciBG/bHSjTY2PXVOpLb
	 lXxdogxD5zSFiKtCD9q4vSOgdMCW2N3QY9zW8fJbwJZXfT82GHGxImTGtNKcMq2M/RHxv
	 0V8xET08mXZ4cFsMcKTaqYtqEvzsIpljTzQJ/LX6+5T/JRH/7/ijKGJhD1sNUl7otBEeE
	 MOdGDTP4/a+v6jKIu6Yhz+W95kLqMzj/gLW05TE2Wmw4XIb6xnTSt50OR1qZam4ZDppqK
	 dH6SVpHG5lfdcHfSDPYzxn/n8dfF7uoQqk91FUgJs41rnLGOrti0ds4jmLedaKNs9HA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619696;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=igjz2msV4CDcov2+k8Q19ZL/gw1ZxK1EzDXjqV6VHS4=;
	b=plQGlrrzwudahuY6iQt9W0kpoEyMsiHbvB0ilvMnLoQ3tA0WfVCyCpUBHhICvzwpMmZC
	 JJ9+FlEvJVGn2eROWj2wvr3OaPttBH/GfV/5WuX8wrM2+dcQWy6ABYvqlVGZD2vEYcqBx
	 8VGe2y7k+ytjkIkBrQP7PP6RnEZLLFdSlpIfug3F/Qs4hyYCG/UNaAS/8//l31mmLV0y7
	 UgYVIUTfYy0WaEj4kGRKscqSufrhYiYYiGCx6a1gjniWeGlkAv0oX2UKSW1N7JfOuMIK4
	 iAiOQvXxJVbiCamE6jPXOfUwoKt1QqeiQ+6Pj/GnkdIhYvMSWjqEQKBy79yHVUbasfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3298B1F000DC;
	Wed, 30 Dec 2026 08:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619696;
	bh=igjz2msV4CDcov2+k8Q19ZL/gw1ZxK1EzDXjqV6VHS4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GU7Qt6qp/u/bHpH0A0N63IFyX8VYVfjKleJ9y3s8zVfSY0Yluoo0p7mPmYwSzDSOR
	 v0R9Ppn8tf+bCAuyxqhluy5u2IhH6BCUGVjSX6/4hlUG16RGSEL5X+muFtzwaRoiyc
	 h+gEEmVIrBnw1wnDDvwQt+JpbmKDFKYR7w4b7jW3fCHuN76Bqsc4u07lsN86g0z2ls
	 WiUtMGnJjN6c28w8n7V0ziIRg0dPpkoRu6eIdsHXMnfJ/krSguvrp5sIx3o9xqt1w2
	 OAxW+T+wayqSzUN5rLVVi3YAbrUCbbh53ReM5ViwwAjQNpZ34GJudU+46tx3H/jdL5
	 YEJ9DG2kv8G8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B507858A60;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 16:34:56 +0800
Subject: [PATCH v2 2/2] Input: stmpe-keypad - ignore key data outside the
 keymap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-stmpe-keypad-keymap-v2-2-6ffdc4d740d6@gmail.com>
References: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
In-Reply-To: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-arm-kernel@lists.infradead.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 linux-stm32@st-md-mailman.stormreply.com, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619694; l=1379;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=3Xwa+qfEMI7jtnnLEIfZ/hYN00yWmv+QUlllyU89GFQ=;
 b=YhPiALIfymXGNQmhdXcWxUklIeAaoYPMD4hxPmosu2k2GeprVMmqe6HJMgnO2934S38fgryH6
 V6eJs9QIq9OCY9qH0uZff1K5i7+CZmAXw43QLEPiLnTiUTgbas3Wed3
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

If the keypad controller reports a key in row 12, 13 or 14, the
interrupt handler reads past the end of keypad->keymap[]. The value
read there can show up as a key event that did not happen. A faulty
chip or a corrupted bus read can give such a row.

The handler skips only row 15 (no key). Rows 12 to 14 give scan codes
96 to 119, and the keymap has 96 entries.

Skip key data whose scan code is outside the keymap.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 76f10845318b ("input: Add STMPE keypad driver")
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/input/keyboard/stmpe-keypad.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/keyboard/stmpe-keypad.c b/drivers/input/keyboard/stmpe-keypad.c
index 70ef4a5813a2..617c9f6adaa3 100644
--- a/drivers/input/keyboard/stmpe-keypad.c
+++ b/drivers/input/keyboard/stmpe-keypad.c
@@ -184,6 +184,9 @@ static irqreturn_t stmpe_keypad_irq(int irq, void *dev)
 			== STMPE_KPC_DATA_NOKEY_MASK)
 			continue;
 
+		if (code >= STMPE_KEYPAD_KEYMAP_MAX_SIZE)
+			continue;
+
 		input_event(input, EV_MSC, MSC_SCAN, code);
 		input_report_key(input, keypad->keymap[code], !up);
 		input_sync(input);

-- 
2.34.1



