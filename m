Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D116E606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bFdRHmTY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=boUdtrs6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tOOThueZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=; b=bFdRHmTYWAZCcx
	tMwkoRRDFcfwVWGREP11hAGlKiLDycIy5NRvNPbcvCN+IwGg4mYKKR8Z8pXi7aBSL1PngK2AfdMnb
	401SPiTJXegVIzD4kNW6kde7yTIuboiLrSk5ZMk39wA6CQTKLxSX9PI15HQUR3T9tnMEu1g9LMw4E
	d1KOPZtfqLkXjB01yd6liARLhx60tyUr4kxVPCpZ1GF5viE/ID/o+k0kyJ5cma4CmStLOHkPFcLtJ
	SA59C4D1v8y7ulk/oYCxllwOK/Cv2MVPddd22xS4TYqbqqJ0uezPgjKNG1+lYU5iHjZjzWykorHbd
	q6nZIScBhYWeWmK8KlEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFq-0000000B1Yk-3axf;
	Wed, 02 Dec 2026 10:08:02 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFl-0000000B1Ml-1x0L
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:07:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=; b=boUdtrs6z2yImGFgdG58uzGl1D
	fCe3uif9xIeBkVZ2c0vk36l1ePrYlLCokOnGggtnkgYiu3EaRA8XUgmL4V7JOxwSHwbYTgeq3zdvk
	BxR1l8hkT/4tJSE5VC1665+rD4NgesBCJ8ktY2wx7nz8nAUsDEL6jbhX/0ITyiBKcat+LINDQQ45d
	1n8VlzpAB62Ljryw0vXktrF+h2MIOsgzuiIIkPB28uo7rNCsRwOdpAl8ZSmlfsn2V9Jv7BvQ0K5im
	Cy/ysWjPp3gbjGLm6QzIR2/wqwxX7zDyzhz6b2l46NqDuwTNs6uqfmLxkTcMSQvON9aID4YT7JGj9
	ICSKZL/A==;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFd-00000006SNj-2JuE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:56 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118765095e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206067; x=1796810867; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=tOOThueZc7V/K/C80VexFpBCBiFTZl/gf2MAtgMezLAekxXBMh63MoG3zMopSoAgdk
         cHi82SWA46uACWxQWK/Kg1A4oaYFyKoXDNdLZla7ISMRwfHn4dhxWmtdN9fcYC1pOxZB
         Bz3PhfuNq0oWKrYVpWn9uWo+0Zwu5DlOQww8zw+HNsoywSJxwc8zSi8LN8nf9b+IAEmL
         kWAvyydRz9Y9FWEnZswMgnvYrJ2Y7Z0Nbh3ixqZQ+MOtXPQ63rp4LBDoPbghD2q6Ce39
         iDiHu05cIYlxtVPdkTeAoWjy06Pi15Wwwbmwr37WJmenvZ8QE5BfWAXbWzvKkGQWI3l/
         LycQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206067; x=1796810867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=BRRTizN/n90qoyU2z23p4irSpze3rEPAne4sN8zK+Sdr2sK2wK+kSpV8+4kfjOpTJz
         M8HfhLzPwzAouCJuD8rRENkml1l8PBR6LnMdJcu1XP4OFJHXM2ucjI23kmeoa+WCSj1k
         bHbPqP+/frpr6gmolVUB5QLkFIaXQFbNu1V/F4h28xRdoM0v2iYzbrn1ywy4hk3lbmf6
         ETyb5+71Ri5w9mRN6wfzfyzDI5R/32Kvzlppa1II2epyaOTPbiPreN6bz5J3yRGhNVrg
         9vyTcqlBg7nGDhUpyPTKQURAitBZhq6dbprFmuKiEfqk04c6KZGxeB9Rlt3+2iGvLfkI
         01GQ==
