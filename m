Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5514E606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 18:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1DAOd3tN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsSrSqKf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=; b=1DAOd3tNSdHsiy
	87QswCt9YdnFLMdidBSaDvUbmrd8MdDgdilkBdJM0onaPWVszf7Xc0zQaBGYDx81rIdk6Fc8pW0pY
	DSFaoIPd87lPVMqVsTcwCSeCpzqZ7bQQwPBcIhYRmQWY3dBWXqRdIpZQHZYyVYJGPgMuamnRek/f4
	4VQX9/DZy64DDH6KmcKYt1mkDvnOlB4ehUe/X8jXMddKHgMsUK7kO6aGO+Tr4hTy6SUyZaF014rYG
	LP6nmxjwEK77e+TyhV8lg7r3WHwYgStyJqCTsKl3O1gDj13HaOIxsetHguPlMUDXRbstRbTGiw5e8
	feTap4uQazmr/vSbMdaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGut-00000003vuH-18ds;
	Sun, 06 Dec 2026 18:24:55 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGum-00000003vqL-39ct
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 18:24:52 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-3874cf36e63so3905633eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 10:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581488; x=1797186288; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=LsSrSqKfRpxdPD9mTfA9kwncyWRFiEjQvPKwHohOm4QXfxwCgFkMzztU8mt3TmCJxL
         OqGR8Bfegvv0CAX/tpJ4Y9DOtOlXaGR9VQWdRG3H9RC5wUuJURbn8NL5onrUrTpi/2ST
         fsQAZCZKXy8iyPmaygHk5F6nR4xnJPI4PDXEwDitF0GdlMLPzTsJZWNEF4yRTuXgfEMM
         7GehEMFRSJK1k9j7FpGXOrzhCYkPUd2ixvlyZp8dZj1MiWlocvCFqNgjqBxROoTkiMQt
         xRS6kFegYtklhOSBpCT9/y8adn5ZccoeR6deSXwCVigOlXD/5AtO0o9T669PNNW4iB5F
         OGSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581488; x=1797186288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=DzN54vENSAKlKREBJJ7qCAvugRBXhzX2aRbobJDLZyKTd2sCS0sZIOhkwV+fbFHFNL
         Sx1054O3Z/DxvZ262Y78iO7b5/novIFg5zqORnT12cKbb7HoHPd2xQ0o09g8zQMWNOkw
         bv6QVibdaR3d4EYklK2AyQsB1hTsBJ4STLJlT6xND40Vs0JF2jFxmg0pqHhzGusLQxW1
         FutyRdWF7gS6tkJgse3/3kDt0v5erGHSVMeY1XRaC22gowUmWVwPDK2bz/JPud5b39nq
         JWiVDrhVRIMvpXHrC4GVxFtkE6OP5XDsHh/C51xZEE1wXMBXZ07ijdkaNaw8GsM7ARpw
         AvwQ==
X-Forwarded-Encrypted: i=1; AL+hErFcTWe5MlAP2i4662Q7vYGM+J1CIMvggGa2B4Gbn0xt2VTwDCB1g4jq5auU1zkE7T7ts8P6LLqCzfE8TUS4Z++n@lists.infradead.org
X-Gm-Message-State: AB4q+uFWNc3AH9CBHHHdg+cyS3AfUQ+nx52MI2HHtBNdJsZro6WlzpeL
	hHvqjKZcZKqpjNcqcp3RTH/6H7S+5H1MOc0IWCvpsRrjMlqnRoVpJ1XA
X-Gm-Gg: AZFdTZdzs7l6DjJwkVJSYT2nZjB5UmoHqdKKwZdL2GltUg98m2TS+Z8O6Iu8ORx5YiA
	snOXZkYfXj0xFoC3bv/JwGbtHKKd/yBkj1FFIB9fv3ppuWmrRx8wSotCIwj1w3Fa3RDKvljmBFX
	oqwT0h6lpO1n3o92+yjIdPwehAbiZ8Kz1LMhWShYP2oc2y4y3gF6i9iZtuZEuoy7hm4OT3n1kDP
	xywqJokYWo3RhkJOxfzpPnKgp0u7x3KDq6ZhRifHv+qqbu+enZSi5T4NU9kqj31jG0XBJx9TjVB
	/n2KMQV3Q1D4hj5FlS4d1dS+Z/H1AmaYQPGfj0cWug2EHf98NW2KBnPjf71rxS7KmJInG0lC58E
	Uk9Ubc8b4GXHbjOTJCYZVTGV7CSO9GAPyAV/lqz85OhtEp6tPJw6KgcgvtMiD4vlHgzstfnMvyw
	lmnXn78zf2Ar9jXHkqxPnThBP/VR2siT41YhhUqEgA7WTO+6GqS1xacdRdvVKEcyy/SnKjiZ7HK
	tfR2EPELUzD2gtOvSkn/DeqQrWJtRejLCssvknRl/Vf0uGrgQ1uyzXJ15752fWpA7T4VAwR8vlc
	n9hlMEJcUUpp+yBovI2s4iX4bw9B542w51iigSa09IrICZs=
X-Received: by 2002:a05:7300:2a93:b0:389:9662:df38 with SMTP id 5a478bee46e88-3899662dfd1mr1663305eec.5.1796581488043;
        Sun, 06 Dec 2026 10:24:48 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:47 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 5/6] selftests: firmware: Add AST2600 SSP counter test image
Date: Sun,  6 Dec 2026 23:53:03 +0530
Message-ID: <20261206182304.105150-6-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_102448_801642_106DCDBE 
X-CRM114-Status: GOOD (  11.22  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Provide a minimal Cortex-M3 ELF source for the B650D4U SSP bring-up
test. Use the same vector, stack and observation addresses as the
driver validator.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../selftests/firmware/ast2600-ssp/counter.S  | 40 +++++++++++++++++++
 .../firmware/ast2600-ssp/counter.lds.S        | 18 +++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S

diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
new file mode 100644
index 000000000000..32f2fa8cbdd0
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+#ifndef SSP_RUN_ID
+#define SSP_RUN_ID 1
+#endif
+
+.syntax unified
+.cpu cortex-m3
+.thumb
+
+.section .vectors, "a", %progbits
+.word AST2600_SSP_STACK_TOP
+.word reset_handler
+.rept 14
+.word default_handler
+.endr
+
+.section .text, "ax", %progbits
+.global reset_handler
+.thumb_func
+reset_handler:
+	ldr	r0, =AST2600_SSP_COUNTER
+	movs	r1, #0
+	str	r1, [r0]
+	dmb	sy
+	ldr	r2, =AST2600_SSP_RUN_ID
+	ldr	r3, =SSP_RUN_ID
+	str	r3, [r2]
+	dmb	sy
+1:
+	adds	r1, #1
+	str	r1, [r0]
+	b	1b
+
+.thumb_func
+default_handler:
+	b	default_handler
+
+.ltorg
diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
new file mode 100644
index 000000000000..d6ecc6ccdfbb
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+ENTRY(reset_handler)
+
+PHDRS
+{
+	image PT_LOAD FLAGS(5);
+}
+
+SECTIONS
+{
+	.vectors AST2600_SSP_VECTOR_BASE : { KEEP(*(.vectors)) } :image
+	.text : { *(.text) } :image
+
+	ASSERT(SIZEOF(.vectors) == 64, "invalid Cortex-M3 vector table")
+	ASSERT(. <= AST2600_SSP_STACK_BASE, "image overlaps the SSP stack")
+}
-- 
2.47.3


