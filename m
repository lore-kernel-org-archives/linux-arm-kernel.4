Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CFE606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xz0ueylk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1z12DOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=; b=xz0ueylkG+208gdbU9qH20PcGL
	evorQA2hCM4n+jxyl2nNENDYQ+n0nBR9yoN6eWjH1/R1Wq0ajVJekjz7JZZn2Pr4CAlZX1oJiotlw
	F3RWkUORcKhEmAqn+/HQinkiclH9K7nosM7EboJXQ95vkjVeaU5MBkvTivFdeCjG185FLIsSYuWgk
	fjZd2jyB2fK/fH3mlq90O0iAieutGrralHDLcFh47LkwVBzFmcxrrwnum2psQ8S0gF3P530nUkSFY
	g30uWYUEm8oFzdJGhoro93C/vjmsSY7rKz9GrrDcZXzJO1BMNAgKy9RFWpOhyDl0cLmzukZfgNdjZ
	5PyGaU8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL2M-0000000Cmpi-2cMg;
	Wed, 09 Dec 2026 17:01:02 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL2I-0000000Cmmx-3q1x
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:01:01 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1092408b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835658; x=1797440458; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=U1z12DOXPWNrnZNfH2uDbDDtBuBvxt+ebCzpcHAYTRO5QyBlcgDgQAL9o/GV9iIDFJ
         54JNwup+HhoiJZ9V9xkkAbJdg72DYfzmpCy/z1HvskvLuCtgnvnGbLv+SelUD81jOOGZ
         SLNpFgJ3lTeTP4Rb8d7gtYlmjsir73zGadeX+0ruT2Wq6BZxawSvXwxb2xTOUAfwVTFO
         LDv8NRU5XU2G0r9y24E0XWx2RJF6Pk+OheZYEakBM0pmrLKjgm0fbRBJWBNt+vMKlIUA
         vC7wSZo3uLpN45hW9yaGhFSeh+ryhGz0tPi6ZNx5YLQBxSNbhDyH3jC9+k5uxGp6Yf9D
         A1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835658; x=1797440458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/TBApe+wRI4XuEEwI/jM7YkdTAydGoDr9GZZbtOJkA=;
        b=vHTq6M+WdCYPU9B/4oWCPEWbTJrAC5fWgVqvL23LwIVxA3rj4dMUo23XPjtbzDcZ1g
         Wu9/1SFUd5fExj7YHcbxtV0eNrCtYQ4mNZBBvFJ4JecJNCeO1Mqa78cymYmav8/NDMWr
         0f/rs2Ym9fPPnw1/ntDlbg1cMw7e7Y/H/mz72DG6seQW3emQHKCJ8ujcn6jHvNwfPLmY
         fuV5iELh7K+3Fx8sfLGhraKoncUnQt3ENvAXqrIbNCv+KeH4x5/bUhvkm4SI1bF2ob6D
         FgvwnAzAsdL7ECIsIRej4WRRwiAWV6VMmXdU0lp0VrBufCgbByltTcEtrZKLZdwxyc7p
         11DA==
X-Forwarded-Encrypted: i=1; AL+hErF3OcRwSXcTiQRmPIkmFmIby4Ug8o6wIwyuZvfg4sXY/v5+MoNkRYSiwwXhFuuOuGTRj6teLy3GQZ+4V7eONQEy@lists.infradead.org
X-Gm-Message-State: AB4q+uGd83WlwN7taVZPtd/uNeFSRnpG9IfHvmrihh2nXu7m7l/FbqUK
	gXHc/bHPrqtVIT91T6IYpu09flekNhNBS9EbRqK4T+ztzqB+WqUvkmrbQnxMK3VY
X-Gm-Gg: AZFdTZemnZ3q5bsGpdGbfMrVrlEKJKLvph8m+GrrsBvSo66i3Pfo8vQABc7WcpW7YLt
	dgDaWae3dEzicahpBE0KJ49WjHpM4q++gtmHm1NI0eIgXwI3FergE8jfoMo973TTeemzdTyUE4o
	NeJmtm3/5VI8E1qvn12gWjoIVXNYQspo4e6ImHsLQWePoQ1ZZpJMAfErKL8lPZ8Mqb6o8p6T4F8
	M+p5eE6fqRT97aoSfNNicOrIv6O0xZ9PpezWLwniDGgdmOcphA/YTFZrZxQjCEcnKgA23IYhv5f
	mx0WIgeQ0XreSnzeRIe783Z96F8a/m90oh8nNUUlS8dE/BygpzpK85VdUaML94OMY0GD6sOVLe4
	as8aboCh7ZV34PnWUcvYkQyNZjSXSVkzgKS4TTKEPNazxPkuVrAHtK4Wqi4cbuZ0ioxrR2zhKIy
	uQ5H6XF/LfdqHxz4AvPc49ZNM1pc6p9cwFsNFeEoN+M82TYTJ4HnjJmFAJfU0bkncovTAuhIihL
	KnD1lKTYNY9TdTvlNeGf0hH6l9F5PjNoszXHMDOA6MQ/T/78RpcnTpObdsshEizuPMdaUXQnVCu
	ZAr/aziTi0TUQwkG8yHhQ8fjaVkSuA==
X-Received: by 2002:a17:90b:57ed:b0:3b4:409:f173 with SMTP id 98e67ed59e1d1-3b86f0efd8cmr3743133a91.5.1796835656858;
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
Received: from mo-topc ([2001:fb1:da:b0b9:4c8b:9e70:e402:9f6b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d297c9fsm49991a91.15.2026.12.09.09.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:00:56 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
To: clabbe.montjoie@gmail.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-kernel-mentees@lists.linux.dev,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	me@brighamcampbell.com,
	jkoolstra@xs4all.nl,
	woradorn.laon@gmail.com
Subject: [PATCH] crypto: sun8i-ce - fix comments for struct ce_variant
Date: Wed,  9 Dec 2026 23:59:42 +0700
Message-ID: <20261209165942.245898-1-woradorn.laon@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_090100_094383_3FA9C525 
X-CRM114-Status: GOOD (  12.60  )
X-Spam-Score: -2.1 (--)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the document block for struct ce_variant to match the current
struct definition.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 468d99bf5bf6..2404f5c9b106 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -127,10 +127,11 @@ struct ce_clock {
  * @op_mode:	list of supported block modes
  * @cipher_t_dlen_in_bytes:	Does the request size for cipher is in
  *				bytes or words
- * @hash_t_dlen_in_bytes:	Does the request size for hash is in
+ * @hash_t_dlen_in_bits:	Does the request size for hash is in
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @needs_word_addresses:	Does the hardware use 34-bit addresses
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register
  * @trng:	The CE_ALG_XXX value for the TRNG
-- 
2.53.0


