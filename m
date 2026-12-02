Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07DC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H9wuJHTZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KxDn6xUS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDsfTzOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=; b=H9wuJHTZ7EVSWq
	E64zVXmuKzoQXH9LKVHH9kmUyi4bx8YqzuCNmGfGxetxSghv+Pzjq2o2Yj4AyQ08aTH6kmCLgK4l3
	dpeUV+J2sbfr8PGK2nUzNBEkiaULX6QLWJ4QurROFWWDNBcSHZhmS59Tzf2Q/MlwHjRmWfIyjkEmR
	WoDpMN4oCUSsw962DxTMXP0u6y5xEYs9FtAe7yYHjygJBURcfwzq9mdUV46xeBZ+Lppg2TVuNBGjR
	dh3JT48e3aZdAda7xWPnio3OPgNB+ocNLZ3ssqS2X4LAenvmnS6lJGqH38XJGGprmtdTqLG/UuFJM
	WrfwDxjJmfxKBY7ZpA9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIz-0000000B5FG-3YyK;
	Wed, 02 Dec 2026 10:11:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIt-0000000B50Z-3rYY
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:11:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=; b=KxDn6xUSMaDmKUJDTXbWo5YjZU
	0FCbS76xSZ6a3YaxosNjxpsN25gPBya2u7aE+r3mFoV3h+q6kAsuyhFsYOsCa5YjXjA628xHSNWuP
	XBSKNdatrp9wnVyAsrbm5/0oB7uQ8smLmMJHQJJh7dy139YgLgvhPU4Sta9j0omw7L7GzJG1x8zSG
	0vjAcFMkROWMrWXQUW05SeEKMF83dN3LQGNS0YqefIC9bwppK7em5NaunAzPELSFWk4FDE2Nnj1l/
	S4HIElKsbSEES1C/80s2WZ8VUvcko0arj8GzdfiPq0760jwzLOBq2pQszLNeRfx9HF8RpIRN8Xgiu
	TWI7OP2Q==;
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIo-0000000C8h6-3Rj4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:10 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11516882f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206265; x=1796811065; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=jDsfTzOa5tEtUbHUYX+MxSIt9huNie2ESZ/hvatx9G58rsgoVurv+KnHj2rLezEQY1
         COyIUsw2Knd2KqzinaM2feHCcDiEjJQP4zbqlc2iu3XIVnPXZibUSBn4HM1gC7lFx1dl
         Qc9lTDi6iZsQKdLw50DJUXd0/u9nGBJ2QVI9MwnvEWqkqTG+4kelbL8WGIJZm/LmEU8e
         uCmrWyjItI0pTCrgS+Cpq6PjCodILjCrLxzWIIjh7v6b2TR8T1EmCWD8XgItmT5xuvYs
         J6jx/9FrtjlXeyW6/r1Wzt754bBTGHF+zonfZ2iPtiG0I6oNPDLl2/2SzKsiXkrWmIrn
         UH9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206265; x=1796811065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=oomhi/biJoXvlrxWvUcmzRLiDR9ICuYX2ABmdjDr4BeLpTJ1xZ0L19rdvw6beuFLmY
         1kQTHSEnrA1/CSEQo1WczeZZ4yGvI5cZ/UhlRcvipD9mT7fBWkGkJISHN7PBS+ZGe/1L
         lpy3F0NmG5MoaDILAt6PylREJP/aHNtArQRwgvbR/S109A4r/1l+LLcg/0IyDuZIn0DY
         l6wtp5LknpZJe1/hkgMJaLFKF17R9q+Sdmzjx/YmCA/zFvWzw21aNumTcayZngfz2KRn
         kN8HnoEfwR6zpHNQrS4M+iZk3CiNfD7P9WqQnxjjKW6vcDs/zQFd0R0QTELTHrJkiZKD
         VhZQ==
X-Forwarded-Encrypted: i=1; AL+hErEaTeaXephH7NSzRxU9OxCUJ8YASFuxLSxagGjA5lqdXaeJPAmIo4a5/RAxxeYHxG9xFwo3f/2oB5DTji/skgr0@lists.infradead.org
X-Gm-Message-State: APuU4Z96nii8AOOAHkMQJ3kKIRpzyngrzziNkKT66zaKMJMweJO0gqR+
	oRTtNI1HhPzfqb2IA9GJZ/YaUcDRElCalHM33LXRiUcjLuH0TlBGEDTD
X-Gm-Gg: AZFdTZcf0qpN5KHV/L7cnLOS8pZ7i3wewyaIq5gmlNdsFRNiAiw6T8kVYA+cq/RltdM
	V19ElWi2m2WnmEc9G3pXLcOtpBn6KiAXCE33gpLw7ccTLidpRfE8tg5Du0Q8x0inT/s/eie/PB/
	mtolF9z/XmaMmaEPWCg8fqegpuZjmhZPOoBmaFmWW467zXmef2+Q83qLHF7ZH+1VmH396J8aW2f
	uuvo3e6LUwN4KzjgDi4DZRZuTWuc+E1Pxp4wKY0WkcWj7wpY+JILQ6rtaxfIXD2TVJeF01Bpl6s
	W/OvQNH7vcR6HgJyaS31jXcSjGQP9KvARwfRMJp8o3DUhMOER2qr+yIxL/SQB+aya+Nb4h4Spi5
	fP4N+Jh7VSgfT18mbocN8i7sAy29hsZU6mwu57FHSmvtouuYy7FNK4+mjqyhmppheIzkDNXFd+e
	RUskTqPcZC0h7Hg1WXHsv7odUnEFZFRx64nwf5stLy2M4ZjD736GUW7fd/U5bfmqknlaWy5Fi8C
	vgbaTp8408/L6GQI3yqdgyxpqAg3H73je3CWjh/2R/vSv13dnCqDwnjdx/dG9vIc3R2JFfpttIo
	vhehQY6WsuWSUBmFHS5MugsMTAVTDRC0h6rqbncyiHdRng==
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1006798065e9.5.1796206264797;
        Wed, 02 Dec 2026 02:11:04 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:03 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 32/35] crypto: amlogic: minor cipher cleanups
Date: Wed,  2 Dec 2026 11:10:33 +0100
Message-ID: <20261202101036.116145-12-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101106_974546_A4B42619 
X-CRM114-Status: GOOD (  13.93  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  - Zero the unused tail of the per-tfm key/iv buffer in meson_aes_setkey()
    so re-keying a transform with a shorter key does not leave stale bytes.
  - Make meson_handle_cipher_request() static (it is only referenced from
    the algorithm templates) and drop its declaration from the header.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 3 ++-
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 53fd339ea7d7..e3a0b75c7daf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -378,7 +378,7 @@ static int meson_cipher(struct skcipher_request *areq)
 	return err;
 }
 
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
+static int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
 {
 	int err;
 	struct skcipher_request *breq = container_of(areq, struct skcipher_request, base);
@@ -482,6 +482,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	}
 
 	memcpy(op->keyiv, key, keylen);
+	memset(op->keyiv + keylen, 0, AES_MAX_KEY_SIZE - keylen);
 	op->keylen = keylen;
 
 	return crypto_skcipher_setkey(op->fallback_tfm, key, keylen);
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 9c3df0d162b9..e76576f05271 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -219,7 +219,6 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 int meson_cipher_register(struct meson_dev *mc);
 void meson_cipher_unregister(struct meson_dev *mc);
 void meson_cipher_debugfs_show(struct seq_file *seq, void *v);
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq);
 
 int meson_hasher_register(struct meson_dev *mc);
 void meson_hasher_unregister(struct meson_dev *mc);
-- 
2.47.3


