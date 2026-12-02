Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361F1606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0R7PNgSe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIdW0raY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=; b=0R7PNgSenyro/P
	94/GIcpyrakGAHQ1qHIc67MO4az689XM6kyg2QaEf0wRU27zHF9TqXcDCYCUNammFz62xkCCWhbOO
	XQFgUIZwaR96BgcM61PzZTNiVfPP4ttmfbhFa1uQTaVtg8gTaupcC3b/046ulIlWKEyGvcCYqFXy1
	PwlIae09iToSto6K25aVX6mY8H9u7jemXVWBEJpwyS8CLQuEojkA1Ma6YUNsCVNkyvhk6lOlUyKHj
	6ISKZx5ojtJb5p7g3f5rNW8x2ZCpwtBi506qhDiIfMzn2I5qGbOFYQrvXIXCA9pYpQ3+YsKPT+D5Z
	vAk8Qi5C4ZCAiEY+UA8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIg-0000000B4cT-20UM;
	Wed, 02 Dec 2026 10:10:58 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhId-0000000B4WK-0TJN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:56 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso117826945e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206253; x=1796811053; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=PIdW0raYKOJL3ASe9wESQm9mOarbZqd+283FW59hAtQmgjjwjTD+sK0PWbi4wapiy7
         mSBbg87S35fIHo5dqgJMnve/oaaT2U0NdP/FcSZCkIOT2QXLpmlOVfy122bJpzyM7s8t
         0S50WtISZsfsyQT0vyRt6S1vAmyeU921vYm9Cj9EGGDqtfoQA5lHph2s3bC64sowmFbL
         UmD/32m03Dq+jo/jrHbXSkanWcnTezSMmQwJKHQRF5lvOYqJYl9IxA8SviV99b+llpzo
         E/Kdlf/qWvk2YLTeIYQ7D2lnwxpMWEgXF5IfyCfbnq+pJUveU3CwFkoOQ3DFtwWrAExL
         h24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206253; x=1796811053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=Us/GbLdQ0j27ndaHEh4XNKvrF8dpO6vfhs3F3Cp1U1r8UUAChi8yk8htRF6HvzcVJT
         Xp0z1nazDZEcXO29KfJlgrWLrZQisdM8bkW+rCNA4FjLg0OLjDBjojfWVu7Z6DG3xDPX
         7XLttjNHIzoG4BlgL/0cYXB45DBLVcpIW/xepa6RZ/prVq/QVPbuUVBm+P6EdoZjSSm3
         ajHg9mp+NsfwkFot0m51/QoohYrO9B10x1Gart8KrC1T0IBqNXENyhAJI/1584Py6GaQ
         JIYg3t5GE+XChhWw9Ll5D4qzbyb64SAxxqqQsOFkh2/5atZ6nrgnRx5Np2yO7Al+288K
         6r0A==
X-Forwarded-Encrypted: i=1; AL+hErENfaPhT2Qd+pg2vZ7qw5nMBmb7jaj3dcdCCvpciu9IyaEeWoGxv57bNUHLxkLf0t1bCerWiQRMnTXLNPMt7LPb@lists.infradead.org
X-Gm-Message-State: APuU4Z+I4ZH+2Jnx1i5MBjv6Kh2azCEYVY08NUWZbX7qJ3exFFUOcoEE
	mZHuV000uZ7WTHFTnf2gGvvlp8vuQm7zITzMgUMHiHF+ZQs55aJGe567
X-Gm-Gg: AZFdTZddYn/zG3QCVY/5mj/XCmpM341muHtcM9ztEe8L1s0TiedJVfmylp6qDOCifKY
	RmLGftRW4cg6VMk/xX4zsCt7pm7oONhTIWm9+3UWj0DNJ47UFf7q1Tw2CZRFQ2c+gn4kRJcCpin
	aBeDzQnw0peRI/FgWYxHQ3jG5PYicUt57rP/2Hpf6m5PHjqrfhmIc3WvIz768xhqvR4C1FD6raE
	c95RXnvTM7KUreq2Ck3TI4TZwP/rUI6/F6KXZo/sgOtJ13I0wHQp5GKV8OLz85pZumCjdrILsVo
	ko2x0U1KKejcMX20CeP7a9FZJa/sUWHDSEls9j3hiiVHKZmWoSei+1RHwU7aVnAPp4QYU3xndxN
	4myEQQMPmoe2Y/8OiVLTYhiLf0xo3GtSdhCyoHBeF2XuNcrPtsD6KL6M6g/wM07QQ2Lj5pJCteM
	SRloY3Pk+r0F3WeoqrfLDWMxshZzaMtzRZFFhoGJTzVD4kQIezTXM9ks4w9Wy9LbmGSIFH43fmY
	sqO/eY8LME5w1pCTrS095U+aY2BtILL8TY4G2IY94N5ruaUSV9YjJ4y/tpYnoXs+TIiYYJDZ7Ms
	5gNoIvnScSg85lEOT17265SKHXR7kqn2S+jmkdNbyooStg==
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr841007545e9.15.1796206253209;
        Wed, 02 Dec 2026 02:10:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:52 -0800 (PST)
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
Subject: [PATCH v15 26/35] crypto: amlogic: fix probe and algorithm registration error paths
Date: Wed,  2 Dec 2026 11:10:27 +0100
Message-ID: <20261202101036.116145-6-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021055_200033_98EBCC06 
X-CRM114-Status: GOOD (  16.66  )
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

Fix error-path issues found during review:

  - meson_allocate_chanlist(): propagate a negative platform_irq_count()
    (e.g. -EPROBE_DEFER) instead of replacing it with -ENODEV, and unwind
    the
    channels already allocated when getting or requesting an IRQ fails.
  - meson_register_algs(): clear algs[i].mc before calling
    meson_unregister_algs(), so the entry that just failed to register is
    not
    unregistered again.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 8ce3f6640753..c11d7d8250ea 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -106,7 +106,9 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 	int i, err;
 
 	mc->flow_cnt = platform_irq_count(pdev);
-	if (mc->flow_cnt <= 0) {
+	if (mc->flow_cnt < 0)
+		return mc->flow_cnt;
+	if (mc->flow_cnt == 0) {
 		dev_err(mc->dev, "No IRQs defined\n");
 		return -ENODEV;
 	}
@@ -117,14 +119,18 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 
 	for (i = 0; i < mc->flow_cnt; i++) {
 		mc->chanlist[i].irq = platform_get_irq(pdev, i);
-		if (mc->chanlist[i].irq < 0)
-			return mc->chanlist[i].irq;
+		if (mc->chanlist[i].irq < 0) {
+			err = mc->chanlist[i].irq;
+			i--;
+			goto error_engine;
+		}
 
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
 			dev_err(mc->dev, "Cannot request IRQ for flow %d\n", i);
-			return err;
+			i--;
+			goto error_engine;
 		}
 
 		init_completion(&mc->chanlist[i].complete);
@@ -169,6 +175,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.skcipher.base.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
@@ -178,6 +185,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.ahash.base.halg.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
-- 
2.47.3


