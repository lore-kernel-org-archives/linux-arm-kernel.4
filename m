Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511FD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 12:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T6MX6AJ4;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UMX+JPrv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bbLh5tBbXhBXrSYikUL4Gqe6yX1lXZToh48M1IphmcI=; b=T6MX6AJ4OzUV0CBOMli+D6SaKy
	8W2Joorw4w7gXU1/D5k52deqYL5/Bkmlmaw1bctkonJcW7GeuehaZIYilr3Q884mV9qu08owqarN6
	TK2TieFFccey6FYmxNh61mljX1x0AFSXM3Iq86mznQKKKuAXrQeLR6Y698pbIyeXaDquZ9ovl37GY
	bUIg8GiaRG45zyQKloYANEV6z95B7iz9TlYZDEtMvSfSn7WmK89w4rloZVflcCvu2jeEbYj3BShnT
	Egk3pwWLvVL2kSnvJqwNrIUMg7LL4JCFhcFzslfdHywlHyc6LMPMyq17YPtadimvJRZ71I0Ju0V/t
	GFSYxx/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xit54-00000005deH-0zhj;
	Wed, 30 Dec 2026 12:47:02 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xit52-00000005ddl-318H
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 12:47:01 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so51516895e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 04:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798634818; x=1799239618; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bbLh5tBbXhBXrSYikUL4Gqe6yX1lXZToh48M1IphmcI=;
        b=UMX+JPrveJLrp8xZH75pRz8RihFFD9w35wjPe8uwtvph1Jok6BEtp5NOP10pCpbCC4
         LW8lzMd2DCpc1IXF37LSF8XeJjtPxmX/6284+OWbAoElZqB/mHkCGl8spdNkCPG9Fe/Z
         aV0SQxTaGG55pAbg0KNSPMoUcZJFGgyP1UEcv6taoylJt55+VpXH5L2ht8KP/9ioPXsT
         d96FaLgMJtXCUwuUsYGrYelN0asQVwUI6l7OA4l22EA71YzrrELJ0QtTCMcD8oRz8Qzb
         MvE4rMraHf2G84i6Dyk2FUj9iksn3jk5FqpgpjGAwm9fMHb+Cf5zCZ2iL32/BuwIqunx
         kskA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634818; x=1799239618;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bbLh5tBbXhBXrSYikUL4Gqe6yX1lXZToh48M1IphmcI=;
        b=pNJ9KFRlFQqZa/JVZzAJt4qHm2sFeBB7HRL0Uu8/OlaNzy1SdfFjCYSKruGu5MgRvH
         6t4B9IAXIv0xGSOSWYbJk6UNYokoKOZyetfZqHK7gY4gZKx5dpZx2tD3du7AYSJOqrLk
         7uE/8nDwHcjx5rXogLJXUx2iJUlXPT+NAAOJhLhPimKoJy+4X+gVDNUnA0M7sY4Q1LKr
         t3K7RfuC4i0E4E9ESqerVb0Z/DBnIwME7c21du+ij66vrzD0Oo9kgEySQgcCFi0mh7xH
         /OOrZRFEl6OK24kWbpbpY6NwPgqzcrkP28jjQwY5hhjk6NucSSSjg5YKe+EDdp0QGgQz
         b8EQ==
X-Forwarded-Encrypted: i=1; AL+hErHzzSEaMFDmOf6baFVKKU5urAbhOMGjLk0mVMh9iH6be2xDBfbk0wNuIf2KKxsQfJJIkdYpxcEycY+myCv9f2P4@lists.infradead.org
X-Gm-Message-State: AB4q+uF/Fjte9pWkKcGw+SGtBg6niMHDTlRM8J56pai+8p91k5Fuiwjk
	sESAJSlyWV8ASBdwPfTk0maOfRuv9WVJM8RIrasVVds48FFnw7uRsDkEHIPyPedzRW0=
X-Gm-Gg: AZFdTZephz/vEeZvCEUT2DH1kBY8GN6sqrn8Mqg5NrVZKozXOlUDckilGV49KtbwO31
	zFTP1qhNdsUwAoQkn+8rVqkvDEQq3CkT+Y0pbPng/ZWyDuz5wrNgvQL9DWREM4bjkADQemQRzVo
	qZV2mOKRMVk1QHwG4Lu0RhnaMvTRkRl1xmVq7XAWMGrKZpXk48KUHdneB0DKXzsBE+Vt5AVIBZy
	4KL34nVn09urf7Q5mNEAXv34j84hi0ldTiI/DmE7SFUoIagcc1Bvz3vB0F3CBWKBPngj64aw5B4
	9c5jOeJHEqZ648bbuFMY9+XOp/1KjFbI0Bo7CUR/tXxVwdKb1pnq4BBIWPw4ooYxjKq2uh+vgOV
	dW1TYDWxcV4yLyrK/nPhnz0olUWpm5AMop8kAVKAQOUApDC/MnLFbTaFmRcfMafxmMJp9KaDane
	OcWEkhcveWcnTop59fIaznytTaYAnPn+uingaZNIWZo1qy4g7oz3bAKC3PAoam2r8S7LI1PzT5n
	ijNkD11I1A42GYcGMRG0y2HrrB5zxqdiaCAHyPlkSwss+rtqKBDO9yKgoUMqeguPPhmKBRbu3zb
	p6+dVL+ymTUkzS89cFsAsoCalzx4ewNgYlGXuIgh
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr449330855e9.12.1798634818500;
        Wed, 30 Dec 2026 04:46:58 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm875895415e9.0.2026.12.30.04.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:46:57 -0800 (PST)
Date: Wed, 30 Dec 2026 15:46:54 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Linus Walleij <linusw@kernel.org>
Cc: Imre Kaloz <kaloz@kernel.org>, Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-arm-kernel@lists.infradead.org, linux-crypto@vger.kernel.org
Subject: [PATCH] crypto: ixp4xx - fix error code in init_ixp_crypto()
Message-ID: <azT9PqoZ-CTogt7f@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_044700_771109_B01DD16E 
X-CRM114-Status: GOOD (  14.77  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the device tree path, "ret" is set to zero by the successful calls
to of_parse_phandle_with_fixed_args().  So if npe_request() fails then
the function returns success.  Return -ENODEV instead.

Fixes: 76f24b4f46b8 ("crypto: ixp4xx - Add device tree support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c b/drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c
index 6af50a01c96f2..75587cb174706 100644
--- a/drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c
+++ b/drivers/crypto/intel/ixp4xx/ixp4xx_crypto.c
@@ -502,7 +502,7 @@ static int init_ixp_crypto(struct device *dev)
 
 	npe_c = npe_request(npe_id);
 	if (!npe_c)
-		return ret;
+		return -ENODEV;
 
 	if (!npe_running(npe_c)) {
 		ret = npe_load_firmware(npe_c, npe_name(npe_c), dev);
-- 
2.55.0


