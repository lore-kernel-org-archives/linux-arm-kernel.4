Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83DB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ul5Bu625;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXY/iV/H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=; b=Ul5Bu625agwwZL
	iCLbf5PISSRFqiwh8VTkJ0PJ1EUp5TYASuYR56iEloke3U95p1rjXF/ZxiBgsEUP0UaW7qzkf+BRp
	3BGk6XqUv3jIv+ydU1K3Ix+X20GC0Kxh0meXsRzfqmYnXgMiI71pVjUwMUAVA2/OIQh20nCSP1oUW
	JHtecS9YKIVgmnr5adPRD9w83hEdajC4eTl6GNnEtLnLy0jM4rub7GyDdUlecs9msX9QOlSnOf0Yy
	Iw3Fk988sc8/YbCxuEYkyQiiyS5ZL9MbYIzBIIxk9ovg1f8PXJGrkzB/KDs2xWm6RyUh07v1XuzB2
	vL61ySIR+Ea+CSyqpVUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIy-0000000B5D9-3dzo;
	Wed, 02 Dec 2026 10:11:16 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIq-0000000B4vA-36bh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:11 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b467581b98so119184475e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206266; x=1796811066; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
        b=mXY/iV/H+KClbKR1FsgTHlf/RyBvEqcu1SCa1Ylfr6Nhb/7RXTln6CC3DuDeavnj48
         AGD8SpaVMZwzrgXkvvb4RCMRKGPX1rg4JGQCz42pW4rWkfcuKQ9gc4pS5MeAd4TAUlW0
         DQpNmXm4ZQnaUhPjz/FW9BrjbQ8KRefpmLhcojRZmK5sfAiqz79EWWvKIJi2Jws3xndI
         wZhNFS5+WJnFHX/zc0bo5hNsHcOf1gg2T7vlUyI26n5s6tvRZn1UAHLSslqteLQU8af2
         1hnNRECmzofAmiEBQkF7/0Tz4xNYUmBBFAhQ9T0iY2xjgmSZTsgOnGuCUYu4HwdNo1Ae
         j8jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206266; x=1796811066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
        b=a/ZbW7gjW17C6muZS2DcM7bs8FvkDfvmEpC67i5OoGvEbbb+H8Q7zaTeRlVuTDkKeS
         dng5wJNgtlCPKGlFOkkAE0qzz4RPltPwogq6LUK3vhLVrHnoBy0NAtzmLKMvPOAKiMdQ
         1bBMuJ+vMV1lbUKLd5MFgqPMxdSzxYEw0IOQJYiQNLbwKqX+ou4C0irOK74WKwavs1HZ
         C658Y14NDWE1Dm4n4My0DF4QC9WrJYfrFmQ4WzbCLN9xDiuFls0P9R//xo4Q7dyIfwed
         TK3J32V7cCV5IWJrTtZTZf5pD4smh1iaB0+Ik+aInrnFo6RogFFmYmhEZuUkNYnyEIiU
         20ng==
X-Forwarded-Encrypted: i=1; AL+hErEqNYtFif7Ak6kEAeCkHBMwwrAOlfLxYT4YNWMx+IrlJrBkwWiUFaoJVk+GV1s5A9exKnsxgYs0NzwI8mHvAtYD@lists.infradead.org
X-Gm-Message-State: APuU4Z9PymOCTltGQ1tLnWMFVSV/KGm2GWKJ+1J8kotQoUTJnnrnchjR
	nNAMKYMwF6klr3hlPAbqVFfpoqGHGohzjZK2UJZsN38YiHhEybj7CGQV
X-Gm-Gg: AZFdTZf+ucBlztdV194xG0PRv2bfvmMumhQVlEyu9Bl01MqQLbLhDIR4oQ/7fj00IQs
	Ucdv4BNuCC7uwWOyksVEk7jPddKzQfJfMEJ3iounIwmCeLOqVWGsUkjcvzI8eMCQO0p4F9Zqcwx
	lX8Nnocrn/s4w840w91s6F6yu9Ers5hNytMDhPUz7U3zaYONjjPeu3dUbD/inoqt8YJLLrmucmx
	ugBF+660N55U6/S+5mswxdnyYtLMSV37rQMaRq+4ZdcApq/y/QlfFPKulnZf8un5q0lfcauHrEi
	AltMOo3+swF6JP/zomh8d9wlKlwHqOt58H7UWwf7prdjWxCWZtuvkVr7trBkMcr5X1qbMwDFLaX
	izKwl6dXOOWX3oARt9NuCn/MxjOgK2kCW+zcp4EZSU+xi2OgbKBvc9Xg7PsjAfSxpjUZE2vRn6g
	TLSlGbH+qpfBEq3uZ603oHaDKeWLMEiVA4sUaHXVP2ygRu4jCn/L2OzEryVbKWFjmbgEUF8guVO
	DB/RBiW6OMoFCmY8i4/qPBo9b/VylDb0sEsxvD0ljaUuGkecHZ3ukeP9kuBZbK2tvtVigQ0PSdT
	YkAWd11gvooBhNLFi8Y0otZqPXYimQrp1aLt01N2TnL7JBUn1JLTtzRkyI5i/ExQySAt
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr760722505e9.24.1796206266387;
        Wed, 02 Dec 2026 02:11:06 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:05 -0800 (PST)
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
Subject: [PATCH v15 33/35] crypto: amlogic: initialize flow completion before requesting IRQ
Date: Wed,  2 Dec 2026 11:10:34 +0100
Message-ID: <20261202101036.116145-13-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021110_045333_C427C096 
X-CRM114-Status: GOOD (  13.28  )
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

meson_allocate_chanlist() installs the per-flow interrupt handler with
devm_request_irq() before init_completion() runs on that flow.  A pending
interrupt reaching meson_irq_handler() in that window calls complete() on
a zero-initialized completion whose wait-list pointers are still NULL,
leading to a NULL pointer dereference.

Initialize the completion before enabling the interrupt.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index a464a8b76211..18c1edad9475 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -125,6 +125,8 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 			goto error_engine;
 		}
 
+		init_completion(&mc->chanlist[i].complete);
+
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
@@ -133,8 +135,6 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 			goto error_engine;
 		}
 
-		init_completion(&mc->chanlist[i].complete);
-
 		mc->chanlist[i].engine = crypto_engine_alloc_init(mc->dev, true);
 		if (!mc->chanlist[i].engine) {
 			dev_err(mc->dev, "Cannot allocate engine\n");
-- 
2.47.3