X-Forwarded-Encrypted: i=1; AL+hErE5v89ckG9jxyZEIBeRt9kvJPreZuhD3ASetE9VPkAWMq0gidhTXnyu8DgbHNs3xUdtIr7wtN4P3ODLYDOVXGFc@lists.infradead.org
X-Gm-Message-State: APuU4Z8444KW3ASrv9/cr5u7d8z16rRiNOx4bA1hIYKZA+2ZwBx5Wfuh
	Im6tvefCo/JfS/Uw3E1pXiXwUE4jk/17oB5TanOGn3FSd719/U0Mhg1O
X-Gm-Gg: AZFdTZcDdnqhbry5XyD6aIQl/eSpMW8UhciJlCSJjL9oMtDGWjI6rniqarBCOdWuBKb
	bUTgV6kYefiztgq6GNEaIstV2bv1KPhTDNg+S8CEBRCoh+V93Vva9ly89BJxUyDTJL/1bhZVLYB
	fduVhHhZhGyRqlddOVjdYeVx1onFjNVHps9dEJ/6SKwceMLLTu5HSdZj/wJiDOnSZChRqKsEmIj
	4usWLxH3DrlaRCyv7ZW5NlKEHXbNtNG3GbFCCvchTmapevayr7EUxG1UbiGvQ1qcWaq0utIFcm1
	JIheHAf5Ih1o03OY43N7/SkhmGnxVG/N8oAFqIrzchdGqacMjwyYT333Qdm0+WhRVGjpqxqw22i
	Bo7TN0NGzHL9q/AkMWxoXfuG3Qwxjy8+K6m2q4tNCXMYfIBC8uX+IgEd22NxGobBkiVrTkjdJqz
	ZsROTG5EqKomWqSSyucCzeeJi3WZTdZ4EQMSMqfJ6p8GP1OIclz0P1USG0wDdjvv1D7CRzHYKfw
	5SAmhg3e2pdeAi997Jx/U83cpyamNMOvhbhCmrJuwtf8eHd1UDnjWGseyluWih95rD94+/SYq0b
	u4LDYidKP3K/ZOYBtJHKd8Nat3ZsT+hoPFZg1g5pcXQA5A==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr809375645e9.34.1796206067471;
        Wed, 02 Dec 2026 02:07:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:46 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 14/35] crypto: amlogic - Use fallback for 192-bit keys
Date: Wed,  2 Dec 2026 11:06:53 +0100
Message-ID: <20261202100714.115460-15-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100749_602367_C919942C 
X-CRM114-Status: GOOD (  13.65  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Unforunately, not all Amlogic SoC's have a 192-bit key
support for AES algo. In this case, use fallback.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 7 +++++++
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 1 +
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 10 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index df42940f1112..6070ee6b488e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -41,6 +41,13 @@ static bool meson_cipher_need_fallback_sg(struct skcipher_request *areq,
 
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
+	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
+	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
+	struct meson_dev *mc = op->mc;
+
+	if (op->keymode == DESC_MODE_AES_192 && !mc->pdata->support_192bit_key)
+		return true;
+
 	if (areq->cryptlen == 0)
 		return true;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 9676b86a5089..f530e238812e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -279,6 +279,7 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.status_reg = 0x4,
 	.setup_desc_cnt = 3,
 	.hasher_supported = false,
+	.support_192bit_key = true,
 };
 
 static const struct of_device_id meson_crypto_of_match_table[] = {
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index b092d0c89cd8..a44290fcf3a0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -94,12 +94,14 @@ struct meson_flow {
  * @reg_status:	offset to status register
  * @setup_desc_cnt:	number of setup descriptor to configure.
  * @hasher_supported:	indecates whether hasher is supported.
+ * @support_192bit_key:	indicates whether platform support AES 192-bit key
  */
 struct meson_pdata {
 	u32 descs_reg;
 	u32 status_reg;
 	u32 setup_desc_cnt;
 	bool hasher_supported;
+	bool support_192bit_key;
 };
 
 /*
-- 
2.47.3


