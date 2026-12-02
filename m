Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A739606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xSpuRN74;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeVs61jO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=; b=xSpuRN74iPZyaH
	7KnN5XymjBoCvxX1sjbsVMSj1d1ttYGi9tL47yR7ni2aYNrEcETthjeIum+ukIfWE4kh3Q0A3w+Zu
	ZeZjBBoKCVSEJzKLPf4RllINFbBulrLIa34AqdZ9iRXQR5zeyQ2HQDVlWw1gEpG0tlmPtJA3BMZ5M
	OF/YJFSFyRNtIvVSy8AP9AqU1RkNEb1WOLrAZwwEJ52SLkOT35QURdSlXvOID9cJ3MnM2ga1voIaS
	hv6mBoOz3cO/2/3rQoVZMQevrZuxOS0McJxoxBYb3vapKodvNyS+stBcZpZM4r8qvodYlx9GGEO7x
	g1KrhjW6J1UOzPQRVn5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIy-0000000B5BQ-0M4L;
	Wed, 02 Dec 2026 10:11:16 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIn-0000000B4nx-0diW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:07 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118796735e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206263; x=1796811063; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=SeVs61jOnHkW4ClMKRBh4IgAGsoFPev1copvDZ6W2S/oggq0rWzbCf78hMIlK2J5Hl
         8p9el2Cn+5rG3/Wll+g6gaCrbeU+VNy2fvkW9LzObkbfB9atXWNNe6SUr/kABz1HCJ08
         gJng6eENMlb2z5HNtK2RVvAgktNb0uSFsxHcbcvAURpUPm1C90Sn2zSVjMDb8pfPQq5e
         Qxnb2JiX8mr7RlZGyGMRTM1Twd8wOe0nlSG+nN8o7N8Aekn3nbfpRpBJOhmYT+Jr6T8H
         rAtzhNFtGgLRv8BxXURNZClCjve+eTEdSO6cv/pzqiGv4OnNr1sf65bYuDCJBzxWdxiM
         7ysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206263; x=1796811063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=yvNAALGt70Cu3bmrzJ8E3SchyTCQIGzah+DnDZAUFb75VXGY0j6GaNyOzaeuIfDJQa
         xCqg1ewkg/LT1Zuwyi9Km+HERzce0kuhEuHHkQj3dlCwGuxsEELPAH9AsT35FHt1WWPN
         L7hVUYLB+LEXfBb9mnfDwle79V028qSkV8mxjDpeZdJgyf7rRNXHf8Q36elXlgVe3R59
         1ZZGVi0wEypjXnVKU7w17m1j3FHcmPV/K6OwSxGP13xeNPzIiLT5ovgNlQfkZQyMco0K
         aWuDud/hf7D4uY1XP43iWWe9PZQDpd661ekxEi+ozqqNVeE8amZFSY3BuKm2Jwd5lQtq
         +lBw==
X-Forwarded-Encrypted: i=1; AL+hErF2hgd6KVu1yEbEKncFh5JHe44Qs1YgAWeLR01OBnuatZ0HQotDEpUyXBC3QsRLtF864/Zg+BfnLbryqBWA07eZ@lists.infradead.org
X-Gm-Message-State: APuU4Z/YDXKb0QKCXpRR+cmfOJoFL3Heje3eSZbou6ykiNhOxhCtJc2m
	g8WG6Ya9YPYB56tOLhJvVM3aKQyR+kZoFuKtFT2x55K2PUlj/9RoKISO
X-Gm-Gg: AZFdTZdoiIt3eYpCOolMWgSqnXyJ28mBUlTa4OtIFUqZJSEckrDo2y6cHFoep5MJni/
	dYvN0Kz6SjuWYB9oCdralkcEA+eWdY6h2lckUs2pkFcv03PW12S2ehxS4IFkZdVY+2+CLqOL8Mp
	BiP38Z7gMkzTPz18np9WnCjeGneexOACkDmI5HKJGKiTJt4Q+u5Ndu7z8TOOii6aL4Lydu76Ysi
	aymIrSuoWb5CE7cIfnrjQryvUcnvIHS5Qt5q5pgIV2fIMOnC56ChlyzqDYfxihyUr9GyziA8f1d
	bDWedaFijgxORRjYP0AeLpRcU7/KwcHt99oTKMgBswqchJ1EU50aR/wsfoDVkJPRlSH3czc/k2+
	EB15J/gU30chWhW3NjULOCB5jmaCb2VBNpDcI3JF5j4Q4P2FHCdahYxFFndR7aRwDWbL8l86Bn1
	vE4l6WLppplKXXj2NyfPIzRVTeJvPPewVaHVevqVYolrBuj4U68x1WBi7md6H6/mMctgBFhNhXn
	/nXunqIA4RDqmB3QWsRKEBxZTDGV8D8pi7KeAr3n5A/ZwUqH5pp/iFcXQJXEHSpDg3wTSxnE6h9
	xN40cRR5AyL7lbXC2G9/6uA7ri7OJW6s88kCfgwBm51LXg==
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr798636615e9.28.1796206262628;
        Wed, 02 Dec 2026 02:11:02 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:01 -0800 (PST)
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
Subject: [PATCH v15 31/35] crypto: amlogic: clear algorithm pointers on unregister
Date: Wed,  2 Dec 2026 11:10:32 +0100
Message-ID: <20261202101036.116145-11-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021105_269696_F90461FC 
X-CRM114-Status: GOOD (  11.01  )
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

meson_unregister_algs() left algs[i].mc set after unregistering.  As the
algorithm templates are static, a later (re-)probe that fails partway
through meson_register_algs() could unregister entries that were never
registered, hitting a WARN_ON() in crypto_unregister_alg().  Clear
algs[i].mc once the algorithm is unregistered.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index d11319425d5f..a464a8b76211 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -212,6 +212,7 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 			crypto_engine_unregister_ahash(&algs[i].alg.ahash);
 			break;
 		}
+		algs[i].mc = NULL;
 	}
 }
 
-- 
2.47.3


