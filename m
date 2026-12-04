Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E331D606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SN1JyCa7;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Wck0yaA/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=l3xxJT3227cUJ9vk3u2v6H0gsUKNNcf1I0YXjOYX7Kk=; b=SN1JyCa7gNGovTdLueY6mq3xdA
	2LkxaGeXgwGx2NTzLVdBwlCu6PDH1cDB+fByxNJP4AJGsa0luvLgerM+0AqLvY9e+iAa6V7BFnokj
	+SoNNKsYtsoirOR/cqMUU8JTfuR8BNDyKIE37sW4DQMyz4Qui/OLZMyd1vBt0nK0L5nk/Zt/aEWYW
	TB9vvK639ABKAIMRF9OtowJARtHvzrRcCGKIK0NJsBGIrqyDUyCQLAJ1rQVWnv0HmSiT7mjVLmPyO
	89p5E8aMGTvNu4AbKxnx0mYUJxlTCRcIvai1hmTjQrj3ANEDqVkVWXlpPjtYpixQLSL2Mmsr8rjfi
	4qEjtfZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZInx-0000000GOoW-2Rb7;
	Fri, 04 Dec 2026 02:13:45 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZInt-0000000GOnq-0sMU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:13:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l3
	xxJT3227cUJ9vk3u2v6H0gsUKNNcf1I0YXjOYX7Kk=; b=Wck0yaA/oLdWuAu1d/
	23LHIKCsAGmbFY+Fe2/oUxqaWSFGs+SvIEE8BIpwo+VKFFKLz0CoBAQzq+TVvb8b
	s+ZKbA685KYFlVM/z0pYnocLO4/RRSBUcDthdox3ddWnNjCr1WT3J/he4pLEie8p
	oB5tB4I55NepqiJql620OqNXg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCnrxOfIRJrHi7rMA--.54130S2;
	Fri, 04 Dec 2026 10:12:48 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Subject: [PATCH] crypto: aspeed - fix debug Kconfig guard in aspeed-hace-crypto.c
Date: Fri,  4 Dec 2026 10:12:45 +0800
Message-ID: <179635036578.74470.16637355587084242712@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wCnrxOfIRJrHi7rMA--.54130S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw1fuw4fGFyrAw4rAF1xGrg_yoW8WryDpa
	yrtFWkJrW5JwsIk34vyFyFgF9Yga9IkFWagFWxJ3WUXFy3Aw4ktr4ak3yjqFyUZF1xZr13
	X397Gr43ury8ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piT7KcUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QDPmGsSIaCnpwAA3C
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_181341_735825_FFE86C47 
X-CRM114-Status: GOOD (  10.07  )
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Aspeed cipher debug macro tests an option that does not exist. The
driver-wide CRYPTO_DEV_ASPEED_DEBUG option controls the corresponding
diagnostics elsewhere in HACE.

Use that option here too. This changes the diagnostic path, not the
cipher implementation.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built aspeed-hace-crypto.o on x86-64 with GCC 11.4 and W=1
(CONFIG_CRYPTO_DEV_ASPEED=m, CONFIG_CRYPTO_DEV_ASPEED_DEBUG=y,
CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y). No runtime or hardware test was
performed.

 drivers/crypto/aspeed/aspeed-hace-crypto.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace-crypto.c b/drivers/crypto/aspeed/aspeed-hace-crypto.c
index e7d3f611df05cbe3a8ed12f68f4f8e0ce0437b58..f73a46d36a760672ab38cea9dcaad6b3a9e966c3 100644
--- a/drivers/crypto/aspeed/aspeed-hace-crypto.c
+++ b/drivers/crypto/aspeed/aspeed-hace-crypto.c
@@ -16,7 +16,7 @@
 #include <linux/scatterlist.h>
 #include <linux/string.h>
 
-#ifdef CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO_DEBUG
+#ifdef CONFIG_CRYPTO_DEV_ASPEED_DEBUG
 #define CIPHER_DBG(h, fmt, ...)	\
 	dev_info((h)->dev, "%s() " fmt, __func__, ##__VA_ARGS__)
 #else

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


